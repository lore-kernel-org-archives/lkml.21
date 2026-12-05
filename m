Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431790;
	b=tk/21g3izwZf0mr7g6iJi2HgxPnDVFMLcTr4Otmd7P9K4330JtSaGWlDVm8dJVk4jUjm
	 pc3u9GI/Y57B6dXNDwQXIDVptSBvKMxVF7P8+9M8yigZrrJTOzyRKOyoqk1MxJ6HfozUY
	 9vjqfn9LO2KZqw2NJuR9bkvUr2BMCBvBDGZE2/P5cTzwjR6OijzI77Gglft2wsnVib+09
	 clmonVqbL/0O/ZJIQYchyMOFs8oQ4SgTPUG8PwTyqnzzFTf5uTQXFGE91ovQtVl+SDUUI
	 okUUgDcjszpdAPrkIliQa+CUCpHV1Dod4Xb7zmwUrj9DxcEdRwfBzCNpA6/Qv0XGj1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
	b=zxnmreeI9CayzNcKhXuoYM7Y+B5Lyge08a7x9lRna1mZhd7yaMymTod6jvra3EAuVlmS
	 IWx8V6jSmKryty7+Lm3m1b5WTmdj8/ReMd7mFkbpp7v48OHQEtpGoQtekW5kwltj1sa4b
	 xZEFOUzDaI/JRJmTrccxb/KvmMijOmpT68CAqAP5hBJ1z1gpWJL3JZ3Den7uB8xqdh9TY
	 u5Pv/gFpjmR+X2bEyqNrViWObzN9HKm/1vXjtE69EVBS/Syfgu8VdMuV+atPAaZjtGhtQ
	 UJT6cVLttrWZfy0o/o+oWmwvkOyH0Mi9tLjb1v0wFYIxh6OSxw/qpNE+Am8gfrUo5GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA9606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so18132611cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796431788; cv=none;
        d=google.com; s=arc-20260327;
        b=SXChTDXU8y+YBvXfNl7jarQclU0VZCc7EQCVT/kIHZDFaWwIa2EPLvvtxEZo/4abYw
         8cxZVMpBn9qD99rvJr3mwFGPxyIRNfQ6A0afvzmY4MRN5eaGdXYPtzNrB4M6suaKVyfi
         wxhdOcpAYdLAzoF6Cp+tMTYpgaWUV7+vISSq6DlPQcwvEAzdfh2zrxJG5on93LFAMAh3
         Tj+OrtBNWxQtUtDPwOGRj4MpqcIeUr8ZeEZZynLxTtAl0BhivtUBBqFW8n2J9gNk0YVq
         apSAtELTBjmb01Utn3SqUOccZY4Gbbe5IV4eO97XBFV1vqUfe+rFYuFbCozKz3WFei+h
         p1Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        fh=ANObS/E4wTnmqxauMmiGa3b3OILywXi9kSQomB/xTvo=;
        b=dJyiQ3e599wVp7r9m7fxaGW4jVpoOP8AFmsFgzl5uLhbQAlff2N63qC3vsZhk/C/GJ
         HdeNvulRIMlCTQgBTfWL/7TNzrhLSxTLDHZJrCBw8j37pgpG1mrC/j1IX7cPDoKKSyU1
         SwpMPHtG2IBLpV2R5qbg1qiEunO9gAGvVfR5hp5sTi5CJBMuoXRVGsnceHhdZZifR+yy
         s65V6t6u+LLlzbq+gzFZ5aTwLUDqQM9uuplEHV93DvhyVkraY/OYUJzXX6jyMRuGdUQ6
         P9P89Urpd56L2z3VrUZsYNlkHxNU1zf9GZSZzZICQeWGWiYlJrAXQeNDzXCypUHFYCAt
         9vbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431788; x=1797036588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=bL1lh9lpc3sDvBe0PZLc2m1oNm7Cz+22SoQrOuHApTGFNNWCYSY4Elxn1wPDgKLvIX
         BYIsvHtd4ItuQS8Qn8z4SZ8lQOZaOp6zOeGcxuSZPjjLS9I//kzyE6gCVOSOD6KTBeCS
         Yt4CIw/hrC6FmxsUJq9s1CORqQ6DHvLz8EbtL6uNZ+sjGGy89N5xarXbRPu42I5TxKvW
         xCawez6ltmnvE51UFKP1f+2zsYGKhMAsHnTib7NTmplwBTmaGea7Bvp25JooYJzqT5NM
         FJBGCMHsKAd3u19mEfDQGOaoFZ3PRYZXqAniBFrz78gp2PCPOOyWk1PDznU8ZtJ9HGRc
         Nt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431788; x=1797036588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=TjMRkKW4H+yC/XpHtvbRIDbcUvF9+uJrvn/xv9+r2lWkI6PmNdpHuiNF0GCwMqJLwY
         nw2Uc+YJ7U+oGeEN1b2QjIBY5aLhT91DYiWTyiiKXVOFeVnxwtBvk9fDdAxsKg4PAlf8
         YaYN2Wcd+KUD/pVYcuHIfz3x3CBZVq92/fXII7QDUtT83HCl03VjmTs5yrzg+RmUgv0l
         M0ZQuy+L8lkRhTA5Mz5ab6rd0jjcaFBuGN5Pes8y8Fu8D01uIDecnFimikHEUF/NARlh
         VhW+ENc0KxJwoM/K9qpjPXf+LB1Jio6EWr7lRshPf0wduWi4saYpDuAAOsFwe54lBOdZ
         yFrQ==
X-Forwarded-Encrypted: i=1; AL+hErFv08YaqPHjRqUXFXqubxNuEiJhsPk54e32pgjFl/YCVc3sMid9+WJXidSlmEunXavo65Cvagh0kux0cEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n0yz15Rk5I6Lr5rmmAHfA4SbW8lOBCl3aYdtCKhZaBiRBH94d
	xLjfwIiIlqglW5uBwHIAEha1PLYyeeHMymYkj84xlZu3XHGunLbBopL4V/r5m7wIGiEs/5Gotik
	tWWwhQMSpSYuI8G9X9gUKzZmkzkJfoD0=
X-Gm-Gg: AZFdTZd8iAvuQiRw7mEQ6vHbEik+byLKMmJzRNgt6qU+T0VMSC8vhHYj8s4xo4JXso+
	707lkiLrmfc0COUIhBoD/5+hsS1xFxLVR+1aWlZcqyHy3WbrSOaXeR+GJIew64q16DVcrXPXoIq
	X1JUNAS54XVq7uqeWWul0Xad59JZnX5n3dIYhyWo1cqlpTJpbFTFp5dMQ5SjPXw7ASNpeAH1mke
	wT5z8FD7kl7SHL97luA5ecX78XpM4oc93lxezNCUR3dI02ubee3Sb9RYQTyC6sIEJM/VxCb7Um4
	/33uo5UGLoePxvVrTFq90YsbHekx6HOhvs4Iw+LfxWFoEC9XhEiPjgJmYXE+9rMgdqsZl+Ukzav
	B0pRjoc0L/ALnYjqQmy+J5it8KxpGDNsIdWnZe4o6TSylKXvHsvqFBzfw9dUo8c8SRBVF3qjdHk
	gGHiYZ
X-Received: by 2002:a05:622a:1a89:b0:55c:ec48:1999 with SMTP id
 d75a77b69052e-55e38d72068mr69258111cf.58.1796431788424; Fri, 04 Dec 2026
 16:49:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204235141.1264368-1-kelvmod@gmail.com> <p0Y8QxcKC-gxVlneR1jKaKMPDog5OPuZQ2r653WspVHIiwH01XYPNyReG_nC-4u7BLxCC85vUf41d-5UMYdBdg==@protonmail.internalid>
 <20261204235141.1264368-2-kelvmod@gmail.com> <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
In-Reply-To: <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
From: Kel Modderman <kelvmod@gmail.com>
Date: Sat, 5 Dec 2026 10:49:11 +1000
X-Gm-Features: Aa3M54qI-DN8ht7fdNvMwpK28t9RPYGNRUQ4YsvGPLnRb4-k61_I8mlfDzW3Ugw
Message-ID: <CAFcu4Sbys77t8KmKxTiCcF7ziJ7jHFADAV-uvESJRSnOg5OADA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range
 is already reserved
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Cheers Bryan,

Thank you. I understand your position; and mine is that the upstream
device tree, when configured outside of the manufacturers firmware,
leaves me without a working display for now. I'll try to nudge radxa
on the device tree issue and hope for the best.

Thanks, Kel

On Sat, 5 Dec 2026 at 10:10, Bryan O'Donoghue <bod@kernel.org> wrote:
>
> On 04/12/2026 23:51, Kel Modderman wrote:
> > "iommu-addresses" reserved-memory node, as the firmware device tree of
> > the Radxa Dragon Q6A does.
>
> Not in upstream.
>
> grep iommu-addresses * -r
>
> arch/arm64/boot/dts/exynos/exynos7870-on7xelte.dts:                     i=
ommu-addresses =3D
> <&decon 0x67000000 (1080 * 1920 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-a2corelte.dts:                    i=
ommu-addresses =3D
> <&decon 0x67000000 (540 * 960 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-j6lte.dts:                        i=
ommu-addresses =3D
> <&decon 0x67000000 (720 * 1480 * 4)>;
> drivers/iommu/of_iommu.c:               maps =3D of_get_property(it.node,
> "iommu-addresses", &size);
>
> #( 12/05/26@12:08 )( deckard@sagittarius-a
> ):~/Development/qualcomm/qlt-kernel@linux-7.4-rc1-ife-v2=E2=9C=97=E2=9C=
=97=E2=9C=97
>     git show HEAD~9
> commit fd568e1139cc43b39fad1108463d1f7681d82ce2 (media-committers/next,
> media-committers/HEAD, bod-media-committers/next, bod-media-committers/HE=
AD)
> Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Date:   Thu Dec 3 21:51:50 2026 +0530
>
>      media: qcom: camss: Add Glymur-specific resources
>
> Fix your downstream DTS
>
> ---
> bod
