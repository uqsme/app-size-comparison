function MyApp() {
    const [count, setCount] = React.useState(0);
    return <button onClick={setCount(count++)}>Click!</button>;
}

ReactDOM.createRoot(document.getElementById('app')).render(<MyApp />);