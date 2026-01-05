'use client';

import dynamic from 'next/dynamic';

// Dynamic import with SSR FALSE is mandatory
const MapInner = dynamic(() => import('./Map/MapInner'), {
  ssr: false,
  loading: () => (
    <div className="h-[500px] w-full bg-gray-100 animate-pulse flex items-center justify-center">
      Loading Map...
    </div>
  ),
});

export default function MapDiscovery() {
  // Pass mock data or real props here
  const mockStores = [
    { id: 1, name: 'Store A', lat: 51.505, long: -0.09 },
  ];

  return <MapInner stores={mockStores} />;
}
