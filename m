Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418838;
	b=k2cBo62Uza+jplIQ90zX5xGeXAO/dbIi2KZ7UxM38IbeLgj9X83XNRlbzR11TEQ7K7m0
	 bMcoJSHHURK/wcziEcfSSxNVR7uMbKEuqal7DSrvbXitzCLqPeEdaYzrW1IHRjyvZ843j
	 fbVnVMYuOpsVOD8niteeoMSMOK/NEkwPzmJrij5l/PqEVAHMccgwHJLsvOtzuoQPWk9FR
	 ksiEiOSXtTTp6d4VlBGKiHTX3WRsf7CCOmkHxdds//9muGbziprcjylGYHM/hbkyFKP17
	 wdM7Sw3aoBNW4U4OxjXGS9mSFVOoX6Tex3+5Y0xDZO19IZc8CcSJq9lDUloOKyw2ORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
	b=tzC780iO4/t2IG92vJLifyy0AjBx0MRjCD7uQ0LIvIoQ8B0INCUhHh5k55UJEJFgpHzV
	 O39wF0uFatdejhrcqQKJiQy9oi93mg1kW0kBKi6Ai1NIXMO/nfCBJXNnqJzQ3jF6n/637
	 Xif/eVCwH4lpACUgxtT0ZGwos6ViisI50GEXHLWLzVtzYx2WQ3sbWTmYm5PMLiGzQGK7Z
	 03iTlGF2mVU72+GFayhu5lZwWagWPiU8vNMgTTTWGHQGgEMLF061TYWOpTobAAq77rx5y
	 uALedlUdNf0iVZHsiBSjlWO0IfmoDJ0J0aCyEZv/ZPKiRgJH6lgHc35S0+XfXHW68bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMH9tYnm;
	arc=none smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70739606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70739606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMH9tYnm
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c5582c2868fso74029066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418837; x=1798023637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=VMH9tYnm2MAdCf3fuHil/vPrjGDwz6Dl0zq9zAylhQd3flEE/QvoMfhKTK2tXeBS3P
         KClf/U0SuJTYYDi2J1lvESnt0YkyDxJHNknPJm09pd+8cRlKWpDXZR2r3zZnWakWsDPM
         VEjP6+lYtq1awdu5a+l2XNVqB0Y70eUmelLeoD1qqMgKKAEsvVRGuBstyQBLZ3jIhQiE
         yj9ThLm3WkaiDNOpufAGN4DAqANS0uJJpG0xR75soHmf9GTjbQSZIhMo7V2v40B446gx
         wnvHBmP6wW14wLeC81ejIfRXFpIGmsTRM4nuet3jaDAn3/JPcLA0HsJH53lDqUawmMEi
         Ro9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418837; x=1798023637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=lTG/msowvPWw6kWjtZffjM6UG5hPz8vPSPnHEkFgXa3cfbktiXQValRDKY0jDGSZm4
         aHcULKU3swvBQ8V9v/Vndn0eZ5hJGxmB1TNeVC13bJ57RkNunibcOh1mVbsQfpT5sbk1
         SzfD+SRgTMTR43jk379I+ex5GAkgL6gycoyQ1JL0KcYtRYZlCaJQUOx4LHnXvwBGoqTJ
         iAJXQ6M6+4CO66n30Vg5FSWnoZ0qlzVY4QODA9ZU7lDXUmx8fsgb0/7xMmigjcm5eh1G
         y+qpmZv9vUDnUDQau31jp+l9dpxhKFtev89p1X3znNBVmBpQD6U2LxHK65Nj5pmdYEfQ
         tQOw==
X-Forwarded-Encrypted: i=1; AL+hErF8Vuz+nSO6vJg79oAH/r8fopcHjAr4t4F3zHSArJCBtzmq/tm38G+65ATUvWkc1Qdn25falnx3bKaEkWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIrDbsRF9cBgwNh/M2atmFep+102Mb/96vOUzS5E7tZ8a0tjsM
	qAXcH5L67+eIAF23tCJvr4QgQ/z68FppQ0cIQJ76HHC/Hq8CEJNZPcI3
X-Gm-Gg: AZFdTZfogr5bhLPO3RcEuL2UdiVs+0uxGHs2+Xjm6mGp8EXYeSck//K+4XX/GG9XLvP
	Z99j/0mWty+W7Fs4pd66Tlk97ZpUB78CILS/VtuyXI+wBtz3FoUMorGbNua7yNGWez2L/+0iTAJ
	5e9EVl8HlQahMgfI6dwfMXHUu2AkzVhmAef2IJQVvqdMZORUq/FOet9auEIVUW60/xqViAKb8cH
	bMefWFwhA1wyjjwz16rD5/2lTuHJDClHLc/bsBUqXKvxvzPWlQ3gzAh2DufTwN3T/YrPjqZocA2
	TgheG/YFdgSF7kf1/0Ns4Nyg3UriGERz83gYAPLXydmyV+gh3DUPS3Mu6vsim11Xpc4IMkGY5Ao
	xmJIfx+A7dDTtWZVbV8EYY0G6nRcDtWDKeZNLq5cLCE5F9zSfFastaGcnOO/HcsyoLND5+QL8mM
	qgCFZ+iri/G0sBk7mbteF5xkeJLO/0aMeriF+IJmiqL75QzQMMcT3xl0Ml4IorshUynP+cINXfl
	D6YCznXrwu66kCWwrft6mWoK62a/9e+6fJvmfVeXizpVvY2TaYUB+KM/on3zOL/ZpWb/WKRqslL
	KjTYDzC+YCNm/lw9ymgPfR6qpdapIKTh7/naQmnK3v18d6+hxuQpGDGFcHLE4ni9Gtalc8WtD6L
	ZyCDzeUB/cb7Ry+An/wi5qWz5QhQrA4HlEbpNR1hrBkVsrmq82kMlBT8apFnnNj5i8z8HnFZQM7
	Zp
X-Received: by 2002:a17:906:478d:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c567516dccfmr129834866b.10.1797418836359;
        Wed, 16 Dec 2026 03:00:36 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:35 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>
Subject: [RESEND PATCH v5 0/2] i2c: i2c-xiic: fix clearing of bnb irq and waiting/ clearing while atomic
Date: Wed, 16 Dec 2026 12:00:30 +0100
Message-ID: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Dear all,

Resend due to inactivity since Nov 24. 
Is it ready or is something missing ? 

This patch-series fixes the clearing routine for the bus not busy (bnb) irq
plus the waiting and clearing routines while in atomic context.

The bnb is used to indicate that the current transfer is done.
A high level view of the software flow for tx:

* init i2c controller
* prepare all registers ( fill fifo, enable irqs, ... )
* start i2c txfer
* clear and enable bnb
* wait for completion
* ( serve interrupts )
* ( bnb interrupt ): complete completion

The datasheet ( pg090-axi-iic, Interrupt-Status-Register ISR)
states that the bnb bit can only be cleared if
the bus busy bit in the status register is set.
So the iic controller must have recognized that their is some activity
on the bus. ( Start condition )

Currently the bnb bit is cleared without checking or waiting for this
condition. This can lead to spurious bnb interrupts.

Andi suggested to use an atomic-save function to wait for bnb.
This was applied for other waiting/ clearing functions, too.

Kind regards,

Thilo Zirnstein
---

RESEND v4
- Add Reviewed-by and Acked-by Tag

Changes in v5
- Fix timeout for polling bnb bit, set to 4us
- Link to RESEND v4: https://lore.kernel.org/all/20261118101147.3350796-1-thi.zirnstein@gmail.com/

RESEND v4
- Add Reviewed-by Tag

Changes in v4
- Fix timeout argument of polling in atomic context

Changes in v3
- Use atomic-save functions for waiting and clearing.
- Fix intendation
- Unintentional changes removed

Changes in v2:
- Unintentional changes removed.
---

Thilo Zirnstein (2):
  i2c: i2c-xiic: fix clearing of bnb irq
  i2c: i2c-xiic: fix waiting/clearing while atomic

 drivers/i2c/busses/i2c-xiic.c | 70 ++++++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 13 deletions(-)

-- 
2.43.0

