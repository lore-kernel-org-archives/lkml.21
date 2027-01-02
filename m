Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857753;
	b=29AVtzJTk0U++noeNt+/wgDS4wogzCy5NdOwYmATdgvl5gXQ1qFj7D+XtySOuo2bwr+J
	 N69mKO7o6YSUmFluxWrHDY7PUlksGC+DOBI6eGz9nKdhwsuQP5PMasXRgv+CQmT5hrPN3
	 WOjfkKaVPAln5gJHFemb5zym2MtgX3Rd4kpHRJjt4tjD1sWtYawFRDFRQ7ck4eR3hTic8
	 7fgCJDbmyrp1h94bibOYDC30ZOzH+3qtU03ftqbHP60EXlYI4vsJJjejsB/aK/OiOzOQP
	 Pu59Ea9pVL/W4vuTZyog/iJLXZgPRKmBEeAk82WAmwY1qzo03ROY4orpPuXo+XbrMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
	b=sp+bg1EB1DtK1Fc0w9gQQcm1GPIx9I+MoP6fkXyH/P/h2jmdidnIY2nrTj93VA91REKh
	 X00tql2lRQKga+AMsTNv+coPCJLCghxFGHMVfTLE4//6iHnYr2+KlsOYENh7ME2dP8G9n
	 MYWNIFn+M/Do5E0B4CysWRFtW9cmUBvhl2RbQbxgjidXPlbugBri3Ot1/nIsM3dNh0Iyv
	 Jc/oTvm1JCBQXIhipGkSJt0ujv07gugub1q57dON9pV/OeN5vmCdsQl+1CW4H134hak4j
	 9YGCILcetXK8JIT8Wzn/gRQkQs/G3qIQewRaW/XF4fDftpmCTLSscgiPVH1GdrrtbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzXOc8Xf;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6189C606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6189C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzXOc8Xf
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926a49d1ac6so16682286d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 18:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798857752; x=1799462552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=QzXOc8Xf5tCgKcUxpU9gHoO15qt3hk62wYwZihI1J6JwKo7vNQf51uGTVVNE2zVQ0j
         LJNpq0L3dyOAAWV0XKDg6W7ZnqkWl7uiDn94sU1P+nRz9iKpgO8Fdr7BHG5r4KkMHqhi
         pYVDNLPhKAzR38iIFgUHdGdDC495zzzJEoSuovUbDTKF4llgfjbs7C2+1rp8bthW60Xq
         ckuxrlDtOB85rLez6FPLic6s97yGeafBb8APYGe/ao3++PJ/zBRuXtMHe7RXxyioBGAq
         69LHq4ZnV8epMQz/r1mj3wnZKmvlT31yv8x/S8YRoFCFkoHSRgPpd4PhMNMwzlkcfOgc
         OgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798857752; x=1799462552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=bzD66ERmJR+nPt2CuMdCd/aq2Ja5png4tYh5e3h7XWntcv0aYGeGfqBOn1O6MbTWiR
         OLxwEUbIo8uMkOQPIsZpQmrzswDLbY1o+nUXkc7mw03uozAgFmAxQrpstFPMa6XmWDgo
         AdaLxtdxHra/xG5l78aUcffe/Gy/tV0N9skp3707Z+taSlMHn8HoccP/8aubM35c6o6t
         1uswzu9gxPhpKuy8aF54+wr579hRn1ssAfdrliJJyA6JH149piSyorPs2xIobR9ABUYL
         ibYOHzKOvLK76ZuIL/pyfBVy3G8SeHt5bmI+poHC9qNPqlXI2HhyBn4b6bQp6zAg9zro
         T+9w==
X-Forwarded-Encrypted: i=1; AL+hErEWKt5xE2s5TyxBhlMlPBt6Z9C35XrVCE3YdYV1a4vym6tI0C4mnBwg2O2T0ypnRG7Q3rHcAYcmdBPHyes=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmdIGaPao4Xj7bqkj1b5R1CazETR+RUM7U4rd7QSglYzwzYayA
	Y/Qg/xxjWOnoadjdQTFAt5uLBs0sn0L9ETAxAhJACL5JHMmOofYPKdeja+/3Vg/onwU=
X-Gm-Gg: AZFdTZcdXuh0I/o+cQ0ng+hmd6YOZe1zn/HH/3v++tEDYCdnP33UTLgloZrZP0fsR3R
	1WsHky9rsDW1WQk4Mm+OVUMYBCIQIzFowR7jWQbvou5FS1VMYE0TP9gzlrRs7Zt116z47YsQ+Zk
	4f0A/uqghxmD7ybIwqDxAJVW30LcICElNiAm4JtyPyoXkh3EYJyde/7dxJDH3Pg2cyow7Gh+uXA
	2B/yas61OKV/2tbi+9KakU07VL3Wsn7B86Smflg47i9NL59a6pB7d97ELk4SqyaS+tKVzlRimzZ
	UnIx0KHK0Wiy6dgvm1eE1ORsa/wb4n8ddysD+0L9MR96M24UmcL8c0aELE4klU33YLuQUBMUBDf
	FNdC9OVpOjNDFwVhnUSYbSe0SfWSaaVM//UQGtWyhdGyu58ubj33EJDhOewPkvDRxpFXJ0KgbJ6
	3ymoq/wlQskzwvSzpk7hxy1p/zcC7V7kvwWITTRTlr9PEU0bPBXU5cclWnYb/Sr8D8uZzy+VjTG
	LNP5E04V/qGRMvPXs6EebEwcZK02mRZJxk9jlUcQ0H3pOLuiWtnnvSIFheCk3oKG6aHC/7ea9HJ
	7lrlPpcbvG+pU4cpV1JHpHBGZrRjVhhp+lvYr2gLLQ==
X-Received: by 2002:a05:6214:440d:b0:924:8508:be86 with SMTP id 6a1803df08f44-9249fc2d445mr564789576d6.6.1798857752271;
        Fri, 01 Jan 2027 18:42:32 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm340847196d6.42.2027.01.01.18.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:42:31 -0800 (PST)
Message-ID: <6b386417.1800fd7e.2efff7.7dff@mx.google.com>
Date: Fri, 01 Jan 2027 21:42:20 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a global timer
In-Reply-To: <sashiko-outbox-295133@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com> <sashiko-outbox-295133@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this [usecs, usecs + 1] period-time window reject previously working
> configurations on 32-bit kernels?

Yes. I ran your example on i386 kernels under KVM, 65536 frames at exactly
44100 Hz:

  timer resolution   unpatched   this series   with the 64-bit change
  1486057984 ns      works       -EINVAL       -EINVAL
  1486077097 ns      xruns       xruns         works

The cause is the rounding in snd_pcm_timer_resolution_change() that you
found in patch 1. The last column has the patch for it that I announced
there, which calculates the period time in 64 bits. The exact value then
works, and v2 will have that patch in front of this one.

I have to correct my answer on patch 1, though. I wrote that the case of a
program passing the low 32-bit value is gone with 64-bit arithmetic. It is
not: such a program works today and stops working, as the first row shows.
That also goes for common periods, such as 512 frames at 44100 Hz, where
it gets xruns. I don't know of a program that does this, and the value it
would have to pass is a rounding error, so I would still fix the
arithmetic.

Takashi, Jaroslav, if you would rather not change that value on 32-bit,
snd-aloop could accept a small difference instead. I will wait for your
comments before I send v2.

Chase
