Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=L7hdoKpitZtEkBgSHZ+I6p6VODPoUu16mznLPbxxeKyqZ0tH6+S0DQyHA9ojgkE5HfoL
	 zbE1WXxgA81lD5uOj/Unb/Wft694i+c63H8FPFXB8Jf0VeCsh6NFavZRc1U7EOctIVV+h
	 Ct2GnsPEMLmlXnkwJB56fCyCqiy8QH9MFf6Km+T2P7mtFPCHCU1uQpNgdcVIB+Cfoy6zc
	 cPb7ucRRHTdc0wsZ9r4ppppQ1T4jqBuyLkhIyc7myCzUPSfPxTKFD2J/nHHVyfTsXEGHd
	 EHr96biVtxGLioiJ1sa27ZtQk4xANQiwehyrGG32Ip8lpksi0a+OX3aT6cANDeOAjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
	b=VMZRgZE4t6/Q+MCwwDesN2c0bgmN7RK56hO+mdFsfLz4IuCDEPwGHXLcVuyM/On8julr
	 oC9m37FfvoLFN+wV7LX0h2Og88OoTj7c5VE5iwESHWncHxeEhZ78nKbDyTs6SeLFdNdFD
	 4q0vHwighQXyomuIuim8Dpl8/N30aA43XuQSqE3SRLBQ0pnkXtIzy4bCT+akgXH4tZkGA
	 ug0Tkaa+42C4JOURQnJxgZRCYaIslcfEdb2ObhSHXggASHTdlS6n4ALuHv3e9HBykNCe/
	 xKjW6389fczEiAlEmrYb+RQjeZvZn6ghbjcHrwTzIr89gEDZOF/NRDrGqxNvZq/9oOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9036606A6B4
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9036606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5276c2a802so157549666b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=kNQzrgVUstBGR4mxRst8ju6SFoQT2XEDHomux1O31jEbkV6PdpcVLQLSpBzCPLo9bG
         UAimHHtCtbbUUGBE+O4eAubHDghJh3KtJAgRrkqlztdvtU0mJkD9ZqUsn6TGqru/uGhO
         U4Y6KoGSNbgBKm5nPXS4d+riCxIfpCUkrM3XctprmgBganJX/sJMuwiDWrwXgTV8g6km
         s9EYI30F3R98nzgiHiAKdtdG2uRtrqf9b/6thmd2sZrdO98n/etAAnE+wQURh1vlmrq1
         UtUbQWb96TBT9knoQv8B/cLfPpfBwmGE9mDQgVNfW5HrnPf1KcsMh1l9cxuSY9/94+ji
         xaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=P/r5LqPdDXWInyZO9ed8GsFk7wHqvhr6L4xP872kGjWFffmUGz0+b9IA0DKI4+qivJ
         ryK3RkvgbaOk8tc/u04AoW1wJc5gNy3lMN2dT2UqH/Z8mY1CJXvXroc9/JzJrpfh8Tsv
         M2t4c5pTf7QUpiwm2HMf2RhL9uePtvkzfflQKV/js869ZwuWHfZIL1rKbL3XbODg1IXA
         8XKKLsjQG+1vytu64226ujidbptsMFD4p7rWzH3XLwZUS63xGmW1Tl5/r82YKpJB86jF
         Jb34K3hNwfM1BtunHgYIo4ttpMnKMYQ1Hjlmb+aDwKcPYDV+YV5J1LOi5AvB28wCC1nP
         6WJQ==
X-Forwarded-Encrypted: i=1; AL+hErEynkpiBJQUc3WiiSIoylDWECmfh8ZlX8c2GL1Eij2iP0r5FhdurJLwUa+t0RA1EunK5G5oWi0b4TJmKAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rPNdO2mStjVkXwhPhABTQz9ziGPrmIL9m7vzzvI/zMHp0SEtl
	PZzAiFCUyrctR/M2wuxFknZ5ivMZjmluDI52OZOkN9kdho7zMegab1/OEVEI49oN
X-Gm-Gg: AZFdTZdThSDhI5TqnfuJC47tWBY7z6PhmuvTs3KqTc4Ue3YivUkwIJJwD0VrjysV9Hq
	9k4RDxwtCqO267TT1LM7GqKRU6RHgcTDAFqx5RKDeZn5gbFamiqTlYCn1CbBgyDmpX7PTpfq2OP
	WXQJad97QAzU7UrgBljjJoJp0RjdqfRlXiAPA4wAafCdOurTskF5RmFEmXvnKh8SF+GppwDc8xA
	JhEJkbRDGoJOS4WnFGUb3nvMSDoLjQSA4j7BagkUidVG+FJBV8ruW7mmni/9xEsnPYgX3T9v6Fh
	5+fOhyUz7KNYH+mJUn5tDQpVWnxdWopO47sBLrRAs/hdxBUx9ojL/jqbHepvW7dUxRGmFoh59FM
	JEO2OChyB5Q4hOBLSaCEyFC72lUJR27WNp/Y3q/FKUOM2CdJ1KJNkt/PCoiwXzM5o5JyUcrsCTf
	TNbmd/SAD5Omlb6LB9AiqtXR+yzu9HyI+yKddCBTPY+H+Sw715FDi2xfijjlKPEkTh0UaD0GP9J
	FKg8g1CMku16Y7kT5D4H5GvMmVzcEYLDzhJR7AvM7/oN2HJkKlCIaJ+8f7mj8qN4JbOCBJbNm8D
	pSrhkpjsSTpgQzvG4hu9YTL7c3JWsLVRe2gxpLzwhiAIGiQ=
X-Received: by 2002:a17:907:60c9:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c5261a3985fmr488732366b.3.1796575462229;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm348230866b.42.2026.12.06.08.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Sun,  6 Dec 2026 19:44:19 +0300
Message-ID: <20261206164418.1881017-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPwm2b85mMpF6CD@ashevche-desk.local>
References: <axPwm2b85mMpF6CD@ashevche-desk.local>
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

On Sat, Dec 05, 2026 at 01:08:11PM +0200, Andy Shevchenko wrote:
> > Andy asked on v1 why this is a brand new driver: mainline has no driver
> > for this chip or its register map. The two Imagis drivers in the tree,
> > drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
> > and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
> > devices, and the SAR drivers in drivers/iio/proximity are for chips
> > from other vendors (Semtech, Awinic, TYHX).
>
> Right, but sometimes different vendors doesn't mean completely different IPs.
> Have you checked for similarities? (I think it's implied by "mainline has no
> driver for this chip or its register map".)

Yes, I compared the register map and the programming model against the
existing IIO SAR/proximity drivers before writing a new one, not just the
names:

  - Semtech sx9310/sx9324/sx9360/sx9500 (sx_common core): status in
    STAT0/STAT1 with CONVDONE/FAR/CLOSE as an IRQ mask (BIT(3)/BIT(5)/
    BIT(6)), phase- and PROX_CTRL-based configuration, no protect or
    soft-reset handshake.
  - Awinic aw96103: 16-bit register addresses (IRQSRC 0xF080, RESET
    0xFF0C, CHIPID 0xFF10 reading 0xa961), configured from a firmware
    blob.
  - TYHX hx9023s: CHIP_ID 0x1D, PROX_STATUS 0x6B, also firmware-driven.

The ISG5320A matches none of them. It is an 8-bit register map with a
single IRQSTS byte (CLOSE/FAR in BIT(4)), a protect-unlock handshake
(write 0xDE to 0xCD) and soft reset (0xDE to 0xFD), and a two-stage
coarse/fine (CFCAL via SCANCTRL1) then baseline (BFCAL via SCANCTRL2)
calibration; a sample is a 16-bit CDC value and its 16-bit baseline. None
of that register-level behaviour is shared with the Semtech, Awinic or
TYHX parts. The only thing in common is the generic "capacitive SAR with
a CLOSE/FAR interrupt" model, which is already abstracted by the IIO
proximity channel and threshold-event ABI this driver plugs into.

So there is no register-level IP to reuse, which is why this is a separate
driver rather than an extension of an existing one. I'll add a short
version of this to the cover letter in the next revision.

Thanks,
Adil
