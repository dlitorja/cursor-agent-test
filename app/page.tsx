import TodoApp from './components/TodoApp';

export default function Home() {
  return (
    <div className="min-h-screen bg-gradient-to-br from-gray-50 to-gray-100 dark:from-gray-900 dark:to-gray-800 py-12 px-4">
      <main className="flex min-h-screen items-center justify-center">
        <TodoApp />
      </main>
    </div>
  );
}
