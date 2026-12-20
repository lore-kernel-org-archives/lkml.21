Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751633;
	b=ikDDNqH+903xybPsvrOaLt/I3AR2Vvn/RdhejH+VnaJqvkS2ZkjJ7IFRUTiZyED4hqS+
	 CI783jGhIiiXbhansgsBDlqO/0VH53Pyqn7x/uMl1+gBxi93SNwVG9M5DZxkv+vxtgAIw
	 D91bPtoNiIeHG8UCIbBPdjNg/Qb6GoGENCPj2NxH1lR7pvxcKu70qbswSWtf3E8b7vRdv
	 UL9YNMruccENOOoztppMFtJqingcevhzVhLBvw6DvEhkDichtQSG0AvS3izWsTukuI70F
	 aQg4pYFi9q4C35fFZOVfL4UlWITmRWHoFvCqs4d0wf8pcnnO+h0Zt2ACaOL8b812trw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
	b=CQZXhkaSMe7XFG1/zDba58JfT//mbJiTdPkOAFMmKxbQaXcnvxdwHh4PeF/Ww9gjGRZ9
	 JMpGq51rZdyJ70/90wZ04hXHpgf8kESsWbKd4NJazfjfuPano4x7kJwdYHaO0ap1hpwiz
	 QOK7whJl1sUxcmlXyztQahY/VTFeVFB1qO2DogFULRhsKSBjh/APEP4MNIMg5YruHMrQl
	 zKR2B8dq5IAec2f8De+JRzqoNy2MHzfcZTDzayvJDMD8GsnuXR4A+47DQXl5evIbsuxiF
	 8udCYvkGqR6VGXOwft66P/f7LKEgDXGfLWJLhJvHA4pb3m3yMX6TVCy7s1vmSx8xlYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tFHk9/MU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FB5606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFHk9/MU
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso7786517b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751632; cv=none;
        d=google.com; s=arc-20260327;
        b=YQW4QG0Ncgu1WjBhlKgIrUOvsYOAn/eXbCaDJHAsg1C72ar8AFj8+IVDzWEL2PW8bY
         fw2Y20nmeFOWqrFIfyQGq2BDlQue9Z+ykAiI1Ms2rLzDj1WU2riNpBW6kP2k3XRtEhfG
         /NH8WgtqkX8w27As7GMny3uzShPxsvIJBhhpzafPAp1hk3Y7fl6Pj6O0tF2CxIYyfNTc
         VGBQn7Tws3JJilWDP5TRLFHPSiFcm8uTLIj/Pu3+KPb05T2DxUjyp7Y5N5EDzhCsc48k
         eBqJMpovukj7gFxp/COap/I98Nuxwgu2WW/tWuph04EqYOlmqGBD2XU/u+7KY21p0CHE
         uM1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        fh=JI94AT0HWW/WilNhsRcbrXvD5QM+K9/gC7KCBclMcdo=;
        b=JdDZf0Y+HAvqy0ur7MrEfCaIuyjeaLVEYdsX2JhB/PdwGLldOpIyoDY/zVR8UtwH//
         leok9gwkU/FTz406/CTdLZ90MPDdEYk8emDlueBbbHgp0N1P0qzzfetY9qn6TVOo4pnh
         QPOwYnZEdbjuoEOE1G6k4hh3MZK7u8dAr9iR6mQJhvXrYmOlQE2dr/NBAkNHmqrASz7q
         /2mda3VVmlL6VEQHHWesXGMwSBebsIELPzmXByprU0CZPrJmiXC5cyh1b5t2J07t2/9k
         lVxDN9as4l8MwTgqhp/7JDSW34I5O9mEHBAOeL4YrmoU8SCTWErzz1LfEnp7+5VuH8MS
         tt1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751632; x=1798356432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=tFHk9/MUK2ctkEngWZip71dC5/aNQhhIhk0HMQcbJNcvyz54ah4lW/ScuzahjmXMAg
         6mMOuERSyDw/LCaDYcWMk9DwQZKXDVmkvOTQZG1BOts2Ko563K7WHKRT7YE3ChnJjcPR
         45GexDN49gAgQaRsMuyGQxX0Y1S+qqx0rrV3vRiFGxAcgm4Tw3WMiLXy+o2ZtnOluoZ2
         ko6ceZzhRCUoLHOc8Rflzc7Rk3Fx9kFS/wEjJzhxMM9I4KEknZji5wRjuUaqjETaGTnc
         bjkK4nz5Yj2HjfDaPtjJSq6xusyfJKqq20oxNaCFmz9vnN4V6Poq/GOLGo74ThPoKE2v
         Snyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751632; x=1798356432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=ZhxZPDTywXULRTUynVEgtURRRPLKMcLZQdS/7uLBJKZQ21uDR8pxB3GOmo+UYtxjSL
         nlo51ENYauUw5gCytiBSSBFYlzJXZm6fuyVDEFyubgEcJATOdbyNJSpBjCM1+ZPk4x0a
         AZJOCUHpQ68gXB7SPcEZLWnpEg/AhL9BNaqcYNOalgXjEybCDEObG3V5uaNbID7NdDSf
         P8Oo867Qdcs2bGsyLMGOE79cztCCdzrdGSSPNv83bqa+IsVBZNgYntt8aomRV3RlDX/V
         AfDeTgDRkHtO+U2t/oJrAyAGWEDUPRc0IOX1aIqt9FogUGHhz7021c9BbvGj+Ma0A3xr
         rUOA==
X-Forwarded-Encrypted: i=1; AL+hErG1/jqyeMl5fs7KtffRF2/fQdLXhwsmy/16+60X9pKsPB/zDgc+/dG2rQrcaCIbpDp5lkHCRwiCL7Qu4AQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBZx7AF1RdifspjAiWr3s2BrfxDSDDILRZ4U3W2kGGogftj8iz
	Z9VNTIMHKN+4G9NbcldO2r6E0tVlcp/LzeMdCUwpiD5OS39mB/htPkb2DlwQ8pLdBPwcHxUfszA
	YCvkk1xXXKU14F9Jo8lmFKIZdHXJQSDo=
X-Gm-Gg: AZFdTZet9fqFSqegWgYaW+c3SQN0q9Fm11FaizxC6csEcGsWUGlz3pOtnK6pcfjBYP8
	qZ1vTthzXU86/YuRFIhh42aqOO7OXvVKf3S6LBw7SLc31NxVFRMeFvHMs7n07VtqdeE2m1fKUmN
	01M9CaEtS7MoUGpASlkuOMK510rw5svxW0ei35H1VfjdHM4XB3qxfBMLisDyVeEWtdMjIVeuMPG
	yMF7hSyEwJQ9b736lWtn5EWMdnGipY3hZ093sSjOCcok2+/xbptSQKolNzk4YDyQb+6AamZ347Z
	ikGRS+93bbqYcOCCg0qp+pWWss6cH8VZdydubX1Do+/gQ8FMwWwnw4uHjhr1uVEDjK6SczMfydM
	wV+q07lWosnhk/Za+u9Ceee9h5iWM+WAHqHUIIeUddsMrR11NL9ndDMAmGiQ=
X-Received: by 2002:a05:690c:6607:b0:8b7:5d38:1f18 with SMTP id
 00721157ae682-8b8e33db3admr12999007b3.61.1797751632446; Sat, 19 Dec 2026
 23:27:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082233.735061-1-l1za0.sec@gmail.com> <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
In-Reply-To: <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:27:00 +0800
X-Gm-Features: Aa3M54rm0sbr308trkE8UC6B3jklkSoOiSQ22TEzhFD1qujVmt1fggCr1flaLts
Message-ID: <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Setting ratelimit flags after every rejected request clears the interna=
l
> > initialization flag and replenishes the budget on the next call. Set th=
e
> > message flag in the initializer to preserve the active rate window.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>
> Queued up in efi/next, thanks.
>
> > ---
> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> > --- a/fs/efivarfs/super.c
> > +++ b/fs/efivarfs/super.c
> > @@ -96,12 +96,13 @@
> >       storage_space =3D remaining_space =3D 0;
> >       if (!sfi->mount_opts.nostatfs &&
> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INF=
O)) {
> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> > +             static struct ratelimit_state _rs =3D
> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> > +                                                RATELIMIT_MSG_ON_RELEA=
SE);
> >               static u64 storage, remaining;
> >               static DEFINE_SPINLOCK(lock);
> >
> >               if (!__ratelimit(&_rs)) {
> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEAS=
E);
> >
> >                       spin_lock(&lock);
> >                       storage_space =3D storage;
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
