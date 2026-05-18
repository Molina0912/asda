# state-management-discipline

// 📦 depends on: [[zero-errors]], [[domain-driven-boundaries]]
// 📤 exports to: [[rules-readme]]

## philosophy

**local state first. global only if necessary. derived state prohibited if it can be calculated.**

## state hierarchy

```
1. local state (useState/useRef) - preferred
2. lifted state (props drilling) - when necessary
3. module context (Context API / signals) - sparingly
4. global state (redux/zustand) - last resort
```

## concrete rules

### local state first

```tsx
// ✅ CORRECT - local state if only the component uses it
function UserCard({ user }) {
  const [expanded, setExpanded] = useState(false);
  // ...
}
```

### lifted state when shared between 2-3 components

```tsx
// ✅ CORRECT - lifted state if siblings need it
function Parent() {
  const [filter, setFilter] = useState("all");
  return (
    <>
      <List filter={filter} />
      <FilterBar filter={filter} onFilter={setFilter} />
    </>
  );
}
```

### global state only when truly global

```tsx
// ❌ INCORRECT - global for something local
const useAuthStore = create((set) => ({
  lastClickedButton: null, // this doesn't need to be global
}));

// ✅ CORRECT - global for something genuinely global
const useAuthStore = create((set) => ({
  userId: null, // this does need to be global
  permissions: [],
}));
```

### derived state prohibited if it can be calculated

```tsx
// ❌ INCORRECT - redundant derived state
const [users, setUsers] = useState([]);
const [userCount, setUserCount] = useState(0); // derived, not necessary

// ✅ CORRECT - calculate from source
const [users, setUsers] = useState([]);
const userCount = users.length; // calculate, don't store

// ❌ INCORRECT - manually updating derived state
useEffect(() => {
  setUserCount(users.length);
}, [users]);
```

## checklist

```
□ is the state really necessary or can it be calculated?
□ if global, is it because it's truly global?
□ no derived state stored unnecessarily?
□ is state cleared when no longer needed?
□ no global state for session/per-request data?
□ do effects that update state have correct dependencies?
```

## memoization

```tsx
// ✅ CORRECT - use useMemo for heavy calculations
const sortedUsers = useMemo(
  () => [...users].sort((a, b) => a.name.localeCompare(b.name)),
  [users],
);

// ✅ CORRECT - use useCallback for closures in deps
const handleClick = useCallback(() => {
  onSelect(user.id);
}, [user.id, onSelect]);
```

---

✅ applies: minimal_state + predictability + performance
