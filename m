Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586749;
	b=4OLHJVK+VmGuvJq+2sypJAC7XH9W71qjYKdA8uR+XFRGUqCmM/cXko15Zgk76fKHF3s6
	 A7tjSdaHc6zFVNpQFxAQUxQy3eCGhVGfTRVp6dIM1xjRjjHDQkdJXYdODFV/9atsXk/R2
	 uLCfoHJHfmCvDnpHL01Rbo8/c6ISAiqaYKzLdw1HLDZbu2mJj+nGNGufFbPd96hbq0USU
	 Iy44C74K1VyyvFCsf2DxLfgN+Z8oj4aAQ3nE0sD7Fh7iiO0hzbow6fREtJEfRPtO5QSWZ
	 W5Xfh2jmF4+usTqriYqGSMnZh1Xzcf8Wl9u1N4r9Xs0PBsnpEfltBwpmKcPKocnnOOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
	b=GUINs0+SXLaUtyqrcJFEdZQ302H9Y8YcQoiPF+4NcX0QGjA6AEGu/GTfWzvHtLATmnOr
	 YdJkJSRVj5lPMUPjQQSpt/jxFeRhLaqbXGI0zu4QdLQBrK2OcD0r2SiWUglnS6/yxAU8Z
	 ApZyn7Gt1lWI0AP4Q38Bws1UOVSKv/y3AthCUsXJc/vmEiDd42ErkI3IiB9z0Cad6LhI2
	 aTONabu0qN4y1OgCrTmJLYAe8qzxt36IEb/dnZ7R6Epo+OLr6j/P4R5kVYdEiYBwBO6g+
	 RKDwrFUgpjlwjpxopQYQ62AdnE8DZr2wvyUK0EMJOWwD1DL/t75IdyatJnnDegM99Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aqXuoBXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B3B606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aqXuoBXv
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c560b2eaa55so248524566b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:39:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586747; cv=none;
        d=google.com; s=arc-20260327;
        b=Cn3ldKHMRv8LI17PLGQuJ/62GnObWHTV52RMrKXmC6hiR0+cu9vMnYeQ8R+23WeBWT
         kG1HwzB94i//CJYV8dnD6mohQFESTthDKWsITaP4WejVHn/7AdRfHoxX6K0SS9+qOL9g
         TheMvPPFdnyXbPD4n23FPx/IzjwEkTKArYpkWOjjMcHvcPi5YjQsXDImV72jz60dki9E
         hM74P2gYMbxVEDrO7WFlXzaQp3VOCJdrYhr25kLdNtdBfTuL1IcT/T2Gkj/1QEMlExMA
         XNc5mGm8wWjck9XnJP+42I4oDFjo/mRiFXhiEEmoKYgXqPZLeui5NLg/F+F1udxOUfkS
         37RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        fh=ICPZQLUAEZ7pObW37WUAHJfelLARN1U6nM+VvCBA4k4=;
        b=LV4dVMc4FpW590AG7RaqWIOlJZWvIIcMZEN3ghagUK0eYnfpCJumzYngFpavA1+Ryc
         4ZAP36kVMS5Lxa/JTu+iJjOyLaotR/kx2kancMkA+Bd9bvS2KJG7SkqCjteo6u/28a1n
         qcJ1MC7efR12dMqL7HLK/9whMoUJOjal1gt8wBpnxOthjmWfVwJnHZRv/KietJX2H+fa
         qzVmE5zYP9VRwGKt6RhfXXBOhWyjx98zOWl00qCtKdd29oNZqAapXAE72cKB5nuuaUiU
         oU/Ps2tUD1iI9MnjxVVJ6PekH7Y5k5UBP2qfsvLXRFFRhPqlKtp5k++jDpHzH6LD5q5N
         gpxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797586747; x=1798191547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        b=aqXuoBXvBlDXfyQn7XD/mdALM/9BG4ZV57ALbY+b3FNK57pCtfmVYxCu66Oh30ELkm
         g8FM31BZMzen3I2JRLkf8hSoXp/bjT20okgX0yIxqGS7j/u7r5gInj3Ak2rdn7Vlp5S9
         GxEGplfEsfcHhsEVtrhLgNvJNdfISh4Zhwh5XEs1Ik1JzNQF3Z2sxeFRfF3bbkZz3QPD
         p7B72r7o7brX2Cr491C+gdUOAWxZyKmx3ir+ksWTO+oQ4UFFtSOGI85trDt/fzBZfzP9
         EP3FcrpxB/c7In1KBfzExiranVQuSh66uaFspCUb8K41qUmg9XLrS9TRgsAmuVjiTNwp
         69vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586747; x=1798191547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLNw2VvDUCLZq++UUDap4snICkqui0mIrbeg636ap5U=;
        b=fdrjCMzoXCIzvyNk5TvqGeMNZ2+PF2WtXxCjwDVqNTUf0wkxsmtvu/DyKwuHeCvx+H
         CB3k/vUIXFMhxvY7mYo008rsqP+rmx7KlMkJxw/+j9lHfHssdT+B8QrETv8/2grd36Dj
         jU4is6As/oP5xKcRGEvkK3XBKcaq78BsM+FkiEa4fn6Z7FK4mSXHnB+7GpvcokgjpscK
         /VnNRCzXJJCoo61eplH3ZaSivIZCySkdmZgqA9HamL7AJrYz+wntU69KdMzw4c2zJTZD
         kQYYm/zkX0/VTXrGJshazvB8wQxjWa9WcNoNwsTDBxDYM+jFrLAVsnHFvIEILNuzvb6h
         a/3Q==
X-Forwarded-Encrypted: i=1; AL+hErFJ4o9bqiJHmQMktx6EU18GMqqxYuabX8dP6EGxk3hIjtIN8GJWXWWDEfeqS5UQiQy4C89YSCz3RxaZ9uQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8kGHcVp4LlgYWcKDIhzbEvNEGpTDKHJiW9TMHnGmEBczzORAq
	6znNRegYstVV+JzPrloQ/xtgtttEtvIX/PROlhClKphoW7iw2HMhrjTK3xpMmhQFvmcL+KF5H87
	YwVY1CRkvrkgZ67S3Q0zCpfk21H8rfGwNUyIItFTO5w==
X-Gm-Gg: AZFdTZf2ggUOosFFZtkm8QDf+NL7L/2jbGSqJ3dM+kjkCPODKMWgbq/eq+dBq9MLSOi
	lxWmm0nKki1Mi9E/3LniL1ihp0v0VF/52OSe764OI9kIW2Re/06lexBhpxfUo1pntEs85soOecP
	gCVYDVP287xoU/7XCHGKjJRt5EpHs4WqOOTKiF82W0XGdxPFzqL9gQRP4R7UE/ZRWuizSdcBAZw
	YIPkq7x0sSNSQC1T6okU/hrTdrNH1cLcdePLEwPDlUv/kzJ9w7KmExaKmdCbHIwdMPZW1SrQVq4
	LxPKopJ5/WkAqmW22fXX2IdE6vsHkjt8+Ztaw/UGR4uW3HzOTD6V0epr2z1+lB2zeNJg9zqg0+q
	+1YZ1OVwfMnw9ysnAZALUqOfHMw2ubY5C6fU8HpCucFIUemjLdSsrEyvQOaaNIUM157CjELYlDj
	EYq5+kkk8vkEI=
X-Received: by 2002:a17:907:96aa:b0:c50:f1c5:f815 with SMTP id
 a640c23a62f3a-c56a35c82c2mr309090666b.31.1797586746975; Fri, 18 Dec 2026
 01:39:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217165956.2732454-1-max.kellermann@ionos.com> <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
In-Reply-To: <aeda22c6-94f6-4cfe-b544-c0c60b43711a@clyso.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Fri, 18 Dec 2026 10:38:56 +0100
X-Gm-Features: Aa3M54rn1P6w34x6ETEfliL3nJ4S2aCtBQWo4hl9RXeHx3IF9AO9fzjYOGGW-0s
Message-ID: <CAKPOu+_Atc25OkOrE8qQFrxgezDGybPobp-+xkX8X+e1Dmhn4g@mail.gmail.com>
Subject: Re: [PATCH v4 00/43] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Xiubo - meanwhile I have found that a few of the patches are
incomplete, and I will post v5 later today.

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Xiubo Li <xiubo.li@clyso.com> wrote=
:
>
> Hi Max,
>
> Thanks for the series.
>
> On Thu, Dec 17, 2026 at 05:59:12PM +0100, Max Kellermann wrote:
>  > Every patch builds with W=3D1 and lockdep, but the races have not been
>  > exercised at runtime.
>
> I ran the series on ceph-client testing 52117d176e39 with KASAN and
> lockdep, against a vstart cluster with 3 active MDS ranks and 2
> standbys, injecting delays, corrupt snap messages and failures with
> test-only hooks.  It applies cleanly and builds with W=3D1 without
> warnings.
>
> All the v3 tests pass on v4 unchanged: regular snapshots, the SPLIT vs
> I_NEW deadlock and its retry paths, late replies, and every corrupt snap
> message case.  The new parts work as well: a cap IMPORT that arrives
> after the teardown is now dropped (the KASAN use-after-free I hit on v3
> is gone); an async create whose session is torn down fails with EIO and
> adds no cap, where the base adds the cap to the dead session;
> recover_session=3Dclean and an MDS failover still work, and lockdep
> reports nothing.
>
> No problems found.
>
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
>
> Thanks
> Xiubo



--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
