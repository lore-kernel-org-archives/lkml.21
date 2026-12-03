Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335387;
	b=1fqGhFnSfscb8JYW29TKUtcdmIYob4axog7SI19mJUrpH3cfZGT+6RLny/MHxRvkjbTh
	 7GVAU1o2h4tqEM4EzGxizq7jVK1ha7lvq+CZUE8etjwSXOKuna4+c9g2oDEN1q+epkdJX
	 5ciG9e2a6BuaEtPMyw3TpLlZgjbQZETRb9n/qySR+Su0x48N0DwaKqilrIGL/q+mUqeDL
	 EqHQpTG5ZK79dUf9As8O/dZ4Ww735Cv3DJOD6hbrdvQfrSmuKoGT65FzKcrnqt1QfgEYj
	 cEz0EJpEuxe+61RCq5/e+zbDzotJxW/h+jUiM2T7vrFqSZiRfDh4S0HF3h/vxWlpUeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
	b=FUfjH3PCESv6IgSbBHvRct+xzEvk8hIAvNog/s9FHhyQU6o5yZjJC23NRuR20XTUOMrn
	 GzU5Uzsmdc5cOws3L7BiHwM3eBhtdDcO0llbwAYo/IhTJY9+m2Ea074q8c/K4CdmW2U78
	 jhjnkePK1tw2jFaVvLMK7QXfa5Nr705uh/oHTcx37KNTGYjQXQR0wFli8+83qY9WvYDNV
	 TLZevyVU3V/RfXZzAA5SSLLNL9RlV8TskFoC4GXhreFUzJEgebXUUlWQXLAz7ggpkAaP6
	 B/WdN4dwaxz/tx9Mel3aYnOa6SXnX1/BV5JSrHb/fCXFZzFajCf20CtMfZAJ1RVW+8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBzBB+Ds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECD8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBzBB+Ds
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5c0d8a835so2816237b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335386; cv=none;
        d=google.com; s=arc-20260327;
        b=Sro7dliQI7c1Z0pf03DB1RyUvdT6tJGH0AgrmaFLCgpoCIYgjSxBAhZ7HcqCV+sNkh
         XsGpPHw5GqjIvqp7ad7DBwRZCTEbk3BQHHjIDnDmxkFl76HSvmoIxlEySa1uqGwaQk3V
         6UIFWW7V6Rg3EBLzEtR+gL8SV13elX+A5Hzby/5KUr17JyVx7w5Awmd6ex10wwrZHSV7
         NF/mrVaXN8fG+q8GY8nxTiploA/moFBw2e6XZzEdg323Qz531xiQCD2no+NR1hb3OWcJ
         SJo6cyb1KAxP2YC3L7bLJQoFeSVfe0dCZw8MWGLm/V7HwxFscD5PPtIwec/FH/5iHVdj
         qLeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        fh=NI8m1a69wO70vz2FhA8nLDDHtjvRfd37LB7gHPruj6w=;
        b=EhFRwDg8NhKNDLEvsO18pXhOdZUe2wl8/tdeX3hRUiLTThw541h6HQF8Neme+VWNFq
         sS0OsDzb5Nu6xeFFJkRPzx+JZ4HYjLJHRyIhT6t4zI1H4U1sCbgWv/blJ/2RsKmeUDVf
         UzNVq6ptrgNsL83mmAsYvSHGE2ZjfJwcavf7xI8VvvbtozJjrmbdWrnYQ/gcSsvFqSKd
         yvSNBYav80ZbMx9BuuGQLczRZz/FeV4CV0gqETP+jF5VBNJSZ3ixq1MFXmTsz8/ClsWb
         adQ8X1S0mzcnqBt6FjoazQ3+QlyW38esTXDttfHnLrDbd+VNS/JDRddcRdwyqL/50XBJ
         Mn3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335386; x=1796940186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        b=DBzBB+DsvdZmvM6tJQZQi0zYyVoYXSpNe6BXKN4gylKSdSCLbfoRnf1AK6Kz9LT0R1
         Sp4d4t7NLbGXzMM1t2I1jcH5KHRHQI8xdKYoM5odwd1j/7przDbvMxT8zo3ScicV5QsW
         ihoX62iOETSO9MSNDWm3RhMEJ2ElpM1Y4VFTrx/F7LwOIylcicXN06JOJadPpf9LR4KI
         21OqWoihYTYrJIJjazvhYjkXb9/uBCqK1EbA8ieJarqAfPnXTsuCVIgVooYvoZyoSwBy
         FW70SGNL7yD4Xfb5lPIrVcTA28Cp9OuwJc8eUBgQHzszD/1r3JHrDSzHM7Yy2NLxn6RJ
         UJhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335386; x=1796940186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS5iM4zk9bLa/BFARL8MDNwMycvqGPwmjOB4VaJ77H0=;
        b=J9qh6GZa3+8fCECbT5tRXDBLET6KP+Prsi+Luk2dBeMOSdY/YzRhmSjRU0boWuRlpi
         Kz4xe0HoAhiTB1FwR0Zkn60mOjNUwNmOwurAnfoHDh0UHLEHQ8+a66g9JMMsVS4WhCL5
         nife+80BhvJH15UtKOxTHZv6HP0B6eHTMO76cXpYVECJ6avsvpxxaGjYM9kW8n/d0KQP
         ywL+24rOjnU9yrtMFCLxt4SHcj0qZarBS5YCnQN4J101hJ6PGQc5NSKNpwEZFDDrhsB4
         qfRf1PP276NkzKjHwYoOALaMdkHmt0Wnb3ae2Fa1O1yPFRCJdy+rFcAkerpnwgFSphP8
         Pg0w==
X-Forwarded-Encrypted: i=1; AL+hErFsqpRncFNlAdsOj7ItPEGiZVE+eTtdPaf2MTG1LsiXIyxv90cX3Nxm+AKmcj9o4wVykCCwSBie0pwr8ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w7KlSoevvSUEmX8FPQtcub34cR49RnOLuhsD4XDxJ4TyDvD2m
	oaf8sLU6XKJ+ACuHcpbGc+GLGlS4R5E6pfMBL2UGUVAaQuSwAakfGLZIp79G3ntwaC9zxN1Y0Mh
	ZWFsoSdJ6wb18YksYu5JGNmdP/8AsSezg8/M/
X-Gm-Gg: AZFdTZfuF/R0Pydh19dxu+aT9ptvtAGvciuH6jGTiLEQOvT1GZByg4t+YwFU9IPA5ks
	vcnloSHPcmJho0SInfXDNa5QE8oX2cf93I5a2xkURmCyiWt+6OYK7L7I7hu27FNpTkm/x7GSSBA
	+fgy74/QZspLvJ3qKoLcAAs4yjPQMksV8OA2kkVfKB7273AFFEJRpgwrEnuFO6rQk8Z15FQ9u61
	srz0XglqsoRfYgtlu1PHKl4JUHUJuMSbXop7M68RPUxzFJAPD3rJMDhuomAfMpyezYAogJZ3Wdu
	6nIIRdwrt5ysY/wF/jlcSiy2F+DfZ+vwFaOHMeT2A/xNZpx37tYEkpiu/OHEWJY5fSBCKCd+bhl
	0pfrIYsBwlZhUlDAH+j106HQC348Xxegy8wXB
X-Received: by 2002:a05:690c:d8f:b0:8b4:f24d:b6f1 with SMTP id
 00721157ae682-8b66065f920mr1848277b3.16.1796335386320; Thu, 03 Dec 2026
 14:03:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com> <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
In-Reply-To: <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 16:02:55 -0600
X-Gm-Features: Aa3M54pcQeBHfHJ971p0RsdtT06V1sehSwpZ_1nxYysmdxalF0w7uxH4NGlmH1k
Message-ID: <CAPufuhZgsPMbQm+SEMG0qbwpM7Y1b4B-pSJrGTYvNx56eN8ZOw@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, Finn Thain <fthain@linux-m68k.org>, 
	linux-kernel@vger.kernel.org, linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

> I think I even sent patches to add lz4 a while back, some of my m68k
> machines are booting from lz4 kernels...

I'll look into those patches and the existing m68k
LZ4 boot support before proceeding with v2.

Best regards,
Artem

On Thu, Dec 3, 2026 at 4:16=E2=80=AFAM Daniel Palmer <daniel@0x0f.com> wrot=
e:
>
> Hi Artem,
>
> On Wed, 2 Dec 2026 at 16:32, Artem Novak <artem122novak@gmail.com> wrote:
> >
> > Add an optional vmlinux.zst target for building Zstandard-compressed
> > m68k kernel images.
>
> My comment is basically the same as what Finn already said but if you
> are going to add another compression format to m68k make it lz4.
> Anything else is not going to decompress fast enough to make it worth
> loading a compressed kernel from disk or network and decompressing it.
> lz4 also has an advantage over gzip in that it's not a complete
> nightmare to do on demand IO for the compressed data.
> With lz4 you have a block size and can fetch a block, decompress it
> until all blocks are decompressed without much effort.
>
>
> Thanks,
>
> Daniel
