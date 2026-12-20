import{D as e,J as t,et as n,h as r,w as i}from"./request-DYaq9u2k.js";import{t as a}from"./runtime-dom.esm-bundler-sQkOtAQ5.js";import{Rt as o,S as s,en as c,f as l,in as u,it as d,ln as f,m as p,p as m,rn as h,rt as g,sn as _}from"./Button-BqmujQ8h.js";import{t as v}from"./index-Doql1PW2.js";var y=h([h(`@keyframes spin-rotate`,`
 from {
 transform: rotate(0);
 }
 to {
 transform: rotate(360deg);
 }
 `),u(`spin-container`,`
 position: relative;
 `,[u(`spin-body`,`
 position: absolute;
 top: 50%;
 left: 50%;
 transform: translateX(-50%) translateY(-50%);
 `,[l()])]),u(`spin-body`,`
 display: inline-flex;
 align-items: center;
 justify-content: center;
 flex-direction: column;
 `),u(`spin`,`
 display: inline-flex;
 height: var(--n-size);
 width: var(--n-size);
 font-size: var(--n-size);
 color: var(--n-color);
 `,[_(`rotate`,`
 animation: spin-rotate 2s linear infinite;
 `)]),u(`spin-description`,`
 display: inline-block;
 font-size: var(--n-font-size);
 color: var(--n-text-color);
 transition: color .3s var(--n-bezier);
 margin-top: 8px;
 `),u(`spin-content`,`
 opacity: 1;
 transition: opacity .3s var(--n-bezier);
 pointer-events: all;
 `,[_(`spinning`,`
 user-select: none;
 -webkit-user-select: none;
 pointer-events: none;
 opacity: var(--n-opacity-spinning);
 `)])]),b={small:20,medium:18,large:16},x=i({name:`Spin`,props:Object.assign(Object.assign(Object.assign({},s.props),{contentClass:String,contentStyle:[Object,String],description:String,size:{type:[String,Number],default:`medium`},show:{type:Boolean,default:!0},rotate:{type:Boolean,default:!0},spinning:{type:Boolean,validator:()=>!0,default:void 0},delay:Number}),p),slots:Object,setup(e){let{mergedClsPrefixRef:i,inlineThemeDisabled:a}=d(e),l=s(`Spin`,`-spin`,y,v,e,i),u=r(()=>{let{size:t}=e,{common:{cubicBezierEaseInOut:n},self:r}=l.value,{opacitySpinning:i,color:a,textColor:o}=r,s=typeof t==`number`?c(t):r[f(`size`,t)];return{"--n-bezier":n,"--n-opacity-spinning":i,"--n-size":s,"--n-color":a,"--n-text-color":o}}),p=a?g(`spin`,r(()=>{let{size:t}=e;return typeof t==`number`?String(t):t[0]}),u,e):void 0,m=o(e,[`spinning`,`show`]),h=n(!1);return t(t=>{let n;if(m.value){let{delay:r}=e;if(r){n=window.setTimeout(()=>{h.value=!0},r),t(()=>{clearTimeout(n)});return}}h.value=m.value}),{mergedClsPrefix:i,active:h,mergedStrokeWidth:r(()=>{let{strokeWidth:t}=e;if(t!==void 0)return t;let{size:n}=e;return b[typeof n==`number`?`medium`:n]}),cssVars:a?void 0:u,themeClass:p?.themeClass,onRender:p?.onRender}},render(){var t;let{$slots:n,mergedClsPrefix:r,description:i}=this,o=n.icon&&this.rotate,s=(i||n.description)&&e(`div`,{class:`${r}-spin-description`},i||n.description?.call(n)),c=n.icon?e(`div`,{class:[`${r}-spin-body`,this.themeClass]},e(`div`,{class:[`${r}-spin`,o&&`${r}-spin--rotate`],style:n.default?``:this.cssVars},n.icon()),s):e(`div`,{class:[`${r}-spin-body`,this.themeClass]},e(m,{clsPrefix:r,style:n.default?``:this.cssVars,stroke:this.stroke,"stroke-width":this.mergedStrokeWidth,radius:this.radius,scale:this.scale,class:`${r}-spin`}),s);return(t=this.onRender)==null||t.call(this),n.default?e(`div`,{class:[`${r}-spin-container`,this.themeClass],style:this.cssVars},e(`div`,{class:[`${r}-spin-content`,this.active&&`${r}-spin-content--spinning`,this.contentClass],style:this.contentStyle},n),e(a,{name:`fade-in-transition`},{default:()=>this.active?c:null})):c}});export{x as t};