Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234684;
	b=K17A4+JjIGaTGsVtC4T34TyXKUHDCThYcO65zA3B51VPlTzkrPYXcaqbLwmpnr/tjVd6
	 zFTjxxLA/37r1aAk43XJJSWt06MFqHrjNtfK/UDCZ7CBtwb8JEkHjSnPKZFiaHG2gwduD
	 56gl3ofaRP0T4xW8IW7EX+SimZXjBOcwHo6zpOC2okDP1zqgALulodqSVkhgciU+xxZ+q
	 9hASgakVK0fK5UqjdD7UuuMZCEjKBISzRLgRV17GEcGoIQpy8KNmTF4c+Krlyto1fTH/y
	 1rwo6EGeSeML6eJ60jnnYnAwIorQvIi5rgMH4ITQKKYd/VvG8q7p1f2Nnt96EpM0pvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ENWj7KsaSK2joyey2k7Fea8r1FMLlUdaAP6QhSqnFE=;
	b=CCUEtCTjl56ernauwNpH9M8GVkHTBCtVzwZgQiLYvMBMVzswO8SeIgvX7HXkxRvj5mGL
	 B8D++tTLihVvE7vPxjQ2S0qJFwbuczBGho8rzakvatLtMQ/Y7NcOoUeXtv7FjsG05jB1f
	 daU/prEUxCGGnfCDVqikRK8I2Ipt69fXIO4YotsN/ITnouuJDXPiRBvADoU0FZ0qp3cGF
	 VA91v4FjrRej/JG1sqXcG3v656ABwukFFxypl0aCLF4f9bau2WuOKyLdcmLTZs45oJrql
	 GO8m7M4ThTKrW/EnS5hBcc6hSG54UUXoUb8awZD1CHc+E9ZltVxyqjVSnV4S82r2Qiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuFWQcFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D500606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D500606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuFWQcFA
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so2811cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:04:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234683; cv=none;
        d=google.com; s=arc-20260327;
        b=jvTw1pODTtUnG65aW01UfCzZLBj7HWj+x6hdb1ULeT6CfthPeCb5drY8sS1FcOT1LC
         klEtIVAD69rxD8QYMoFoGL4C67fkOmZQ9fGMj9OtXArLo/u+fLumcemZvHO4p0Bo5sqV
         QOcanLY+eezrFFsuobaN0iDV7SU0cXYZYWkyL7QeDYxvSfQoRcArZLVGb6fXIZy1aTZ2
         udjVY13VeXGJ3LCUkZgpja3HbT4X4I1P49+YS7VscdCJ+fhOdfF7qCit9rpr0lgO10Kw
         AcMpKnQkqLPS/h6Dsz7s+S1ChPXamkpBCaZDbyUN1TCjWDk85UYcx6XkOePiOAZu57hE
         obPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ENWj7KsaSK2joyey2k7Fea8r1FMLlUdaAP6QhSqnFE=;
        fh=7V322ElbSmsWEjMBo1H71GBV+p9VSeRnJXirXGiOZT0=;
        b=YCo5UDigLYZ3AD3D080GFrRFxAFldAhgD4be4ocuY7d8egGSWauOBTWG5AHZJsHT2F
         iQukHTbqqZWrvfXGkTT0wL/1uB7zpzJYuuUHBXbb67wKD+t2Ej94zGvcB6PPWtqqaY0w
         mdNXx/Tc4t/LaLIsIO/VVmQ4CYAwBXSTRymT4aebJdlks1rUPXCaDrsB9x7dWiBTnwir
         jyB2QoOzPOnAyWF8UNwbZ/FOTCuCbQbpLT3iJlP40zxECaA+yVJl/K9p0yJIBko2Fn9f
         0GZ2As5XMw/XqlsJ/952M9u/HF036DPFxMuAzhWpvHTNGTTIg7xhECwN2NMjddxr4eSx
         kYsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796234683; x=1796839483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ENWj7KsaSK2joyey2k7Fea8r1FMLlUdaAP6QhSqnFE=;
        b=LuFWQcFAZIh4YKle0y0W4+vN3BcCAVxXys82bGVOQwNkp7EzswICss+b5zSwKf++pT
         7QgX1HmrsamRIYGftjTLGc92MkqK2/K5+LesOuHmjMza/XmRQIISUYNhouITkJR57OxA
         NMxGF91eumhVFQiap9ddpG9uoXfTi2OPh01feNnssZQ0x/rtgH3/4lFfoYpYU8VCy/ym
         amJTDRoh2qpI7dEI+kfumIN3V45ZV2ikeUnHo8U72XW0rEpKFqEtvFwINy4NP1I/+jWo
         7wV5ZptCnU21IrvnHQwN2+v/5xRl3Wr72YfMNkTwS9mKN79tabzm8E18/AffxsEAyL5E
         qJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234683; x=1796839483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ENWj7KsaSK2joyey2k7Fea8r1FMLlUdaAP6QhSqnFE=;
        b=2paBYdY18weCVgXc8m3JV+TbQY1AgQvGqzHAMobqg8/kShkTXWbDw8DifHLxgVqOpr
         Wu1pZ0wMUgNecm7YtvNnT3LNWQojr/wDQOexSuPlOImNd6Ku91vUnHx/wV2hoc3RAcYr
         8d6U7FJGlstqtmoYerQ4XUiZbHz4gFwz4nR1pDXnlm8LFhDvQw53Dp0SM8juvMdOUAC2
         5dyULoqVUnj8k1W1oqSq9umS3Mi+2Emrzd5F0I/jeU4I86Znv+nROSrOuSZTuRbXIkp9
         vSkGvE8lYIGm/8qP2dk9skQuaZYBSt9wCi8z7Uix3+Mmgz69LsfSQP0ySlnQ0DpGW8YJ
         shLw==
X-Forwarded-Encrypted: i=1; AL+hErE5LW09TgDNQhZCW0C1wBlF63/m3ViTAJbXjOpL3hDCzx2/9lNtHA5Ocx/Wzx3ms5+eZi8jZMmCTmPzxPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZC4nyRjr18IXFUiDETzAVu5+NQHsYFxuKhjOYtGPclJlp+43W
	49FUvj3VJCznsFL58vdgXnjlhUZu772Y1D6Xz/JeEbB0vz7HJy++i5uAVC78c+hCTqLihGOpL6W
	6qShssCqINm6tsgWhHstxwnxLRn4z9Qh9SEG/8EuT
X-Gm-Gg: AZFdTZdgK9oTHOQwTPObKWZu4Mc26xpmuKpi6Xd1GbcnLaBWZDqlz0/I5gEyJxvblGC
	Iy8vSpW0yC60sRj6+NGJ00aWyK5wr73gbhEGuwIFmns2c3rABzwODVoaIfgAYACGqHAlcVQVxyL
	DVosBOkdbKOg69IIBIo1hhYrqS0v9iwhpZNn8ajEhoIuud1el5DGxTqJUHd1/nkjHqPwkyl9AH2
	1rj36kjBdqYj9Ug9qcKF46HeDbzHrXWbUrOlGJxD+OZbIkS1O0q+oEP/aUMeGAROik0RcC/CRgx
	dXGdaLZ+Z9V029Zz6wnqPK65NaL3hhDtsbhdTyBYDkJYWj8IvG3CMY3Me9mvR4wQHllCA/1r6ne
	sYpJu0JIGHeUBYoPnj3A+JRx2jKgJ+0dkevIozswdOQFOQ6BwxtxGHLzZY4SaqPsFa1/L
X-Received: by 2002:a05:622a:1247:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55e1aebf22cmr18248281cf.8.1796234682551; Wed, 02 Dec 2026
 10:04:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <awfqJfLIZkxprFiY@yzhao56-desk> <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
In-Reply-To: <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
From: Vishal Annapurve <vannapurve@google.com>
Date: Wed, 2 Dec 2026 10:04:31 -0800
X-Gm-Features: Aa3M54qzegRxbXXUbnHSuuy_b9kvRFXIUSe5fXc8iX_x_m7wJfZl6Ess1iWhVXM
Message-ID: <CAGtprH_gikMoLi2eL79DDeFjb09nOpfHBF71KtJww+PXzhEV_w@mail.gmail.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yan Zhao <yan.y.zhao@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, bp@alien8.de, 
	hpa@zytor.com, kas@kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	nik.borisov@suse.com, tglx@kernel.org, x86@kernel.org, chao.gao@intel.com, 
	yilun.xu@intel.com, ackerleytng@google.com, seanjc@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:12=E2=80=AFPM Dave Hansen <dave.hansen@intel.com> =
wrote:
>
> On 11/26/26 00:13, Yan Zhao wrote:
> > Would you like to have an early discussion on this direction?
>
> To be honest, no.
>
> If you think this is wrong, then the right way to challenge the idea is
> to structure the series with DPAMT support at the end. That'll show us
> how tiny it is and also let the maintainer just chop the patches off the
> end if they don't agree.

I agree; it would be good to discuss this direction with reference
patches available.

If DPAMT support is relatively tiny add-on, I would argue for the
complete feature.

>
> So, no. I don't want to have an early discussion. I want you to prove me
> wrong with code.
