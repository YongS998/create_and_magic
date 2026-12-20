import{A as e,B as t,D as n,F as r,H as i,I as a,J as o,M as s,O as c,P as l,X as u,et as d,h as f,j as p,q as m,rt as h,u as g,w as _}from"./request-DYaq9u2k.js";import{a as v,t as y}from"./runtime-dom.esm-bundler-sQkOtAQ5.js";import{$t as b,Dt as x,Ht as S,Rt as C,S as w,T,Tt as E,Zt as D,b as O,cn as k,en as A,ft as j,in as M,it as N,kt as P,ln as F,nt as ee,o as I,on as L,p as te,pt as R,rn as z,rt as ne,s as B,sn as V,st as H,tn as re,ut as U,wt as W,xt as ie,yt as G,zt as K}from"./Button-BqmujQ8h.js";import{_ as q,d as J,f as Y,g as ae,h as oe,m as se,n as X,p as Z,r as ce,s as le,v as Q,y as ue}from"./Input-BtszksT8.js";import{l as de}from"./light-BleBOuKh.js";import{a as fe,l as pe,r as me,s as he,t as ge}from"./light-BF9eDAu9.js";function _e(e,t){let{target:n}=e;for(;n;){if(n.dataset&&n.dataset[t]!==void 0)return!0;n=n.parentElement}return!1}function ve(e){return e&-e}var ye=class{constructor(e,t){this.l=e,this.min=t;let n=Array(e+1);for(let t=0;t<e+1;++t)n[t]=0;this.ft=n}add(e,t){if(t===0)return;let{l:n,ft:r}=this;for(e+=1;e<=n;)r[e]+=t,e+=ve(e)}get(e){return this.sum(e+1)-this.sum(e)}sum(e){if(e===void 0&&(e=this.l),e<=0)return 0;let{ft:t,min:n,l:r}=this;if(e>r)throw Error("[FinweckTree.sum]: `i` is larger than length.");let i=e*n;for(;e>0;)i+=t[e],e-=ve(e);return i}getBound(e){let t=0,n=this.l;for(;n>t;){let r=Math.floor((t+n)/2),i=this.sum(r);if(i>e){n=r;continue}else if(i<e){if(t===r)return this.sum(t+1)<=e?t+1:r;t=r}else return r}return t}},be;function xe(){return typeof document>`u`?!1:(be===void 0&&(be=`matchMedia`in window?window.matchMedia(`(pointer:coarse)`).matches:!1),be)}var Se;function Ce(){return typeof document>`u`?1:(Se===void 0&&(Se=`chrome`in window?window.devicePixelRatio:1),Se)}var we=`VVirtualListXScroll`;function Te({columnsRef:e,renderColRef:n,renderItemWithColsRef:r}){let i=d(0),a=d(0),o=f(()=>{let t=e.value;if(t.length===0)return null;let n=new ye(t.length,0);return t.forEach((e,t)=>{n.add(t,e.width)}),n});return t(we,{startIndexRef:S(()=>{let e=o.value;return e===null?0:Math.max(e.getBound(a.value)-1,0)}),endIndexRef:S(()=>{let t=o.value;return t===null?0:Math.min(t.getBound(a.value+i.value)+1,e.value.length-1)}),columnsRef:e,renderColRef:n,renderItemWithColsRef:r,getLeft:e=>{let t=o.value;return t===null?0:t.sum(e)}}),{listWidthRef:i,scrollLeftRef:a}}var Ee=_({name:`VirtualListRow`,props:{index:{type:Number,required:!0},item:{type:Object,required:!0}},setup(){let{startIndexRef:e,endIndexRef:t,columnsRef:n,getLeft:r,renderColRef:i,renderItemWithColsRef:a}=c(we);return{startIndex:e,endIndex:t,columns:n,renderCol:i,renderItemWithCols:a,getLeft:r}},render(){let{startIndex:e,endIndex:t,columns:n,renderCol:r,renderItemWithCols:i,getLeft:a,item:o}=this;if(i!=null)return i({itemIndex:this.index,startColIndex:e,endColIndex:t,allColumns:n,item:o,getLeft:a});if(r!=null){let i=[];for(let s=e;s<=t;++s){let e=n[s];i.push(r({column:e,left:a(s),item:o}))}return i}return null}}),De=Y(`.v-vl`,{maxHeight:`inherit`,height:`100%`,overflow:`auto`,minWidth:`1px`},[Y(`&:not(.v-vl--show-scrollbar)`,{scrollbarWidth:`none`},[Y(`&::-webkit-scrollbar, &::-webkit-scrollbar-track-piece, &::-webkit-scrollbar-thumb`,{width:0,height:0,display:`none`})])]),Oe=_({name:`VirtualList`,inheritAttrs:!1,props:{showScrollbar:{type:Boolean,default:!0},columns:{type:Array,default:()=>[]},renderCol:Function,renderItemWithCols:Function,items:{type:Array,default:()=>[]},itemSize:{type:Number,required:!0},itemResizable:Boolean,itemsStyle:[String,Object],visibleItemsTag:{type:[String,Object],default:`div`},visibleItemsProps:Object,ignoreItemResize:Boolean,onScroll:Function,onWheel:Function,onResize:Function,defaultScrollKey:[Number,String],defaultScrollIndex:Number,keyField:{type:String,default:`key`},paddingTop:{type:[Number,String],default:0},paddingBottom:{type:[Number,String],default:0}},setup(e){let t=x();De.mount({id:`vueuc/virtual-list`,head:!0,anchorMetaName:Z,ssr:t}),a(()=>{let{defaultScrollIndex:t,defaultScrollKey:n}=e;t==null?n!=null&&w({key:n}):w({index:t})});let n=!1,i=!1;s(()=>{if(n=!1,!i){i=!0;return}w({top:y.value,left:l.value})}),r(()=>{n=!0,i||=!0});let o=S(()=>{if(e.renderCol==null&&e.renderItemWithCols==null||e.columns.length===0)return;let t=0;return e.columns.forEach(e=>{t+=e.width}),t}),c=f(()=>{let t=new Map,{keyField:n}=e;return e.items.forEach((e,r)=>{t.set(e[n],r)}),t}),{scrollLeftRef:l,listWidthRef:u}=Te({columnsRef:h(e,`columns`),renderColRef:h(e,`renderCol`),renderItemWithColsRef:h(e,`renderItemWithCols`)}),p=d(null),m=d(void 0),g=new Map,_=f(()=>{let{items:t,itemSize:n,keyField:r}=e,i=new ye(t.length,n);return t.forEach((e,t)=>{let n=e[r],a=g.get(n);a!==void 0&&i.add(t,a)}),i}),v=d(0),y=d(0),b=S(()=>Math.max(_.value.getBound(y.value-D(e.paddingTop))-1,0)),C=f(()=>{let{value:t}=m;if(t===void 0)return[];let{items:n,itemSize:r}=e,i=b.value,a=Math.min(i+Math.ceil(t/r+1),n.length-1),o=[];for(let e=i;e<=a;++e)o.push(n[e]);return o}),w=(e,t)=>{if(typeof e==`number`){k(e,t,`auto`);return}let{left:n,top:r,index:i,key:a,position:o,behavior:s,debounce:l=!0}=e;if(n!==void 0||r!==void 0)k(n,r,s);else if(i!==void 0)O(i,s,l);else if(a!==void 0){let e=c.value.get(a);e!==void 0&&O(e,s,l)}else o===`bottom`?k(0,2**53-1,s):o===`top`&&k(0,0,s)},T,E=null;function O(t,n,r){let{value:i}=_,a=i.sum(t)+D(e.paddingTop);if(!r)p.value.scrollTo({left:0,top:a,behavior:n});else{T=t,E!==null&&window.clearTimeout(E),E=window.setTimeout(()=>{T=void 0,E=null},16);let{scrollTop:e,offsetHeight:r}=p.value;if(a>e){let o=i.get(t);a+o<=e+r||p.value.scrollTo({left:0,top:a+o-r,behavior:n})}else p.value.scrollTo({left:0,top:a,behavior:n})}}function k(e,t,n){p.value.scrollTo({left:e,top:t,behavior:n})}function j(t,r){if(n||e.ignoreItemResize||L(r.target))return;let{value:i}=_,a=c.value.get(t),o=i.get(a),s=r.borderBoxSize?.[0]?.blockSize??r.contentRect.height;if(s===o)return;s-e.itemSize===0?g.delete(t):g.set(t,s-e.itemSize);let l=s-o;if(l===0)return;i.add(a,l);let u=p.value;if(u!=null){if(T===void 0){let e=i.sum(a);u.scrollTop>e&&u.scrollBy(0,l)}else (a<T||a===T&&s+i.sum(a)>u.scrollTop+u.offsetHeight)&&u.scrollBy(0,l);I()}v.value++}let M=!xe(),N=!1;function P(t){var n;(n=e.onScroll)==null||n.call(e,t),(!M||!N)&&I()}function F(t){var n;if((n=e.onWheel)==null||n.call(e,t),M){let e=p.value;if(e!=null){if(t.deltaX===0&&(e.scrollTop===0&&t.deltaY<=0||e.scrollTop+e.offsetHeight>=e.scrollHeight&&t.deltaY>=0))return;t.preventDefault(),e.scrollTop+=t.deltaY/Ce(),e.scrollLeft+=t.deltaX/Ce(),I(),N=!0,ue(()=>{N=!1})}}}function ee(t){if(n||L(t.target))return;if(e.renderCol==null&&e.renderItemWithCols==null){if(t.contentRect.height===m.value)return}else if(t.contentRect.height===m.value&&t.contentRect.width===u.value)return;m.value=t.contentRect.height,u.value=t.contentRect.width;let{onResize:r}=e;r!==void 0&&r(t)}function I(){let{value:e}=p;e!=null&&(y.value=e.scrollTop,l.value=e.scrollLeft)}function L(e){let t=e;for(;t!==null;){if(t.style.display===`none`)return!0;t=t.parentElement}return!1}return{listHeight:m,listStyle:{overflow:`auto`},keyToIndex:c,itemsStyle:f(()=>{let{itemResizable:t}=e,n=A(_.value.sum());return v.value,[e.itemsStyle,{boxSizing:`content-box`,width:A(o.value),height:t?``:n,minHeight:t?n:``,paddingTop:A(e.paddingTop),paddingBottom:A(e.paddingBottom)}]}),visibleItemsStyle:f(()=>(v.value,{transform:`translateY(${A(_.value.sum(b.value))})`})),viewportItems:C,listElRef:p,itemsElRef:d(null),scrollTo:w,handleListResize:ee,handleListScroll:P,handleListWheel:F,handleItemResize:j}},render(){let{itemResizable:t,keyField:r,keyToIndex:i,visibleItemsTag:a}=this;return n(W,{onResize:this.handleListResize},{default:()=>{var o;return n(`div`,e(this.$attrs,{class:[`v-vl`,this.showScrollbar&&`v-vl--show-scrollbar`],onScroll:this.handleListScroll,onWheel:this.handleListWheel,ref:`listElRef`}),[this.items.length===0?(o=this.$slots).empty?.call(o):n(`div`,{ref:`itemsElRef`,class:`v-vl-items`,style:this.itemsStyle},[n(a,Object.assign({class:`v-vl-visible-items`,style:this.visibleItemsStyle},this.visibleItemsProps),{default:()=>{let{renderCol:e,renderItemWithCols:a}=this;return this.viewportItems.map(o=>{let s=o[r],c=i.get(s),l=e==null?void 0:n(Ee,{index:c,item:o}),u=a==null?void 0:n(Ee,{index:c,item:o}),d=this.$slots.default({item:o,renderedCols:l,renderedItemWithCols:u,index:c})[0];return t?n(W,{key:s,onResize:e=>this.handleItemResize(s,e)},{default:()=>d}):(d.key=s,d)})}})])])}})}}),$=`v-hidden`,ke=Y(`[v-hidden]`,{display:`none!important`}),Ae=_({name:`Overflow`,props:{getCounter:Function,getTail:Function,updateCounter:Function,onUpdateCount:Function,onUpdateOverflow:Function},setup(e,{slots:t}){let n=d(null),r=d(null);function i(i){let{value:a}=n,{getCounter:o,getTail:s}=e,c;if(c=o===void 0?r.value:o(),!a||!c)return;c.hasAttribute($)&&c.removeAttribute($);let{children:l}=a;if(i.showAllItemsBeforeCalculate)for(let e of l)e.hasAttribute($)&&e.removeAttribute($);let u=a.offsetWidth,d=[],f=t.tail?s?.():null,p=f?f.offsetWidth:0,m=!1,h=a.children.length-(t.tail?1:0);for(let t=0;t<h-1;++t){if(t<0)continue;let n=l[t];if(m){n.hasAttribute($)||n.setAttribute($,``);continue}else n.hasAttribute($)&&n.removeAttribute($);let r=n.offsetWidth;if(p+=r,d[t]=r,p>u){let{updateCounter:n}=e;for(let r=t;r>=0;--r){let i=h-1-r;n===void 0?c.textContent=`${i}`:n(i);let a=c.offsetWidth;if(p-=d[r],p+a<=u||r===0){m=!0,t=r-1,f&&(t===-1?(f.style.maxWidth=`${u-a}px`,f.style.boxSizing=`border-box`):f.style.maxWidth=``);let{onUpdateCount:n}=e;n&&n(i);break}}}}let{onUpdateOverflow:g}=e;m?g!==void 0&&g(!0):(g!==void 0&&g(!1),c.setAttribute($,``))}let o=x();return ke.mount({id:`vueuc/overflow`,head:!0,anchorMetaName:Z,ssr:o}),a(()=>i({showAllItemsBeforeCalculate:!1})),{selfRef:n,counterRef:r,sync:i}},render(){let{$slots:e}=this;return p(()=>this.sync({showAllItemsBeforeCalculate:!1})),n(`div`,{class:`v-overflow`,ref:`selfRef`},[i(e,`default`),e.counter?e.counter():n(`span`,{style:{display:`inline-block`},ref:`counterRef`}),e.tail?e.tail():null])}});function je(e,t){t&&(a(()=>{let{value:n}=e;n&&E.registerHandler(n,t)}),m(e,(e,t)=>{t&&E.unregisterHandler(t)},{deep:!1}),l(()=>{let{value:t}=e;t&&E.unregisterHandler(t)}))}function Me(e){switch(typeof e){case`string`:return e||void 0;case`number`:return String(e);default:return}}function Ne(e){let t=e.filter(e=>e!==void 0);if(t.length!==0)return t.length===1?t[0]:t=>{e.forEach(e=>{e&&e(t)})}}var Pe=_({name:`Checkmark`,render(){return n(`svg`,{xmlns:`http://www.w3.org/2000/svg`,viewBox:`0 0 16 16`},n(`g`,{fill:`none`},n(`path`,{d:`M14.046 3.486a.75.75 0 0 1-.032 1.06l-7.93 7.474a.85.85 0 0 1-1.188-.022l-2.68-2.72a.75.75 0 1 1 1.068-1.053l2.234 2.267l7.468-7.038a.75.75 0 0 1 1.06.032z`,fill:`currentColor`})))}}),Fe=_({name:`Empty`,render(){return n(`svg`,{viewBox:`0 0 28 28`,fill:`none`,xmlns:`http://www.w3.org/2000/svg`},n(`path`,{d:`M26 7.5C26 11.0899 23.0899 14 19.5 14C15.9101 14 13 11.0899 13 7.5C13 3.91015 15.9101 1 19.5 1C23.0899 1 26 3.91015 26 7.5ZM16.8536 4.14645C16.6583 3.95118 16.3417 3.95118 16.1464 4.14645C15.9512 4.34171 15.9512 4.65829 16.1464 4.85355L18.7929 7.5L16.1464 10.1464C15.9512 10.3417 15.9512 10.6583 16.1464 10.8536C16.3417 11.0488 16.6583 11.0488 16.8536 10.8536L19.5 8.20711L22.1464 10.8536C22.3417 11.0488 22.6583 11.0488 22.8536 10.8536C23.0488 10.6583 23.0488 10.3417 22.8536 10.1464L20.2071 7.5L22.8536 4.85355C23.0488 4.65829 23.0488 4.34171 22.8536 4.14645C22.6583 3.95118 22.3417 3.95118 22.1464 4.14645L19.5 6.79289L16.8536 4.14645Z`,fill:`currentColor`}),n(`path`,{d:`M25 22.75V12.5991C24.5572 13.0765 24.053 13.4961 23.5 13.8454V16H17.5L17.3982 16.0068C17.0322 16.0565 16.75 16.3703 16.75 16.75C16.75 18.2688 15.5188 19.5 14 19.5C12.4812 19.5 11.25 18.2688 11.25 16.75L11.2432 16.6482C11.1935 16.2822 10.8797 16 10.5 16H4.5V7.25C4.5 6.2835 5.2835 5.5 6.25 5.5H12.2696C12.4146 4.97463 12.6153 4.47237 12.865 4H6.25C4.45507 4 3 5.45507 3 7.25V22.75C3 24.5449 4.45507 26 6.25 26H21.75C23.5449 26 25 24.5449 25 22.75ZM4.5 22.75V17.5H9.81597L9.85751 17.7041C10.2905 19.5919 11.9808 21 14 21L14.215 20.9947C16.2095 20.8953 17.842 19.4209 18.184 17.5H23.5V22.75C23.5 23.7165 22.7165 24.5 21.75 24.5H6.25C5.2835 24.5 4.5 23.7165 4.5 22.75Z`,fill:`currentColor`}))}}),Ie=_({props:{onFocus:Function,onBlur:Function},setup(e){return()=>n(`div`,{style:`width: 0; height: 0`,tabindex:0,onFocus:e.onFocus,onBlur:e.onBlur})}});function Le(e){return Array.isArray(e)?e:[e]}var Re={STOP:`STOP`};function ze(e,t){let n=t(e);e.children!==void 0&&n!==Re.STOP&&e.children.forEach(e=>ze(e,t))}function Be(e,t={}){let{preserveGroup:n=!1}=t,r=[],i=n?e=>{e.isLeaf||(r.push(e.key),a(e.children))}:e=>{e.isLeaf||(e.isGroup||r.push(e.key),a(e.children))};function a(e){e.forEach(i)}return a(e),r}function Ve(e,t){let{isLeaf:n}=e;return n===void 0?!t(e):n}function He(e){return e.children}function Ue(e){return e.key}function We(){return!1}function Ge(e,t){let{isLeaf:n}=e;return!(n===!1&&!Array.isArray(t(e)))}function Ke(e){return e.disabled===!0}function qe(e,t){return e.isLeaf===!1&&!Array.isArray(t(e))}function Je(e){return e==null?[]:Array.isArray(e)?e:e.checkedKeys??[]}function Ye(e){return e==null||Array.isArray(e)?[]:e.indeterminateKeys??[]}function Xe(e,t){let n=new Set(e);return t.forEach(e=>{n.has(e)||n.add(e)}),Array.from(n)}function Ze(e,t){let n=new Set(e);return t.forEach(e=>{n.has(e)&&n.delete(e)}),Array.from(n)}function Qe(e){return e?.type===`group`}function $e(e){let t=new Map;return e.forEach((e,n)=>{t.set(e.key,n)}),e=>t.get(e)??null}var et=class extends Error{constructor(){super(),this.message=`SubtreeNotLoadedError: checking a subtree whose required nodes are not fully loaded.`}};function tt(e,t,n,r){return at(t.concat(e),n,r,!1)}function nt(e,t){let n=new Set;return e.forEach(e=>{let r=t.treeNodeMap.get(e);if(r!==void 0){let e=r.parent;for(;e!==null&&!(e.disabled||n.has(e.key));)n.add(e.key),e=e.parent}}),n}function rt(e,t,n,r){let i=at(t,n,r,!1),a=at(e,n,r,!0),o=nt(e,n),s=[];return i.forEach(e=>{(a.has(e)||o.has(e))&&s.push(e)}),s.forEach(e=>i.delete(e)),i}function it(e,t){let{checkedKeys:n,keysToCheck:r,keysToUncheck:i,indeterminateKeys:a,cascade:o,leafOnly:s,checkStrategy:c,allowNotLoaded:l}=e;if(!o)return r===void 0?i===void 0?{checkedKeys:Array.from(n),indeterminateKeys:Array.from(a)}:{checkedKeys:Ze(n,i),indeterminateKeys:Array.from(a)}:{checkedKeys:Xe(n,r),indeterminateKeys:Array.from(a)};let{levelTreeNodeMap:u}=t,d;d=i===void 0?r===void 0?at(n,t,l,!1):tt(r,n,t,l):rt(i,n,t,l);let f=c===`parent`,p=c===`child`||s,m=d,h=new Set,g=Math.max.apply(null,Array.from(u.keys()));for(let e=g;e>=0;--e){let t=e===0,n=u.get(e);for(let e of n){if(e.isLeaf)continue;let{key:n,shallowLoaded:r}=e;if(p&&r&&e.children.forEach(e=>{!e.disabled&&!e.isLeaf&&e.shallowLoaded&&m.has(e.key)&&m.delete(e.key)}),e.disabled||!r)continue;let i=!0,a=!1,o=!0;for(let t of e.children){let e=t.key;if(!t.disabled){if(o&&=!1,m.has(e))a=!0;else if(h.has(e)){a=!0,i=!1;break}else if(i=!1,a)break}}i&&!o?(f&&e.children.forEach(e=>{!e.disabled&&m.has(e.key)&&m.delete(e.key)}),m.add(n)):a&&h.add(n),t&&p&&m.has(n)&&m.delete(n)}}return{checkedKeys:Array.from(m),indeterminateKeys:Array.from(h)}}function at(e,t,n,r){let{treeNodeMap:i,getChildren:a}=t,o=new Set,s=new Set(e);return e.forEach(e=>{let t=i.get(e);t!==void 0&&ze(t,e=>{if(e.disabled)return Re.STOP;let{key:t}=e;if(!o.has(t)&&(o.add(t),s.add(t),qe(e.rawNode,a))){if(r)return Re.STOP;if(!n)throw new et}})}),s}function ot(e,{includeGroup:t=!1,includeSelf:n=!0},r){let i=r.treeNodeMap,a=e==null?null:i.get(e)??null,o={keyPath:[],treeNodePath:[],treeNode:a};if(a?.ignored)return o.treeNode=null,o;for(;a;)!a.ignored&&(t||!a.isGroup)&&o.treeNodePath.push(a),a=a.parent;return o.treeNodePath.reverse(),n||o.treeNodePath.pop(),o.keyPath=o.treeNodePath.map(e=>e.key),o}function st(e){if(e.length===0)return null;let t=e[0];return t.isGroup||t.ignored||t.disabled?t.getNext():t}function ct(e,t){let n=e.siblings,r=n.length,{index:i}=e;return t?n[(i+1)%r]:i===n.length-1?null:n[i+1]}function lt(e,t,{loop:n=!1,includeDisabled:r=!1}={}){let i=t===`prev`?ut:ct,a={reverse:t===`prev`},o=!1,s=null;function c(t){if(t!==null){if(t===e){if(!o)o=!0;else if(!e.disabled&&!e.isGroup){s=e;return}}else if((!t.disabled||r)&&!t.ignored&&!t.isGroup){s=t;return}if(t.isGroup){let e=ft(t,a);e===null?c(i(t,n)):s=e}else{let e=i(t,!1);if(e!==null)c(e);else{let e=dt(t);e?.isGroup?c(i(e,n)):n&&c(i(t,!0))}}}}return c(e),s}function ut(e,t){let n=e.siblings,r=n.length,{index:i}=e;return t?n[(i-1+r)%r]:i===0?null:n[i-1]}function dt(e){return e.parent}function ft(e,t={}){let{reverse:n=!1}=t,{children:r}=e;if(r){let{length:e}=r,i=n?e-1:0,a=n?-1:e,o=n?-1:1;for(let e=i;e!==a;e+=o){let n=r[e];if(!n.disabled&&!n.ignored)if(n.isGroup){let e=ft(n,t);if(e!==null)return e}else return n}}return null}var pt={getChild(){return this.ignored?null:ft(this)},getParent(){let{parent:e}=this;return e?.isGroup?e.getParent():e},getNext(e={}){return lt(this,`next`,e)},getPrev(e={}){return lt(this,`prev`,e)}};function mt(e,t){let n=t?new Set(t):void 0,r=[];function i(e){e.forEach(e=>{r.push(e),!(e.isLeaf||!e.children||e.ignored)&&(e.isGroup||n===void 0||n.has(e.key))&&i(e.children)})}return i(e),r}function ht(e,t){let n=e.key;for(;t;){if(t.key===n)return!0;t=t.parent}return!1}function gt(e,t,n,r,i,a=null,o=0){let s=[];return e.forEach((c,l)=>{var u;let d=Object.create(r);if(d.rawNode=c,d.siblings=s,d.level=o,d.index=l,d.isFirstChild=l===0,d.isLastChild=l+1===e.length,d.parent=a,!d.ignored){let e=i(c);Array.isArray(e)&&(d.children=gt(e,t,n,r,i,d,o+1))}s.push(d),t.set(d.key,d),n.has(o)||n.set(o,[]),(u=n.get(o))==null||u.push(d)}),s}function _t(e,t={}){let n=new Map,r=new Map,{getDisabled:i=Ke,getIgnored:a=We,getIsGroup:o=Qe,getKey:s=Ue}=t,c=t.getChildren??He,l=t.ignoreEmptyChildren?e=>{let t=c(e);return Array.isArray(t)?t.length?t:null:t}:c,u=gt(e,n,r,Object.assign({get key(){return s(this.rawNode)},get disabled(){return i(this.rawNode)},get isGroup(){return o(this.rawNode)},get isLeaf(){return Ve(this.rawNode,l)},get shallowLoaded(){return Ge(this.rawNode,l)},get ignored(){return a(this.rawNode)},contains(e){return ht(this,e)}},pt),l);function d(e){if(e==null)return null;let t=n.get(e);return t&&!t.isGroup&&!t.ignored?t:null}function f(e){if(e==null)return null;let t=n.get(e);return t&&!t.ignored?t:null}function p(e,t){let n=f(e);return n?n.getPrev(t):null}function m(e,t){let n=f(e);return n?n.getNext(t):null}function h(e){let t=f(e);return t?t.getParent():null}function g(e){let t=f(e);return t?t.getChild():null}let _={treeNodes:u,treeNodeMap:n,levelTreeNodeMap:r,maxLevel:Math.max(...r.keys()),getChildren:l,getFlattenedNodes(e){return mt(u,e)},getNode:d,getPrev:p,getNext:m,getParent:h,getChild:g,getFirstAvailableNode(){return st(u)},getPath(e,t={}){return ot(e,t,_)},getCheckedKeys(e,t={}){let{cascade:n=!0,leafOnly:r=!1,checkStrategy:i=`all`,allowNotLoaded:a=!1}=t;return it({checkedKeys:Je(e),indeterminateKeys:Ye(e),cascade:n,leafOnly:r,checkStrategy:i,allowNotLoaded:a},_)},check(e,t,n={}){let{cascade:r=!0,leafOnly:i=!1,checkStrategy:a=`all`,allowNotLoaded:o=!1}=n;return it({checkedKeys:Je(t),indeterminateKeys:Ye(t),keysToCheck:e==null?[]:Le(e),cascade:r,leafOnly:i,checkStrategy:a,allowNotLoaded:o},_)},uncheck(e,t,n={}){let{cascade:r=!0,leafOnly:i=!1,checkStrategy:a=`all`,allowNotLoaded:o=!1}=n;return it({checkedKeys:Je(t),indeterminateKeys:Ye(t),keysToUncheck:e==null?[]:Le(e),cascade:r,leafOnly:i,checkStrategy:a,allowNotLoaded:o},_)},getNonLeafKeys(e={}){return Be(u,e)}};return _}var vt=M(`empty`,`
 display: flex;
 flex-direction: column;
 align-items: center;
 font-size: var(--n-font-size);
`,[L(`icon`,`
 width: var(--n-icon-size);
 height: var(--n-icon-size);
 font-size: var(--n-icon-size);
 line-height: var(--n-icon-size);
 color: var(--n-icon-color);
 transition:
 color .3s var(--n-bezier);
 `,[z(`+`,[L(`description`,`
 margin-top: 8px;
 `)])]),L(`description`,`
 transition: color .3s var(--n-bezier);
 color: var(--n-text-color);
 `),L(`extra`,`
 text-align: center;
 transition: color .3s var(--n-bezier);
 margin-top: 12px;
 color: var(--n-extra-text-color);
 `)]),yt=_({name:`Empty`,props:Object.assign(Object.assign({},w.props),{description:String,showDescription:{type:Boolean,default:!0},showIcon:{type:Boolean,default:!0},size:{type:String,default:`medium`},renderIcon:Function}),slots:Object,setup(e){let{mergedClsPrefixRef:t,inlineThemeDisabled:r,mergedComponentPropsRef:i}=N(e),a=w(`Empty`,`-empty`,vt,pe,e,t),{localeRef:o}=le(`Empty`),s=f(()=>e.description??i?.value?.Empty?.description),c=f(()=>i?.value?.Empty?.renderIcon||(()=>n(Fe,null))),l=f(()=>{let{size:t}=e,{common:{cubicBezierEaseInOut:n},self:{[F(`iconSize`,t)]:r,[F(`fontSize`,t)]:i,textColor:o,iconColor:s,extraTextColor:c}}=a.value;return{"--n-icon-size":r,"--n-font-size":i,"--n-bezier":n,"--n-text-color":o,"--n-icon-color":s,"--n-extra-text-color":c}}),u=r?ne(`empty`,f(()=>{let t=``,{size:n}=e;return t+=n[0],t}),l,e):void 0;return{mergedClsPrefix:t,mergedRenderIcon:c,localizedDescription:f(()=>s.value||o.value.description),cssVars:r?void 0:l,themeClass:u?.themeClass,onRender:u?.onRender}},render(){let{$slots:e,mergedClsPrefix:t,onRender:r}=this;return r?.(),n(`div`,{class:[`${t}-empty`,this.themeClass],style:this.cssVars},this.showIcon?n(`div`,{class:`${t}-empty__icon`},e.icon?e.icon():n(O,{clsPrefix:t},{default:this.mergedRenderIcon})):null,this.showDescription?n(`div`,{class:`${t}-empty__description`},e.default?e.default():this.localizedDescription):null,e.extra?n(`div`,{class:`${t}-empty__extra`},e.extra()):null)}}),bt=_({name:`NBaseSelectGroupHeader`,props:{clsPrefix:{type:String,required:!0},tmNode:{type:Object,required:!0}},setup(){let{renderLabelRef:e,renderOptionRef:t,labelFieldRef:n,nodePropsRef:r}=c(Q);return{labelField:n,nodeProps:r,renderLabel:e,renderOption:t}},render(){let{clsPrefix:e,renderLabel:t,renderOption:r,nodeProps:i,tmNode:{rawNode:a}}=this,o=i?.(a),s=t?t(a,!1):R(a[this.labelField],a,!1),c=n(`div`,Object.assign({},o,{class:[`${e}-base-select-group-header`,o?.class]}),s);return a.render?a.render({node:c,option:a}):r?r({node:c,option:a,selected:!1}):c}});function xt(e,t){return n(y,{name:`fade-in-scale-up-transition`},{default:()=>e?n(O,{clsPrefix:t,class:`${t}-base-select-option__check`},{default:()=>n(Pe)}):null})}var St=_({name:`NBaseSelectOption`,props:{clsPrefix:{type:String,required:!0},tmNode:{type:Object,required:!0}},setup(e){let{valueRef:t,pendingTmNodeRef:n,multipleRef:r,valueSetRef:i,renderLabelRef:a,renderOptionRef:o,labelFieldRef:s,valueFieldRef:l,showCheckmarkRef:u,nodePropsRef:d,handleOptionClick:f,handleOptionMouseEnter:p}=c(Q),m=S(()=>{let{value:t}=n;return t?e.tmNode.key===t.key:!1});function h(t){let{tmNode:n}=e;n.disabled||f(t,n)}function g(t){let{tmNode:n}=e;n.disabled||p(t,n)}function _(t){let{tmNode:n}=e,{value:r}=m;n.disabled||r||p(t,n)}return{multiple:r,isGrouped:S(()=>{let{tmNode:t}=e,{parent:n}=t;return n&&n.rawNode.type===`group`}),showCheckmark:u,nodeProps:d,isPending:m,isSelected:S(()=>{let{value:n}=t,{value:a}=r;if(n===null)return!1;let o=e.tmNode.rawNode[l.value];if(a){let{value:e}=i;return e.has(o)}else return n===o}),labelField:s,renderLabel:a,renderOption:o,handleMouseMove:_,handleMouseEnter:g,handleClick:h}},render(){let{clsPrefix:e,tmNode:{rawNode:t},isSelected:r,isPending:i,isGrouped:a,showCheckmark:o,nodeProps:s,renderOption:c,renderLabel:l,handleClick:u,handleMouseEnter:d,handleMouseMove:f}=this,p=xt(r,e),m=l?[l(t,r),o&&p]:[R(t[this.labelField],t,r),o&&p],h=s?.(t),g=n(`div`,Object.assign({},h,{class:[`${e}-base-select-option`,t.class,h?.class,{[`${e}-base-select-option--disabled`]:t.disabled,[`${e}-base-select-option--selected`]:r,[`${e}-base-select-option--grouped`]:a,[`${e}-base-select-option--pending`]:i,[`${e}-base-select-option--show-checkmark`]:o}],style:[h?.style||``,t.style||``],onClick:Ne([u,h?.onClick]),onMouseenter:Ne([d,h?.onMouseenter]),onMousemove:Ne([f,h?.onMousemove])}),n(`div`,{class:`${e}-base-select-option__content`},m));return t.render?t.render({node:g,option:t,selected:r}):c?c({node:g,option:t,selected:r}):g}}),Ct=M(`base-select-menu`,`
 line-height: 1.5;
 outline: none;
 z-index: 0;
 position: relative;
 border-radius: var(--n-border-radius);
 transition:
 background-color .3s var(--n-bezier),
 box-shadow .3s var(--n-bezier);
 background-color: var(--n-color);
`,[M(`scrollbar`,`
 max-height: var(--n-height);
 `),M(`virtual-list`,`
 max-height: var(--n-height);
 `),M(`base-select-option`,`
 min-height: var(--n-option-height);
 font-size: var(--n-option-font-size);
 display: flex;
 align-items: center;
 `,[L(`content`,`
 z-index: 1;
 white-space: nowrap;
 text-overflow: ellipsis;
 overflow: hidden;
 `)]),M(`base-select-group-header`,`
 min-height: var(--n-option-height);
 font-size: .93em;
 display: flex;
 align-items: center;
 `),M(`base-select-menu-option-wrapper`,`
 position: relative;
 width: 100%;
 `),L(`loading, empty`,`
 display: flex;
 padding: 12px 32px;
 flex: 1;
 justify-content: center;
 `),L(`loading`,`
 color: var(--n-loading-color);
 font-size: var(--n-loading-size);
 `),L(`header`,`
 padding: 8px var(--n-option-padding-left);
 font-size: var(--n-option-font-size);
 transition: 
 color .3s var(--n-bezier),
 border-color .3s var(--n-bezier);
 border-bottom: 1px solid var(--n-action-divider-color);
 color: var(--n-action-text-color);
 `),L(`action`,`
 padding: 8px var(--n-option-padding-left);
 font-size: var(--n-option-font-size);
 transition: 
 color .3s var(--n-bezier),
 border-color .3s var(--n-bezier);
 border-top: 1px solid var(--n-action-divider-color);
 color: var(--n-action-text-color);
 `),M(`base-select-group-header`,`
 position: relative;
 cursor: default;
 padding: var(--n-option-padding);
 color: var(--n-group-header-text-color);
 `),M(`base-select-option`,`
 cursor: pointer;
 position: relative;
 padding: var(--n-option-padding);
 transition:
 color .3s var(--n-bezier),
 opacity .3s var(--n-bezier);
 box-sizing: border-box;
 color: var(--n-option-text-color);
 opacity: 1;
 `,[V(`show-checkmark`,`
 padding-right: calc(var(--n-option-padding-right) + 20px);
 `),z(`&::before`,`
 content: "";
 position: absolute;
 left: 4px;
 right: 4px;
 top: 0;
 bottom: 0;
 border-radius: var(--n-border-radius);
 transition: background-color .3s var(--n-bezier);
 `),z(`&:active`,`
 color: var(--n-option-text-color-pressed);
 `),V(`grouped`,`
 padding-left: calc(var(--n-option-padding-left) * 1.5);
 `),V(`pending`,[z(`&::before`,`
 background-color: var(--n-option-color-pending);
 `)]),V(`selected`,`
 color: var(--n-option-text-color-active);
 `,[z(`&::before`,`
 background-color: var(--n-option-color-active);
 `),V(`pending`,[z(`&::before`,`
 background-color: var(--n-option-color-active-pending);
 `)])]),V(`disabled`,`
 cursor: not-allowed;
 `,[k(`selected`,`
 color: var(--n-option-text-color-disabled);
 `),V(`selected`,`
 opacity: var(--n-option-opacity-disabled);
 `)]),L(`check`,`
 font-size: 16px;
 position: absolute;
 right: calc(var(--n-option-padding-right) - 4px);
 top: calc(50% - 7px);
 color: var(--n-option-check-color);
 transition: color .3s var(--n-bezier);
 `,[I({enterScale:`0.5`})])])]),wt=_({name:`InternalSelectMenu`,props:Object.assign(Object.assign({},w.props),{clsPrefix:{type:String,required:!0},scrollable:{type:Boolean,default:!0},treeMate:{type:Object,required:!0},multiple:Boolean,size:{type:String,default:`medium`},value:{type:[String,Number,Array],default:null},autoPending:Boolean,virtualScroll:{type:Boolean,default:!0},show:{type:Boolean,default:!0},labelField:{type:String,default:`label`},valueField:{type:String,default:`value`},loading:Boolean,focusable:Boolean,renderLabel:Function,renderOption:Function,nodeProps:Function,showCheckmark:{type:Boolean,default:!0},onMousedown:Function,onScroll:Function,onFocus:Function,onBlur:Function,onKeyup:Function,onKeydown:Function,onTabOut:Function,onMouseenter:Function,onMouseleave:Function,onResize:Function,resetMenuOnOptionsChange:{type:Boolean,default:!0},inlineThemeDisabled:Boolean,scrollbarProps:Object,onToggle:Function}),setup(e){let{mergedClsPrefixRef:n,mergedRtlRef:r,mergedComponentPropsRef:i}=N(e),o=T(`InternalSelectMenu`,r,n),s=w(`InternalSelectMenu`,`-internal-select-menu`,Ct,he,e,h(e,`clsPrefix`)),c=d(null),u=d(null),g=d(null),_=f(()=>e.treeMate.getFlattenedNodes()),v=f(()=>$e(_.value)),y=d(null);function x(){let{treeMate:t}=e,n=null,{value:r}=e;r===null?n=t.getFirstAvailableNode():(n=e.multiple?t.getNode((r||[])[(r||[]).length-1]):t.getNode(r),(!n||n.disabled)&&(n=t.getFirstAvailableNode())),U(n||null)}function S(){let{value:t}=y;t&&!e.treeMate.getNode(t.key)&&(y.value=null)}let C;m(()=>e.show,t=>{t?C=m(()=>e.treeMate,()=>{e.resetMenuOnOptionsChange?(e.autoPending?x():S(),p(W)):S()},{immediate:!0}):C?.()},{immediate:!0}),l(()=>{C?.()});let E=f(()=>D(s.value.self[F(`optionHeight`,e.size)])),O=f(()=>b(s.value.self[F(`padding`,e.size)])),k=f(()=>e.multiple&&Array.isArray(e.value)?new Set(e.value):new Set),A=f(()=>{let e=_.value;return e&&e.length===0}),j=f(()=>i?.value?.Select?.renderEmpty);function M(t){let{onToggle:n}=e;n&&n(t)}function P(t){let{onScroll:n}=e;n&&n(t)}function ee(e){var t;(t=g.value)==null||t.sync(),P(e)}function I(){var e;(e=g.value)==null||e.sync()}function L(){let{value:e}=y;return e||null}function te(e,t){t.disabled||U(t,!1)}function R(e,t){t.disabled||M(t)}function z(t){var n;_e(t,`action`)||(n=e.onKeyup)==null||n.call(e,t)}function B(t){var n;_e(t,`action`)||(n=e.onKeydown)==null||n.call(e,t)}function V(t){var n;(n=e.onMousedown)==null||n.call(e,t),!e.focusable&&t.preventDefault()}function H(){let{value:e}=y;e&&U(e.getNext({loop:!0}),!0)}function re(){let{value:e}=y;e&&U(e.getPrev({loop:!0}),!0)}function U(e,t=!1){y.value=e,t&&W()}function W(){var t,n;let r=y.value;if(!r)return;let i=v.value(r.key);i!==null&&(e.virtualScroll?(t=u.value)==null||t.scrollTo({index:i}):(n=g.value)==null||n.scrollTo({index:i,elSize:E.value}))}function ie(t){var n;c.value?.contains(t.target)&&((n=e.onFocus)==null||n.call(e,t))}function G(t){var n;c.value?.contains(t.relatedTarget)||(n=e.onBlur)==null||n.call(e,t)}t(Q,{handleOptionMouseEnter:te,handleOptionClick:R,valueSetRef:k,pendingTmNodeRef:y,nodePropsRef:h(e,`nodeProps`),showCheckmarkRef:h(e,`showCheckmark`),multipleRef:h(e,`multiple`),valueRef:h(e,`value`),renderLabelRef:h(e,`renderLabel`),renderOptionRef:h(e,`renderOption`),labelFieldRef:h(e,`labelField`),valueFieldRef:h(e,`valueField`)}),t(q,c),a(()=>{let{value:e}=g;e&&e.sync()});let K=f(()=>{let{size:t}=e,{common:{cubicBezierEaseInOut:n},self:{height:r,borderRadius:i,color:a,groupHeaderTextColor:o,actionDividerColor:c,optionTextColorPressed:l,optionTextColor:u,optionTextColorDisabled:d,optionTextColorActive:f,optionOpacityDisabled:p,optionCheckColor:m,actionTextColor:h,optionColorPending:g,optionColorActive:_,loadingColor:v,loadingSize:y,optionColorActivePending:x,[F(`optionFontSize`,t)]:S,[F(`optionHeight`,t)]:C,[F(`optionPadding`,t)]:w}}=s.value;return{"--n-height":r,"--n-action-divider-color":c,"--n-action-text-color":h,"--n-bezier":n,"--n-border-radius":i,"--n-color":a,"--n-option-font-size":S,"--n-group-header-text-color":o,"--n-option-check-color":m,"--n-option-color-pending":g,"--n-option-color-active":_,"--n-option-color-active-pending":x,"--n-option-height":C,"--n-option-opacity-disabled":p,"--n-option-text-color":u,"--n-option-text-color-active":f,"--n-option-text-color-disabled":d,"--n-option-text-color-pressed":l,"--n-option-padding":w,"--n-option-padding-left":b(w,`left`),"--n-option-padding-right":b(w,`right`),"--n-loading-color":v,"--n-loading-size":y}}),{inlineThemeDisabled:J}=e,Y=J?ne(`internal-select-menu`,f(()=>e.size[0]),K,e):void 0,ae={selfRef:c,next:H,prev:re,getPendingTmNode:L};return je(c,e.onResize),Object.assign({mergedTheme:s,mergedClsPrefix:n,rtlEnabled:o,virtualListRef:u,scrollbarRef:g,itemSize:E,padding:O,flattenedNodes:_,empty:A,mergedRenderEmpty:j,virtualListContainer(){let{value:e}=u;return e?.listElRef},virtualListContent(){let{value:e}=u;return e?.itemsElRef},doScroll:P,handleFocusin:ie,handleFocusout:G,handleKeyUp:z,handleKeyDown:B,handleMouseDown:V,handleVirtualListResize:I,handleVirtualListScroll:ee,cssVars:J?void 0:K,themeClass:Y?.themeClass,onRender:Y?.onRender},ae)},render(){let{$slots:e,virtualScroll:t,clsPrefix:r,mergedTheme:i,themeClass:a,onRender:o}=this;return o?.(),n(`div`,{ref:`selfRef`,tabindex:this.focusable?0:-1,class:[`${r}-base-select-menu`,`${r}-base-select-menu--${this.size}-size`,this.rtlEnabled&&`${r}-base-select-menu--rtl`,a,this.multiple&&`${r}-base-select-menu--multiple`],style:this.cssVars,onFocusin:this.handleFocusin,onFocusout:this.handleFocusout,onKeyup:this.handleKeyUp,onKeydown:this.handleKeyDown,onMousedown:this.handleMouseDown,onMouseenter:this.onMouseenter,onMouseleave:this.onMouseleave},j(e.header,e=>e&&n(`div`,{class:`${r}-base-select-menu__header`,"data-header":!0,key:`header`},e)),this.loading?n(`div`,{class:`${r}-base-select-menu__loading`},n(te,{clsPrefix:r,strokeWidth:20})):this.empty?n(`div`,{class:`${r}-base-select-menu__empty`,"data-empty":!0},U(e.empty,()=>[this.mergedRenderEmpty?.call(this)||n(yt,{theme:i.peers.Empty,themeOverrides:i.peerOverrides.Empty,size:this.size})])):n(B,Object.assign({ref:`scrollbarRef`,theme:i.peers.Scrollbar,themeOverrides:i.peerOverrides.Scrollbar,scrollable:this.scrollable,container:t?this.virtualListContainer:void 0,content:t?this.virtualListContent:void 0,onScroll:t?void 0:this.doScroll},this.scrollbarProps),{default:()=>t?n(Oe,{ref:`virtualListRef`,class:`${r}-virtual-list`,items:this.flattenedNodes,itemSize:this.itemSize,showScrollbar:!1,paddingTop:this.padding.top,paddingBottom:this.padding.bottom,onResize:this.handleVirtualListResize,onScroll:this.handleVirtualListScroll,itemResizable:!0},{default:({item:e})=>e.isGroup?n(bt,{key:e.key,clsPrefix:r,tmNode:e}):e.ignored?null:n(St,{clsPrefix:r,key:e.key,tmNode:e})}):n(`div`,{class:`${r}-base-select-menu-option-wrapper`,style:{paddingTop:this.padding.top,paddingBottom:this.padding.bottom}},this.flattenedNodes.map(e=>e.isGroup?n(bt,{key:e.key,clsPrefix:r,tmNode:e}):n(St,{clsPrefix:r,key:e.key,tmNode:e})))}),j(e.action,e=>e&&[n(`div`,{class:`${r}-base-select-menu__action`,"data-action":!0,key:`action`},e),n(Ie,{onFocus:this.onTabOut,key:`focus-detector`})]))}}),Tt=z([M(`base-selection`,`
 --n-padding-single: var(--n-padding-single-top) var(--n-padding-single-right) var(--n-padding-single-bottom) var(--n-padding-single-left);
 --n-padding-multiple: var(--n-padding-multiple-top) var(--n-padding-multiple-right) var(--n-padding-multiple-bottom) var(--n-padding-multiple-left);
 position: relative;
 z-index: auto;
 box-shadow: none;
 width: 100%;
 max-width: 100%;
 display: inline-block;
 vertical-align: bottom;
 border-radius: var(--n-border-radius);
 min-height: var(--n-height);
 line-height: 1.5;
 font-size: var(--n-font-size);
 `,[M(`base-loading`,`
 color: var(--n-loading-color);
 `),M(`base-selection-tags`,`min-height: var(--n-height);`),L(`border, state-border`,`
 position: absolute;
 left: 0;
 right: 0;
 top: 0;
 bottom: 0;
 pointer-events: none;
 border: var(--n-border);
 border-radius: inherit;
 transition:
 box-shadow .3s var(--n-bezier),
 border-color .3s var(--n-bezier);
 `),L(`state-border`,`
 z-index: 1;
 border-color: #0000;
 `),M(`base-suffix`,`
 cursor: pointer;
 position: absolute;
 top: 50%;
 transform: translateY(-50%);
 right: 10px;
 `,[L(`arrow`,`
 font-size: var(--n-arrow-size);
 color: var(--n-arrow-color);
 transition: color .3s var(--n-bezier);
 `)]),M(`base-selection-overlay`,`
 display: flex;
 align-items: center;
 white-space: nowrap;
 pointer-events: none;
 position: absolute;
 top: 0;
 right: 0;
 bottom: 0;
 left: 0;
 padding: var(--n-padding-single);
 transition: color .3s var(--n-bezier);
 `,[L(`wrapper`,`
 flex-basis: 0;
 flex-grow: 1;
 overflow: hidden;
 text-overflow: ellipsis;
 `)]),M(`base-selection-placeholder`,`
 color: var(--n-placeholder-color);
 `,[L(`inner`,`
 max-width: 100%;
 overflow: hidden;
 `)]),M(`base-selection-tags`,`
 cursor: pointer;
 outline: none;
 box-sizing: border-box;
 position: relative;
 z-index: auto;
 display: flex;
 padding: var(--n-padding-multiple);
 flex-wrap: wrap;
 align-items: center;
 width: 100%;
 vertical-align: bottom;
 background-color: var(--n-color);
 border-radius: inherit;
 transition:
 color .3s var(--n-bezier),
 box-shadow .3s var(--n-bezier),
 background-color .3s var(--n-bezier);
 `),M(`base-selection-label`,`
 height: var(--n-height);
 display: inline-flex;
 width: 100%;
 vertical-align: bottom;
 cursor: pointer;
 outline: none;
 z-index: auto;
 box-sizing: border-box;
 position: relative;
 transition:
 color .3s var(--n-bezier),
 box-shadow .3s var(--n-bezier),
 background-color .3s var(--n-bezier);
 border-radius: inherit;
 background-color: var(--n-color);
 align-items: center;
 `,[M(`base-selection-input`,`
 font-size: inherit;
 line-height: inherit;
 outline: none;
 cursor: pointer;
 box-sizing: border-box;
 border:none;
 width: 100%;
 padding: var(--n-padding-single);
 background-color: #0000;
 color: var(--n-text-color);
 transition: color .3s var(--n-bezier);
 caret-color: var(--n-caret-color);
 `,[L(`content`,`
 text-overflow: ellipsis;
 overflow: hidden;
 white-space: nowrap; 
 `)]),L(`render-label`,`
 color: var(--n-text-color);
 `)]),k(`disabled`,[z(`&:hover`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-hover);
 border: var(--n-border-hover);
 `)]),V(`focus`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-focus);
 border: var(--n-border-focus);
 `)]),V(`active`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-active);
 border: var(--n-border-active);
 `),M(`base-selection-label`,`background-color: var(--n-color-active);`),M(`base-selection-tags`,`background-color: var(--n-color-active);`)])]),V(`disabled`,`cursor: not-allowed;`,[L(`arrow`,`
 color: var(--n-arrow-color-disabled);
 `),M(`base-selection-label`,`
 cursor: not-allowed;
 background-color: var(--n-color-disabled);
 `,[M(`base-selection-input`,`
 cursor: not-allowed;
 color: var(--n-text-color-disabled);
 `),L(`render-label`,`
 color: var(--n-text-color-disabled);
 `)]),M(`base-selection-tags`,`
 cursor: not-allowed;
 background-color: var(--n-color-disabled);
 `),M(`base-selection-placeholder`,`
 cursor: not-allowed;
 color: var(--n-placeholder-color-disabled);
 `)]),M(`base-selection-input-tag`,`
 height: calc(var(--n-height) - 6px);
 line-height: calc(var(--n-height) - 6px);
 outline: none;
 display: none;
 position: relative;
 margin-bottom: 3px;
 max-width: 100%;
 vertical-align: bottom;
 `,[L(`input`,`
 font-size: inherit;
 font-family: inherit;
 min-width: 1px;
 padding: 0;
 background-color: #0000;
 outline: none;
 border: none;
 max-width: 100%;
 overflow: hidden;
 width: 1em;
 line-height: inherit;
 cursor: pointer;
 color: var(--n-text-color);
 caret-color: var(--n-caret-color);
 `),L(`mirror`,`
 position: absolute;
 left: 0;
 top: 0;
 white-space: pre;
 visibility: hidden;
 user-select: none;
 -webkit-user-select: none;
 opacity: 0;
 `)]),[`warning`,`error`].map(e=>V(`${e}-status`,[L(`state-border`,`border: var(--n-border-${e});`),k(`disabled`,[z(`&:hover`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-hover-${e});
 border: var(--n-border-hover-${e});
 `)]),V(`active`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-active-${e});
 border: var(--n-border-active-${e});
 `),M(`base-selection-label`,`background-color: var(--n-color-active-${e});`),M(`base-selection-tags`,`background-color: var(--n-color-active-${e});`)]),V(`focus`,[L(`state-border`,`
 box-shadow: var(--n-box-shadow-focus-${e});
 border: var(--n-border-focus-${e});
 `)])])]))]),M(`base-selection-popover`,`
 margin-bottom: -3px;
 display: flex;
 flex-wrap: wrap;
 margin-right: -8px;
 `),M(`base-selection-tag-wrapper`,`
 max-width: 100%;
 display: inline-flex;
 padding: 0 7px 3px 0;
 `,[z(`&:last-child`,`padding-right: 0;`),M(`tag`,`
 font-size: 14px;
 max-width: 100%;
 `,[L(`content`,`
 line-height: 1.25;
 text-overflow: ellipsis;
 overflow: hidden;
 `)])])]),Et=_({name:`InternalSelection`,props:Object.assign(Object.assign({},w.props),{clsPrefix:{type:String,required:!0},bordered:{type:Boolean,default:void 0},active:Boolean,pattern:{type:String,default:``},placeholder:String,selectedOption:{type:Object,default:null},selectedOptions:{type:Array,default:null},labelField:{type:String,default:`label`},valueField:{type:String,default:`value`},multiple:Boolean,filterable:Boolean,clearable:Boolean,disabled:Boolean,size:{type:String,default:`medium`},loading:Boolean,autofocus:Boolean,showArrow:{type:Boolean,default:!0},inputProps:Object,focused:Boolean,renderTag:Function,onKeydown:Function,onClick:Function,onBlur:Function,onFocus:Function,onDeleteOption:Function,maxTagCount:[String,Number],ellipsisTagPopoverProps:Object,onClear:Function,onPatternInput:Function,onPatternFocus:Function,onPatternBlur:Function,renderLabel:Function,status:String,inlineThemeDisabled:Boolean,ignoreComposition:{type:Boolean,default:!0},onResize:Function}),setup(e){let{mergedClsPrefixRef:t,mergedRtlRef:n}=N(e),r=T(`InternalSelection`,n,t),i=d(null),s=d(null),c=d(null),l=d(null),u=d(null),g=d(null),_=d(null),v=d(null),y=d(null),x=d(null),S=d(!1),C=d(!1),E=d(!1),D=w(`InternalSelection`,`-internal-selection`,Tt,me,e,h(e,`clsPrefix`)),O=f(()=>e.clearable&&!e.disabled&&(E.value||e.active)),k=f(()=>e.selectedOption?e.renderTag?e.renderTag({option:e.selectedOption,handleClose:()=>{}}):e.renderLabel?e.renderLabel(e.selectedOption,!0):R(e.selectedOption[e.labelField],e.selectedOption,!0):e.placeholder),A=f(()=>{let t=e.selectedOption;if(t)return t[e.labelField]}),j=f(()=>e.multiple?!!(Array.isArray(e.selectedOptions)&&e.selectedOptions.length):e.selectedOption!==null);function M(){var t;let{value:n}=i;if(n){let{value:r}=s;r&&(r.style.width=`${n.offsetWidth}px`,e.maxTagCount!==`responsive`&&((t=y.value)==null||t.sync({showAllItemsBeforeCalculate:!1})))}}function P(){let{value:e}=x;e&&(e.style.display=`none`)}function ee(){let{value:e}=x;e&&(e.style.display=`inline-block`)}m(h(e,`active`),e=>{e||P()}),m(h(e,`pattern`),()=>{e.multiple&&p(M)});function I(t){let{onFocus:n}=e;n&&n(t)}function L(t){let{onBlur:n}=e;n&&n(t)}function te(t){let{onDeleteOption:n}=e;n&&n(t)}function z(t){let{onClear:n}=e;n&&n(t)}function B(t){let{onPatternInput:n}=e;n&&n(t)}function V(e){(!e.relatedTarget||!c.value?.contains(e.relatedTarget))&&I(e)}function H(e){c.value?.contains(e.relatedTarget)||L(e)}function re(e){z(e)}function U(){E.value=!0}function W(){E.value=!1}function ie(t){!e.active||!e.filterable||t.target!==s.value&&t.preventDefault()}function G(e){te(e)}let K=d(!1);function q(t){if(t.key===`Backspace`&&!K.value&&!e.pattern.length){let{selectedOptions:t}=e;t?.length&&G(t[t.length-1])}}let J=null;function Y(t){let{value:n}=i;n&&(n.textContent=t.target.value,M()),e.ignoreComposition&&K.value?J=t:B(t)}function ae(){K.value=!0}function oe(){K.value=!1,e.ignoreComposition&&B(J),J=null}function se(t){var n;C.value=!0,(n=e.onPatternFocus)==null||n.call(e,t)}function X(t){var n;C.value=!1,(n=e.onPatternBlur)==null||n.call(e,t)}function Z(){var t,n;if(e.filterable)C.value=!1,(t=g.value)==null||t.blur(),(n=s.value)==null||n.blur();else if(e.multiple){let{value:e}=l;e?.blur()}else{let{value:e}=u;e?.blur()}}function ce(){var t,n,r;e.filterable?(C.value=!1,(t=g.value)==null||t.focus()):e.multiple?(n=l.value)==null||n.focus():(r=u.value)==null||r.focus()}function le(){let{value:e}=s;e&&(ee(),e.focus())}function Q(){let{value:e}=s;e&&e.blur()}function ue(e){let{value:t}=_;t&&t.setTextContent(`+${e}`)}function de(){let{value:e}=v;return e}function fe(){return s.value}let pe=null;function he(){pe!==null&&window.clearTimeout(pe)}function ge(){e.active||(he(),pe=window.setTimeout(()=>{j.value&&(S.value=!0)},100))}function _e(){he()}function ve(e){e||(he(),S.value=!1)}m(j,e=>{e||(S.value=!1)}),a(()=>{o(()=>{let t=g.value;t&&(e.disabled?t.removeAttribute(`tabindex`):t.tabIndex=C.value?-1:0)})}),je(c,e.onResize);let{inlineThemeDisabled:ye}=e,be=f(()=>{let{size:t}=e,{common:{cubicBezierEaseInOut:n},self:{fontWeight:r,borderRadius:i,color:a,placeholderColor:o,textColor:s,paddingSingle:c,paddingMultiple:l,caretColor:u,colorDisabled:d,textColorDisabled:f,placeholderColorDisabled:p,colorActive:m,boxShadowFocus:h,boxShadowActive:g,boxShadowHover:_,border:v,borderFocus:y,borderHover:x,borderActive:S,arrowColor:C,arrowColorDisabled:w,loadingColor:T,colorActiveWarning:E,boxShadowFocusWarning:O,boxShadowActiveWarning:k,boxShadowHoverWarning:A,borderWarning:j,borderFocusWarning:M,borderHoverWarning:N,borderActiveWarning:P,colorActiveError:ee,boxShadowFocusError:I,boxShadowActiveError:L,boxShadowHoverError:te,borderError:R,borderFocusError:z,borderHoverError:ne,borderActiveError:B,clearColor:V,clearColorHover:H,clearColorPressed:re,clearSize:U,arrowSize:W,[F(`height`,t)]:ie,[F(`fontSize`,t)]:G}}=D.value,K=b(c),q=b(l);return{"--n-bezier":n,"--n-border":v,"--n-border-active":S,"--n-border-focus":y,"--n-border-hover":x,"--n-border-radius":i,"--n-box-shadow-active":g,"--n-box-shadow-focus":h,"--n-box-shadow-hover":_,"--n-caret-color":u,"--n-color":a,"--n-color-active":m,"--n-color-disabled":d,"--n-font-size":G,"--n-height":ie,"--n-padding-single-top":K.top,"--n-padding-multiple-top":q.top,"--n-padding-single-right":K.right,"--n-padding-multiple-right":q.right,"--n-padding-single-left":K.left,"--n-padding-multiple-left":q.left,"--n-padding-single-bottom":K.bottom,"--n-padding-multiple-bottom":q.bottom,"--n-placeholder-color":o,"--n-placeholder-color-disabled":p,"--n-text-color":s,"--n-text-color-disabled":f,"--n-arrow-color":C,"--n-arrow-color-disabled":w,"--n-loading-color":T,"--n-color-active-warning":E,"--n-box-shadow-focus-warning":O,"--n-box-shadow-active-warning":k,"--n-box-shadow-hover-warning":A,"--n-border-warning":j,"--n-border-focus-warning":M,"--n-border-hover-warning":N,"--n-border-active-warning":P,"--n-color-active-error":ee,"--n-box-shadow-focus-error":I,"--n-box-shadow-active-error":L,"--n-box-shadow-hover-error":te,"--n-border-error":R,"--n-border-focus-error":z,"--n-border-hover-error":ne,"--n-border-active-error":B,"--n-clear-size":U,"--n-clear-color":V,"--n-clear-color-hover":H,"--n-clear-color-pressed":re,"--n-arrow-size":W,"--n-font-weight":r}}),xe=ye?ne(`internal-selection`,f(()=>e.size[0]),be,e):void 0;return{mergedTheme:D,mergedClearable:O,mergedClsPrefix:t,rtlEnabled:r,patternInputFocused:C,filterablePlaceholder:k,label:A,selected:j,showTagsPanel:S,isComposing:K,counterRef:_,counterWrapperRef:v,patternInputMirrorRef:i,patternInputRef:s,selfRef:c,multipleElRef:l,singleElRef:u,patternInputWrapperRef:g,overflowRef:y,inputTagElRef:x,handleMouseDown:ie,handleFocusin:V,handleClear:re,handleMouseEnter:U,handleMouseLeave:W,handleDeleteOption:G,handlePatternKeyDown:q,handlePatternInputInput:Y,handlePatternInputBlur:X,handlePatternInputFocus:se,handleMouseEnterCounter:ge,handleMouseLeaveCounter:_e,handleFocusout:H,handleCompositionEnd:oe,handleCompositionStart:ae,onPopoverUpdateShow:ve,focus:ce,focusInput:le,blur:Z,blurInput:Q,updateCounter:ue,getCounter:de,getTail:fe,renderLabel:e.renderLabel,cssVars:ye?void 0:be,themeClass:xe?.themeClass,onRender:xe?.onRender}},render(){let{status:e,multiple:t,size:r,disabled:i,filterable:a,maxTagCount:o,bordered:s,clsPrefix:c,ellipsisTagPopoverProps:l,onRender:u,renderTag:d,renderLabel:f}=this;u?.();let p=o===`responsive`,m=typeof o==`number`,h=p||m,_=n(H,null,{default:()=>n(X,{clsPrefix:c,loading:this.loading,showArrow:this.showArrow,showClear:this.mergedClearable&&this.selected,onClear:this.handleClear},{default:()=>{var e;return(e=this.$slots).arrow?.call(e)}})}),v;if(t){let{labelField:e}=this,t=t=>n(`div`,{class:`${c}-base-selection-tag-wrapper`,key:t.value},d?d({option:t,handleClose:()=>{this.handleDeleteOption(t)}}):n(fe,{size:r,closable:!t.disabled,disabled:i,onClose:()=>{this.handleDeleteOption(t)},internalCloseIsButtonTag:!1,internalCloseFocusable:!1},{default:()=>f?f(t,!0):R(t[e],t,!0)})),s=()=>(m?this.selectedOptions.slice(0,o):this.selectedOptions).map(t),u=a?n(`div`,{class:`${c}-base-selection-input-tag`,ref:`inputTagElRef`,key:`__input-tag__`},n(`input`,Object.assign({},this.inputProps,{ref:`patternInputRef`,tabindex:-1,disabled:i,value:this.pattern,autofocus:this.autofocus,class:`${c}-base-selection-input-tag__input`,onBlur:this.handlePatternInputBlur,onFocus:this.handlePatternInputFocus,onKeydown:this.handlePatternKeyDown,onInput:this.handlePatternInputInput,onCompositionstart:this.handleCompositionStart,onCompositionend:this.handleCompositionEnd})),n(`span`,{ref:`patternInputMirrorRef`,class:`${c}-base-selection-input-tag__mirror`},this.pattern)):null,y=p?()=>n(`div`,{class:`${c}-base-selection-tag-wrapper`,ref:`counterWrapperRef`},n(fe,{size:r,ref:`counterRef`,onMouseenter:this.handleMouseEnterCounter,onMouseleave:this.handleMouseLeaveCounter,disabled:i})):void 0,b;if(m){let e=this.selectedOptions.length-o;e>0&&(b=n(`div`,{class:`${c}-base-selection-tag-wrapper`,key:`__counter__`},n(fe,{size:r,ref:`counterRef`,onMouseenter:this.handleMouseEnterCounter,disabled:i},{default:()=>`+${e}`})))}let x=p?a?n(Ae,{ref:`overflowRef`,updateCounter:this.updateCounter,getCounter:this.getCounter,getTail:this.getTail,style:{width:`100%`,display:`flex`,overflow:`hidden`}},{default:s,counter:y,tail:()=>u}):n(Ae,{ref:`overflowRef`,updateCounter:this.updateCounter,getCounter:this.getCounter,style:{width:`100%`,display:`flex`,overflow:`hidden`}},{default:s,counter:y}):m&&b?s().concat(b):s(),S=h?()=>n(`div`,{class:`${c}-base-selection-popover`},p?s():this.selectedOptions.map(t)):void 0,C=h?Object.assign({show:this.showTagsPanel,trigger:`hover`,overlap:!0,placement:`top`,width:`trigger`,onUpdateShow:this.onPopoverUpdateShow,theme:this.mergedTheme.peers.Popover,themeOverrides:this.mergedTheme.peerOverrides.Popover},l):null,w=!this.selected&&(!this.active||!this.pattern&&!this.isComposing)?n(`div`,{class:`${c}-base-selection-placeholder ${c}-base-selection-overlay`},n(`div`,{class:`${c}-base-selection-placeholder__inner`},this.placeholder)):null,T=a?n(`div`,{ref:`patternInputWrapperRef`,class:`${c}-base-selection-tags`},x,p?null:u,_):n(`div`,{ref:`multipleElRef`,class:`${c}-base-selection-tags`,tabindex:i?void 0:0},x,_);v=n(g,null,h?n(ce,Object.assign({},C,{scrollable:!0,style:`max-height: calc(var(--v-target-height) * 6.6);`}),{trigger:()=>T,default:S}):T,w)}else if(a){let e=this.pattern||this.isComposing,t=this.active?!e:!this.selected,r=this.active?!1:this.selected;v=n(`div`,{ref:`patternInputWrapperRef`,class:`${c}-base-selection-label`,title:this.patternInputFocused?void 0:Me(this.label)},n(`input`,Object.assign({},this.inputProps,{ref:`patternInputRef`,class:`${c}-base-selection-input`,value:this.active?this.pattern:``,placeholder:``,readonly:i,disabled:i,tabindex:-1,autofocus:this.autofocus,onFocus:this.handlePatternInputFocus,onBlur:this.handlePatternInputBlur,onInput:this.handlePatternInputInput,onCompositionstart:this.handleCompositionStart,onCompositionend:this.handleCompositionEnd})),r?n(`div`,{class:`${c}-base-selection-label__render-label ${c}-base-selection-overlay`,key:`input`},n(`div`,{class:`${c}-base-selection-overlay__wrapper`},d?d({option:this.selectedOption,handleClose:()=>{}}):f?f(this.selectedOption,!0):R(this.label,this.selectedOption,!0))):null,t?n(`div`,{class:`${c}-base-selection-placeholder ${c}-base-selection-overlay`,key:`placeholder`},n(`div`,{class:`${c}-base-selection-overlay__wrapper`},this.filterablePlaceholder)):null,_)}else v=n(`div`,{ref:`singleElRef`,class:`${c}-base-selection-label`,tabindex:this.disabled?void 0:0},this.label===void 0?n(`div`,{class:`${c}-base-selection-placeholder ${c}-base-selection-overlay`,key:`placeholder`},n(`div`,{class:`${c}-base-selection-placeholder__inner`},this.placeholder)):n(`div`,{class:`${c}-base-selection-input`,title:Me(this.label),key:`input`},n(`div`,{class:`${c}-base-selection-input__content`},d?d({option:this.selectedOption,handleClose:()=>{}}):f?f(this.selectedOption,!0):R(this.label,this.selectedOption,!0))),_);return n(`div`,{ref:`selfRef`,class:[`${c}-base-selection`,this.rtlEnabled&&`${c}-base-selection--rtl`,this.themeClass,e&&`${c}-base-selection--${e}-status`,{[`${c}-base-selection--active`]:this.active,[`${c}-base-selection--selected`]:this.selected||this.active&&this.pattern,[`${c}-base-selection--disabled`]:this.disabled,[`${c}-base-selection--multiple`]:this.multiple,[`${c}-base-selection--focus`]:this.focused}],style:this.cssVars,onClick:this.onClick,onMouseenter:this.handleMouseEnter,onMouseleave:this.handleMouseLeave,onKeydown:this.onKeydown,onFocusin:this.handleFocusin,onFocusout:this.handleFocusout,onMousedown:this.handleMouseDown},v,s?n(`div`,{class:`${c}-base-selection__border`}):null,s?n(`div`,{class:`${c}-base-selection__state-border`}):null)}});function Dt(e){return e.type===`group`}function Ot(e){return e.type===`ignored`}function kt(e,t){try{return!!(1+t.toString().toLowerCase().indexOf(e.trim().toLowerCase()))}catch{return!1}}function At(e,t){return{getIsGroup:Dt,getIgnored:Ot,getKey(t){return Dt(t)?t.name||t.key||`key-required`:t[e]},getChildren(e){return e[t]}}}function jt(e,t,n,r){if(!t)return e;function i(e){if(!Array.isArray(e))return[];let a=[];for(let o of e)if(Dt(o)){let e=i(o[r]);e.length&&a.push(Object.assign({},o,{[r]:e}))}else if(Ot(o))continue;else t(n,o)&&a.push(o);return a}return i(e)}function Mt(e,t,n){let r=new Map;return e.forEach(e=>{Dt(e)?e[n].forEach(e=>{r.set(e[t],e)}):r.set(e[t],e)}),r}var Nt=z([M(`select`,`
 z-index: auto;
 outline: none;
 width: 100%;
 position: relative;
 font-weight: var(--n-font-weight);
 `),M(`select-menu`,`
 margin: 4px 0;
 box-shadow: var(--n-menu-box-shadow);
 `,[I({originalTransition:`background-color .3s var(--n-bezier), box-shadow .3s var(--n-bezier)`})])]),Pt=_({name:`Select`,props:Object.assign(Object.assign({},w.props),{to:ae.propTo,bordered:{type:Boolean,default:void 0},clearable:Boolean,clearCreatedOptionsOnClear:{type:Boolean,default:!0},clearFilterAfterSelect:{type:Boolean,default:!0},options:{type:Array,default:()=>[]},defaultValue:{type:[String,Number,Array],default:null},keyboard:{type:Boolean,default:!0},value:[String,Number,Array],placeholder:String,menuProps:Object,multiple:Boolean,size:String,menuSize:{type:String},filterable:Boolean,disabled:{type:Boolean,default:void 0},remote:Boolean,loading:Boolean,filter:Function,placement:{type:String,default:`bottom-start`},widthMode:{type:String,default:`trigger`},tag:Boolean,onCreate:Function,fallbackOption:{type:[Function,Boolean],default:void 0},show:{type:Boolean,default:void 0},showArrow:{type:Boolean,default:!0},maxTagCount:[Number,String],ellipsisTagPopoverProps:Object,consistentMenuWidth:{type:Boolean,default:!0},virtualScroll:{type:Boolean,default:!0},labelField:{type:String,default:`label`},valueField:{type:String,default:`value`},childrenField:{type:String,default:`children`},renderLabel:Function,renderOption:Function,renderTag:Function,"onUpdate:value":[Function,Array],inputProps:Object,nodeProps:Function,ignoreComposition:{type:Boolean,default:!0},showOnFocus:Boolean,onUpdateValue:[Function,Array],onBlur:[Function,Array],onClear:[Function,Array],onFocus:[Function,Array],onScroll:[Function,Array],onSearch:[Function,Array],onUpdateShow:[Function,Array],"onUpdate:show":[Function,Array],displayDirective:{type:String,default:`show`},resetMenuOnOptionsChange:{type:Boolean,default:!0},status:String,showCheckmark:{type:Boolean,default:!0},scrollbarProps:Object,onChange:[Function,Array],items:Array}),slots:Object,setup(e){let{mergedClsPrefixRef:t,mergedBorderedRef:n,namespaceRef:r,inlineThemeDisabled:i,mergedComponentPropsRef:a}=N(e),o=w(`Select`,`-select`,Nt,ge,e,t),s=d(e.defaultValue),c=de(h(e,`value`),s),l=d(!1),u=d(``),p=C(e,[`items`,`options`]),g=d([]),_=d([]),v=f(()=>_.value.concat(g.value).concat(p.value)),y=f(()=>{let{filter:t}=e;if(t)return t;let{labelField:n,valueField:r}=e;return(e,t)=>{if(!t)return!1;let i=t[n];if(typeof i==`string`)return kt(e,i);let a=t[r];return typeof a==`string`?kt(e,a):typeof a==`number`?kt(e,String(a)):!1}}),b=f(()=>{if(e.remote)return p.value;{let{value:t}=v,{value:n}=u;return!n.length||!e.filterable?t:jt(t,y.value,n,e.childrenField)}}),x=f(()=>{let{valueField:t,childrenField:n}=e,r=At(t,n);return _t(b.value,r)}),S=f(()=>Mt(v.value,e.valueField,e.childrenField)),T=d(!1),E=de(h(e,`show`),T),D=d(null),O=d(null),k=d(null),{localeRef:A}=le(`Select`),j=f(()=>e.placeholder??A.value.placeholder),M=[],P=d(new Map),F=f(()=>{let{fallbackOption:t}=e;if(t===void 0){let{labelField:t,valueField:n}=e;return e=>({[t]:String(e),[n]:e})}return t===!1?!1:e=>Object.assign(t(e),{value:e})});function I(t){let n=e.remote,{value:r}=P,{value:i}=S,{value:a}=F,o=[];return t.forEach(e=>{if(i.has(e))o.push(i.get(e));else if(n&&r.has(e))o.push(r.get(e));else if(a){let t=a(e);t&&o.push(t)}}),o}let L=f(()=>{if(e.multiple){let{value:e}=c;return Array.isArray(e)?I(e):[]}return null}),te=f(()=>{let{value:t}=c;return!e.multiple&&!Array.isArray(t)?t===null?null:I([t])[0]||null:null}),R=ee(e,{mergedSize:t=>{let{size:n}=e;if(n)return n;let{mergedSize:r}=t||{};return r?.value?r.value:a?.value?.Select?.size||`medium`}}),{mergedSizeRef:z,mergedDisabledRef:B,mergedStatusRef:V}=R;function H(t,n){let{onChange:r,"onUpdate:value":i,onUpdateValue:a}=e,{nTriggerFormChange:o,nTriggerFormInput:c}=R;r&&G(r,t,n),a&&G(a,t,n),i&&G(i,t,n),s.value=t,o(),c()}function U(t){let{onBlur:n}=e,{nTriggerFormBlur:r}=R;n&&G(n,t),r()}function W(){let{onClear:t}=e;t&&G(t)}function q(t){let{onFocus:n,showOnFocus:r}=e,{nTriggerFormFocus:i}=R;n&&G(n,t),i(),r&&X()}function J(t){let{onSearch:n}=e;n&&G(n,t)}function Y(t){let{onScroll:n}=e;n&&G(n,t)}function oe(){var t;let{remote:n,multiple:r}=e;if(n){let{value:n}=P;if(r){let{valueField:r}=e;(t=L.value)==null||t.forEach(e=>{n.set(e[r],e)})}else{let t=te.value;t&&n.set(t[e.valueField],t)}}}function se(t){let{onUpdateShow:n,"onUpdate:show":r}=e;n&&G(n,t),r&&G(r,t),T.value=t}function X(){B.value||(se(!0),T.value=!0,e.filterable&&je())}function Z(){se(!1)}function ce(){u.value=``,_.value=M}let Q=d(!1);function ue(){e.filterable&&(Q.value=!0)}function fe(){e.filterable&&(Q.value=!1,E.value||ce())}function pe(){B.value||(E.value?e.filterable?je():Z():X())}function me(e){(k.value?.selfRef)?.contains(e.relatedTarget)||(l.value=!1,U(e),Z())}function he(e){q(e),l.value=!0}function ve(){l.value=!0}function ye(e){D.value?.$el.contains(e.relatedTarget)||(l.value=!1,U(e),Z())}function be(){var e;(e=D.value)==null||e.focus(),Z()}function xe(e){E.value&&(D.value?.$el.contains(re(e))||Z())}function Se(t){if(!Array.isArray(t))return[];if(F.value)return Array.from(t);{let{remote:n}=e,{value:r}=S;if(n){let{value:e}=P;return t.filter(t=>r.has(t)||e.has(t))}else return t.filter(e=>r.has(e))}}function Ce(e){we(e.rawNode)}function we(t){if(B.value)return;let{tag:n,remote:r,clearFilterAfterSelect:i,valueField:a}=e;if(n&&!r){let{value:e}=_,t=e[0]||null;if(t){let e=g.value;e.length?e.push(t):g.value=[t],_.value=M}}if(r&&P.value.set(t[a],t),e.multiple){let e=Se(c.value),o=e.findIndex(e=>e===t[a]);if(~o){if(e.splice(o,1),n&&!r){let e=Te(t[a]);~e&&(g.value.splice(e,1),i&&(u.value=``))}}else e.push(t[a]),i&&(u.value=``);H(e,I(e))}else{if(n&&!r){let e=Te(t[a]);~e?g.value=[g.value[e]]:g.value=M}Ae(),Z(),H(t[a],t)}}function Te(t){return g.value.findIndex(n=>n[e.valueField]===t)}function Ee(t){E.value||X();let{value:n}=t.target;u.value=n;let{tag:r,remote:i}=e;if(J(n),r&&!i){if(!n){_.value=M;return}let{onCreate:t}=e,r=t?t(n):{[e.labelField]:n,[e.valueField]:n},{valueField:i,labelField:a}=e;p.value.some(e=>e[i]===r[i]||e[a]===r[a])||g.value.some(e=>e[i]===r[i]||e[a]===r[a])?_.value=M:_.value=[r]}}function De(t){t.stopPropagation();let{multiple:n,tag:r,remote:i,clearCreatedOptionsOnClear:a}=e;!n&&e.filterable&&Z(),r&&!i&&a&&(g.value=M),W(),n?H([],[]):H(null,null)}function Oe(e){!_e(e,`action`)&&!_e(e,`empty`)&&!_e(e,`header`)&&e.preventDefault()}function $(e){Y(e)}function ke(t){var n,r,i;if(!e.keyboard){t.preventDefault();return}switch(t.key){case` `:if(e.filterable)break;t.preventDefault();case`Enter`:if(!D.value?.isComposing){if(E.value){let t=k.value?.getPendingTmNode();t?Ce(t):e.filterable||(Z(),Ae())}else if(X(),e.tag&&Q.value){let t=_.value[0];if(t){let n=t[e.valueField],{value:r}=c;e.multiple&&Array.isArray(r)&&r.includes(n)||we(t)}}}t.preventDefault();break;case`ArrowUp`:if(t.preventDefault(),e.loading)return;E.value&&((n=k.value)==null||n.prev());break;case`ArrowDown`:if(t.preventDefault(),e.loading)return;E.value?(r=k.value)==null||r.next():X();break;case`Escape`:E.value&&(ie(t),Z()),(i=D.value)==null||i.focus();break}}function Ae(){var e;(e=D.value)==null||e.focus()}function je(){var e;(e=D.value)==null||e.focusInput()}function Me(){var e;E.value&&((e=O.value)==null||e.syncPosition())}oe(),m(h(e,`options`),oe);let Ne={focus:()=>{var e;(e=D.value)==null||e.focus()},focusInput:()=>{var e;(e=D.value)==null||e.focusInput()},blur:()=>{var e;(e=D.value)==null||e.blur()},blurInput:()=>{var e;(e=D.value)==null||e.blurInput()}},Pe=f(()=>{let{self:{menuBoxShadow:e}}=o.value;return{"--n-menu-box-shadow":e}}),Fe=i?ne(`select`,void 0,Pe,e):void 0;return Object.assign(Object.assign({},Ne),{mergedStatus:V,mergedClsPrefix:t,mergedBordered:n,namespace:r,treeMate:x,isMounted:K(),triggerRef:D,menuRef:k,pattern:u,uncontrolledShow:T,mergedShow:E,adjustedTo:ae(e),uncontrolledValue:s,mergedValue:c,followerRef:O,localizedPlaceholder:j,selectedOption:te,selectedOptions:L,mergedSize:z,mergedDisabled:B,focused:l,activeWithoutMenuOpen:Q,inlineThemeDisabled:i,onTriggerInputFocus:ue,onTriggerInputBlur:fe,handleTriggerOrMenuResize:Me,handleMenuFocus:ve,handleMenuBlur:ye,handleMenuTabOut:be,handleTriggerClick:pe,handleToggle:Ce,handleDeleteOption:we,handlePatternInput:Ee,handleClear:De,handleTriggerBlur:me,handleTriggerFocus:he,handleKeydown:ke,handleMenuAfterLeave:ce,handleMenuClickOutside:xe,handleMenuScroll:$,handleMenuKeydown:ke,handleMenuMousedown:Oe,mergedTheme:o,cssVars:i?void 0:Pe,themeClass:Fe?.themeClass,onRender:Fe?.onRender})},render(){return n(`div`,{class:`${this.mergedClsPrefix}-select`},n(oe,null,{default:()=>[n(se,null,{default:()=>n(Et,{ref:`triggerRef`,inlineThemeDisabled:this.inlineThemeDisabled,status:this.mergedStatus,inputProps:this.inputProps,clsPrefix:this.mergedClsPrefix,showArrow:this.showArrow,maxTagCount:this.maxTagCount,ellipsisTagPopoverProps:this.ellipsisTagPopoverProps,bordered:this.mergedBordered,active:this.activeWithoutMenuOpen||this.mergedShow,pattern:this.pattern,placeholder:this.localizedPlaceholder,selectedOption:this.selectedOption,selectedOptions:this.selectedOptions,multiple:this.multiple,renderTag:this.renderTag,renderLabel:this.renderLabel,filterable:this.filterable,clearable:this.clearable,disabled:this.mergedDisabled,size:this.mergedSize,theme:this.mergedTheme.peers.InternalSelection,labelField:this.labelField,valueField:this.valueField,themeOverrides:this.mergedTheme.peerOverrides.InternalSelection,loading:this.loading,focused:this.focused,onClick:this.handleTriggerClick,onDeleteOption:this.handleDeleteOption,onPatternInput:this.handlePatternInput,onClear:this.handleClear,onBlur:this.handleTriggerBlur,onFocus:this.handleTriggerFocus,onKeydown:this.handleKeydown,onPatternBlur:this.onTriggerInputBlur,onPatternFocus:this.onTriggerInputFocus,onResize:this.handleTriggerOrMenuResize,ignoreComposition:this.ignoreComposition},{arrow:()=>{var e;return[(e=this.$slots).arrow?.call(e)]}})}),n(J,{ref:`followerRef`,show:this.mergedShow,to:this.adjustedTo,teleportDisabled:this.adjustedTo===ae.tdkey,containerClass:this.namespace,width:this.consistentMenuWidth?`target`:void 0,minWidth:`target`,placement:this.placement},{default:()=>n(y,{name:`fade-in-scale-up-transition`,appear:this.isMounted,onAfterLeave:this.handleMenuAfterLeave},{default:()=>{var e;return this.mergedShow||this.displayDirective===`show`?((e=this.onRender)==null||e.call(this),u(n(wt,Object.assign({},this.menuProps,{ref:`menuRef`,onResize:this.handleTriggerOrMenuResize,inlineThemeDisabled:this.inlineThemeDisabled,virtualScroll:this.consistentMenuWidth&&this.virtualScroll,class:[`${this.mergedClsPrefix}-select-menu`,this.themeClass,this.menuProps?.class],clsPrefix:this.mergedClsPrefix,focusable:!0,labelField:this.labelField,valueField:this.valueField,autoPending:!0,nodeProps:this.nodeProps,theme:this.mergedTheme.peers.InternalSelectMenu,themeOverrides:this.mergedTheme.peerOverrides.InternalSelectMenu,treeMate:this.treeMate,multiple:this.multiple,size:this.menuSize,renderOption:this.renderOption,renderLabel:this.renderLabel,value:this.mergedValue,style:[this.menuProps?.style,this.cssVars],onToggle:this.handleToggle,onScroll:this.handleMenuScroll,onFocus:this.handleMenuFocus,onBlur:this.handleMenuBlur,onKeydown:this.handleMenuKeydown,onTabOut:this.handleMenuTabOut,onMousedown:this.handleMenuMousedown,show:this.mergedShow,showCheckmark:this.showCheckmark,resetMenuOnOptionsChange:this.resetMenuOnOptionsChange,scrollbarProps:this.scrollbarProps}),{empty:()=>{var e;return[(e=this.$slots).empty?.call(e)]},header:()=>{var e;return[(e=this.$slots).header?.call(e)]},action:()=>{var e;return[(e=this.$slots).action?.call(e)]}}),this.displayDirective===`show`?[[v,this.mergedShow],[P,this.handleMenuClickOutside,void 0,{capture:!0}]]:[[P,this.handleMenuClickOutside,void 0,{capture:!0}]])):null}})})]}))}});export{_t as a,Oe as c,yt as i,_e as l,At as n,Ie as o,wt as r,Ne as s,Pt as t};