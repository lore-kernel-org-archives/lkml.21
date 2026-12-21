Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852835;
	b=A0xknQTPgQfc/P0pOEeP0KTZXI4mQjCsH3HYtLFJKYoj5roDRz6gNlAb0/Vl3o3D5yBY
	 OcqdiyezZ0wjZCCTvhxTIGharlknp/3G0WefAdMT2LEgAjoBhbCIodkVojy5h9YB8bH4f
	 FBoKKgn3ZTHVVjzJRWj9VEctIcLEbwB4RzBkTciSI95iWX7liLUY3LBOT/iFdfIDEN6+T
	 RdX0ac3tatpzQ/Eto0vsqiMnz1Gn2hiDiR6IZ0fskZlZpceISTm574udYykA6hv7p5U43
	 RpoYIZygHbOajyBm8F/4Lmhuzn93drp6xHr4sHyoRtM47GO+MsHQzYG3iEG3f5OCgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
	b=YmIONKBmwXb77ZNBEHZDNEU0NmDwlLY7Su3npsBfxH8Bqqc5BcbFvJc5detwH6cOUXPw
	 Cq4pwAyolQsf4jRJSmO46Y2lwDy3moFiamkzL45N30YefxblEcEDLoO86iDz/gfvMO4J6
	 8A1tVTVoKW0d0hGklu2KosnlmKCsMY5HXI5jJdxIKNdPlPCNlo72OO4LhV02hsBFkCSLz
	 mi+kMicHex0tgjjzf2KDltuz3uqsYQoVUeJjx5VhfRnLdaU+KFPkz/ALtmC9ZfQchFVZU
	 rItJ2we6kUtrhxzaACzp1VofnCOsM6etQQ2bofEm9Otb7gmecqmCmVMUYUgkyVy7QKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AC+7tqVQ;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE716606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE716606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AC+7tqVQ
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b8f7e93005so8670407b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852834; x=1798457634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=QX+j1dFxyOidWG4nS9WWuaFCiciw0Ph+GqPr3x4rczOIWnm0FGP/sVHlSHj0LxwzTC
         gwOhv1hpWBOnZ8CzbNiKSWcbP4NgygLQYFGZ4Lk5xj9/m1Lct8LvxxHx7V/1fZtj3jst
         h/XRLix+eInHFne1aOQx9Zdy/ueP/oRc33TF0rOQWuO16EfGJBqooxykSsg/HgTvIfX8
         mFaWVcZcMg/f8cOPIkUcg1HUFPB5ImLnJTIkkvd4vA0lB9sywn5jHFJb/d2oA2qxVN3o
         lqA6nCrvaSY4wx+5MmuhpmD44TTEeZ9lr5UAJVBYpHtkHxmNnBPriw2DqeEuwqrkjINg
         R1NQ==
X-Forwarded-Encrypted: i=1; AL+hErF4pkHDnjD+jSCI3RnoHnTylYIBp4pJSLf0DDX5ZV5kLtFE5Obp19ux9n9bznefPRqk5XwVUehj9tyCm5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+bQnMpYt/EHnoPU/iKPyPvfQvs1bLxPG+KDJUZ4g8rfEVixsD
	5d+XTxg7WaWU4NPYVEGpysvTonSWdY/UkFKpR4EfmfqIQY3Jt8uH8QBKO7ZeNI/JahQZeXfGaF+
	aeBNM3gUB2h87/pgkptlUBDB0UkB+GWS4yWc24sxYniz1gVJN59H/rYtMtXXaut/1Wle+a542dR
	mw20ry4U0b4GojJPXREz5/zLZaP9+pPS2OMip0zwq0KDVmIOPgfxp4vMUdY9skAo6PQ0MixWC6U
	JgTXq3zVvQi/VLxxOjTSCelrA==
X-Gm-Gg: AZFdTZfMwqzjX/CUhPhEj20hXuSL2l968gD1JSWbrii0crSp6MrzQJQP0mmJ35O2vzG
	9y3C74w1oeG4D4e79hh8EZgl7sdUYvb5YOS4UZseTsyyW/XMr0sAx4RUgpB6COZdydyVREti2Pq
	XFD+1+iNaM50FTSr8cY3EmeGbVZl4DfN4jsg5lNf4XNOmiXUVIjFlD/l/7RZWzgbqxkG0HIutZA
	jFBYGpw0OqwtTZ/7tB+9fJdzJ9Ro8jri9Irb1m5dEIOl535kVqxVhsToKhv2gCgBEKv3hxt/p88
	cY5Abz76kkn6vvReMTXR3RBWpzr3I6FAHESjp6A7J/sEWfj8lIH3tOq7RO8mR3PrSCxcOZ2ZS31
	R5Z6PWVgkyU1Bj05vtzmU3A8yYxS/i/An3to+sOU9SWiBFptecZ+439R9v+pKuXZd+XtFQ0tT1X
	hD54ZMNX/8GIVMS9mUAky+TtFMbCOlbKRDTLezVNou9aVInbPtnF0h
X-Received: by 2002:a05:690e:4799:10b0:681:d70f:3641 with SMTP id 956f58d0204a3-681d9f7e543mr1135958d50.152.1797852833846;
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681de0756e0sm188575d50.26.2026.12.21.03.33.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso1101329085a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852833; x=1798457633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMs/fwSAp4WUnPmwHYOdr4jwWAqMHAgGhR/NVSbDI6E=;
        b=AC+7tqVQCPCKkchIVCI0ErCKKssUGC64Z3cJePfmYTe+dnIMDcyvbinKTs3HfcTs3T
         +pDyaNnUhU0B5rLQVdpq2x2bboncJR6fCO9EGYBnCFvzGaM/xLaVJx577ITtBBiH+PTo
         UO6AoaiCFQsLNnG4TAi2Mqxo1/16uFK5e/UYE=
X-Forwarded-Encrypted: i=1; AL+hErG0cvGpB7RpMFsRiqalpoT9H37Ya9XtiGQVluMTX1OLzMMhOj32i9Pi9e5UIB7Eclq1z5YohFJBjG9kRN4=@vger.kernel.org
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871590785a.61.1797852833199;
        Mon, 21 Dec 2026 03:33:53 -0800 (PST)
X-Received: by 2002:a05:620a:230d:10b0:94a:e36a:1dd1 with SMTP id af79cd13be357-951ddbadf85mr871588285a.61.1797852832805;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 3/5] wifi: brcmfmac: pcie: probe again after a resume through firmware
Date: Mon, 21 Dec 2026 12:33:43 +0100
Message-ID: <20261221113346.3527575-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-4-dev@deq.rocks>
References: <20261127173549.29335-4-dev@deq.rocks>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 18:35:47 +0100, Andre Eikmeyer wrote:
> On these chips, when the platform firmware handled the resume and WoWL
> is off, go straight to the existing remove and re-probe path. Other
> chips keep the hot resume path.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
