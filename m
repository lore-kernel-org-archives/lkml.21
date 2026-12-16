Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435098;
	b=Zs9TtwiFwHUWtoyrV5hAhwxbXEXYDzvJjy8hUxRDawdBR1Adrwh/Jeq8xGaKO5h0UxAd
	 Ej8h5fNe8BvKA420n7Jep0sU04/rAHrGOIpOeAR/ftpg/R2S7GF9B733x4+cOzhEzq4hZ
	 nkDH1HeQHTDT3OXtd/chcvCJi/H89iM473ZNA+dXwY0xqn1FbqPGvwnUs/1NOzq8guO2j
	 XOjnLCmVZHeXrSljOtPg4VWzoHMz8ginxSgOIqD3iQbyU2k+CxRka88lg8WlLyE16+R76
	 o4FL2PHQ3E4tbDaupATwR2mbbMc2Qo42mHCh+2naHgyzNUBdHHZpg/TPRsKSMiMPgTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=33GEERFc2Ig03oVeFtcr8deI3HvaJQOoi05OIWt0j+jCg6x1fqvrEd2GQ42Azq7ajNv1
	 6SHJhbNmwScLsqv3qZvgaZGQDkQMSoKi8yq3q7pLVfksxbqrVqbBXFAL4vo8lVO+ltdjV
	 x8Cfl94er4xr4mUYO0kSS6wmwuQ4hSl4FjBm44cYfONaLnvxeDaZ++wYZg/xMeeOlIiTP
	 sUOCccW09432+BvOOVV6djoLasLCXJoF8Qv8wN5GNQDLK4Ihn6YOZ332/XhDIl++9eRc7
	 CGwze0Txfdj725tonu5v/GtNa5iWWSmv2amid8a6rA814ZtlRsL6JPKbf0LbTxORIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDuc4gRf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA17606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA17606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDuc4gRf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e7a019d077so259621f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435096; x=1798039896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=PDuc4gRfKN+GeDhtq+/+QhVZUwH8JSEVkiLYqHYnwcSxoamu6Am/5ttThKL5syCMDX
         AD9VWmqBXlKX4g1eXRpeUW3UO6GU+45RDuNHE2Auau7vuUDDzK8uvAIyWcr9+KG80VCa
         3o/KmjYHzkjro8MGbNzGXxzXYVgb+ojX0YiAvUWrkaDzUhGVNup9vsbkPW48YF3m5vuT
         YXqwXIAaoFajtXNhPVf0Rjxt8n/5ijlNMnQNKhGxpih45sKIJPfF7emrdHptUvQ5TgQd
         zpugfH5ZOiBw0jTmx/I2rAIjzc8aAe9h+S3Eoy6g7HzCpJt9vG6mcdKcVZnI8FUUpKkx
         Ihaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435096; x=1798039896;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=ExW4TmzqFGq8lTVDggMf3t0PQ+54kB7iISS/EPbvHSz4ha+fh1986hKomEd0sbgF0C
         dBHnM+GSNGfLFoH47/NWoO8PEGb0awGORlOTCwVQ/vg5eFnzCGIYxgGRvUIxO9CR6cut
         FJVjdSNNYiA3hz/fJzrVcEZuGfr170OQYxRW6S0BDR25BeCvIlN90tezt0BJjOdm8NZI
         9Ghg9GuPFy/Ea+cVu8xh5Dy9SoN34k7YD3HK1+YmuimdQG5vE21PBUcxUHG2XpA+CLpj
         850y5y1sRly7FmJSL/POhLz507qn8HwPuk2QiFLKNZ5dNoEp5ozPd1/6DvbdtTQA8max
         XC9g==
X-Forwarded-Encrypted: i=1; AL+hErGXfL3lR+HrCo5qFLtufX2jM++93WW563EYpwH+H8fLw5WlL752TevmV3hADJ2DjzmunrrmjO92KVf15ME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIXsUGgg6MxifXn3VyHUVNTlBzWwwZKtsy/4Z0F67EpxxPDczq
	IPA5cMNbPzwAVq4fLpzbAMx2YmQ90OQJB05YyaIUQAiwBhEUEWUj5GrL
X-Gm-Gg: AZFdTZfnQkVnYQRSHt9c/A/p5rrsIRgaKuIjFRWQOv+b5zaBYnLpedKV3rpsoPZGd3N
	OEk5rXGrEyKkEBRFMquGytrNjA/fCrfkBuF/SoGlxZ9GmmeUjzBLQ7b6ikHaH4tQLDKTg/HCHGl
	CylXrEIuJtqDg1X7Rtxvg0R0LPYUbUXZIwfCSE7d7vJtCeXNyLD1S9KKOHjYkidnZ8JuxH4BpbE
	VXVsMGsEPBP5IAKdBjc6HOidLJILVw7O/5fl70IJKrDdBOeHxX4Pc7itD8nQnX/orCr4rMie9JC
	Mk6dlZ+GbXFfnygelkiGAIZHaOjYchLlBFxEAMG5n3pmcTtrPlG85L5p3f7FVLsUSgxTFG/FJYx
	swBfV2j9wspHhYgmFEeWhFSq2RJu82L+WEkwBh8I9QPZPkHkqHxS135vjAB0Vvvhd6bNDx9w51E
	duvEh7CqAj5gYETQDa0nKGFg4K20Wz35YVzf6+aLEqdzwD3WBuVIlVqVqC/VdLnG37hBYdQN4LJ
	Rn1pt97vlIHq6q5B4tZq3mxXiTB2cz+deaZwZDDJ5RNN338HfTDHgdpyp1S4XmSdHEvaqdLBNnj
	XHn7mFHNzdnB5TuheOKZmiWsaPrcDZu4CWW6IgVM4PrdmJAhnPFmBJ+azmgDfa/kQdIkVQg28G8
	JLJSBicPy2OkTdIjF/oBTVR5Ugggn6LQPAO3hb4beCwQ4Kg==
X-Received: by 2002:a05:600c:8b71:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd92cf2626mr51136195e9.1.1797435096447;
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v3 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Wed, 16 Dec 2026 18:31:25 +0300
Message-ID: <20261216153126.53277-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
References: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_probe() sets drv_data->priv only after
nfcmrvl_nci_register_dev() returns. By then nci_register_device() has
already registered the NFC device, so userspace can bring it up in
between. nfcmrvl_usb_nci_open() then submits the bulk URB, and
nfcmrvl_bulk_complete() dereferences drv_data->priv when the URB
completes successfully, while it may still be NULL.

nfcmrvl_usb_nci_open() gets priv as its argument, so set
drv_data->priv there, before any bulk URB is submitted. Bulk URBs are
only submitted from open and from resume. Resume gets drv_data through
usb_get_intfdata(), which probe sets after drv_data->priv, and it only
resubmits them after open. Keep the assignment in probe, since
nfcmrvl_disconnect() needs drv_data->priv also when the device was
never opened.

Compile tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..42e878df0c1d 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -167,6 +167,8 @@ static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
 	int err;
 
+	drv_data->priv = priv;
+
 	err = usb_autopm_get_interface(drv_data->intf);
 	if (err)
 		return err;
-- 
2.56.0

