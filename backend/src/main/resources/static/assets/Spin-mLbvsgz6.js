import{K as e,Q as t,S as n,T as r,p as i}from"./vue-router-CyQ3Yvvq.js";import{s as a}from"./use-message-BJZegru7.js";import{C as o,F as s,S as c,Sn as l,Zt as u,_n as d,bn as f,bt as p,gn as m,mn as h,x as g,xt as _}from"./Modal-Fopmv33L.js";import{n as v}from"./index-ct5QjVDJ.js";var y=m([m(`@keyframes spin-rotate`,`
 from {
 transform: rotate(0);
 }
 to {
 transform: rotate(360deg);
 }
 `),d(`spin-container`,`
 position: relative;
 `,[d(`spin-body`,`
 position: absolute;
 top: 50%;
 left: 50%;
 transform: translateX(-50%) translateY(-50%);
 `,[g()])]),d(`spin-body`,`
 display: inline-flex;
 align-items: center;
 justify-content: center;
 flex-direction: column;
 `),d(`spin`,`
 display: inline-flex;
 height: var(--n-size);
 width: var(--n-size);
 font-size: var(--n-size);
 color: var(--n-color);
 `,[f(`rotate`,`
 animation: spin-rotate 2s linear infinite;
 `)]),d(`spin-description`,`
 display: inline-block;
 font-size: var(--n-font-size);
 color: var(--n-text-color);
 transition: color .3s var(--n-bezier);
 margin-top: 8px;
 `),d(`spin-content`,`
 opacity: 1;
 transition: opacity .3s var(--n-bezier);
 pointer-events: all;
 `,[f(`spinning`,`
 user-select: none;
 -webkit-user-select: none;
 pointer-events: none;
 opacity: var(--n-opacity-spinning);
 `)])]),b={small:20,medium:18,large:16},x=n({name:`Spin`,props:Object.assign(Object.assign(Object.assign({},s.props),{contentClass:String,contentStyle:[Object,String],description:String,size:{type:[String,Number],default:`medium`},show:{type:Boolean,default:!0},rotate:{type:Boolean,default:!0},spinning:{type:Boolean,validator:()=>!0,default:void 0},delay:Number}),o),slots:Object,setup(n){let{mergedClsPrefixRef:r,inlineThemeDisabled:a}=_(n),o=s(`Spin`,`-spin`,y,v,n,r),c=i(()=>{let{size:e}=n,{common:{cubicBezierEaseInOut:t},self:r}=o.value,{opacitySpinning:i,color:a,textColor:s}=r,c=typeof e==`number`?h(e):r[l(`size`,e)];return{"--n-bezier":t,"--n-opacity-spinning":i,"--n-size":c,"--n-color":a,"--n-text-color":s}}),d=a?p(`spin`,i(()=>{let{size:e}=n;return typeof e==`number`?String(e):e[0]}),c,n):void 0,f=u(n,[`spinning`,`show`]),m=t(!1);return e(e=>{let t;if(f.value){let{delay:r}=n;if(r){t=window.setTimeout(()=>{m.value=!0},r),e(()=>{clearTimeout(t)});return}}m.value=f.value}),{mergedClsPrefix:r,active:m,mergedStrokeWidth:i(()=>{let{strokeWidth:e}=n;if(e!==void 0)return e;let{size:t}=n;return b[typeof t==`number`?`medium`:t]}),cssVars:a?void 0:c,themeClass:d?.themeClass,onRender:d?.onRender}},render(){var e;let{$slots:t,mergedClsPrefix:n,description:i}=this,o=t.icon&&this.rotate,s=(i||t.description)&&r(`div`,{class:`${n}-spin-description`},i||t.description?.call(t)),l=t.icon?r(`div`,{class:[`${n}-spin-body`,this.themeClass]},r(`div`,{class:[`${n}-spin`,o&&`${n}-spin--rotate`],style:t.default?``:this.cssVars},t.icon()),s):r(`div`,{class:[`${n}-spin-body`,this.themeClass]},r(c,{clsPrefix:n,style:t.default?``:this.cssVars,stroke:this.stroke,"stroke-width":this.mergedStrokeWidth,radius:this.radius,scale:this.scale,class:`${n}-spin`}),s);return(e=this.onRender)==null||e.call(this),t.default?r(`div`,{class:[`${n}-spin-container`,this.themeClass],style:this.cssVars},r(`div`,{class:[`${n}-spin-content`,this.active&&`${n}-spin-content--spinning`,this.contentClass],style:this.contentStyle},t),r(a,{name:`fade-in-transition`},{default:()=>this.active?l:null})):l}});export{x as t};