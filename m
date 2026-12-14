Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248922;
	b=2Qs3WAqlyB5lxGsQBZOa2FoXD23DNNaZ4H723+Kd34D4RA2geihCEUd/EwTMZZ9H+kgM
	 brONyO54JIPxFHkcLwsZT8CA/6Y5RtGCuiHwFmiVxz/pLmOeIS0PdbkTzg8EYwilxIGaK
	 rKi7DjAzwSHAVxPlqj/V0v7/SWflEECVFHs4saGaWHEJEdvrHX4O3iKQptGHXFdefI6kI
	 C9x7A4/toenPmlbmLHlrbNdBM9Pj4ewWdhlWnBlErcBGofTcAaoeeWaimhkYKj0MVUgNE
	 rJLmM26625GnHzU+sWDa5qorT6qmOYkQ7qCdagUz1bGad2e90P8zGcvi6IEjNU+3kuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
	b=K5BdRW00k0vTr/8A9TDxahKZ4lcl4oS0M7cK1prTFnohwTT1eqjqseEM2hEnrQzAZn26
	 RAgrGccMPpzMr4A+bOotHsjLx/MIKWWb1ahRq69rwSvcMepFpdcPAfIDTzwdiD/BUCmIC
	 vKqANjBCgeyWzHZMOcwskDz3pnQwsxikZyaj3Rx66HOqy5N6/F3uo9Zh85EmhUcsl75jB
	 8vviCJvRad1J9lj/z+JV9aLrCX2BLtmerAbSMGTnQA4/hcpQyp8DTI4iYI17HPzm0XQWQ
	 n1Qq9uh+T8IOBxQw6CSJEBSoYFbWJJAmhGFBJz27JD7++GjCiRZAGeUO0e0RzTWfFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eBGj4j;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230E5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eBGj4j
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f046b0adc0so19071445ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248921; x=1797853721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
        b=R9eBGj4jBs1dqrjYCAmIgFUJJnlmR/qhRt2Aw/Mz9x+Sn8lL8I5SnV/NGfBaJXxpX3
         R2vTAXV8DywBUZShQX5wULfjqa/U1i+xiUPVZa9fHr8FXaGd+c7rg8yCkoNda93b4jTL
         Lhip2FC1BI9+8pQ5UkN0o9jkvtuTkcnt/gnuc4h3rG3oE7CCLgQy9Q7PSyBWKtHbu5c+
         8uryxe12Ju3fi/B3xB/mnV2sJh/DWk/TmPSWJAxceSsN9RG4COeW0jLKS0RG+OIrhueA
         W/iqKY7dQMooweH6I+gJRLR0+nAKlw+BXC56cyKE0P+lfzO5T6xY/74zymgbeINSAkFX
         8Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248921; x=1797853721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
        b=f0brJS2iBIS8xmi5RBdkX6TslV4bB2c2vrNVptssXsFuRty3XBkpTKD2u/f+YZq/gz
         hNIAvIkUNuqO5pKMrYC8gW4M7bXfiajGBUtBwMjtNClJOv5uFaBlty826Xs0nqtJ59lI
         gA9v3x2zsXcss7S+JgcQXJt5FDnXWuxpQop19X3UTFxSUhYJmVAsBXEaC+AcnppzfvXa
         5hPrEHURTQ827n5QDyrfYy5WH6UOn5LFRxkWM7qc/6WbjSmUEFXMa3J2cQMkJ5RctkDq
         97CuJRKgB72+Dl67dScpCvhCzcWywdUttMLcBqhVzcUE3ddKD8AW+cu9JL+J/p4T4GM6
         vBXQ==
X-Gm-Message-State: AB4q+uH/ztWg42FBToSHTvrOoApjcB5I0cX6uL9qIpUQ0SQwlLJYdPXA
	cP2D+0yW0gYVWAedGLlXj5szxMUjNIaJeBBHuoEZGP+BtHIkfQtAujs=
X-Gm-Gg: AZFdTZfRvwK23Uyl9qFjUhMQ+YS4zEViiTyg5tItoPuyzb/iodxWBTpTxpuTCiBKrIZ
	VNhNkdcLijVh9+xG8DqNoa6tgMaNx2MXFHboe54xWZeBQE2PoaDrojBif8bgpQpSDxahkYe7hRn
	jvLn87p0KPZrOpnxMWOuhzgfmDfnFelL7wwAjvOxKwMsWQFXMdnZ4K3f6r8nH+9Rrp5PrtPrktQ
	LsBta0QCT/8WxUoe/x3wjweGpeFctEkhX3AvnwqYkEURv6VsOWGekwxRXT9uZhGV88WO+nCl28N
	qStytQhvEh/s/6we2Eb5ShgIcwMQuemJPyQFeZi2T1IgCridXbh751G4lovoW/gE4BZPSfuF/Da
	cQVDSXEK2CBVde/eiiDTEqFB10DsYGjkc+edvp0b+PpNiM24ZzTSGWYUAkuY7l92WQF67MoOAuZ
	doDhR7vzKqlz+blYMbvp/Ayxg5GpP1vObz9XuCnEVglTwZ9Dlf2m1/7nMwqQwmtvzE9rqHNrsQ2
	C8TEqc8wXYXwqJqRsePNDANQy372QODB7g3A1AMWH5UrJsHLIoPaeZpGnmDMXiq+CYbp8fhpZgQ
	xmL0jh4S7VVtl0Sq4DTvrBQxUMZ6PGZSDBvHXma7C7O5J+tzrDNagTvLCY1SAGp25DND
X-Received: by 2002:a17:90b:4b8f:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b8e071cc76mr4573642a91.50.1797248921399;
        Mon, 14 Dec 2026 03:48:41 -0800 (PST)
Received: from localhost.localdomain ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm3099230b3a.29.2026.12.14.03.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:48:40 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH] iio: chemical: ccs811: Restrict data-ready trigger to own device
Date: Mon, 14 Dec 2026 17:18:29 +0530
Message-Id: <20261214114829.20358-1-nikhilgtr@gmail.com>
X-Mailer: git-send-email 2.39.5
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

The CCS811 data-ready trigger is driven by the sensor's nINT line, and
its set_trigger_state() callback reprograms the MEAS_MODE register of
the sensor. Nothing prevents another IIO device from attaching to this
trigger, in which case set_trigger_state() is called without the
CCS811 device being in buffered mode, so the MEAS_MODE read-modify-write
is not serialised against direct mode accesses of the CCS811 itself.

The data-ready interrupt is also only useful to the CCS811, as nINT is
only released when ALG_RESULT_DATA is read, which is done by the CCS811
trigger handler.

Set .validate_device to iio_trigger_validate_own_device so that only the
CCS811 IIO device can use its data-ready trigger.

Fixes: f1f065d7ac30 ("iio: chemical: ccs811: Add support for data ready trigger")
Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
---
 drivers/iio/chemical/ccs811.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index c6e367ac3517..9c3799304a8b 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -461,6 +461,7 @@ static int ccs811_set_trigger_state(struct iio_trigger *trig,
 
 static const struct iio_trigger_ops ccs811_trigger_ops = {
 	.set_trigger_state = ccs811_set_trigger_state,
+	.validate_device = iio_trigger_validate_own_device,
 };
 
 static irqreturn_t ccs811_trigger_handler(int irq, void *p)
-- 
2.39.5

