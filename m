Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687390;
	b=QfFUb85xRSkER389PKtXJG5x84ys46QbHRLdABm9OAcgtQjZaNOQ9NG9+lRfVETasVpr
	 i7mqG5PgzsffTkEtRK34dVzoDDOtLWm0kKzBK2yLXUcu6eaaNuCUn3OfNoJRmfky9AfOX
	 9D83yOG592P+RX0QBje7vcOjqADFTNuIM8sDRPT0Z0i/54lvHOVQ/Jy2YGrTRU5cGVvbL
	 qYXrlcP6qxPr11owDOYduX1Tp1m6dGQ6K/Uv+tBF3WDr3bAmlqg53EmDE3hEEBputSMp6
	 SvwK+QH+id8pwcJX86TV2d85JEo110L87yJGuhToqQ/2qwLDYYALfUsdegJV/kUM76g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
	b=n4mhCWzvMGgJI3AGDXW1ZknLCWxop5NKoFW3EQKxVJqOERYmLAAnn2PjB8HQgr5cGPdt
	 YoZJlSTe7eN0H4E5m71I/bFMju+egplNhJHuDlkV2FQ0hTsHaLjJT6r5dI89OCaqjgWNk
	 VXM31IoM5D/VeelqoJQ2S1iQMXKNa7DKQyf6FSTM8E8BH6g/kmmPa7IoyhOKx6+Iul5Eg
	 7m8mE3S6dsy626PKcR3Keg7XNepfu7MeGnwMAcSdwD9lQxjaWnzNTshfnup0bcPsuKCif
	 QN3lM2Z+TTq5gp8bK0B3uw62HsxlNwLuo2iZ06SPsmiC6eic3aMY4vicCGrITZFSEUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwFzwhnM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA800606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA800606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwFzwhnM
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6ddef424972so3420623eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687389; cv=none;
        d=google.com; s=arc-20260327;
        b=MX8cqB8/Xpyj/ftojdN/n6E6UiYnArE/INQPzvAMKUIQJzmpnMolr30XoRfJ+6zMbJ
         vHOohpJizXGKKxoZWC2bww93OjpDzmP53u8ccovu0ojtlZPxlFUt4hBAbVsH0hZoMPvV
         V9mH3m3sHQYNVWnEkHJTfXTC+BYOOhLk0J/UKUBZrohbWrDStUwRQS1QJNaicg9DCfZ+
         KF6RQzGMvCxQ/EN+wehJDn8AMC53G3/MpJ4gPjWR0VgCrDZNFMSTgfoDjM9Z2QkNJ0q1
         eENBy7dHFaG1dUvfFKKu+WufsqJ7biAKFXZVS1QOyry0u87nhoM00wRI5PUpCuvKuprQ
         F+/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        fh=/WC6HFyWXr0RCskAPAn5nFUj4l+bBUCBV7yrQxGrY/8=;
        b=ZASnw8bqpC/yMZ62qYoWOPpnI0eaWPW1qNIxz++yz6XoTTolZZgvWQ/muTCvu6YyZg
         GoYSTZ6FWc0YzjmuiTEwcqHpbIV97VHG2JsyW/hViHMamWwL5hzipy3NLeKHOftk/uS8
         RSGgWIjo1k50bZMr3vniMvFo/WpUMJmuVW2Ygh4pSkWzxuuMK2BShnAdZ32Z+3MXjK0U
         idWz2l2WIDsCnYKhVKNZ1MVevHlYNVtHYJ93KrrzOaj6xqRog0CMgIARwJzVJv9C9Nd6
         7q6Asx4thEVvH5hP3wK4HsaASZO//vIjJE5XSQUO5MvQWdiz7mzerUSUAXW8ruGkpKhw
         xLXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687389; x=1797292189; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=hwFzwhnMnyb8O/8Qa+YNfbsGbbl62xvZbAF8/1fHJKphQxIsHiOjeU1qTNyeOaxKBc
         t/4xdEm+U6jrT/hm9AlgPngmXfrRxAt0dbDoAsQFkIGhtU7HsVGG0fOT6Sj8v37NnC71
         sfpipPXsOAEhFRwz37y2PCuMkxOSOaNFAZyWKXSlSrbz2psezSFkvW9gQgkpF2xIAhxT
         ezNDW23sOcvFylqsVAmMJ3SgXILvMBWPHT+E66ONV0XSA27X+dBNPyTHcDCAYKPFWk7K
         4UQpRKqVh+Utvg4PfB0FjKEr6ocPqwAsFQU8k1HBxa/MoMx//Hc+732ni3Glv9ROTeZK
         s3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687389; x=1797292189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=ElXgtIZfWLmXm7SgrrFVLRg1L+Chim1BMsEPNFM14qgO9sg+id1sX9Ln1rhAuG4YQD
         /1t1pzsZxx4rZOP2C4uZ8ALoCieFZ2Tw+l0wEVdsj6zYQqId6TyDXE74Fw9CceAMfNtc
         hFB2BGfOLdhP8r1PJzzrTw8/o07q3413r6ZxeS28Z7piNJsMBCT4jk+2i8WKU6zWZXen
         aKinO6JnCMzPQbwE6V1G8WbmgqmXzLc9IeAI3V8vWnypmeqlQtmZ9AsvLzwUqpXiWxb5
         G+5RgWDLzHiryBqYzT/9Jk7h8s/fr+7LZItT0msRW325ivxvXRB3rqjnrFQMSvyZsHcs
         JHLA==
X-Forwarded-Encrypted: i=1; AL+hErFdK/OZdtA6ANuQrpudUMqsTRhnNQXWp2ZR5Nc4N3PVPmevan2kJcwz1rhCTYiKlEqrInE1TmH1mQeZyHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z95BsiBokEH/iU1h7IsorP9fOyA0bm/bTpR8du5M2gK4HGuh/Pr
	+D6EJgAPy1Qelm/GRw9XVP+XC/LzGGEixxGFqHqUFL2A7inGbtsj0P4G3aUoX3s99TR3p6tai+n
	9SxShBomRyTs5KYe3gjc2k8V+EBvFfw==
X-Gm-Gg: AZFdTZcTcEPpgyCI59MyaMFnMWjOUqDp0QT3CiIfOpB2AELNJ8GEWiWfQf92SC1JhPD
	F4ooRAqpmdg0lxsNY3wo6aOpE7YMslXVGXGVe3/DOOJA5jyjsWNgitt6eaTgyHAv/YaDuqfLehR
	zMi06mxNpOQ7rDuhNrSfyQQ61ezM0pPQTItaYoRChE19A51qhgofu0/nu+/WWE6P6lk+nG7IGRD
	4zmXuHoileBNGh6ZWvtApex4iG6tbTJ+ggGj4pFdVDdVyzdpa8OGmA7b/ZHmnayprtN1vIUOmJk
	QxQ5mB+jTXK2siA/8AvRnZ/LuMWj2WLkElf3s001AfAETOrd5c8ZgbFtVIxud6kIruRZ3hZwlwA
	a7SHbvjCN842xrfWXJFhhALLbJj1JS8TXzmU=
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id
 006d021491bc7-71bf2071dd9mr9535099eaf.15.1796687388624; Mon, 07 Dec 2026
 15:49:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:49:48 +0000
X-Gm-Features: Aa3M54qvCkLO5ICIE9SjWQPvYyGdk8UBQbrRnu0_iBvm9SlDHjdyoR7iCDKIgIE
Message-ID: <CAHgqfrWJvhApTHzckpRNXHzJ=6wJjWDK3aGrFRydrfbh8YSXbQ@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS GPU INIT02 results clamp all OPPs to
 600 mV
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

We observed a GPU SVS calibration problem on a Lenovo Magneton
Chromebook (MediaTek MT8186) running TillyOS with Linux 7.3.4.

After correcting a separate thermal-zone naming mismatch in the SVS
driver, the GPU bank's INIT02 results were all 0x20 (600 mV), including
the 850 MHz OPP whose device-tree voltage is 800 mV.

As a downstream workaround, we disable the GPU SVS bank so the GPU
continues to use its original device-tree voltages. All 16 GPU OPP
voltages were unchanged after a clean boot with this workaround.

This is an observation from one device using a locally modified
driver. We have not established the cause of the GPU calibration
behaviour or whether other MT8186 devices are affected.

Tracking issue and supporting notes:
https://github.com/macg4dave/TillyOS/issues/31
https://github.com/macg4dave/TillyOS/issues/31#issuecomment-7469618276

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Is this a known limitation of the MT8186 GPU SVS implementation, or
are there specific calibration registers or diagnostics that would
help investigate it?

Thanks,
Dave
TillyOS
