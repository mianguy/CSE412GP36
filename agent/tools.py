# CSE 412 - Group 36
# Author: Aung Ko Ko
# SQL validation tools

import sqlglot
from sqlglot import exp


ALLOWED_TABLES = {
    "variable",
    "component",
    "experiment",
    "component_variable",
    "dataset_file",
    "observation"
}

ALLOWED_FUNCTIONS = {
    "COUNT",
    "AVG",
    "SUM",
    "MIN",
    "MAX",
    "ROUND",
    "ABS",
    "LOWER",
    "UPPER",
    "COALESCE",
    "CAST"
}


def validate_sql(sql):
    """Check whether a SQL query is allowed."""

    if not sql or not sql.strip():
        return False

    try:
        statements = sqlglot.parse(sql, read="postgres")

        if len(statements) != 1:
            return False

        query = statements[0]

        if not isinstance(query, exp.Select):
            return False

        blocked = (
            exp.Insert,
            exp.Update,
            exp.Delete,
            exp.Drop,
            exp.Create,
            exp.Alter,
            exp.Into,
            exp.Lock
        )

        for node in query.walk():
            if isinstance(node, blocked):
                return False

        tables = list(query.find_all(exp.Table))

        if not tables:
            return False

        for table in tables:
            if not isinstance(table.this, exp.Identifier):
                return False

            if table.name.lower() not in ALLOWED_TABLES:
                return False

            if table.db or table.catalog:
                return False

        for function in query.find_all(exp.Func):
            if isinstance(function, exp.Anonymous):
                return False

            if function.sql_name().upper() not in ALLOWED_FUNCTIONS:
                return False

        return True

    except Exception:
        return False