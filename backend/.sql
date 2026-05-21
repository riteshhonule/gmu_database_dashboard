--
-- NOTE:
--
-- File paths need to be edited. Search for $$PATH$$ and
-- replace it with the path to the directory containing
-- the extracted data files.
--
--
-- PostgreSQL database dump
--

-- Dumped from database version 15.15
-- Dumped by pg_dump version 18.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE gramunnati_db;
--
-- Name: gramunnati_db; Type: DATABASE; Schema: -; Owner: gramunnati
--

CREATE DATABASE gramunnati_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE gramunnati_db OWNER TO gramunnati;

\unrestrict (null)
\connect gramunnati_db
\restrict (null)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: gramunnati
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO gramunnati;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: gramunnati
--

COMMENT ON SCHEMA public IS '';


--
-- Name: AdBannerStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."AdBannerStatus" AS ENUM (
    'PENDING',
    'INPROGRESS',
    'COMPLETED'
);


ALTER TYPE public."AdBannerStatus" OWNER TO gramunnati;

--
-- Name: AddressType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."AddressType" AS ENUM (
    'profile',
    'delivery',
    'farm',
    'store',
    'other',
    'clinic'
);


ALTER TYPE public."AddressType" OWNER TO gramunnati;

--
-- Name: AdminStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."AdminStatus" AS ENUM (
    'PENDING',
    'ACCEPTED',
    'REJECTED'
);


ALTER TYPE public."AdminStatus" OWNER TO gramunnati;

--
-- Name: CategoryApprovalStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."CategoryApprovalStatus" AS ENUM (
    'PENDING',
    'ACCEPTED',
    'REJECTED'
);


ALTER TYPE public."CategoryApprovalStatus" OWNER TO gramunnati;

--
-- Name: ComplaintStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."ComplaintStatus" AS ENUM (
    'PENDING',
    'ASSIGNED',
    'RESOLVED',
    'INVALID',
    'ESCALATED'
);


ALTER TYPE public."ComplaintStatus" OWNER TO gramunnati;

--
-- Name: DayOfWeek; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."DayOfWeek" AS ENUM (
    'MONDAY',
    'TUESDAY',
    'WEDNESDAY',
    'THURSDAY',
    'FRIDAY',
    'SATURDAY',
    'SUNDAY'
);


ALTER TYPE public."DayOfWeek" OWNER TO gramunnati;

--
-- Name: DeviceType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."DeviceType" AS ENUM (
    'ANDROID',
    'IOS',
    'WEB'
);


ALTER TYPE public."DeviceType" OWNER TO gramunnati;

--
-- Name: OfferDiscountType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."OfferDiscountType" AS ENUM (
    'PERCENT',
    'FIXED'
);


ALTER TYPE public."OfferDiscountType" OWNER TO gramunnati;

--
-- Name: OrderStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."OrderStatus" AS ENUM (
    'PLACED',
    'ACCEPTED',
    'DISPATCHED',
    'PACKING',
    'PICKED',
    'IN_TRANSIT',
    'DELIVERED',
    'CANCELLED',
    'PACKED'
);


ALTER TYPE public."OrderStatus" OWNER TO gramunnati;

--
-- Name: PaymentMethod; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."PaymentMethod" AS ENUM (
    'COD',
    'ONLINE',
    'UPI',
    'CARD',
    'NETBANKING',
    'WALLET'
);


ALTER TYPE public."PaymentMethod" OWNER TO gramunnati;

--
-- Name: PaymentStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."PaymentStatus" AS ENUM (
    'PROCESSING',
    'RECEIVED',
    'FAILED',
    'CANCELLED',
    'DECLINED',
    'REFUNDED',
    'SETTLED',
    'PENDING'
);


ALTER TYPE public."PaymentStatus" OWNER TO gramunnati;

--
-- Name: ProductStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."ProductStatus" AS ENUM (
    'PENDING',
    'ACCEPTED',
    'REJECTED',
    'DRAFTED'
);


ALTER TYPE public."ProductStatus" OWNER TO gramunnati;

--
-- Name: Role; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."Role" AS ENUM (
    'buyer',
    'seller',
    'admin',
    'superAdmin',
    'guest'
);


ALTER TYPE public."Role" OWNER TO gramunnati;

--
-- Name: SellerDocumentType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."SellerDocumentType" AS ENUM (
    'LICENSE',
    'GST_CERTIFICATE',
    'DEGREE_CERTIFICATE',
    'VET_COUNCIL_CERTIFICATE',
    'BUSINESS_CERTIFICATE',
    'CANCELLED_CHEQUE',
    'UDYOG_AADHAR_CERTIFICATE',
    'GOVERNMENT_CERTIFICATE',
    'PRODUCT_CERTIFICATE',
    'SHOP_CAT_CERTIFICATE',
    'PAN_CARD_CERTIFICATE'
);


ALTER TYPE public."SellerDocumentType" OWNER TO gramunnati;

--
-- Name: SellerStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."SellerStatus" AS ENUM (
    'SUBMITTED',
    'UNDER_REVIEW',
    'APPROVED',
    'REJECTED',
    'ON_HOLD',
    'IN_PROGRESS'
);


ALTER TYPE public."SellerStatus" OWNER TO gramunnati;

--
-- Name: SellerType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."SellerType" AS ENUM (
    'PRODUCT',
    'SERVICE'
);


ALTER TYPE public."SellerType" OWNER TO gramunnati;

--
-- Name: StepStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."StepStatus" AS ENUM (
    'PENDING',
    'APPROVED',
    'REJECTED'
);


ALTER TYPE public."StepStatus" OWNER TO gramunnati;

--
-- Name: TargetAudienceType; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."TargetAudienceType" AS ENUM (
    'ALL_USERS',
    'SELECTED_USERS'
);


ALTER TYPE public."TargetAudienceType" OWNER TO gramunnati;

--
-- Name: VariantStatus; Type: TYPE; Schema: public; Owner: gramunnati
--

CREATE TYPE public."VariantStatus" AS ENUM (
    'PENDING',
    'ACCEPTED',
    'REJECTED'
);


ALTER TYPE public."VariantStatus" OWNER TO gramunnati;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: AdBanner; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."AdBanner" (
    id integer NOT NULL,
    "startDate" timestamp(3) without time zone NOT NULL,
    "endDate" timestamp(3) without time zone NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "deletedAt" timestamp(3) without time zone,
    description text,
    header text NOT NULL,
    "isDeleted" boolean DEFAULT false NOT NULL,
    "targetAudience" public."TargetAudienceType" DEFAULT 'ALL_USERS'::public."TargetAudienceType" NOT NULL,
    status public."AdBannerStatus" DEFAULT 'PENDING'::public."AdBannerStatus"
);


ALTER TABLE public."AdBanner" OWNER TO gramunnati;

--
-- Name: AdBanner_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."AdBanner_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."AdBanner_id_seq" OWNER TO gramunnati;

--
-- Name: AdBanner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."AdBanner_id_seq" OWNED BY public."AdBanner".id;


--
-- Name: Address; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Address" (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    recipient_name text NOT NULL,
    address_line1 text NOT NULL,
    address_line2 text,
    city text NOT NULL,
    state text NOT NULL,
    country text NOT NULL,
    postal_code text NOT NULL,
    phone text NOT NULL,
    type public."AddressType" NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone,
    district text,
    village text
);


ALTER TABLE public."Address" OWNER TO gramunnati;

--
-- Name: Address_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Address_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Address_id_seq" OWNER TO gramunnati;

--
-- Name: Address_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Address_id_seq" OWNED BY public."Address".id;


--
-- Name: Admin; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Admin" (
    id integer NOT NULL,
    "adminId" text NOT NULL,
    first_name text,
    last_name text,
    email text,
    phone text NOT NULL,
    selected_language text,
    role public."Role" DEFAULT 'admin'::public."Role" NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone,
    refresh_token text,
    password text,
    profile_image text,
    "tempPassword" boolean DEFAULT false NOT NULL,
    "primaryUser" boolean DEFAULT false,
    status public."AdminStatus",
    "isInvited" boolean DEFAULT false
);


ALTER TABLE public."Admin" OWNER TO gramunnati;

--
-- Name: Admin_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Admin_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Admin_id_seq" OWNER TO gramunnati;

--
-- Name: Admin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Admin_id_seq" OWNED BY public."Admin".id;


--
-- Name: BankDetail; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."BankDetail" (
    id integer NOT NULL,
    "holderName" text NOT NULL,
    "accountNo" text NOT NULL,
    ifsc text NOT NULL,
    "bankName" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."BankDetail" OWNER TO gramunnati;

--
-- Name: BankDetail_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."BankDetail_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."BankDetail_id_seq" OWNER TO gramunnati;

--
-- Name: BankDetail_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."BankDetail_id_seq" OWNED BY public."BankDetail".id;


--
-- Name: BannerFile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."BannerFile" (
    id integer NOT NULL,
    url text NOT NULL,
    "adBannerId" integer NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."BannerFile" OWNER TO gramunnati;

--
-- Name: BannerFile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."BannerFile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."BannerFile_id_seq" OWNER TO gramunnati;

--
-- Name: BannerFile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."BannerFile_id_seq" OWNED BY public."BannerFile".id;


--
-- Name: BuyerAddress; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."BuyerAddress" (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    nickname text NOT NULL,
    "fullAddress" text NOT NULL,
    "isDefault" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    latitude double precision,
    longitude double precision
);


ALTER TABLE public."BuyerAddress" OWNER TO gramunnati;

--
-- Name: BuyerAddress_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."BuyerAddress_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."BuyerAddress_id_seq" OWNER TO gramunnati;

--
-- Name: BuyerAddress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."BuyerAddress_id_seq" OWNED BY public."BuyerAddress".id;


--
-- Name: CartItem; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."CartItem" (
    id integer NOT NULL,
    "userId" integer,
    "variantId" integer,
    quantity integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "guestUserId" integer,
    "comboId" integer
);


ALTER TABLE public."CartItem" OWNER TO gramunnati;

--
-- Name: CartItem_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."CartItem_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."CartItem_id_seq" OWNER TO gramunnati;

--
-- Name: CartItem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."CartItem_id_seq" OWNED BY public."CartItem".id;


--
-- Name: Combo; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Combo" (
    id integer NOT NULL,
    "comboName" text NOT NULL,
    description text,
    "sellerId" integer NOT NULL,
    "totalPrice" double precision NOT NULL,
    "comboPrice" double precision,
    "comboPercent" double precision,
    "offerPrice" double precision,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDeleted" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Combo" OWNER TO gramunnati;

--
-- Name: ComboFile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ComboFile" (
    id integer NOT NULL,
    "comboId" integer NOT NULL,
    url text NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."ComboFile" OWNER TO gramunnati;

--
-- Name: ComboFile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ComboFile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ComboFile_id_seq" OWNER TO gramunnati;

--
-- Name: ComboFile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ComboFile_id_seq" OWNED BY public."ComboFile".id;


--
-- Name: ComboItem; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ComboItem" (
    id integer NOT NULL,
    "comboId" integer NOT NULL,
    "productId" integer,
    "variantId" integer
);


ALTER TABLE public."ComboItem" OWNER TO gramunnati;

--
-- Name: ComboItem_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ComboItem_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ComboItem_id_seq" OWNER TO gramunnati;

--
-- Name: ComboItem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ComboItem_id_seq" OWNED BY public."ComboItem".id;


--
-- Name: ComboValidity; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ComboValidity" (
    id integer NOT NULL,
    "comboId" integer NOT NULL,
    "startDate" timestamp(3) without time zone NOT NULL,
    "endDate" timestamp(3) without time zone NOT NULL,
    "isEnabled" boolean DEFAULT true NOT NULL
);


ALTER TABLE public."ComboValidity" OWNER TO gramunnati;

--
-- Name: ComboValidity_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ComboValidity_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ComboValidity_id_seq" OWNER TO gramunnati;

--
-- Name: ComboValidity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ComboValidity_id_seq" OWNED BY public."ComboValidity".id;


--
-- Name: Combo_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Combo_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Combo_id_seq" OWNER TO gramunnati;

--
-- Name: Combo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Combo_id_seq" OWNED BY public."Combo".id;


--
-- Name: Complaint; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Complaint" (
    id integer NOT NULL,
    "ticketId" text,
    "ticketCategory" text NOT NULL,
    "orderId" integer,
    "paymentId" integer,
    description text NOT NULL,
    "complaintType" text[],
    "assignedToId" integer,
    "raisedBySeller" boolean DEFAULT false NOT NULL,
    "sellerId" integer,
    "buyerId" integer,
    status public."ComplaintStatus" DEFAULT 'PENDING'::public."ComplaintStatus" NOT NULL,
    "dateRaised" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Complaint" OWNER TO gramunnati;

--
-- Name: ComplaintFile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ComplaintFile" (
    id integer NOT NULL,
    url text NOT NULL,
    "complaintId" integer NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."ComplaintFile" OWNER TO gramunnati;

--
-- Name: ComplaintFile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ComplaintFile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ComplaintFile_id_seq" OWNER TO gramunnati;

--
-- Name: ComplaintFile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ComplaintFile_id_seq" OWNED BY public."ComplaintFile".id;


--
-- Name: Complaint_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Complaint_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Complaint_id_seq" OWNER TO gramunnati;

--
-- Name: Complaint_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Complaint_id_seq" OWNED BY public."Complaint".id;


--
-- Name: Crop; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Crop" (
    id integer NOT NULL,
    name text NOT NULL,
    image_url text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone
);


ALTER TABLE public."Crop" OWNER TO gramunnati;

--
-- Name: CropContent; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."CropContent" (
    id integer NOT NULL,
    "cropName" text NOT NULL,
    "scientificName" text,
    "totalStages" integer DEFAULT 0 NOT NULL,
    "softDeleted" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "lastUpdatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" integer NOT NULL
);


ALTER TABLE public."CropContent" OWNER TO gramunnati;

--
-- Name: CropContent_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."CropContent_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."CropContent_id_seq" OWNER TO gramunnati;

--
-- Name: CropContent_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."CropContent_id_seq" OWNED BY public."CropContent".id;


--
-- Name: Crop_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Crop_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Crop_id_seq" OWNER TO gramunnati;

--
-- Name: Crop_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Crop_id_seq" OWNED BY public."Crop".id;


--
-- Name: Device; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Device" (
    id integer NOT NULL,
    "userId" integer,
    "sellerId" integer,
    "adminId" integer,
    "fcmToken" text NOT NULL,
    "deviceType" public."DeviceType" NOT NULL,
    "deviceModel" text,
    "isActive" boolean DEFAULT true NOT NULL,
    "lastActiveAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Device" OWNER TO gramunnati;

--
-- Name: Device_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Device_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Device_id_seq" OWNER TO gramunnati;

--
-- Name: Device_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Device_id_seq" OWNED BY public."Device".id;


--
-- Name: FAQ; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."FAQ" (
    id integer NOT NULL,
    question text NOT NULL,
    answer text NOT NULL,
    "isDeleted" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "deletedAt" timestamp(3) without time zone
);


ALTER TABLE public."FAQ" OWNER TO gramunnati;

--
-- Name: FAQ_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."FAQ_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."FAQ_id_seq" OWNER TO gramunnati;

--
-- Name: FAQ_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."FAQ_id_seq" OWNED BY public."FAQ".id;


--
-- Name: FarmCrop; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."FarmCrop" (
    id integer NOT NULL,
    "farmId" integer NOT NULL,
    "cropId" integer NOT NULL,
    "addedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."FarmCrop" OWNER TO gramunnati;

--
-- Name: FarmCrop_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."FarmCrop_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."FarmCrop_id_seq" OWNER TO gramunnati;

--
-- Name: FarmCrop_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."FarmCrop_id_seq" OWNED BY public."FarmCrop".id;


--
-- Name: FarmDetail; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."FarmDetail" (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "farmName" text,
    "gatNumber" text,
    area text,
    "isActive" boolean DEFAULT true,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "deletedAt" timestamp(3) without time zone
);


ALTER TABLE public."FarmDetail" OWNER TO gramunnati;

--
-- Name: FarmDetail_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."FarmDetail_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."FarmDetail_id_seq" OWNER TO gramunnati;

--
-- Name: FarmDetail_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."FarmDetail_id_seq" OWNED BY public."FarmDetail".id;


--
-- Name: GuestUser; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."GuestUser" (
    id integer NOT NULL,
    device_id text NOT NULL,
    selected_language text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_seen timestamp(3) without time zone NOT NULL,
    converted_at timestamp(3) without time zone,
    "userId" integer
);


ALTER TABLE public."GuestUser" OWNER TO gramunnati;

--
-- Name: GuestUser_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."GuestUser_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."GuestUser_id_seq" OWNER TO gramunnati;

--
-- Name: GuestUser_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."GuestUser_id_seq" OWNED BY public."GuestUser".id;


--
-- Name: InternalComment; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."InternalComment" (
    id integer NOT NULL,
    "complaintId" integer NOT NULL,
    comment text NOT NULL,
    "commentedBy" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."InternalComment" OWNER TO gramunnati;

--
-- Name: InternalComment_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."InternalComment_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."InternalComment_id_seq" OWNER TO gramunnati;

--
-- Name: InternalComment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."InternalComment_id_seq" OWNED BY public."InternalComment".id;


--
-- Name: Notification; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Notification" (
    id integer NOT NULL,
    title text NOT NULL,
    body text NOT NULL,
    data jsonb,
    sent boolean DEFAULT false NOT NULL,
    "sentAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "userId" integer,
    "sellerProfileId" integer,
    "adminId" integer,
    read boolean DEFAULT false
);


ALTER TABLE public."Notification" OWNER TO gramunnati;

--
-- Name: Notification_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Notification_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Notification_id_seq" OWNER TO gramunnati;

--
-- Name: Notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Notification_id_seq" OWNED BY public."Notification".id;


--
-- Name: Offer; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Offer" (
    id integer NOT NULL,
    "offerId" text NOT NULL,
    title text,
    description text,
    "productId" integer,
    "variantId" integer,
    "originalPrice" double precision,
    "discountType" public."OfferDiscountType",
    "discountValue" double precision,
    "offerPrice" double precision,
    "maxUsageLimit" integer,
    "perUserLimit" integer DEFAULT 1,
    "usageCount" integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "isEnabled" boolean DEFAULT true NOT NULL,
    "startAt" timestamp(3) without time zone,
    "endAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "sellerId" integer NOT NULL,
    "isDeleted" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Offer" OWNER TO gramunnati;

--
-- Name: OfferDateRange; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."OfferDateRange" (
    id integer NOT NULL,
    "offerId" integer NOT NULL,
    "startAt" timestamp(3) without time zone NOT NULL,
    "endAt" timestamp(3) without time zone NOT NULL,
    "isEnabled" boolean DEFAULT true NOT NULL
);


ALTER TABLE public."OfferDateRange" OWNER TO gramunnati;

--
-- Name: OfferDateRange_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."OfferDateRange_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OfferDateRange_id_seq" OWNER TO gramunnati;

--
-- Name: OfferDateRange_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."OfferDateRange_id_seq" OWNED BY public."OfferDateRange".id;


--
-- Name: OfferUsage; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."OfferUsage" (
    id integer NOT NULL,
    "offerId" integer NOT NULL,
    "orderId" integer,
    "usedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."OfferUsage" OWNER TO gramunnati;

--
-- Name: OfferUsage_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."OfferUsage_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OfferUsage_id_seq" OWNER TO gramunnati;

--
-- Name: OfferUsage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."OfferUsage_id_seq" OWNED BY public."OfferUsage".id;


--
-- Name: Offer_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Offer_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Offer_id_seq" OWNER TO gramunnati;

--
-- Name: Offer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Offer_id_seq" OWNED BY public."Offer".id;


--
-- Name: OperatingHours; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."OperatingHours" (
    id integer NOT NULL,
    "profileId" integer NOT NULL,
    "opensAt" text NOT NULL,
    "closesAt" text NOT NULL,
    day public."DayOfWeek" NOT NULL
);


ALTER TABLE public."OperatingHours" OWNER TO gramunnati;

--
-- Name: OperatingHours_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."OperatingHours_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OperatingHours_id_seq" OWNER TO gramunnati;

--
-- Name: OperatingHours_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."OperatingHours_id_seq" OWNED BY public."OperatingHours".id;


--
-- Name: Order; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Order" (
    id integer NOT NULL,
    "orderNumber" text NOT NULL,
    "buyerId" integer NOT NULL,
    "sellerId" integer NOT NULL,
    "addressId" integer NOT NULL,
    status public."OrderStatus" DEFAULT 'PLACED'::public."OrderStatus" NOT NULL,
    "paymentStatus" public."PaymentStatus" DEFAULT 'PROCESSING'::public."PaymentStatus" NOT NULL,
    "paymentMethod" public."PaymentMethod",
    "totalAmount" double precision NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" text,
    "vatAmount" double precision,
    "platformFee" double precision,
    "shippingFee" double precision
);


ALTER TABLE public."Order" OWNER TO gramunnati;

--
-- Name: OrderItem; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."OrderItem" (
    id integer NOT NULL,
    "orderId" integer NOT NULL,
    "variantId" integer,
    quantity integer NOT NULL,
    price double precision NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdBy" text,
    "comboId" integer
);


ALTER TABLE public."OrderItem" OWNER TO gramunnati;

--
-- Name: OrderItem_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."OrderItem_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OrderItem_id_seq" OWNER TO gramunnati;

--
-- Name: OrderItem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."OrderItem_id_seq" OWNED BY public."OrderItem".id;


--
-- Name: OrderStatusHistory; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."OrderStatusHistory" (
    id integer NOT NULL,
    "orderId" integer NOT NULL,
    status public."OrderStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."OrderStatusHistory" OWNER TO gramunnati;

--
-- Name: OrderStatusHistory_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."OrderStatusHistory_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OrderStatusHistory_id_seq" OWNER TO gramunnati;

--
-- Name: OrderStatusHistory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."OrderStatusHistory_id_seq" OWNED BY public."OrderStatusHistory".id;


--
-- Name: Order_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Order_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Order_id_seq" OWNER TO gramunnati;

--
-- Name: Order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Order_id_seq" OWNED BY public."Order".id;


--
-- Name: Otp; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Otp" (
    id integer NOT NULL,
    email text NOT NULL,
    otp text NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Otp" OWNER TO gramunnati;

--
-- Name: Otp_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Otp_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Otp_id_seq" OWNER TO gramunnati;

--
-- Name: Otp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Otp_id_seq" OWNED BY public."Otp".id;


--
-- Name: Payment; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Payment" (
    id integer NOT NULL,
    "orderId" integer NOT NULL,
    amount double precision NOT NULL,
    status public."PaymentStatus" DEFAULT 'PROCESSING'::public."PaymentStatus" NOT NULL,
    provider text,
    "transactionId" text,
    method public."PaymentMethod",
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" text,
    "adminNote" text,
    "utrNumber" text
);


ALTER TABLE public."Payment" OWNER TO gramunnati;

--
-- Name: Payment_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Payment_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Payment_id_seq" OWNER TO gramunnati;

--
-- Name: Payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Payment_id_seq" OWNED BY public."Payment".id;


--
-- Name: Pincode; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Pincode" (
    id integer NOT NULL,
    pincode character varying(6) NOT NULL,
    state character varying(100) NOT NULL,
    district character varying(100) NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Pincode" OWNER TO gramunnati;

--
-- Name: Pincode_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Pincode_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Pincode_id_seq" OWNER TO gramunnati;

--
-- Name: Pincode_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Pincode_id_seq" OWNED BY public."Pincode".id;


--
-- Name: Product; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Product" (
    id integer NOT NULL,
    "productName" text NOT NULL,
    category text,
    status public."ProductStatus" DEFAULT 'DRAFTED'::public."ProductStatus",
    "isActive" boolean DEFAULT true NOT NULL,
    "sellerId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "uploadedBy" text,
    "deactivationInfo" jsonb,
    "rejectionInfo" jsonb,
    "productMasterId" integer,
    "productCode" text,
    "isDeleted" boolean DEFAULT false,
    "multilingualDetails" jsonb DEFAULT '[]'::jsonb
);


ALTER TABLE public."Product" OWNER TO gramunnati;

--
-- Name: ProductCategoryMaster; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ProductCategoryMaster" (
    id integer NOT NULL,
    name text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "deletedAt" timestamp(3) without time zone
);


ALTER TABLE public."ProductCategoryMaster" OWNER TO gramunnati;

--
-- Name: ProductCategoryMaster_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ProductCategoryMaster_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ProductCategoryMaster_id_seq" OWNER TO gramunnati;

--
-- Name: ProductCategoryMaster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ProductCategoryMaster_id_seq" OWNED BY public."ProductCategoryMaster".id;


--
-- Name: ProductFile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ProductFile" (
    id integer NOT NULL,
    url text NOT NULL,
    "productId" integer NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."ProductFile" OWNER TO gramunnati;

--
-- Name: ProductFile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ProductFile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ProductFile_id_seq" OWNER TO gramunnati;

--
-- Name: ProductFile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ProductFile_id_seq" OWNED BY public."ProductFile".id;


--
-- Name: ProductMaster; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ProductMaster" (
    id integer NOT NULL,
    "productName" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "baseProductId" integer NOT NULL
);


ALTER TABLE public."ProductMaster" OWNER TO gramunnati;

--
-- Name: ProductMaster_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ProductMaster_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ProductMaster_id_seq" OWNER TO gramunnati;

--
-- Name: ProductMaster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ProductMaster_id_seq" OWNED BY public."ProductMaster".id;


--
-- Name: ProductSeller; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ProductSeller" (
    id integer NOT NULL,
    "udyogAadhar" text NOT NULL,
    "gstNumber" text,
    "productCategories" jsonb
);


ALTER TABLE public."ProductSeller" OWNER TO gramunnati;

--
-- Name: ProductSeller_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ProductSeller_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ProductSeller_id_seq" OWNER TO gramunnati;

--
-- Name: ProductSeller_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ProductSeller_id_seq" OWNED BY public."ProductSeller".id;


--
-- Name: Product_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Product_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Product_id_seq" OWNER TO gramunnati;

--
-- Name: Product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Product_id_seq" OWNED BY public."Product".id;


--
-- Name: Scanner; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Scanner" (
    id integer NOT NULL,
    name text NOT NULL,
    file_url text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone
);


ALTER TABLE public."Scanner" OWNER TO gramunnati;

--
-- Name: Scanner_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Scanner_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Scanner_id_seq" OWNER TO gramunnati;

--
-- Name: Scanner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Scanner_id_seq" OWNED BY public."Scanner".id;


--
-- Name: SellerDocument; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."SellerDocument" (
    id integer NOT NULL,
    "profileId" integer,
    type public."SellerDocumentType" NOT NULL,
    url text NOT NULL,
    category text,
    "uploadedBy" integer,
    name text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "uploadedByUserId" integer
);


ALTER TABLE public."SellerDocument" OWNER TO gramunnati;

--
-- Name: SellerDocument_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."SellerDocument_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."SellerDocument_id_seq" OWNER TO gramunnati;

--
-- Name: SellerDocument_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."SellerDocument_id_seq" OWNED BY public."SellerDocument".id;


--
-- Name: SellerProfile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."SellerProfile" (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "sellerType" public."SellerType" NOT NULL,
    "currentStep" integer DEFAULT 0 NOT NULL,
    status public."SellerStatus" DEFAULT 'IN_PROGRESS'::public."SellerStatus" NOT NULL,
    remarks text,
    "addressId" integer,
    "bankDetailId" integer,
    "productSellerId" integer,
    "serviceSellerId" integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    "approvedAt" timestamp(3) without time zone,
    "onHoldUntil" timestamp(3) without time zone,
    "rejectionReason" text
);


ALTER TABLE public."SellerProfile" OWNER TO gramunnati;

--
-- Name: SellerProfile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."SellerProfile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."SellerProfile_id_seq" OWNER TO gramunnati;

--
-- Name: SellerProfile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."SellerProfile_id_seq" OWNED BY public."SellerProfile".id;


--
-- Name: SellerStepReview; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."SellerStepReview" (
    id integer NOT NULL,
    "sellerProfileId" integer NOT NULL,
    step integer NOT NULL,
    status public."StepStatus" NOT NULL,
    remark text,
    "reviewedBy" integer,
    "reviewedAt" timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."SellerStepReview" OWNER TO gramunnati;

--
-- Name: SellerStepReview_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."SellerStepReview_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."SellerStepReview_id_seq" OWNER TO gramunnati;

--
-- Name: SellerStepReview_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."SellerStepReview_id_seq" OWNED BY public."SellerStepReview".id;


--
-- Name: ServiceSeller; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."ServiceSeller" (
    id integer NOT NULL,
    "aadhaarNumber" text NOT NULL
);


ALTER TABLE public."ServiceSeller" OWNER TO gramunnati;

--
-- Name: ServiceSeller_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."ServiceSeller_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ServiceSeller_id_seq" OWNER TO gramunnati;

--
-- Name: ServiceSeller_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."ServiceSeller_id_seq" OWNED BY public."ServiceSeller".id;


--
-- Name: StageContent; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."StageContent" (
    id integer NOT NULL,
    "cropId" integer NOT NULL,
    "stageNumber" integer NOT NULL,
    "stageTitle" text NOT NULL,
    "approxDuration" text,
    "numberOfTasks" integer DEFAULT 0 NOT NULL,
    "softDeleted" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "lastUpdatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" integer NOT NULL
);


ALTER TABLE public."StageContent" OWNER TO gramunnati;

--
-- Name: StageContent_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."StageContent_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."StageContent_id_seq" OWNER TO gramunnati;

--
-- Name: StageContent_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."StageContent_id_seq" OWNED BY public."StageContent".id;


--
-- Name: TaskContent; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."TaskContent" (
    id integer NOT NULL,
    "stageId" integer NOT NULL,
    "taskTitle" text NOT NULL,
    "taskInstructions" text NOT NULL,
    "whetherCondition" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "lastUpdatedAt" timestamp(3) without time zone NOT NULL,
    "createdBy" integer NOT NULL,
    "softDelete" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."TaskContent" OWNER TO gramunnati;

--
-- Name: TaskContent_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."TaskContent_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."TaskContent_id_seq" OWNER TO gramunnati;

--
-- Name: TaskContent_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."TaskContent_id_seq" OWNED BY public."TaskContent".id;


--
-- Name: User; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."User" (
    id integer NOT NULL,
    first_name text,
    last_name text,
    email text,
    phone text,
    selected_language text,
    role public."Role" DEFAULT 'buyer'::public."Role" NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone,
    refresh_token text,
    onboarded_at timestamp(3) without time zone,
    password text,
    "isSuperAdmin" boolean DEFAULT false,
    "isBlocked" boolean DEFAULT false
);


ALTER TABLE public."User" OWNER TO gramunnati;

--
-- Name: UserCrop; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."UserCrop" (
    "userId" integer NOT NULL,
    "cropId" integer NOT NULL,
    "selectedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."UserCrop" OWNER TO gramunnati;

--
-- Name: User_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."User_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."User_id_seq" OWNER TO gramunnati;

--
-- Name: User_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."User_id_seq" OWNED BY public."User".id;


--
-- Name: Variant; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."Variant" (
    id integer NOT NULL,
    "variantName" text NOT NULL,
    description text NOT NULL,
    stock integer NOT NULL,
    tags text[],
    "productId" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    status public."VariantStatus" DEFAULT 'PENDING'::public."VariantStatus" NOT NULL,
    price double precision,
    "isDeleted" boolean DEFAULT false
);


ALTER TABLE public."Variant" OWNER TO gramunnati;

--
-- Name: VariantFile; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."VariantFile" (
    id integer NOT NULL,
    url text NOT NULL,
    "variantId" integer NOT NULL,
    "uploadedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."VariantFile" OWNER TO gramunnati;

--
-- Name: VariantFile_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."VariantFile_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."VariantFile_id_seq" OWNER TO gramunnati;

--
-- Name: VariantFile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."VariantFile_id_seq" OWNED BY public."VariantFile".id;


--
-- Name: Variant_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."Variant_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Variant_id_seq" OWNER TO gramunnati;

--
-- Name: Variant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."Variant_id_seq" OWNED BY public."Variant".id;


--
-- Name: WishlistItem; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."WishlistItem" (
    id integer NOT NULL,
    "userId" integer,
    "variantId" integer,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdBy" text,
    "guestUserId" integer,
    "comboId" integer
);


ALTER TABLE public."WishlistItem" OWNER TO gramunnati;

--
-- Name: WishlistItem_id_seq; Type: SEQUENCE; Schema: public; Owner: gramunnati
--

CREATE SEQUENCE public."WishlistItem_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."WishlistItem_id_seq" OWNER TO gramunnati;

--
-- Name: WishlistItem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gramunnati
--

ALTER SEQUENCE public."WishlistItem_id_seq" OWNED BY public."WishlistItem".id;


--
-- Name: _UserAdBanners; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public."_UserAdBanners" (
    "A" integer NOT NULL,
    "B" integer NOT NULL
);


ALTER TABLE public."_UserAdBanners" OWNER TO gramunnati;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: gramunnati
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO gramunnati;

--
-- Name: AdBanner id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."AdBanner" ALTER COLUMN id SET DEFAULT nextval('public."AdBanner_id_seq"'::regclass);


--
-- Name: Address id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Address" ALTER COLUMN id SET DEFAULT nextval('public."Address_id_seq"'::regclass);


--
-- Name: Admin id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Admin" ALTER COLUMN id SET DEFAULT nextval('public."Admin_id_seq"'::regclass);


--
-- Name: BankDetail id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BankDetail" ALTER COLUMN id SET DEFAULT nextval('public."BankDetail_id_seq"'::regclass);


--
-- Name: BannerFile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BannerFile" ALTER COLUMN id SET DEFAULT nextval('public."BannerFile_id_seq"'::regclass);


--
-- Name: BuyerAddress id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BuyerAddress" ALTER COLUMN id SET DEFAULT nextval('public."BuyerAddress_id_seq"'::regclass);


--
-- Name: CartItem id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem" ALTER COLUMN id SET DEFAULT nextval('public."CartItem_id_seq"'::regclass);


--
-- Name: Combo id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Combo" ALTER COLUMN id SET DEFAULT nextval('public."Combo_id_seq"'::regclass);


--
-- Name: ComboFile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboFile" ALTER COLUMN id SET DEFAULT nextval('public."ComboFile_id_seq"'::regclass);


--
-- Name: ComboItem id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboItem" ALTER COLUMN id SET DEFAULT nextval('public."ComboItem_id_seq"'::regclass);


--
-- Name: ComboValidity id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboValidity" ALTER COLUMN id SET DEFAULT nextval('public."ComboValidity_id_seq"'::regclass);


--
-- Name: Complaint id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint" ALTER COLUMN id SET DEFAULT nextval('public."Complaint_id_seq"'::regclass);


--
-- Name: ComplaintFile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComplaintFile" ALTER COLUMN id SET DEFAULT nextval('public."ComplaintFile_id_seq"'::regclass);


--
-- Name: Crop id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Crop" ALTER COLUMN id SET DEFAULT nextval('public."Crop_id_seq"'::regclass);


--
-- Name: CropContent id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CropContent" ALTER COLUMN id SET DEFAULT nextval('public."CropContent_id_seq"'::regclass);


--
-- Name: Device id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Device" ALTER COLUMN id SET DEFAULT nextval('public."Device_id_seq"'::regclass);


--
-- Name: FAQ id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FAQ" ALTER COLUMN id SET DEFAULT nextval('public."FAQ_id_seq"'::regclass);


--
-- Name: FarmCrop id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmCrop" ALTER COLUMN id SET DEFAULT nextval('public."FarmCrop_id_seq"'::regclass);


--
-- Name: FarmDetail id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmDetail" ALTER COLUMN id SET DEFAULT nextval('public."FarmDetail_id_seq"'::regclass);


--
-- Name: GuestUser id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."GuestUser" ALTER COLUMN id SET DEFAULT nextval('public."GuestUser_id_seq"'::regclass);


--
-- Name: InternalComment id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."InternalComment" ALTER COLUMN id SET DEFAULT nextval('public."InternalComment_id_seq"'::regclass);


--
-- Name: Notification id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Notification" ALTER COLUMN id SET DEFAULT nextval('public."Notification_id_seq"'::regclass);


--
-- Name: Offer id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Offer" ALTER COLUMN id SET DEFAULT nextval('public."Offer_id_seq"'::regclass);


--
-- Name: OfferDateRange id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferDateRange" ALTER COLUMN id SET DEFAULT nextval('public."OfferDateRange_id_seq"'::regclass);


--
-- Name: OfferUsage id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferUsage" ALTER COLUMN id SET DEFAULT nextval('public."OfferUsage_id_seq"'::regclass);


--
-- Name: OperatingHours id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OperatingHours" ALTER COLUMN id SET DEFAULT nextval('public."OperatingHours_id_seq"'::regclass);


--
-- Name: Order id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Order" ALTER COLUMN id SET DEFAULT nextval('public."Order_id_seq"'::regclass);


--
-- Name: OrderItem id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderItem" ALTER COLUMN id SET DEFAULT nextval('public."OrderItem_id_seq"'::regclass);


--
-- Name: OrderStatusHistory id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderStatusHistory" ALTER COLUMN id SET DEFAULT nextval('public."OrderStatusHistory_id_seq"'::regclass);


--
-- Name: Otp id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Otp" ALTER COLUMN id SET DEFAULT nextval('public."Otp_id_seq"'::regclass);


--
-- Name: Payment id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Payment" ALTER COLUMN id SET DEFAULT nextval('public."Payment_id_seq"'::regclass);


--
-- Name: Pincode id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Pincode" ALTER COLUMN id SET DEFAULT nextval('public."Pincode_id_seq"'::regclass);


--
-- Name: Product id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Product" ALTER COLUMN id SET DEFAULT nextval('public."Product_id_seq"'::regclass);


--
-- Name: ProductCategoryMaster id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductCategoryMaster" ALTER COLUMN id SET DEFAULT nextval('public."ProductCategoryMaster_id_seq"'::regclass);


--
-- Name: ProductFile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductFile" ALTER COLUMN id SET DEFAULT nextval('public."ProductFile_id_seq"'::regclass);


--
-- Name: ProductMaster id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductMaster" ALTER COLUMN id SET DEFAULT nextval('public."ProductMaster_id_seq"'::regclass);


--
-- Name: ProductSeller id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductSeller" ALTER COLUMN id SET DEFAULT nextval('public."ProductSeller_id_seq"'::regclass);


--
-- Name: Scanner id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Scanner" ALTER COLUMN id SET DEFAULT nextval('public."Scanner_id_seq"'::regclass);


--
-- Name: SellerDocument id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerDocument" ALTER COLUMN id SET DEFAULT nextval('public."SellerDocument_id_seq"'::regclass);


--
-- Name: SellerProfile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile" ALTER COLUMN id SET DEFAULT nextval('public."SellerProfile_id_seq"'::regclass);


--
-- Name: SellerStepReview id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerStepReview" ALTER COLUMN id SET DEFAULT nextval('public."SellerStepReview_id_seq"'::regclass);


--
-- Name: ServiceSeller id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ServiceSeller" ALTER COLUMN id SET DEFAULT nextval('public."ServiceSeller_id_seq"'::regclass);


--
-- Name: StageContent id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."StageContent" ALTER COLUMN id SET DEFAULT nextval('public."StageContent_id_seq"'::regclass);


--
-- Name: TaskContent id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."TaskContent" ALTER COLUMN id SET DEFAULT nextval('public."TaskContent_id_seq"'::regclass);


--
-- Name: User id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."User" ALTER COLUMN id SET DEFAULT nextval('public."User_id_seq"'::regclass);


--
-- Name: Variant id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Variant" ALTER COLUMN id SET DEFAULT nextval('public."Variant_id_seq"'::regclass);


--
-- Name: VariantFile id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."VariantFile" ALTER COLUMN id SET DEFAULT nextval('public."VariantFile_id_seq"'::regclass);


--
-- Name: WishlistItem id; Type: DEFAULT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem" ALTER COLUMN id SET DEFAULT nextval('public."WishlistItem_id_seq"'::regclass);


--
-- Data for Name: AdBanner; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."AdBanner" (id, "startDate", "endDate", "isActive", "createdAt", "updatedAt", "deletedAt", description, header, "isDeleted", "targetAudience", status) FROM stdin;
\.
COPY public."AdBanner" (id, "startDate", "endDate", "isActive", "createdAt", "updatedAt", "deletedAt", description, header, "isDeleted", "targetAudience", status) FROM '$$PATH$$/4131.dat';

--
-- Data for Name: Address; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Address" (id, "userId", recipient_name, address_line1, address_line2, city, state, country, postal_code, phone, type, is_default, created_at, updated_at, deleted_at, district, village) FROM stdin;
\.
COPY public."Address" (id, "userId", recipient_name, address_line1, address_line2, city, state, country, postal_code, phone, type, is_default, created_at, updated_at, deleted_at, district, village) FROM '$$PATH$$/4082.dat';

--
-- Data for Name: Admin; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Admin" (id, "adminId", first_name, last_name, email, phone, selected_language, role, created_at, updated_at, deleted_at, refresh_token, password, profile_image, "tempPassword", "primaryUser", status, "isInvited") FROM stdin;
\.
COPY public."Admin" (id, "adminId", first_name, last_name, email, phone, selected_language, role, created_at, updated_at, deleted_at, refresh_token, password, profile_image, "tempPassword", "primaryUser", status, "isInvited") FROM '$$PATH$$/4103.dat';

--
-- Data for Name: BankDetail; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."BankDetail" (id, "holderName", "accountNo", ifsc, "bankName", "createdAt") FROM stdin;
\.
COPY public."BankDetail" (id, "holderName", "accountNo", ifsc, "bankName", "createdAt") FROM '$$PATH$$/4099.dat';

--
-- Data for Name: BannerFile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."BannerFile" (id, url, "adBannerId", "uploadedAt") FROM stdin;
\.
COPY public."BannerFile" (id, url, "adBannerId", "uploadedAt") FROM '$$PATH$$/4153.dat';

--
-- Data for Name: BuyerAddress; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."BuyerAddress" (id, "userId", nickname, "fullAddress", "isDefault", "createdAt", "updatedAt", latitude, longitude) FROM stdin;
\.
COPY public."BuyerAddress" (id, "userId", nickname, "fullAddress", "isDefault", "createdAt", "updatedAt", latitude, longitude) FROM '$$PATH$$/4129.dat';

--
-- Data for Name: CartItem; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."CartItem" (id, "userId", "variantId", quantity, "createdAt", "updatedAt", "guestUserId", "comboId") FROM stdin;
\.
COPY public."CartItem" (id, "userId", "variantId", quantity, "createdAt", "updatedAt", "guestUserId", "comboId") FROM '$$PATH$$/4119.dat';

--
-- Data for Name: Combo; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Combo" (id, "comboName", description, "sellerId", "totalPrice", "comboPrice", "comboPercent", "offerPrice", "isActive", "createdAt", "updatedAt", "isDeleted") FROM stdin;
\.
COPY public."Combo" (id, "comboName", description, "sellerId", "totalPrice", "comboPrice", "comboPercent", "offerPrice", "isActive", "createdAt", "updatedAt", "isDeleted") FROM '$$PATH$$/4137.dat';

--
-- Data for Name: ComboFile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ComboFile" (id, "comboId", url, "uploadedAt") FROM stdin;
\.
COPY public."ComboFile" (id, "comboId", url, "uploadedAt") FROM '$$PATH$$/4139.dat';

--
-- Data for Name: ComboItem; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ComboItem" (id, "comboId", "productId", "variantId") FROM stdin;
\.
COPY public."ComboItem" (id, "comboId", "productId", "variantId") FROM '$$PATH$$/4145.dat';

--
-- Data for Name: ComboValidity; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ComboValidity" (id, "comboId", "startDate", "endDate", "isEnabled") FROM stdin;
\.
COPY public."ComboValidity" (id, "comboId", "startDate", "endDate", "isEnabled") FROM '$$PATH$$/4141.dat';

--
-- Data for Name: Complaint; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Complaint" (id, "ticketId", "ticketCategory", "orderId", "paymentId", description, "complaintType", "assignedToId", "raisedBySeller", "sellerId", "buyerId", status, "dateRaised") FROM stdin;
\.
COPY public."Complaint" (id, "ticketId", "ticketCategory", "orderId", "paymentId", description, "complaintType", "assignedToId", "raisedBySeller", "sellerId", "buyerId", status, "dateRaised") FROM '$$PATH$$/4147.dat';

--
-- Data for Name: ComplaintFile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ComplaintFile" (id, url, "complaintId", "uploadedAt") FROM stdin;
\.
COPY public."ComplaintFile" (id, url, "complaintId", "uploadedAt") FROM '$$PATH$$/4151.dat';

--
-- Data for Name: Crop; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Crop" (id, name, image_url, created_at, updated_at, deleted_at) FROM stdin;
\.
COPY public."Crop" (id, name, image_url, created_at, updated_at, deleted_at) FROM '$$PATH$$/4084.dat';

--
-- Data for Name: CropContent; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."CropContent" (id, "cropName", "scientificName", "totalStages", "softDeleted", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy") FROM stdin;
\.
COPY public."CropContent" (id, "cropName", "scientificName", "totalStages", "softDeleted", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy") FROM '$$PATH$$/4158.dat';

--
-- Data for Name: Device; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Device" (id, "userId", "sellerId", "adminId", "fcmToken", "deviceType", "deviceModel", "isActive", "lastActiveAt") FROM stdin;
\.
COPY public."Device" (id, "userId", "sellerId", "adminId", "fcmToken", "deviceType", "deviceModel", "isActive", "lastActiveAt") FROM '$$PATH$$/4166.dat';

--
-- Data for Name: FAQ; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."FAQ" (id, question, answer, "isDeleted", "createdAt", "updatedAt", "deletedAt") FROM stdin;
\.
COPY public."FAQ" (id, question, answer, "isDeleted", "createdAt", "updatedAt", "deletedAt") FROM '$$PATH$$/4156.dat';

--
-- Data for Name: FarmCrop; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."FarmCrop" (id, "farmId", "cropId", "addedAt") FROM stdin;
\.
COPY public."FarmCrop" (id, "farmId", "cropId", "addedAt") FROM '$$PATH$$/4174.dat';

--
-- Data for Name: FarmDetail; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."FarmDetail" (id, "userId", "farmName", "gatNumber", area, "isActive", "createdAt", "updatedAt", "deletedAt") FROM stdin;
\.
COPY public."FarmDetail" (id, "userId", "farmName", "gatNumber", area, "isActive", "createdAt", "updatedAt", "deletedAt") FROM '$$PATH$$/4172.dat';

--
-- Data for Name: GuestUser; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."GuestUser" (id, device_id, selected_language, created_at, last_seen, converted_at, "userId") FROM stdin;
\.
COPY public."GuestUser" (id, device_id, selected_language, created_at, last_seen, converted_at, "userId") FROM '$$PATH$$/4087.dat';

--
-- Data for Name: InternalComment; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."InternalComment" (id, "complaintId", comment, "commentedBy", "createdAt") FROM stdin;
\.
COPY public."InternalComment" (id, "complaintId", comment, "commentedBy", "createdAt") FROM '$$PATH$$/4149.dat';

--
-- Data for Name: Notification; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Notification" (id, title, body, data, sent, "sentAt", "createdAt", "updatedAt", "userId", "sellerProfileId", "adminId", read) FROM stdin;
\.
COPY public."Notification" (id, title, body, data, sent, "sentAt", "createdAt", "updatedAt", "userId", "sellerProfileId", "adminId", read) FROM '$$PATH$$/4164.dat';

--
-- Data for Name: Offer; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Offer" (id, "offerId", title, description, "productId", "variantId", "originalPrice", "discountType", "discountValue", "offerPrice", "maxUsageLimit", "perUserLimit", "usageCount", "isActive", "isEnabled", "startAt", "endAt", "createdAt", "updatedAt", "sellerId", "isDeleted") FROM stdin;
\.
COPY public."Offer" (id, "offerId", title, description, "productId", "variantId", "originalPrice", "discountType", "discountValue", "offerPrice", "maxUsageLimit", "perUserLimit", "usageCount", "isActive", "isEnabled", "startAt", "endAt", "createdAt", "updatedAt", "sellerId", "isDeleted") FROM '$$PATH$$/4133.dat';

--
-- Data for Name: OfferDateRange; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."OfferDateRange" (id, "offerId", "startAt", "endAt", "isEnabled") FROM stdin;
\.
COPY public."OfferDateRange" (id, "offerId", "startAt", "endAt", "isEnabled") FROM '$$PATH$$/4143.dat';

--
-- Data for Name: OfferUsage; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."OfferUsage" (id, "offerId", "orderId", "usedAt") FROM stdin;
\.
COPY public."OfferUsage" (id, "offerId", "orderId", "usedAt") FROM '$$PATH$$/4135.dat';

--
-- Data for Name: OperatingHours; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."OperatingHours" (id, "profileId", "opensAt", "closesAt", day) FROM stdin;
\.
COPY public."OperatingHours" (id, "profileId", "opensAt", "closesAt", day) FROM '$$PATH$$/4101.dat';

--
-- Data for Name: Order; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Order" (id, "orderNumber", "buyerId", "sellerId", "addressId", status, "paymentStatus", "paymentMethod", "totalAmount", "createdAt", "updatedAt", "createdBy", "vatAmount", "platformFee", "shippingFee") FROM stdin;
\.
COPY public."Order" (id, "orderNumber", "buyerId", "sellerId", "addressId", status, "paymentStatus", "paymentMethod", "totalAmount", "createdAt", "updatedAt", "createdBy", "vatAmount", "platformFee", "shippingFee") FROM '$$PATH$$/4123.dat';

--
-- Data for Name: OrderItem; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."OrderItem" (id, "orderId", "variantId", quantity, price, "createdAt", "createdBy", "comboId") FROM stdin;
\.
COPY public."OrderItem" (id, "orderId", "variantId", quantity, price, "createdAt", "createdBy", "comboId") FROM '$$PATH$$/4125.dat';

--
-- Data for Name: OrderStatusHistory; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."OrderStatusHistory" (id, "orderId", status, "createdAt") FROM stdin;
\.
COPY public."OrderStatusHistory" (id, "orderId", status, "createdAt") FROM '$$PATH$$/4176.dat';

--
-- Data for Name: Otp; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Otp" (id, email, otp, "expiresAt") FROM stdin;
\.
COPY public."Otp" (id, email, otp, "expiresAt") FROM '$$PATH$$/4089.dat';

--
-- Data for Name: Payment; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Payment" (id, "orderId", amount, status, provider, "transactionId", method, "createdAt", "updatedAt", "createdBy", "adminNote", "utrNumber") FROM stdin;
\.
COPY public."Payment" (id, "orderId", amount, status, provider, "transactionId", method, "createdAt", "updatedAt", "createdBy", "adminNote", "utrNumber") FROM '$$PATH$$/4127.dat';

--
-- Data for Name: Pincode; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Pincode" (id, pincode, state, district, "isActive", "createdAt", "updatedAt") FROM stdin;
\.
COPY public."Pincode" (id, pincode, state, district, "isActive", "createdAt", "updatedAt") FROM '$$PATH$$/4115.dat';

--
-- Data for Name: Product; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Product" (id, "productName", category, status, "isActive", "sellerId", "createdAt", "updatedAt", "uploadedAt", "uploadedBy", "deactivationInfo", "rejectionInfo", "productMasterId", "productCode", "isDeleted", "multilingualDetails") FROM stdin;
\.
COPY public."Product" (id, "productName", category, status, "isActive", "sellerId", "createdAt", "updatedAt", "uploadedAt", "uploadedBy", "deactivationInfo", "rejectionInfo", "productMasterId", "productCode", "isDeleted", "multilingualDetails") FROM '$$PATH$$/4107.dat';

--
-- Data for Name: ProductCategoryMaster; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ProductCategoryMaster" (id, name, "createdAt", "updatedAt", "deletedAt") FROM stdin;
\.
COPY public."ProductCategoryMaster" (id, name, "createdAt", "updatedAt", "deletedAt") FROM '$$PATH$$/4170.dat';

--
-- Data for Name: ProductFile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ProductFile" (id, url, "productId", "uploadedAt") FROM stdin;
\.
COPY public."ProductFile" (id, url, "productId", "uploadedAt") FROM '$$PATH$$/4111.dat';

--
-- Data for Name: ProductMaster; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ProductMaster" (id, "productName", "createdAt", "updatedAt", "baseProductId") FROM stdin;
\.
COPY public."ProductMaster" (id, "productName", "createdAt", "updatedAt", "baseProductId") FROM '$$PATH$$/4117.dat';

--
-- Data for Name: ProductSeller; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ProductSeller" (id, "udyogAadhar", "gstNumber", "productCategories") FROM stdin;
\.
COPY public."ProductSeller" (id, "udyogAadhar", "gstNumber", "productCategories") FROM '$$PATH$$/4093.dat';

--
-- Data for Name: Scanner; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Scanner" (id, name, file_url, created_at, updated_at, deleted_at) FROM stdin;
\.
COPY public."Scanner" (id, name, file_url, created_at, updated_at, deleted_at) FROM '$$PATH$$/4168.dat';

--
-- Data for Name: SellerDocument; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."SellerDocument" (id, "profileId", type, url, category, "uploadedBy", name, "createdAt", size, "updatedAt", "uploadedByUserId") FROM stdin;
\.
COPY public."SellerDocument" (id, "profileId", type, url, category, "uploadedBy", name, "createdAt", size, "updatedAt", "uploadedByUserId") FROM '$$PATH$$/4097.dat';

--
-- Data for Name: SellerProfile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."SellerProfile" (id, "userId", "sellerType", "currentStep", status, remarks, "addressId", "bankDetailId", "productSellerId", "serviceSellerId", created_at, updated_at, "approvedAt", "onHoldUntil", "rejectionReason") FROM stdin;
\.
COPY public."SellerProfile" (id, "userId", "sellerType", "currentStep", status, remarks, "addressId", "bankDetailId", "productSellerId", "serviceSellerId", created_at, updated_at, "approvedAt", "onHoldUntil", "rejectionReason") FROM '$$PATH$$/4091.dat';

--
-- Data for Name: SellerStepReview; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."SellerStepReview" (id, "sellerProfileId", step, status, remark, "reviewedBy", "reviewedAt", created_at, updated_at) FROM stdin;
\.
COPY public."SellerStepReview" (id, "sellerProfileId", step, status, remark, "reviewedBy", "reviewedAt", created_at, updated_at) FROM '$$PATH$$/4105.dat';

--
-- Data for Name: ServiceSeller; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."ServiceSeller" (id, "aadhaarNumber") FROM stdin;
\.
COPY public."ServiceSeller" (id, "aadhaarNumber") FROM '$$PATH$$/4095.dat';

--
-- Data for Name: StageContent; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."StageContent" (id, "cropId", "stageNumber", "stageTitle", "approxDuration", "numberOfTasks", "softDeleted", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy") FROM stdin;
\.
COPY public."StageContent" (id, "cropId", "stageNumber", "stageTitle", "approxDuration", "numberOfTasks", "softDeleted", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy") FROM '$$PATH$$/4160.dat';

--
-- Data for Name: TaskContent; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."TaskContent" (id, "stageId", "taskTitle", "taskInstructions", "whetherCondition", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy", "softDelete") FROM stdin;
\.
COPY public."TaskContent" (id, "stageId", "taskTitle", "taskInstructions", "whetherCondition", "createdAt", "updatedAt", "lastUpdatedAt", "createdBy", "softDelete") FROM '$$PATH$$/4162.dat';

--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."User" (id, first_name, last_name, email, phone, selected_language, role, created_at, updated_at, deleted_at, refresh_token, onboarded_at, password, "isSuperAdmin", "isBlocked") FROM stdin;
\.
COPY public."User" (id, first_name, last_name, email, phone, selected_language, role, created_at, updated_at, deleted_at, refresh_token, onboarded_at, password, "isSuperAdmin", "isBlocked") FROM '$$PATH$$/4080.dat';

--
-- Data for Name: UserCrop; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."UserCrop" ("userId", "cropId", "selectedAt") FROM stdin;
\.
COPY public."UserCrop" ("userId", "cropId", "selectedAt") FROM '$$PATH$$/4085.dat';

--
-- Data for Name: Variant; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."Variant" (id, "variantName", description, stock, tags, "productId", "createdAt", "updatedAt", "isActive", status, price, "isDeleted") FROM stdin;
\.
COPY public."Variant" (id, "variantName", description, stock, tags, "productId", "createdAt", "updatedAt", "isActive", status, price, "isDeleted") FROM '$$PATH$$/4109.dat';

--
-- Data for Name: VariantFile; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."VariantFile" (id, url, "variantId", "uploadedAt") FROM stdin;
\.
COPY public."VariantFile" (id, url, "variantId", "uploadedAt") FROM '$$PATH$$/4113.dat';

--
-- Data for Name: WishlistItem; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."WishlistItem" (id, "userId", "variantId", "createdAt", "createdBy", "guestUserId", "comboId") FROM stdin;
\.
COPY public."WishlistItem" (id, "userId", "variantId", "createdAt", "createdBy", "guestUserId", "comboId") FROM '$$PATH$$/4121.dat';

--
-- Data for Name: _UserAdBanners; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public."_UserAdBanners" ("A", "B") FROM stdin;
\.
COPY public."_UserAdBanners" ("A", "B") FROM '$$PATH$$/4154.dat';

--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: gramunnati
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
\.
COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM '$$PATH$$/4078.dat';

--
-- Name: AdBanner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."AdBanner_id_seq"', 1, true);


--
-- Name: Address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Address_id_seq"', 33, true);


--
-- Name: Admin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Admin_id_seq"', 4, true);


--
-- Name: BankDetail_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."BankDetail_id_seq"', 11, true);


--
-- Name: BannerFile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."BannerFile_id_seq"', 2, true);


--
-- Name: BuyerAddress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."BuyerAddress_id_seq"', 11, true);


--
-- Name: CartItem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."CartItem_id_seq"', 56, true);


--
-- Name: ComboFile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ComboFile_id_seq"', 3, true);


--
-- Name: ComboItem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ComboItem_id_seq"', 3, true);


--
-- Name: ComboValidity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ComboValidity_id_seq"', 2, true);


--
-- Name: Combo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Combo_id_seq"', 2, true);


--
-- Name: ComplaintFile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ComplaintFile_id_seq"', 1, false);


--
-- Name: Complaint_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Complaint_id_seq"', 5, true);


--
-- Name: CropContent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."CropContent_id_seq"', 6, true);


--
-- Name: Crop_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Crop_id_seq"', 11, true);


--
-- Name: Device_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Device_id_seq"', 1, true);


--
-- Name: FAQ_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."FAQ_id_seq"', 3, true);


--
-- Name: FarmCrop_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."FarmCrop_id_seq"', 2, true);


--
-- Name: FarmDetail_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."FarmDetail_id_seq"', 1, true);


--
-- Name: GuestUser_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."GuestUser_id_seq"', 7, true);


--
-- Name: InternalComment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."InternalComment_id_seq"', 17, true);


--
-- Name: Notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Notification_id_seq"', 1, false);


--
-- Name: OfferDateRange_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."OfferDateRange_id_seq"', 1, true);


--
-- Name: OfferUsage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."OfferUsage_id_seq"', 1, false);


--
-- Name: Offer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Offer_id_seq"', 1, true);


--
-- Name: OperatingHours_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."OperatingHours_id_seq"', 74, true);


--
-- Name: OrderItem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."OrderItem_id_seq"', 27, true);


--
-- Name: OrderStatusHistory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."OrderStatusHistory_id_seq"', 36, true);


--
-- Name: Order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Order_id_seq"', 25, true);


--
-- Name: Otp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Otp_id_seq"', 1, false);


--
-- Name: Payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Payment_id_seq"', 2, true);


--
-- Name: Pincode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Pincode_id_seq"', 20, true);


--
-- Name: ProductCategoryMaster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ProductCategoryMaster_id_seq"', 44, true);


--
-- Name: ProductFile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ProductFile_id_seq"', 1, false);


--
-- Name: ProductMaster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ProductMaster_id_seq"', 4, true);


--
-- Name: ProductSeller_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ProductSeller_id_seq"', 11, true);


--
-- Name: Product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Product_id_seq"', 6, true);


--
-- Name: Scanner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Scanner_id_seq"', 1, true);


--
-- Name: SellerDocument_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."SellerDocument_id_seq"', 69, true);


--
-- Name: SellerProfile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."SellerProfile_id_seq"', 11, true);


--
-- Name: SellerStepReview_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."SellerStepReview_id_seq"', 121, true);


--
-- Name: ServiceSeller_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."ServiceSeller_id_seq"', 1, false);


--
-- Name: StageContent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."StageContent_id_seq"', 5, true);


--
-- Name: TaskContent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."TaskContent_id_seq"', 4, true);


--
-- Name: User_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."User_id_seq"', 19, true);


--
-- Name: VariantFile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."VariantFile_id_seq"', 11, true);


--
-- Name: Variant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."Variant_id_seq"', 7, true);


--
-- Name: WishlistItem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gramunnati
--

SELECT pg_catalog.setval('public."WishlistItem_id_seq"', 3, true);


--
-- Name: AdBanner AdBanner_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."AdBanner"
    ADD CONSTRAINT "AdBanner_pkey" PRIMARY KEY (id);


--
-- Name: Address Address_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Address"
    ADD CONSTRAINT "Address_pkey" PRIMARY KEY (id);


--
-- Name: Admin Admin_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Admin"
    ADD CONSTRAINT "Admin_pkey" PRIMARY KEY (id);


--
-- Name: BankDetail BankDetail_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BankDetail"
    ADD CONSTRAINT "BankDetail_pkey" PRIMARY KEY (id);


--
-- Name: BannerFile BannerFile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BannerFile"
    ADD CONSTRAINT "BannerFile_pkey" PRIMARY KEY (id);


--
-- Name: BuyerAddress BuyerAddress_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BuyerAddress"
    ADD CONSTRAINT "BuyerAddress_pkey" PRIMARY KEY (id);


--
-- Name: CartItem CartItem_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_pkey" PRIMARY KEY (id);


--
-- Name: ComboFile ComboFile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboFile"
    ADD CONSTRAINT "ComboFile_pkey" PRIMARY KEY (id);


--
-- Name: ComboItem ComboItem_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboItem"
    ADD CONSTRAINT "ComboItem_pkey" PRIMARY KEY (id);


--
-- Name: ComboValidity ComboValidity_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboValidity"
    ADD CONSTRAINT "ComboValidity_pkey" PRIMARY KEY (id);


--
-- Name: Combo Combo_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Combo"
    ADD CONSTRAINT "Combo_pkey" PRIMARY KEY (id);


--
-- Name: ComplaintFile ComplaintFile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComplaintFile"
    ADD CONSTRAINT "ComplaintFile_pkey" PRIMARY KEY (id);


--
-- Name: Complaint Complaint_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_pkey" PRIMARY KEY (id);


--
-- Name: CropContent CropContent_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CropContent"
    ADD CONSTRAINT "CropContent_pkey" PRIMARY KEY (id);


--
-- Name: Crop Crop_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Crop"
    ADD CONSTRAINT "Crop_pkey" PRIMARY KEY (id);


--
-- Name: Device Device_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Device"
    ADD CONSTRAINT "Device_pkey" PRIMARY KEY (id);


--
-- Name: FAQ FAQ_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FAQ"
    ADD CONSTRAINT "FAQ_pkey" PRIMARY KEY (id);


--
-- Name: FarmCrop FarmCrop_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmCrop"
    ADD CONSTRAINT "FarmCrop_pkey" PRIMARY KEY (id);


--
-- Name: FarmDetail FarmDetail_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmDetail"
    ADD CONSTRAINT "FarmDetail_pkey" PRIMARY KEY (id);


--
-- Name: GuestUser GuestUser_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."GuestUser"
    ADD CONSTRAINT "GuestUser_pkey" PRIMARY KEY (id);


--
-- Name: InternalComment InternalComment_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."InternalComment"
    ADD CONSTRAINT "InternalComment_pkey" PRIMARY KEY (id);


--
-- Name: Notification Notification_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_pkey" PRIMARY KEY (id);


--
-- Name: OfferDateRange OfferDateRange_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferDateRange"
    ADD CONSTRAINT "OfferDateRange_pkey" PRIMARY KEY (id);


--
-- Name: OfferUsage OfferUsage_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferUsage"
    ADD CONSTRAINT "OfferUsage_pkey" PRIMARY KEY (id);


--
-- Name: Offer Offer_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Offer"
    ADD CONSTRAINT "Offer_pkey" PRIMARY KEY (id);


--
-- Name: OperatingHours OperatingHours_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OperatingHours"
    ADD CONSTRAINT "OperatingHours_pkey" PRIMARY KEY (id);


--
-- Name: OrderItem OrderItem_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_pkey" PRIMARY KEY (id);


--
-- Name: OrderStatusHistory OrderStatusHistory_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_pkey" PRIMARY KEY (id);


--
-- Name: Order Order_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_pkey" PRIMARY KEY (id);


--
-- Name: Otp Otp_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Otp"
    ADD CONSTRAINT "Otp_pkey" PRIMARY KEY (id);


--
-- Name: Payment Payment_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_pkey" PRIMARY KEY (id);


--
-- Name: Pincode Pincode_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Pincode"
    ADD CONSTRAINT "Pincode_pkey" PRIMARY KEY (id);


--
-- Name: ProductCategoryMaster ProductCategoryMaster_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductCategoryMaster"
    ADD CONSTRAINT "ProductCategoryMaster_pkey" PRIMARY KEY (id);


--
-- Name: ProductFile ProductFile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductFile"
    ADD CONSTRAINT "ProductFile_pkey" PRIMARY KEY (id);


--
-- Name: ProductMaster ProductMaster_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductMaster"
    ADD CONSTRAINT "ProductMaster_pkey" PRIMARY KEY (id);


--
-- Name: ProductSeller ProductSeller_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductSeller"
    ADD CONSTRAINT "ProductSeller_pkey" PRIMARY KEY (id);


--
-- Name: Product Product_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY (id);


--
-- Name: Scanner Scanner_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Scanner"
    ADD CONSTRAINT "Scanner_pkey" PRIMARY KEY (id);


--
-- Name: SellerDocument SellerDocument_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerDocument"
    ADD CONSTRAINT "SellerDocument_pkey" PRIMARY KEY (id);


--
-- Name: SellerProfile SellerProfile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_pkey" PRIMARY KEY (id);


--
-- Name: SellerStepReview SellerStepReview_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerStepReview"
    ADD CONSTRAINT "SellerStepReview_pkey" PRIMARY KEY (id);


--
-- Name: ServiceSeller ServiceSeller_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ServiceSeller"
    ADD CONSTRAINT "ServiceSeller_pkey" PRIMARY KEY (id);


--
-- Name: StageContent StageContent_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."StageContent"
    ADD CONSTRAINT "StageContent_pkey" PRIMARY KEY (id);


--
-- Name: TaskContent TaskContent_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."TaskContent"
    ADD CONSTRAINT "TaskContent_pkey" PRIMARY KEY (id);


--
-- Name: UserCrop UserCrop_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."UserCrop"
    ADD CONSTRAINT "UserCrop_pkey" PRIMARY KEY ("userId", "cropId");


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: VariantFile VariantFile_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."VariantFile"
    ADD CONSTRAINT "VariantFile_pkey" PRIMARY KEY (id);


--
-- Name: Variant Variant_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Variant"
    ADD CONSTRAINT "Variant_pkey" PRIMARY KEY (id);


--
-- Name: WishlistItem WishlistItem_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_pkey" PRIMARY KEY (id);


--
-- Name: _UserAdBanners _UserAdBanners_AB_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."_UserAdBanners"
    ADD CONSTRAINT "_UserAdBanners_AB_pkey" PRIMARY KEY ("A", "B");


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Admin_email_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Admin_email_key" ON public."Admin" USING btree (email);


--
-- Name: Admin_phone_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Admin_phone_key" ON public."Admin" USING btree (phone);


--
-- Name: BankDetail_accountNo_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "BankDetail_accountNo_key" ON public."BankDetail" USING btree ("accountNo");


--
-- Name: CartItem_comboId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "CartItem_comboId_idx" ON public."CartItem" USING btree ("comboId");


--
-- Name: CartItem_guestUserId_comboId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "CartItem_guestUserId_comboId_key" ON public."CartItem" USING btree ("guestUserId", "comboId");


--
-- Name: CartItem_guestUserId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "CartItem_guestUserId_idx" ON public."CartItem" USING btree ("guestUserId");


--
-- Name: CartItem_guestUserId_variantId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "CartItem_guestUserId_variantId_key" ON public."CartItem" USING btree ("guestUserId", "variantId");


--
-- Name: CartItem_userId_comboId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "CartItem_userId_comboId_key" ON public."CartItem" USING btree ("userId", "comboId");


--
-- Name: CartItem_userId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "CartItem_userId_idx" ON public."CartItem" USING btree ("userId");


--
-- Name: CartItem_userId_variantId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "CartItem_userId_variantId_key" ON public."CartItem" USING btree ("userId", "variantId");


--
-- Name: CartItem_variantId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "CartItem_variantId_idx" ON public."CartItem" USING btree ("variantId");


--
-- Name: ComboItem_comboId_productId_variantId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ComboItem_comboId_productId_variantId_key" ON public."ComboItem" USING btree ("comboId", "productId", "variantId");


--
-- Name: Complaint_ticketId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Complaint_ticketId_key" ON public."Complaint" USING btree ("ticketId");


--
-- Name: CropContent_softDeleted_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "CropContent_softDeleted_idx" ON public."CropContent" USING btree ("softDeleted");


--
-- Name: Crop_name_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Crop_name_key" ON public."Crop" USING btree (name);


--
-- Name: Device_fcmToken_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Device_fcmToken_key" ON public."Device" USING btree ("fcmToken");


--
-- Name: FarmCrop_cropId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "FarmCrop_cropId_idx" ON public."FarmCrop" USING btree ("cropId");


--
-- Name: FarmCrop_farmId_cropId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "FarmCrop_farmId_cropId_key" ON public."FarmCrop" USING btree ("farmId", "cropId");


--
-- Name: FarmCrop_farmId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "FarmCrop_farmId_idx" ON public."FarmCrop" USING btree ("farmId");


--
-- Name: FarmDetail_userId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "FarmDetail_userId_idx" ON public."FarmDetail" USING btree ("userId");


--
-- Name: GuestUser_userId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "GuestUser_userId_key" ON public."GuestUser" USING btree ("userId");


--
-- Name: OfferDateRange_offerId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "OfferDateRange_offerId_idx" ON public."OfferDateRange" USING btree ("offerId");


--
-- Name: Offer_offerId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Offer_offerId_key" ON public."Offer" USING btree ("offerId");


--
-- Name: OperatingHours_profileId_day_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "OperatingHours_profileId_day_key" ON public."OperatingHours" USING btree ("profileId", day);


--
-- Name: OrderItem_comboId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "OrderItem_comboId_idx" ON public."OrderItem" USING btree ("comboId");


--
-- Name: OrderItem_variantId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "OrderItem_variantId_idx" ON public."OrderItem" USING btree ("variantId");


--
-- Name: OrderStatusHistory_orderId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "OrderStatusHistory_orderId_idx" ON public."OrderStatusHistory" USING btree ("orderId");


--
-- Name: Order_orderNumber_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Order_orderNumber_key" ON public."Order" USING btree ("orderNumber");


--
-- Name: Otp_email_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Otp_email_key" ON public."Otp" USING btree (email);


--
-- Name: Payment_orderId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Payment_orderId_key" ON public."Payment" USING btree ("orderId");


--
-- Name: Payment_transactionId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Payment_transactionId_key" ON public."Payment" USING btree ("transactionId");


--
-- Name: Pincode_pincode_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Pincode_pincode_key" ON public."Pincode" USING btree (pincode);


--
-- Name: ProductCategoryMaster_name_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ProductCategoryMaster_name_key" ON public."ProductCategoryMaster" USING btree (name);


--
-- Name: ProductMaster_baseProductId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ProductMaster_baseProductId_key" ON public."ProductMaster" USING btree ("baseProductId");


--
-- Name: ProductSeller_gstNumber_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ProductSeller_gstNumber_key" ON public."ProductSeller" USING btree ("gstNumber");


--
-- Name: ProductSeller_udyogAadhar_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ProductSeller_udyogAadhar_key" ON public."ProductSeller" USING btree ("udyogAadhar");


--
-- Name: Scanner_name_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "Scanner_name_key" ON public."Scanner" USING btree (name);


--
-- Name: SellerProfile_addressId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "SellerProfile_addressId_key" ON public."SellerProfile" USING btree ("addressId");


--
-- Name: SellerProfile_bankDetailId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "SellerProfile_bankDetailId_key" ON public."SellerProfile" USING btree ("bankDetailId");


--
-- Name: SellerProfile_productSellerId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "SellerProfile_productSellerId_key" ON public."SellerProfile" USING btree ("productSellerId");


--
-- Name: SellerProfile_serviceSellerId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "SellerProfile_serviceSellerId_key" ON public."SellerProfile" USING btree ("serviceSellerId");


--
-- Name: SellerProfile_userId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "SellerProfile_userId_key" ON public."SellerProfile" USING btree ("userId");


--
-- Name: ServiceSeller_aadhaarNumber_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "ServiceSeller_aadhaarNumber_key" ON public."ServiceSeller" USING btree ("aadhaarNumber");


--
-- Name: StageContent_cropId_stageNumber_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "StageContent_cropId_stageNumber_key" ON public."StageContent" USING btree ("cropId", "stageNumber");


--
-- Name: StageContent_softDeleted_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "StageContent_softDeleted_idx" ON public."StageContent" USING btree ("softDeleted");


--
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- Name: User_phone_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "User_phone_key" ON public."User" USING btree (phone);


--
-- Name: WishlistItem_comboId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "WishlistItem_comboId_idx" ON public."WishlistItem" USING btree ("comboId");


--
-- Name: WishlistItem_guestUserId_comboId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "WishlistItem_guestUserId_comboId_key" ON public."WishlistItem" USING btree ("guestUserId", "comboId");


--
-- Name: WishlistItem_guestUserId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "WishlistItem_guestUserId_idx" ON public."WishlistItem" USING btree ("guestUserId");


--
-- Name: WishlistItem_guestUserId_variantId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "WishlistItem_guestUserId_variantId_key" ON public."WishlistItem" USING btree ("guestUserId", "variantId");


--
-- Name: WishlistItem_userId_comboId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "WishlistItem_userId_comboId_key" ON public."WishlistItem" USING btree ("userId", "comboId");


--
-- Name: WishlistItem_userId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "WishlistItem_userId_idx" ON public."WishlistItem" USING btree ("userId");


--
-- Name: WishlistItem_userId_variantId_key; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE UNIQUE INDEX "WishlistItem_userId_variantId_key" ON public."WishlistItem" USING btree ("userId", "variantId");


--
-- Name: WishlistItem_variantId_idx; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "WishlistItem_variantId_idx" ON public."WishlistItem" USING btree ("variantId");


--
-- Name: _UserAdBanners_B_index; Type: INDEX; Schema: public; Owner: gramunnati
--

CREATE INDEX "_UserAdBanners_B_index" ON public."_UserAdBanners" USING btree ("B");


--
-- Name: Address Address_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Address"
    ADD CONSTRAINT "Address_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: BannerFile BannerFile_adBannerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BannerFile"
    ADD CONSTRAINT "BannerFile_adBannerId_fkey" FOREIGN KEY ("adBannerId") REFERENCES public."AdBanner"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: BuyerAddress BuyerAddress_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."BuyerAddress"
    ADD CONSTRAINT "BuyerAddress_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: CartItem CartItem_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: CartItem CartItem_guestUserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_guestUserId_fkey" FOREIGN KEY ("guestUserId") REFERENCES public."GuestUser"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: CartItem CartItem_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: CartItem CartItem_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: ComboFile ComboFile_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboFile"
    ADD CONSTRAINT "ComboFile_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: ComboItem ComboItem_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboItem"
    ADD CONSTRAINT "ComboItem_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: ComboItem ComboItem_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboItem"
    ADD CONSTRAINT "ComboItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: ComboItem ComboItem_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboItem"
    ADD CONSTRAINT "ComboItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: ComboValidity ComboValidity_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComboValidity"
    ADD CONSTRAINT "ComboValidity_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Combo Combo_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Combo"
    ADD CONSTRAINT "Combo_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: ComplaintFile ComplaintFile_complaintId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ComplaintFile"
    ADD CONSTRAINT "ComplaintFile_complaintId_fkey" FOREIGN KEY ("complaintId") REFERENCES public."Complaint"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Complaint Complaint_assignedToId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_assignedToId_fkey" FOREIGN KEY ("assignedToId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Complaint Complaint_buyerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Complaint Complaint_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Complaint Complaint_paymentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_paymentId_fkey" FOREIGN KEY ("paymentId") REFERENCES public."Payment"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Complaint Complaint_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Complaint"
    ADD CONSTRAINT "Complaint_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Device Device_adminId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Device"
    ADD CONSTRAINT "Device_adminId_fkey" FOREIGN KEY ("adminId") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Device Device_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Device"
    ADD CONSTRAINT "Device_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Device Device_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Device"
    ADD CONSTRAINT "Device_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: FarmCrop FarmCrop_cropId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmCrop"
    ADD CONSTRAINT "FarmCrop_cropId_fkey" FOREIGN KEY ("cropId") REFERENCES public."Crop"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: FarmCrop FarmCrop_farmId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmCrop"
    ADD CONSTRAINT "FarmCrop_farmId_fkey" FOREIGN KEY ("farmId") REFERENCES public."FarmDetail"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: FarmDetail FarmDetail_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."FarmDetail"
    ADD CONSTRAINT "FarmDetail_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: GuestUser GuestUser_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."GuestUser"
    ADD CONSTRAINT "GuestUser_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: InternalComment InternalComment_commentedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."InternalComment"
    ADD CONSTRAINT "InternalComment_commentedBy_fkey" FOREIGN KEY ("commentedBy") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: InternalComment InternalComment_complaintId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."InternalComment"
    ADD CONSTRAINT "InternalComment_complaintId_fkey" FOREIGN KEY ("complaintId") REFERENCES public."Complaint"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Notification Notification_adminId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_adminId_fkey" FOREIGN KEY ("adminId") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Notification Notification_sellerProfileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_sellerProfileId_fkey" FOREIGN KEY ("sellerProfileId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Notification Notification_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: OfferDateRange OfferDateRange_offerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferDateRange"
    ADD CONSTRAINT "OfferDateRange_offerId_fkey" FOREIGN KEY ("offerId") REFERENCES public."Offer"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OfferUsage OfferUsage_offerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferUsage"
    ADD CONSTRAINT "OfferUsage_offerId_fkey" FOREIGN KEY ("offerId") REFERENCES public."Offer"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OfferUsage OfferUsage_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OfferUsage"
    ADD CONSTRAINT "OfferUsage_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Offer Offer_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Offer"
    ADD CONSTRAINT "Offer_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Offer Offer_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Offer"
    ADD CONSTRAINT "Offer_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Offer Offer_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Offer"
    ADD CONSTRAINT "Offer_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: OperatingHours OperatingHours_profileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OperatingHours"
    ADD CONSTRAINT "OperatingHours_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OrderItem OrderItem_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: OrderItem OrderItem_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: OrderItem OrderItem_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: OrderStatusHistory OrderStatusHistory_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Order Order_addressId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_addressId_fkey" FOREIGN KEY ("addressId") REFERENCES public."Address"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Order Order_buyerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_buyerId_fkey" FOREIGN KEY ("buyerId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Order Order_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Payment Payment_orderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Payment"
    ADD CONSTRAINT "Payment_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: ProductFile ProductFile_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductFile"
    ADD CONSTRAINT "ProductFile_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: ProductMaster ProductMaster_baseProductId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."ProductMaster"
    ADD CONSTRAINT "ProductMaster_baseProductId_fkey" FOREIGN KEY ("baseProductId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Product Product_productMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_productMasterId_fkey" FOREIGN KEY ("productMasterId") REFERENCES public."ProductMaster"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Product Product_sellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_sellerId_fkey" FOREIGN KEY ("sellerId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: SellerDocument SellerDocument_profileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerDocument"
    ADD CONSTRAINT "SellerDocument_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerDocument SellerDocument_uploadedByUserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerDocument"
    ADD CONSTRAINT "SellerDocument_uploadedByUserId_fkey" FOREIGN KEY ("uploadedByUserId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerDocument SellerDocument_uploadedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerDocument"
    ADD CONSTRAINT "SellerDocument_uploadedBy_fkey" FOREIGN KEY ("uploadedBy") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerProfile SellerProfile_addressId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_addressId_fkey" FOREIGN KEY ("addressId") REFERENCES public."Address"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerProfile SellerProfile_bankDetailId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_bankDetailId_fkey" FOREIGN KEY ("bankDetailId") REFERENCES public."BankDetail"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerProfile SellerProfile_productSellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_productSellerId_fkey" FOREIGN KEY ("productSellerId") REFERENCES public."ProductSeller"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerProfile SellerProfile_serviceSellerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_serviceSellerId_fkey" FOREIGN KEY ("serviceSellerId") REFERENCES public."ServiceSeller"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerProfile SellerProfile_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerProfile"
    ADD CONSTRAINT "SellerProfile_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: SellerStepReview SellerStepReview_reviewedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerStepReview"
    ADD CONSTRAINT "SellerStepReview_reviewedBy_fkey" FOREIGN KEY ("reviewedBy") REFERENCES public."Admin"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: SellerStepReview SellerStepReview_sellerProfileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."SellerStepReview"
    ADD CONSTRAINT "SellerStepReview_sellerProfileId_fkey" FOREIGN KEY ("sellerProfileId") REFERENCES public."SellerProfile"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: StageContent StageContent_cropId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."StageContent"
    ADD CONSTRAINT "StageContent_cropId_fkey" FOREIGN KEY ("cropId") REFERENCES public."CropContent"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: TaskContent TaskContent_stageId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."TaskContent"
    ADD CONSTRAINT "TaskContent_stageId_fkey" FOREIGN KEY ("stageId") REFERENCES public."StageContent"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: UserCrop UserCrop_cropId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."UserCrop"
    ADD CONSTRAINT "UserCrop_cropId_fkey" FOREIGN KEY ("cropId") REFERENCES public."Crop"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: UserCrop UserCrop_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."UserCrop"
    ADD CONSTRAINT "UserCrop_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: VariantFile VariantFile_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."VariantFile"
    ADD CONSTRAINT "VariantFile_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Variant Variant_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."Variant"
    ADD CONSTRAINT "Variant_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: WishlistItem WishlistItem_comboId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_comboId_fkey" FOREIGN KEY ("comboId") REFERENCES public."Combo"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: WishlistItem WishlistItem_guestUserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_guestUserId_fkey" FOREIGN KEY ("guestUserId") REFERENCES public."GuestUser"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: WishlistItem WishlistItem_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: WishlistItem WishlistItem_variantId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."Variant"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: _UserAdBanners _UserAdBanners_A_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."_UserAdBanners"
    ADD CONSTRAINT "_UserAdBanners_A_fkey" FOREIGN KEY ("A") REFERENCES public."AdBanner"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: _UserAdBanners _UserAdBanners_B_fkey; Type: FK CONSTRAINT; Schema: public; Owner: gramunnati
--

ALTER TABLE ONLY public."_UserAdBanners"
    ADD CONSTRAINT "_UserAdBanners_B_fkey" FOREIGN KEY ("B") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: gramunnati
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


--
-- PostgreSQL database dump complete
--

