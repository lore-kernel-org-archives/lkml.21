Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132422;
	b=vh7Ocl7POwAgfrQ4sjHdN6F/X4PtLpAesTWb7evJNNiYxOh3g0HQh2MYAGyAJDv8hw/e
	 oYAHIQX6xpBUyn1U1TEStB5DZ0ZcDJPgjl8/cKDv/M5qNThjg88L3xHB+/Re/CsT47OqM
	 94xl0Mx9+aj6TYHe1wVNF3+mN1voxM6HZq2L6TbJuxaAY7caz9EBNwV/b4i8bpGpxiUBh
	 b+rrpe1fywhwal/+ynYmP8dE+t/Yygw6qqhb0XC4vjdotSm0Z5CZmDqxaU6SB4pI4Mss0
	 1y9u4iCfP5wCJBlHQgYjN81SmyP2BKSp8De1GT5MgrdX8QITMJAJOvmfX6yShXm8cPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2YX0sNTtxr8707ZvJgcaYyIKyi3C3oCBBVaMX0rPyMg=;
	b=C01Mk9XEmQ0wcJKsco8ayIOg84CoWMXKvbHX2RtYlCbD2HV9ukJyyP9by20j0ink0nV3
	 28QiX1PpVOkgINcYdCd9JOc8lMA/3ojZ3AToHvzSW5Yo4glb++b4nrxeJYi5tzYD+yNhy
	 TxpndPd7VaniGyDhpvU5qwuzEg+cHYVJP7eoHDUnxhzUoNrRk1Ik/RlkREmW0qgchV3wU
	 kik+lwm3AEaj1sGMiBJOig+fNf8n6PoIcvsZWvVo7JR1DJp6Sr41o3p5zMuXVJZQGf/gD
	 WTzF+l67j5GHP9tt2hcg0pr3Is0hgga0+Dt9NnzB+tWMejAzWdq2fHomMIR8jFOt2mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDcpGjJB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB27606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB27606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDcpGjJB
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92116a3ef3cso134131146d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132421; cv=none;
        d=google.com; s=arc-20260327;
        b=eSjgYBff5zd7kHsjSg+xqG656XvkHCeiVbP4KSDYbhnb4jNhBv+sRfOOnfHSIQllJa
         36kkvUg1/YHwksDmC9CRJlzcY/Kwh8lQpXNHe0LWvIAa1QqRlQyR+5xvkMbizR2UCQgj
         XUlcPqFNOHnviCgvpp5U1+KDEP7ag3d02l28ATAosP79nt8FRvOglPsvL2acqpvCHM3C
         FukPi2l97TYKWVlQbM63cqYApN//Sh5k3wAwl5kekAnrs5iBF8pzM10/slHAGRwvopdQ
         HTeUAHGEe6Iqkviguvk/JyHYgz2jNl4mQrzQAF259jo131tMIdvLnRnnCcKaKksVo3Ai
         11Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2YX0sNTtxr8707ZvJgcaYyIKyi3C3oCBBVaMX0rPyMg=;
        fh=jLN1q1eJxJlMgfzqWkvQP/FTGipR9n23rWsU5u77k5g=;
        b=XvtahQ01EZgxqACLESEL5Ls75gd/hpJqnWfTJJdzIJ4eQ05tMdVokEBMGAPIV9VWny
         9ZqFdykXDXGwSQazOfq9+NVDIHOk8L33EiMsR0khiAIRPImrh+WAlmHuegDISS2Miivk
         hnreu0ifPjmaIFGVqjHtJsKFvfupWdU0z5MlkkpfDyvGO9PrLZlb9V/sReEYdq7Z1UeZ
         rHY9cLhf0h+MCDQlb9gdmxp2UpTVXG7Sc4AfAP0WKpbms92znbVmP8U1Qr1hGPxf5vSj
         TT+qZCCHYNImMxGflD+MyWbDrEVMKNeezePgreTgrtr694ULnabvyep7k3nGdX90E4Wv
         Lv9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132421; x=1796737221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2YX0sNTtxr8707ZvJgcaYyIKyi3C3oCBBVaMX0rPyMg=;
        b=eDcpGjJB0j14NPC3qjJdYgVcDHTJcC8pSLjXjohbQT9KFN3TbOSYFLodkLA9uy9fn7
         h0Kqq2HaTRblf2VvSytjP+QGNPY8OcgNxmswaPu0ipcgPuFl/kWTbaPX5bx9/e2AYcEp
         t9Hgi8OwtvKagPSblQb+Zgs3uehye9CYb2rFkY0ZR+/1QjBycs2UptJKz65dg6Yxd1VQ
         3p0qJDLfAa0+4o1SK3Omb2M2PuW/Z2dI0LnRS7Y5SIsxCpfjl8ZR9BwOWmdbOtC2PMny
         XNN+Z+MH7URUmgM6liBiGvspmmZbKf/s3W6HIiTaZHOvVLi3asPCF7PGx9sscLOoMTSm
         bFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132421; x=1796737221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YX0sNTtxr8707ZvJgcaYyIKyi3C3oCBBVaMX0rPyMg=;
        b=IzWiC0h54fBzuAYuh9YMnCsYi/lwGGhC7H9oESQ2ambcNsbZZBWdOlvG0ucXcWsGjU
         643AgEvAjqzid8DYfdouicSmqiR13hRDNN46+6XIsXPI3nyfBaPyOF5WLom4KYu6QMKg
         L/1QUtzqqFSdw8HLX7H87JwSI8GgO2oWrtPJxT1j6u1//07Anmz4tvTCWSvemYVmFW5j
         JwKCDZHtdGM2vOadaXfnCXWENAICbxHkjHF4e2ZfKmZiAsNLeWeToCCaiLujDMxcObsW
         M1gddFBaB95LZQXN6TcgdovAdsdO9auSmlGrSm+wvvyZbUMS93mVvqZA3cZbjq6kGe/V
         /VFw==
X-Forwarded-Encrypted: i=1; AL+hErEBOJmWe6YTpOwJavUjUK2WCgUJB+ZDbQM3E/Nh22T9Bltfa4GaQ+JJjRm0GRM2xUwAyfnbwxDYnAazhtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lmKGYYxQjWZsXFvNWFK4LfPWPR3wcReCdHLKbDKW6u1oHNvQa
	J6UIX2jEcU7dOYE4zt3gtuI/zFiZyOnI0gwGwS5zr4HHcbawLpsepJr5UfCHfOd4Iz6A5q1BHXV
	esjG07dZmyfdxfhRCtglniGUE7eAKXh8=
X-Gm-Gg: AZFdTZfuIfHl9zYoILvHZK+1wB4klIvlOnjDJwptDlKtJmxg4Ea5Ouiyc6+60mdP5yh
	LPUAjWyFEcjqGJ8FPZg5eCParhXBUWncq3fCcwaQ3OWkQf5z9XKZYXsKHMRCiUWn0lEBvMcQXeT
	M4fgJBVaI9PgksDMHzgTh3T80k1spd5l8rCIhsppUVVsZqwsuU87M1dBMDBsCcFG3U4G7Oce3LR
	K/s31Lkgs5Nl1OvDjoyHKfz6qO5WH9P7uYTe7cfum17wLz1fTb6Dv1wUEQyGarPFa35xyQEJaOW
	1ggqGZ7f1x8foGRN5zmxeMH/Xfqx7SO99H6KcvW/AlvhvTt0Vyvl4PIN9MvNohkHzfuxpEygmEK
	7Vo3Nbgf2AsC4W8ylvgY5hVP0eXOsmyZJ2iry6w==
X-Received: by 2002:a05:6214:226b:b0:91f:191c:91f0 with SMTP id
 6a1803df08f44-92134b88eb0mr651705156d6.23.1796132420625; Tue, 01 Dec 2026
 05:40:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130065719.174405-1-east.moutain.yang@gmail.com> <878a4116-b723-44a0-b73d-4e0b42656427@intel.com>
In-Reply-To: <878a4116-b723-44a0-b73d-4e0b42656427@intel.com>
From: Wencheng Yang <east.moutain.yang@gmail.com>
Date: Tue, 1 Dec 2026 21:40:08 +0800
X-Gm-Features: Aa3M54oRq533Wsvx2xyeZm0-N0ZEABFG_aR-891dC_s_vunp3RL2M4KUKUZWm04
Message-ID: <CALrP2iWN2rLSOvJjAnOHvnzF0RvDqmWOKEFiOsKUaCin+s0SHQ@mail.gmail.com>
Subject: Re: [PATCH] x86/mm: Allow clflush_cache_range() to flush large ranges
To: Dave Hansen <dave.hansen@intel.com>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>, Vishal Moola <vishal.moola@gmail.com>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Coiby Xu <coiby.xu@gmail.com>, 
	Arjan van de Ven <arjan@linux.intel.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. In my driver, I call clflush_cache_range() with a size greater than 4 =
GiB,
which causes the size argument to be truncated and only part of the intende=
d
 range to be flushed.

I don't see a reason why this API should limit the size to less than 4 GiB,
as flushing a memory range larger than 4 GiB is also a valid use case.

Thanks.

On Mon, Nov 30, 2026 at 11:02=E2=80=AFPM Dave Hansen <dave.hansen@intel.com=
> wrote:
>
> On 11/29/26 22:57, Yang Wencheng wrote:
> > clflush_cache_range() accepts an unsigned int size even though several
> > callers naturally pass size_t values. Ranges larger than UINT_MAX are
> > therefore truncated and only partially flushed.
> >
> > Use size_t for the public interface and its internal helper so the
> > complete range is preserved.
>
> Does this cause any practical problems?
