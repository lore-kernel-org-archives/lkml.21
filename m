Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254653;
	b=RMAO2jTz0iUlBpL1NrWmkMoFmWByqamQ2IVSHQhW2wJoAvUbQWTEzvzLIeAriwZpOe0i
	 P5G6/yUghZFScJPHVRDHzB10B9XvDOeYJGOxIXPTMsKl2QTyDO98cpoQl1qSSILNi5U4T
	 uCi8fr3ODna1oFkyeEUSa75WvBW5pUjhUqsuuQVh1hqBY+6amfCqyJ846DK+cu0/W8X7E
	 F4cqxjbbuluEkABDsQlXjXjbF+OypC+U2uWgOPQ/56RJc7iqL7tyqYk8Nww+XIMrO87RN
	 r7g9JsPBs30pDE134wvlvyXFI5Iv2YulXAXazuTdmEHmNO0FBxYsObVzoZxANB5O9gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
	b=424Huv6FujS5oSpwYqm0CyEug4igXfzk4gN76Bu1yu+NI5+6n372baxsewfJ0i1hkurW
	 E//v4KLnZxfxh6TXWEZK0HdVsM0UN+wZSOBMq7c/nDausZyPWilKTcFTV0wtRCqFkBowg
	 O+1n05M2HNi8g/iusjl96xULZa/oem9ogds2jiZy5tzulXr1Oh944ls/Qde1DAF4eQa+9
	 Ibnajt+3BVH0Q1bvMdz8yjsTOeJxOu1DfH2+LnnD57U6VTKrThNA+Dkw/jv7g6dn+e4/u
	 hE9bMzz3VutnSylUn9bCi0yrRxieF/JpbAz1nGseJKoACPlUozN9Ff9Jwhy6Cn1tHrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E32606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E32606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1485470566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:37:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254651; cv=none;
        d=google.com; s=arc-20260327;
        b=SyNnAFpnybF6TfEufUuuJ+8xTu8s0iKjPadYT1N4sm5lyeEbbRFKAk2UQbJh0npFIS
         2GaX2p6YAC1282wHHoH9I5uXQlOZLgPLqWtHXDy7wLoSfZ/XISdTVyMDtHo4QfHuA/D1
         taYtIuelSfuS3/rSEXxSdJjGC5aaii1Q1T/mM2KxUU/m9bmxD2yls377/pRFB1JsH2y+
         0wAhre5yn/FunzyG9OqYoq6PkOU8KuTAArsWu9ESMEPVSDwCLswm49Pd/TpcD+jN1ps3
         76iKIHj6SETTXpyzFshx4t1qvSmrmL6S4neDrxlYMIHVuKhJGUs2pmZyAQazxfC0da0a
         ckTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        fh=QRtMMHum6wPAtybP2Nb+ozuvjmI7g76y1K5PaTv861A=;
        b=OleuXEqzDCbrbvHEWjRtodZ4ksASLSTu2SUO+ck9pyCNAp6BxK2IzCCR6CF7e9LyBP
         22uaIN8I123tJ66Br2LvWD7LXfT8GyJKk/lZyBWR4Z87q2CiUUfK5k8mg36oAoN1Lu2J
         3kCNNvB9Zs3cz6vlTj35MDVi6Duw4KgwFoCnFW5Yn4ljMSaSczcI8kj6+qFZgNl3Ymah
         n0CFC+5me1AQq1FIqH5clx6M/5+m9j8x4URvEO3ZU+YqK9McRY4OYivfQeiizna86C3L
         layvf5hDKRf7tH9YXn4k7V2TRLIQKCDVidLuBXTbwoDQegfp08wODt/rNMJA+4xLQyav
         PVsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254651; x=1796859451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=E1FiePUd0LroahfRcmmBf27TyHXcXuqOVfzjHY8zjXoMcuFhdzx4ZU2ZFDAmotwD43
         UpJPqe2daXuSVzXeUMR32XrYf8CrFXT52V/aebmf46MYZC09SQtBYvsw7YzFb5F9RnFS
         yXaYc//JivjZYMCDp2/mKaeLRuDFLUmAY9cOmTZVhbTCxSGfNxLkLGfrmU5KDaavKQJk
         5bNmyZkdm1u1ZnqqjgXOxjnbn9uxgj+9uSMLJRRUdeGNty6B5U5zmKOINUuVcguRXqb6
         YqKofATrqrGB5MibVnUtac+ThKPZP5v6Vss9XA6RlKQQbC/EWG/kB6p3anN/wQ5rJMp2
         7dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254651; x=1796859451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=eH9THDZzGyk+R25nfwNgNpc+TnRZjB3ylCs8f7YhOuvuw6MuEUQ+COhpVFEXwvLBeq
         mS5FXLOD/z8vCxwAN4xsJXP80VBFCy0I+dj+Y2Bv7oZ8mWXb6VLlT3MDHA2MckCno2Fj
         WZGI3Tu2pEPkX9I+9LHHoIjKsjatocvyEagGn6r5PF1SbitxRY421Lat6HO63RRr5Bvg
         3KmcFNivK2zuxg7a5AaOFioBl4/zidqLVj/4gEKeeiV43NtglqvXmoXcgXm0Qu/e+Dpq
         HrU7QRJbHj2Xr0FoioQ8m9Di9I5A7RA5zGx5KCqa6mtVZH0Brlx9B4LRivybwkgHxKBf
         r8qA==
X-Forwarded-Encrypted: i=1; AL+hErFnWJeJqTD3O/Mi6NxfDtcPyzlgzmJ9j20yYw5isGDHxaRDGh38CPf83YiC9euZgKzJmUzIg2AOg58L9Pc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+G1I5VZFXaaffoAtR/fu19qRN64vbK5v7CVcrgVzSIvsrGYDT
	spp6eEu9id15H5PlYqFO/ujL7NerNt/JRpxSnNWR27LSD2HWdDTiUP1PWLfHZrDtSim4SuYuUbL
	rOjFlHQlKv58zV6GzV9rVU4hOIy+5dFo=
X-Gm-Gg: AZFdTZfmtTwufDgKfxFBYuDqXxeUFSjhYQtAbN/RXCxKa5PtgGn/e6fbZV1GhdlUkDx
	rR9reVDd0i+PUesBn3I+BHENfdZgEgQ9H128g1aMIMRXS9pozBUGGheOJvx9drN6fYT3MzYm15I
	toSnu5Rv7gUnawQWZpv9YWbUT0hWAuTybWx1bDHab3qkYFqazunxdAdiudj/nG7wwVq3PyjWTSW
	ZpidGQ7of1ZY0Z6HPwS2XbLAi3zOfMxpqz/7zyKvI/c48N617a/Xc2hr9fJ4Lmmvs8g6EVJeXA6
	dYxSq7aSOhwiBObWb3ip1egVS4UbeEAchTybRpY5tYTRaDhLGbxk1K/b5WtLfLJLu/BITr7BE8h
	gae6qxGglXpidphgM4+5MYN4x+T1cVAkf2v43AI6vozBs1vVPjvV50qsdLr/X6l4pl2cE2hO0T1
	ORAKHSPkID67Ay2aKlsR/yrg==
X-Received: by 2002:a17:906:1c08:b0:c50:95bd:e491 with SMTP id
 a640c23a62f3a-c513a84b2cfmr2616223866b.28.1796254650917; Wed, 02 Dec 2026
 15:37:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260816143835.1068971-1-julianbraha@gmail.com> <20260816174129.GU2636677@ZenIV>
In-Reply-To: <20260816174129.GU2636677@ZenIV>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 3 Dec 2026 00:37:19 +0100
X-Gm-Features: Aa3M54rx2hckz2MhNjDbIbtwPNCSJDFqfG28r29H2jdQ2LGS99vxCPZo4oSZuLo
Message-ID: <CA+=Fv5ROLcA2_LDsV9xBJFOr2GcotTAPQ_pgFBZxKzWzGa=C6g@mail.gmail.com>
Subject: Re: [PATCH] alpha: cleanup dead ALPHA_LARGE_VMALLOC
To: Al Viro <viro@zeniv.linux.org.uk>, Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, qi.zheng@linux.dev, 
	akpm@linux-foundation.org, geert@linux-m68k.org, catalin.marinas@arm.com, 
	rppt@kernel.org, joao@joaoff.com, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	david laight <david.laight@runbox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian, Al,

On Sun, Aug 16, 2026 at 7:41=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Sun, Aug 16, 2026 at 03:38:35PM +0100, Julian Braha wrote:
> > Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
>
> > meaning that all references to it are dead code.
> >
> > Let's remove this dead option and its associated code.
> >
> > This dead code was found by kconfirm, a static analysis tool for Kconfi=
g.
>
> See https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

This patch and Al's earlier RFC have been sitting there for a while.
Looking back at Al's RFC and the follow-up comments, David suggested
dropping ALPHA_LARGE_VMALLOC, and Linus questioned whether Alpha needed a
configurable size. Julian's patch is in line with those comments, it keeps
the existing 8 GiB vmalloc area in a single PGD slot, so there are no extra
slots to preallocate page tables for.

Julian, could you include Al's rationale and the link below in the commit
message? The old code relied on the fault handler to propagate new
PGD entries, which was racy. With a single slot, later vmalloc
updates go into page tables shared by all address spaces.

Could you also clarify the comment in callback_init()? With or without
SRM, the vmalloc PGD entry must be set up early so pgd_alloc() can
copy it into each new address space.

Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

I build-tested Julian's patch on Alpha for-next with defconfig. The
kernel image and modules built successfully.

Regards,
Magnus
