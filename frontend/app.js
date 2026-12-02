// Default: explicitly labeled local preview. Set API_BASE to '/api' for integration.
const API_BASE = '/api';
const codes=['0-6-0-235','2-4-1-235','3-3-2-300','4-2-1-400'];
const components=[['a1','Machine','Diffusion'],['a2','Machine','Diffusion'],['b1','Machine','Implantation'],['b2','Machine','Implantation'],['c1','Machine','Lithography'],['c2','Machine','Lithography'],['cd1','Coordinator','Diffusion'],['gen1','Generator','Implantation'],['trl1','Transducer','Lithography']];
const datasets=codes.flatMap((e,i)=>components.map(([c,k,p])=>({experiment_code:e,component_name:c,kind:k,part:p,filename:`synthetic_exp${i+1}_${c}.csv`,num_rows:12})));
// Only sample analytics values explicitly visible in report, not reconstructed observations.
const summaries=[['outputWafers',1,14,7.5],['processingTime1',12.5,12.5,12.5],['q_step1',0,7,3.83]].map(([variable_name,minimum_value,maximum_value,average_value])=>({experiment_code:codes[0],component_name:'a1',variable_name,measurement_count:12,minimum_value,maximum_value,average_value}));
let variables=JSON.parse(sessionStorage.getItem('group36-preview-vars')||'null')||[12.5,14,18.5,21,16,19].map((v,i)=>({variable_id:i+1,name:`processingTime${i+1}`,role:'parameter',step_no:i+1,nominal_value:v}));
const $=id=>document.getElementById(id), esc=x=>String(x??'—').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
let page='Dashboard', editing=null, renderToken=0;
const pages=['Dashboard','Parameters','Dataset Explorer','Measurement Analytics','AI Assistant'];
const preview={overview:{experiments:4,components:9,variables:16,dataset_files:36,observations:1296,component_variables:27,by_experiment:codes.map(experiment_code=>({experiment_code,observation_count:324}))},datasets,summaries};
async function request(path,method='GET',data){if(API_BASE){const r=await fetch(API_BASE+path,{method,headers:{'Content-Type':'application/json'},...(data?{body:JSON.stringify(data)}:{})});if(!r.ok){const e=await r.json().catch(()=>({}));throw Error(e.error||`Request failed (${r.status})`)}return r.status===204?null:r.json()}
if(path==='/variables'&&method==='GET')return variables;if(path==='/variables'&&method==='POST'){if(variables.some(v=>v.variable_id===data.variable_id||v.name===data.name))throw Error('ID or name already exists');variables.push(data)}else if(path.startsWith('/variables/')){const id=Number(path.split('/').pop());if(method==='DELETE')variables=variables.filter(v=>v.variable_id!==id);else {if(variables.some(v=>v.variable_id!==id&&v.name===data.name))throw Error('Name already exists');variables=variables.map(v=>v.variable_id===id?{...v,...data}:v)}}else return preview[path.slice(1)];sessionStorage.setItem('group36-preview-vars',JSON.stringify(variables));return null}
function table(rows,cols,action){return `<div class="tablewrap"><table><thead><tr>${cols.map(([k,l])=>`<th>${esc(l)}</th>`).join('')}${action?'<th>Actions</th>':''}</tr></thead><tbody>${rows.map(r=>`<tr>${cols.map(([k])=>`<td>${esc(r[k])}</td>`).join('')}${action?`<td><button data-edit="${Number(r.variable_id)}">Edit</button> <button class="danger" data-delete="${Number(r.variable_id)}">Delete</button></td>`:''}</tr>`).join('')||'<tr><td colspan="10">No matching records.</td></tr>'}</tbody></table></div>`}
function select(id,label,values){return `<label>${label}<select id="${id}"><option value="">All</option>${[...new Set(values)].map(v=>`<option>${esc(v)}</option>`).join('')}</select></label>`}
function nav(){ $('nav').innerHTML=pages.map(p=>`<button class="${p===page?'active':''}" data-page="${p}">${p}</button>`).join('');$('nav').querySelectorAll('button').forEach(b=>b.onclick=()=>{page=b.dataset.page;show()})}
async function show(){const token=++renderToken;nav();$('heading').textContent=page;$('notice').textContent='';$('content').textContent='Loading…';

    if(page === 'AI Assistant'){
        showAssistant();
        return;
    }
    
    try{const path={'Dashboard':'overview','Parameters':'variables','Dataset Explorer':'datasets','Measurement Analytics':'summaries'}[page];const data=await request('/'+path);if(token!==renderToken)return;
if(page==='Dashboard'){const labels={experiments:'Experiments',components:'Components',variables:'Variables',dataset_files:'Dataset files',observations:'Observations',component_variables:'Component-variable links'};$('content').innerHTML=`<p class="muted">Explore manufacturing simulation configurations and recorded measurements.</p><div class="metrics">${Object.entries(labels).map(([k,l])=>`<div class="metric">${l}<strong>${Number(data[k]).toLocaleString()}</strong></div>`).join('')}</div><div class="panel"><h2>Observations by experiment</h2>${(data.by_experiment||[]).map(r=>`<div class="barrow"><span>${esc(r.experiment_code)}</span><div class="bar" style="width:${Math.max(0,Math.min(100,Number(r.observation_count)/Math.max(1,...data.by_experiment.map(x=>Number(x.observation_count)))*100))}%"></div><strong>${esc(r.observation_count)}</strong></div>`).join('')}</div>`}
else if(page==='Parameters'){const rows=data.filter(v=>v.role==='parameter');$('content').innerHTML=`<p class="muted">Manage parameter definitions. Changes do not rerun simulations or alter existing observations.</p><div class="panel"><div class="toolbar"><h2>Manufacturing parameters</h2><button class="primary" id="add">+ Add parameter</button></div>${table(rows,[['variable_id','ID'],['name','Variable'],['step_no','Step'],['nominal_value','Nominal value']],true)}</div>`;$('add').onclick=()=>openEditor();document.querySelectorAll('[data-edit]').forEach(b=>b.onclick=()=>openEditor(rows.find(r=>Number(r.variable_id)===Number(b.dataset.edit))));document.querySelectorAll('[data-delete]').forEach(b=>b.onclick=async()=>{if(!confirm('Delete this parameter?'))return;try{await request('/variables/'+b.dataset.delete,'DELETE');await show();$('notice').textContent='Parameter deleted.'}catch(e){$('notice').textContent=e.message}})}
else {const dataset=page==='Dataset Explorer';const cols=dataset?[['experiment_code','Experiment'],['component_name','Component'],['kind','Type'],['part','Area'],['filename','Filename'],['num_rows','Source rows']]:[['experiment_code','Experiment'],['component_name','Component'],['variable_name','Variable'],['measurement_count','Count'],['minimum_value','Min'],['maximum_value','Max'],['average_value','Average']];const filters=dataset?['experiment_code','component_name','kind','part']:['experiment_code','component_name','variable_name'];$('content').innerHTML=`<p class="muted">${dataset?'Browse source-file metadata (not physical CSV downloads).':'Review grouped measurements. Compare the same variable across experiments; units may differ.'}</p><div class="panel"><div class="toolbar">${filters.map(k=>select(k,cols.find(c=>c[0]===k)[1],data.map(r=>r[k]))).join('')}</div><p id="count" class="muted"></p><div id="results"></div></div>${!API_BASE&&!dataset?'<p class="muted">Preview contains three verified example summary rows; the live backend should return all 108.</p>':''}`;const update=()=>{const rows=data.filter(r=>filters.every(k=>!$(k).value||String(r[k])===$(k).value));$('count').textContent=`${rows.length} matching records`;$('results').innerHTML=table(rows,cols)};filters.forEach(k=>$(k).onchange=update);update()}}
catch(e){$('content').textContent='Unable to load data.';$('notice').textContent=e.message}}

// AI Assistant - Aung Ko Ko
function showAssistant() {
    $('content').innerHTML = `
        <p class="muted">
            Ask questions about the manufacturing simulation database.
        </p>

        <div class="panel">
            <h2>AI Database Assistant</h2>

            <form id="assistantForm">
                <label for="question">Enter your question</label>

                <textarea
                    id="question"
                    rows="4"
                    maxlength="1000"
                    required
                    placeholder="How many components are there?"
                    style="width:100%;padding:12px;box-sizing:border-box;"
                ></textarea>

                <p>
                    <button class="primary" id="askButton" type="submit">
                        Ask Assistant
                    </button>
                </p>
            </form>

            <h3>Example questions</h3>

            <p>
                <button class="example-question">
                    How many components are there?
                </button>
            </p>

            <p>
                <button class="example-question">
                    Show all machines
                </button>
            </p>

            <p>
                <button class="example-question">
                    Show each component and its variables
                </button>
            </p>

            <p>
                <button class="example-question">
                    Show the average observation value
                </button>
            </p>
        </div>

        <div class="panel" id="assistantResult">
            <p class="muted">Your query results will appear here.</p>
        </div>
    `;

    document.querySelectorAll('.example-question').forEach(button => {
        button.onclick = () => {
            $('question').value = button.textContent.trim();
        };
    });

    $('assistantForm').onsubmit = async event => {
        event.preventDefault();

        const question = $('question').value.trim();

        if (!question) {
            return;
        }

        const button = $('askButton');
        const output = $('assistantResult');

        button.disabled = true;
        button.textContent = 'Processing...';
        output.textContent = 'Generating and executing SQL...';

        try {
            if (!API_BASE) {
                throw Error('AI Assistant requires Database API mode.');
            }

            const result = await request(
                '/ask',
                'POST',
                { question }
            );

            const columns = result.columns.map(
                (name, index) => [index, name]
            );

            output.innerHTML = `
                <h2>Generated SQL</h2>

                <pre style="white-space:pre-wrap;overflow-wrap:anywhere;">${esc(result.sql)}</pre>

                <h2>Query Results</h2>

                <p class="muted">
                    ${result.rows.length} records returned.
                </p>

                ${table(result.rows, columns)}

                ${result.truncated
                    ? '<p>Showing the first 100 records.</p>'
                    : ''}

                <p style="color:green;">
                    Query executed successfully.
                </p>
            `;

        } catch (error) {
            output.textContent = error.message;

        } finally {
            button.disabled = false;
            button.textContent = 'Ask Assistant';
        }
    };
}

function openEditor(v){editing=v||null;const f=$('editform');f.reset();$('formtitle').textContent=v?'Edit parameter':'Add parameter';for(const k of ['variable_id','name','step_no','nominal_value'])f.elements[k].value=v?.[k]??'';f.elements.variable_id.readOnly=!!v;$('editor').showModal()}
$('cancel').onclick=()=>$('editor').close();$('editform').onsubmit=async e=>{e.preventDefault();const f=e.target.elements;const data={variable_id:Number(f.variable_id.value),name:f.name.value.trim(),role:'parameter',step_no:f.step_no.value===''?null:Number(f.step_no.value),nominal_value:f.nominal_value.value===''?null:Number(f.nominal_value.value)};if(!data.name)return;try{await request(editing?'/variables/'+editing.variable_id:'/variables',editing?'PUT':'POST',data);$('editor').close();await show();$('notice').textContent=editing?'Parameter updated.':'Parameter added.'}catch(e){alert(e.message)}};
$('mode').textContent=API_BASE?'Database API mode':'LOCAL PREVIEW · NOT CONNECTED';const initial=new URLSearchParams(location.search).get('page');if(pages.includes(initial))page=initial;show();
