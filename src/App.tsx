import { NavLink, Route, Routes } from 'react-router-dom'
import { Activity, Bot, BriefcaseBusiness, CalendarDays, ChartNoAxesCombined, FileUser, LayoutDashboard, Settings, Users } from 'lucide-react'
import Dashboard from './pages/Dashboard'
import Jobs from './pages/Jobs'
import Candidates from './pages/Candidates'
import PublicCareers from './pages/PublicCareers'
import Apply from './pages/Apply'
import './app.css'

const nav = [
  { to: '/app', label: 'لوحة التحكم', icon: LayoutDashboard, end: true },
  { to: '/app/jobs', label: 'الوظائف', icon: BriefcaseBusiness },
  { to: '/app/candidates', label: 'المرشحون', icon: Users },
  { to: '/app/pipeline', label: 'مسار التوظيف', icon: Activity },
  { to: '/app/interviews', label: 'المقابلات والتقييم', icon: CalendarDays },
  { to: '/app/reports', label: 'التقارير', icon: ChartNoAxesCombined },
  { to: '/hr-assistant', label: 'HR Assistant', icon: Bot },
]
function Shell({ children }: { children: React.ReactNode }) {
  return <div className="shell"><aside className="sidebar"><div className="brand"><div className="brand-mark">K</div><div><b>KARIM HR AI</b><small>WORKFORCE</small></div></div><div className="workspace">مساحة العمل <b>Personal HR ▾</b></div><nav>{nav.map(({to,label,icon:Icon,end})=><NavLink key={to} to={to} end={end}><Icon size={18}/>{label}</NavLink>)}</nav><div className="side-foot"><Settings size={17}/> الإعدادات</div></aside><main className="main"><header className="topbar"><div><span className="muted">مساحة العمل /</span> <b>Recruitment Workspace</b></div><div className="user-chip"><span className="online"/> Karim · Admin</div></header>{children}</main></div>
}
export default function App() {
  return <Routes>
    <Route path="/" element={<PublicCareers/>}/>
    <Route path="/jobs/:slug" element={<PublicCareers/>}/>
    <Route path="/apply/:jobId" element={<Apply/>}/>
    <Route path="*" element={<Shell><Routes>
      <Route path="/app" element={<Dashboard/>}/>
      <Route path="/app/jobs" element={<Jobs/>}/>
      <Route path="/app/candidates" element={<Candidates/>}/>
      <Route path="*" element={<Dashboard/>}/>
    </Routes></Shell>}/>
  </Routes>
}
