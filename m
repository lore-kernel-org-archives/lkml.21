Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797557495;
	b=ySZ4cQzcuPvmXKllMO8ONgeXx92MTxSrOGvG375Z9E5VGf9baO6SmGLnfJSWooC66XVB
	 x5xYaP8EqxsFS8HbDtMzPwqP/vaL/XQctfnf7YI/G9+gPZt7bdoKlsdRpgwTekfvo1P7N
	 0KPkc8BknJag7flYZGkuyxEcs9Ur4w8hcVZdw9n4wOCZZ3Lx2v3tkf3ORthMljxPEtmUO
	 +LuefNflsWq+OyxlpnTH8//HoK64prxFP1/kad8e7JOokdqdn8yXDCo2SheHVu/XfxTPn
	 GeOIDMO65YdbYATto8axE9sllErbNAGzSv0vl8XLwmkP6uNPCiHIEkb81tfLlXoq1Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
	b=vJDsSXVOyfdR0q8qrgiVNavPoeqclEbsZFhoE1+gMxWPruVttZf8IvssXRPkwL8mRfW0
	 I3Jceaq+voT2+gauKPZmHurhQVCFYox1UaTvIywD5mZPiVgI/WbO9mmmxoX/PQDObGXkn
	 2zeroq+2bD+H3uPzt/G2fS+qvf1c+3fWB7q3ldu/gSuPKezu44EP9LyFXuYP/P9o8C6iR
	 cf4R7P+TfctY2+8COjU9nT/MoNrQPV0wfPqHF6BuQoXRg5tqMNceF3bgjKRo0UsUapouq
	 LEn3ZZfwZUbtLH2CqA4sY/GT9oaY+3LdBMChgoaw2Q60IZZAd4BuoapxDHrl+qIe5uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IqmMaqms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A512E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A512E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IqmMaqms
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86288992de5so80144a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797557494; cv=none;
        d=google.com; s=arc-20260327;
        b=Z97H0v68qeZKYy64ZGSuJfWzDieAjrdulHc9r84UiiId59QNdq/ZGCtPP0lNW3uICS
         8wcYLuxm4VA/xIe76qkGF3rcWKohhZYjQsQ2jSXVxbOxfXa3uxiCLTuG4xKja9p184vJ
         Hp++N/kJqo1E71qAb6Yr2oGghxdZbzrc0OY4ZyBaaSQvJFuguTP9Eyr35HBq2WuNyqYm
         RYjCx2tM9mhyUDtFaQg2sAbrfUEKsJI0dwmqrcWI4puUKZ3INHza0ZB4Bo4iFts1VkdM
         TyKmlsu1xDroVXodSjmb1T3bdDuEq0rNCykLcLNud1bAGQfgcBueffVL9MhCvJiTrCUq
         mNeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
        fh=4eDTcYziqO6bBz11GA0aMmGtaPz3rTtVMZCgt7dhUoQ=;
        b=NDwDEuCqH8cQOFiv704gAOGyO+d2Z1wAFQGCorb5uUlpkSkaJ61Ao4AgdN8oBsvAGu
         m4uCCh9aVkfgHmV6V4r86b6k3YOkzkeyeRq+JC5Eh51Gxk9fxKNVXNcDG21HkAd7E+Zp
         YOR8hMEBHpxLC4ib8IazKWGy9c7JzJV7CUI9zIUN8+748hZmzwn11dJrS0cd69jTCXO2
         qBvD9nb+Wr1ideAK2B2jWaI2dTz0H2DqxOkn1HfByumnNpho3UNK+9s8Nc8NBkka8Y+8
         HnDm914AjfRORQxilXbAmV3j3qSe9p9H6pRMKRX70cw1pSLWyfM493ncC+bN4mdFdJXo
         JOVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557494; x=1798162294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
        b=IqmMaqms/91zp/fbOkbjHqJdDIDcqXGpy3CK6lj4NdIY6QGqOvAWsiRfb+CWa0axDv
         Ud2RtTAfyi3LndJpbFs9G/la1B0wwwnlGwSTzjLAhTjRGuLHp6lvdTQm1p9noiERCOZn
         P5W8bnWw/+xWOo12Qd7b/FcdDwPA277MDQLfKkR9phUw4FRNqIQjbOP9yM7aoDRtkz1R
         oJzmVOu9Oc7NbMMmg8xC3wWvEwcpiOONgCmAFkZhKejBcmMK4hg41mEfd7kT1GsvNx7b
         Qd1Q4E7OFhr+wIC+fW72ulo4OLPNGtHFqwsa+svcT6kBfcLVPxBdVAc+WzMzo4qwXkxL
         LIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557494; x=1798162294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hW1gboe/ad5pcpwW0Ndxp+lr1Yo9thzXL43o0MJGoJA=;
        b=eqSaC84V9ggQU7HvB1WEse4fWJfB5WdD5xejhyf2qRKQG+FCRJcv5WF3bvpimZoEgl
         1tfxS/yeFjQ/iTKek2H0A8S3x7Avy2+qWIAREZUK9djw2oQCCNeZpYEsAuvTLR+ih1Y3
         WzsGgeYndwMbkV33KeArP7csmB7xahAeQCaxZBjdi6DpaO5Ci8DPvYrKfggXuSksnlBH
         SUWmK2EkQe1XOUgT9Ds3B7bqrIAq7PRRagDU2GLGjYtqLTXx9puvTReWSRdilZOb78/a
         JKi3/Kjxf/3hgxJnh64o7l8WAuDBpuheSKbHTh+h4mRTMzpb5ktdS+l2il47EW0aMHnC
         e9/g==
X-Forwarded-Encrypted: i=1; AL+hErHAVjFX2GivgaYCZXED75ZPLFAjNrOWTxBxSt19ROTvUXDPwyH6lv7nfoY6ywbTT8ufwrCG5TCeWDCbGP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc9MDU+U2qmc2bAwyrBkyy1tb0Ryol5CwhHK1OS9xY1pTsED5d
	OJEOxs6NRnb+IYoY9FGPasCcgN1XMTuuT+kBU+eL57ZVaZklISGHLwFZVHOs5Ttl018tfUBJhtE
	i//6XTP6ATdi4UMHkg/uUF8sHA/1OR1E=
X-Gm-Gg: AZFdTZf66VukJuHfoCk5CJ2T7DYV+dlhzhSWoAMMUALLkKunemzHRS2+MNlfC4bhv0j
	QjjGTkMPkVgAp6IT5mjiuOSSTobAwm0XqyoIt8BmpR972f8oW3rc5wREtye2nQrHJMQYJr/GXAw
	AqYfrIgl3VXInTJllHxXkKunDzwBMdnrvqTEJ0jUhMAraQLoGMn13HWv2WLCc+IQ/B/QdwafQ/O
	kEyFZGaUrR9PH3OilUBJc4s0RL8asu+Ha5DpQc7Vjxgogbxh4tlix0ZCN/aCCDRpzjnXki+1Hnl
	DjzIFaJX97gnJG3A9jSR9VNFiNfcK9thl9gJGNADsGd2X/Jr4FvX3kCu7wIKZS8ayM+GbEqFUJY
	ZDkVy5eOpubBbtu2p57KaZXGDSLTltlqcu9xCN/AUtYH+4GUPln1h0uYSZBBr24J2UVZZZ+r88C
	HAPX/MDEo4x8HWeAWE/Xg=
X-Received: by 2002:a05:6830:2705:b0:863:43a6:244d with SMTP id
 46e09a7af769-866304f1d28mr2362116a34.5.1797557493230; Thu, 17 Dec 2026
 17:31:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208095822.2975972-1-wirsbf@gmail.com> <179748700107.117346.8557648641275144343@gmail.com>
In-Reply-To: <179748700107.117346.8557648641275144343@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Fri, 18 Dec 2026 09:31:16 +0800
X-Gm-Features: Aa3M54pJy41HY0w2Sn0WCqEBaIPtusvDez1dhiXQzNqtsN3uDKVgRI_Gk08blj4
Message-ID: <CAKGbVbv8DvwFa4nw+B81sXRfYuYz9HDCSxsTE4nrwyt98NdLHQ@mail.gmail.com>
Subject: Re: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I didn't receive this patch either. Could you resend it?

On Thu, Dec 17, 2026 at 1:56=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Hi Qiang,
>
> Gentle ping on this patch. Please let me know if you have any feedback
> or if anything needs to be adjusted.
>
> Thanks,
> Li Sheng
