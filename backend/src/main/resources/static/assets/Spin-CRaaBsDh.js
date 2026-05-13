import{K as e,Q as t,S as n,T as r,p as i}from"./router-BZZWzfVf.js";import{t as a}from"./runtime-dom.esm-bundler-D8-jwdzF.js";import{J as o,Y as s,h as c,ht as l,lt as u,o as d,pt as f,s as p,ut as m}from"./light-WwK6847m.js";import{q as h,s as g,z as _}from"./Button-ClEtECDx.js";import{t as v}from"./index-H28pBf8p.js";var y=u([u(`@keyframes spin-rotate`,`
 from {
 transform: rotate(0);
 }
 to {
 transform: rotate(360deg);
 }
 `),m(`spin-container`,`
 position: relative;
 `,[m(`spin-body`,`
 position: absolute;
 top: 50%;
 left: 50%;
 transform: translateX(-50%) translateY(-50%);
 `,[g()])]),m(`spin-body`,`
 display: inline-flex;
 align-items: center;
 justify-content: center;
 flex-direction: column;
 `),m(`spin`,`
 display: inline-flex;
 height: var(--n-size);
 width: var(--n-size);
 font-size: var(--n-size);
 color: var(--n-color);
 `,[f(`rotate`,`
 animation: spin-rotate 2s linear infinite;
 `)]),m(`spin-description`,`
 display: inline-block;
 font-size: var(--n-font-size);
 color: var(--n-text-color);
 transition: color .3s var(--n-bezier);
 margin-top: 8px;
 `),m(`spin-content`,`
 opacity: 1;
 transition: opacity .3s var(--n-bezier);
 pointer-events: all;
 `,[f(`spinning`,`
 user-select: none;
 -webkit-user-select: none;
 pointer-events: none;
 opacity: var(--n-opacity-spinning);
 `)])]),b={small:20,medium:18,large:16},x=n({name:`Spin`,props:Object.assign(Object.assign(Object.assign({},c.props),{contentClass:String,contentStyle:[Object,String],description:String,size:{type:[String,Number],default:`medium`},show:{type:Boolean,default:!0},rotate:{type:Boolean,default:!0},spinning:{type:Boolean,validator:()=>!0,default:void 0},delay:Number}),p),slots:Object,setup(n){let{mergedClsPrefixRef:r,inlineThemeDisabled:a}=s(n),u=c(`Spin`,`-spin`,y,v,n,r),d=i(()=>{let{size:e}=n,{common:{cubicBezierEaseInOut:t},self:r}=u.value,{opacitySpinning:i,color:a,textColor:o}=r,s=typeof e==`number`?h(e):r[l(`size`,e)];return{"--n-bezier":t,"--n-opacity-spinning":i,"--n-size":s,"--n-color":a,"--n-text-color":o}}),f=a?o(`spin`,i(()=>{let{size:e}=n;return typeof e==`number`?String(e):e[0]}),d,n):void 0,p=_(n,[`spinning`,`show`]),m=t(!1);return e(e=>{let t;if(p.value){let{delay:r}=n;if(r){t=window.setTimeout(()=>{m.value=!0},r),e(()=>{clearTimeout(t)});return}}m.value=p.value}),{mergedClsPrefix:r,active:m,mergedStrokeWidth:i(()=>{let{strokeWidth:e}=n;if(e!==void 0)return e;let{size:t}=n;return b[typeof t==`number`?`medium`:t]}),cssVars:a?void 0:d,themeClass:f?.themeClass,onRender:f?.onRender}},render(){var e;let{$slots:t,mergedClsPrefix:n,description:i}=this,o=t.icon&&this.rotate,s=(i||t.description)&&r(`div`,{class:`${n}-spin-description`},i||t.description?.call(t)),c=t.icon?r(`div`,{class:[`${n}-spin-body`,this.themeClass]},r(`div`,{class:[`${n}-spin`,o&&`${n}-spin--rotate`],style:t.default?``:this.cssVars},t.icon()),s):r(`div`,{class:[`${n}-spin-body`,this.themeClass]},r(d,{clsPrefix:n,style:t.default?``:this.cssVars,stroke:this.stroke,"stroke-width":this.mergedStrokeWidth,radius:this.radius,scale:this.scale,class:`${n}-spin`}),s);return(e=this.onRender)==null||e.call(this),t.default?r(`div`,{class:[`${n}-spin-container`,this.themeClass],style:this.cssVars},r(`div`,{class:[`${n}-spin-content`,this.active&&`${n}-spin-content--spinning`,this.contentClass],style:this.contentStyle},t),r(a,{name:`fade-in-transition`},{default:()=>this.active?c:null})):c}});export{x as t};