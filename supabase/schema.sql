-- Custom ENUM types
CREATE TYPE public.user_role AS ENUM ('buyer', 'merchant', 'admin');
CREATE TYPE public.listing_status AS ENUM ('active', 'sold');
CREATE TYPE public.order_status AS ENUM ('paid', 'redeemed');

-- Profiles table for users and merchants
-- This table will be linked to Supabase auth.users
CREATE TABLE public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    role public.user_role NOT NULL,
    -- Merchant-specific fields (nullable for non-merchants)
    name TEXT,
    lat DECIMAL(9,6),
    long DECIMAL(9,6),
    commission_rate DECIMAL(4,2)
);

-- Listings table for food bags
CREATE TABLE public.listings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    merchant_id UUID NOT NULL REFERENCES public.profiles(id),
    price DECIMAL(10, 2) NOT NULL,
    start_time TIMESTAMPTZ NOT NULL,
    end_time TIMESTAMPTZ NOT NULL,
    status public.listing_status NOT NULL DEFAULT 'active',
    quantity INT NOT NULL
);

-- Orders table for reservations
CREATE TABLE public.orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.profiles(id),
    listing_id UUID NOT NULL REFERENCES public.listings(id),
    status public.order_status NOT NULL DEFAULT 'paid', -- 'paid' represents reserved in an offline model
    qr_code_hash TEXT UNIQUE
);
