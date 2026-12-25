Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798160009;
	b=oYJHye6HAAFMsqZU0NgsF6CpGgCGeCh9t6/bIPO94BxAUyN14G6E8981Y5CBMW8Vf5il
	 PLvgWEWGWJBOExjTTfBDLzpi8iYlKSZ/sKNmtZ4/07esIqfsoqZ/GciPb8ECNL4MdjyF0
	 xEygRSQrJaxH6R7K0HV3m97kJ42n230dybdoZ3me4WX2reH1C1ymdVXVl6zUnX+PbjmQS
	 l7b2mOniWbZsLoAubbT9VdarErh9Dp2RVkiAyPu9+28H1LSrSDC3SnI/KvOCECXr2wz5h
	 lcKAv+DQgQvTX4nKuewctD0tlnPybEgJZzENfTWaussotD92bl1MJQ9R9ZlS/Nl5TOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
	b=JHoIrP1+NRRSm11K5oBxELW15tZ30Wcnzp0bzxRMASEBt78fAkeiHsPRSi2xiWOxtPPm
	 37+3eP4FpgKNfo0QwYPj1mWDR7h4vZPuVBAiCMtx/Ux08dYvTcZCnaxfjInSefGtEgvRR
	 eBPDLuYmnkCz2L878XwOQKa+kGrWJvmvm8pGwS7tjC/vj5BLQ/S7YpjygB2C4NyWrfZ+H
	 ukmpKPMIdQ//pxS//+c+TW7k5VMssoZ1VbeTgZwtD29VCL6XJhf27WoRDZJZDwTAxPYNb
	 Wtb62ZdhkHZX+hwDP+0Fa/rWsFuOPp4OY03P4VBrlniZ/+y+nO45gKHbMXsAoFeFPzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=YzKDIgKp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2A9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=YzKDIgKp
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so1675971c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798160003; cv=none;
        d=google.com; s=arc-20260327;
        b=gJWTjzA3/wM0m4XhgVXwZOh1f7rNASPOAfzsNJUImfLliDffGoUxO/CyZhqt5LAUOZ
         K++Svu31Rr+nWBlpkMVNhowGVP+RSBCc6soUMASSTavJZstA3xwOOBUrqX7InSnPIdMB
         48D3y4eWsNO4c9cdj3XBwN6XGL7F9pYhLb/JsTkSmK327BJfoXPA4I6UCzjD4O95jbkJ
         e/8fQgJPmnDlaY1T16KPTPSh8A4iupv/pm6iGTy2+RO1/QraUZ7U/iKal2TwwULbZX9n
         C/lMW048I7lkF9wb6F+Ka2Z76ZMfr+jnfvzRIGIcN4yL/5ZRMbPXCb43jmOJXfNFYxKV
         vKlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        fh=DxwWPLp8imddhogxy7/NzfKv1lXQtQ0HH73XxK22CpY=;
        b=XmpN1WhaqfgAG+LRavduaufAg6oL9uMzTOZsAeQ8uGsaoXC6P1WwKnid68vv9aU3+4
         fqdPDmA5bfNH807iRIH4TxDzR7rEd5uu66S1TkJ7DD1r6BaRoNnUosRbcUQzFoV6iXJT
         F7X07T+8V/SanPKSA/eA2/tuXeqJwSOMUImdsKZ+EW/NyGQU3x6B1ERkVC7xkHF8cuNU
         TZRt+bc/sOEEVoQKSOygTkayO9r4EH7fPfLsL2o1bY6rPnuk8R31BRes0wCZU+LKEs6s
         H5Nk7E/6sb/PvqEroF8GkFQXGBhCEACMDcBCDQGo9E3Hv0uK10Y+mt/FRCqIQ8zIyMD9
         I+TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798160003; x=1798764803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        b=YzKDIgKpZxu6X7xuxYyI5rdfu2rFko3YXBtIc6GPheINb9M+/NDyp1D+olJRRZyNWd
         7Z0jSnsM0L8rqVfBD6JOD2bWTkhqhJXhWy3+VipiezB7U+wb+BHfVjSGaWQDcGh0eATr
         y+uHxysTOOlyGMVtyiyBFldohng+PmN6dXlaI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160003; x=1798764803;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6R+gBcMhatqozfWKPjgO6LvRmjxFOKacDFGXKRSL4m0=;
        b=u0xP/sUr5duVBI4W+vu7hL6VL2pjvgLj1vFnH8a8jKidbCaxYCFFhGw2sgH/6uXCsO
         LYVlOjSdC78YoQt4pkl7EbS4F6qhRKx433pSnsObdULWgNwKI2RkqjFgpcEFortuNmj5
         um/lyQpzSFUsOA8iVaornyVaik4CZc6+BUkUtdz/x7HXWiso5qKf83Q3KAPfe4z8MECG
         uPVwOmfOXpEpRhw55d7kSdHXW12e03FmGmeGjqWhpOo27KAhUhqvV3WLavgwNdbMCrcu
         wtz+5tqPD1XRg0EHy8RNfTPl/bnITv1WwB8MJSw2WSWiCp3DM4K4meqIYIzoGKHAQP+0
         kABA==
X-Forwarded-Encrypted: i=1; AL+hErHwPH56znfDb/QSniwWKkidD+7wPMgArk/HPhSa5v77J5mPrz3Z7sOPHpPrqYxYs/n1Al3H5PsynewWViw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyV4W77V/sj4ftiZaLPRFClO/UFy33pI+38f6z2F918YZqGGIS
	bWsKHg0beUOhgCrliFzkHWglO/B0+27ajbfjaMigVcSIAAqB5wZOpAw/86P75uKo3js4GsHFiVf
	QtGEDXijHU84YciYWafj0DRW6wgvcyzZILg9Rxza65w==
X-Gm-Gg: AZFdTZfkEc5/Y5B4LoxOb8MZUNKrz8Q27GYOOTU/L/5M2nMaYQ6kQkCT4yc/L4K4Xp3
	zhkoQj4JoWMrihuXYa048WwquMOTuJe65ypL52D+VT0/miybia0MKgU+/0zqv2Wf0QEYmW2j3De
	uFrC4MrdXRY1NBOzApX0PO19ve74LH66Sw3RdBwI5mmIPs1vPwHH5Qw2GRX9soE5k7l6e2cC+R+
	1zC7sttKijL3wMjnX8729GhOEdWHAPlPBBe8zApnpwcXDn7dqDJCJ36V3NY5S4h22Ryfa4ZJtnA
	VWq2orhvucwP7Wokoe2WBVPohtCapC4O9hlb0dC/kL0OeE1yyZZWQyHxRn4b2nZUgAFyPGbzZM3
	z6gpuMVNcBBHRS+QYsjcF+r7PJr2Q14t5JZgExq8AClvwZLnkvTto6lK8AwzPAFENRPsAffV/TG
	LYwXzkLW7Qw8agM89V
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e772 with SMTP id
 a92af1059eb24-1c9b8945a45mr10050048c88.22.1798160002606; Thu, 24 Dec 2026
 16:53:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn> <ay1FMCgoOU9QkMaX@google.com>
In-Reply-To: <ay1FMCgoOU9QkMaX@google.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Fri, 25 Dec 2026 09:53:11 +0900
X-Gm-Features: Aa3M54rb5CmTCtxL7fhxZIuR4R7MYf6-Dd_Z8zqhFEJqZ9nCktDb58Q2w3JSur4
Message-ID: <CAFr9PX=u7JqPDmHWk1hAwvxXgWKSRU5gcWRcdY9nQdHLwyK2kQ@mail.gmail.com>
Subject: Re: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch asm
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: wangyang <wangyang25@otcaix.iscas.ac.cn>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kuan-Wei,

On Fri, 25 Dec 2026 at 01:15, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> > Not build- or runtime-tested on m68k hardware (verified patch context
> > against current mainline).
>
> I believe maintainers expect all patches to be tested. At the very
> least, they should pass build testing, and ideally, they should be run
> verified in a real environment.

Or at least get the LLM to use GCC to show that the code generated is
wrong and explain it.
