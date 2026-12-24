Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098555;
	b=zj9osbnWujdwZAuPclQ2KR2CmgWoFrmAC+IZuYB+IeROZj7ZTvSmd+4iqO6DxCmSHR4S
	 npOkb76Mv4yPtzV5UhZYXbO9+Lk6/z40yiNBWY8uelj+F/ja42iltWsX0dogdVlJIPUzP
	 b1XFJ3svg0LaM5S9KBvL8KcaKnL0Po8tKW8goDccjKMLhMXp0dTtqBdxOch+sUUSDtg2b
	 jwR8itCUatZoL9gJSDRcdA8bx3BoW4gW7iG8XUr130UR/6L1P1JjZElgnhdjNAy/Z/WVD
	 5VAcepTGGiZVXVbGwE2Gm/TBWZ1x4F8e4e0mzVN+sTox1wTkurR7tAQgpgHghGPx36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
	b=fRAD4C0VJkf3rdViU5DVgEv01WWtSNb4GRSCE5AVdpKNNOLPV9bOnYoYjcL0Usp8Cq8h
	 LboQEmfYHcdh7xQmlfMRl35/w0fxjKX+YVeR+J3zEBNeFvSRzPTP12liSaenTTUtGL1CE
	 gBk6/znphCXSp9tEPoC/fu8yTHUSMlE2+pQOBkqigbg8xtrOtyuabsI6NYgsr5+S699ut
	 qebEqL5gc2GdswPaHu+65sqmy1MTXJZUnxtEuFRdaPUQtPIFildgrI/hkhjgyhuvsk3S2
	 Kle8v3T5u5uEqJGR+hIxoGOErJuI4wH5baYs29fN98cD6of3TRSGHUsTnn15QVLJ5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEWQZJ4X;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1794606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1794606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEWQZJ4X
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ccca948203aso1069765a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098554; x=1798703354; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
        b=gEWQZJ4XQu+ojGI96O7h7tmYfeG0r5pDTkNAQDbE0jhtIvxqLbz0Mo9ruApz2elsik
         PCW6JRVuhh1U8EFYGtZPB/EfKO2X+jy3MBikMs79L5Ow+QbyZCIy3UYFI8nQUsIjbvw8
         oUamHbuI3mTTWUn4HH9A/2LsybQSWskjeLQ/Cm3CYcfpyETi+XIpTrIIrMbkavfble7W
         gIQw9MYXw8SKsiE/DZyeBh/iy434kSaHP2SrsLePH8voZu+Ns/WGD61OuDXWjO/xEIhj
         9x1Zv0qjC3iXB9p8b+ucEaz8AC2cKMo73wgNrre7ioUQRU0XWTIJjF4sDpccz1wD+43K
         MCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098554; x=1798703354;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
        b=VNEeOA2o9ZvgoJYzwH6hd3CqPlkjfAx/FTnCn4UD1QM2KCv6gjUDht4JBIgorVi0FP
         ugnnjWHxR3iWd7Un1Ycc7OckslJeTI6Qn8ngYPSSi8/9pxBzuRmbTi68CylDI5lKbzOz
         i4Z+Y1elOcz2oTSL55Z4yhIMIvvzaS3Bos0iz7SvXUTx9GiT+kbGLo/VVUCcih3g2NN3
         NVXUnKxYgP9wUz8KlPqNaq2Unej15Qejpbglb6X9K9HErGXtv48xmHpHkhnzFQlHStAJ
         6ZQfiIvH/f/Ctxf6oSEui6CCpMiqRQgSBkGRN65ia3I0Ah648hUkA2hBOEcSkoaC96t6
         HpJQ==
X-Forwarded-Encrypted: i=1; AL+hErGtCq6l6NZMCV6LHRa0BpB/NVTcu/Gq/Lsets8E+6byeA55jCEjQcUrQT5xHDZkoFZonHieYN426S/oCjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz9uZprEahdOe+7Y2+Neo7fqb7TlCrNbRJIHkRVsxkt1l6rThR
	jQ3bKyt/ML4mZCoVa9p5sbohQPuwjMn+1LF+Zzg03ym6f7S3K85hy7rr
X-Gm-Gg: AZFdTZdgsGB5kk+S3GN/O4QMPi47IyijrAyOFbX+19vXzE6AHB0P1DcWMFCT1QgrKQ5
	IV1PFlVsjH88A16g1Q4bzds6URLfm/r36LkaltJPMt589jd2Vbl3W+L5m9JeQZjcWSjYgIydyzt
	W8UAbVlVsZZDoQpwUEjPvfP4IS9pNhmVJKCqVYHYIg1K5K9sUeQD82QCbAIgpY67LgPxoa2/141
	+6tTYlEkfjoRe6+iB1dT0uM+S8B4sIHHzEc5ziT/KPnYfF3Z9vZ0pU+Vc1GjmnVdqyZhjjytxRI
	ctUIJkvsfPcZlZbTShloqUMs/cHJVLuTQoQpiGZDve+PCEYDqMIVvYPtXjdUh7Pl5Nlw5BbHm0o
	vaUyFxRgrhHsqUEqyoh7cMaBGtWWuAQuHtbEXNmjGBnKktad5trVDROWpUcuxUHt0yqWXkYxeDG
	06/IW00MJDH7qDFlz4EIum0WnOcXNDIyN8EQ9M/y0VECaAD4rRyYGChhA+8gk2l90hBEyp583/r
	k6PjE6JfuGgCTFihMeIrY0o5TaaN5DD71CtpHGdV8IFG6O2cS0VN5k3dEFLSfNuYdYaKlIPkh05
	ompKAZhO8lUNjfnwxqcZGhknL/U9Nzwofl9H2PLdnGCt/bDGyoE28uUsIxdK/w==
X-Received: by 2002:a05:6a21:3b8f:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-430dce3a2ccmr7928876637.31.1798098553869;
        Wed, 23 Dec 2026 23:49:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm11319670a12.28.2026.12.23.23.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:49:13 -0800 (PST)
Subject: [PATCH net v2] net: dsa: sja1105: reset the PTP clock before
 registering it
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 07:49:07 +0000
Message-ID: <179809854756.3833856.14245160008834113727@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
and then returns the result of sja1105_ptp_reset(), which writes to the
switch over SPI and can fail. In that case the clock stays registered, but
sja1105_setup() treats the failure as 'not registered' and unwinds from
out_flower_teardown, skipping sja1105_ptp_clock_unregister().

The PHC is then left registered while the driver's private data is torn
down, and the ptp_clock object is leaked.

The clock is not usable before the reset has completed, so it should not
be visible to user space until then either. Set up the PTP command and
the extts timer and reset the clock first, and call ptp_clock_register()
as the last step. Nothing has to be undone when the reset fails.

Fixes: bb77f36ac21d ("net: dsa: sja1105: Add support for the PTP clock")
Suggested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Reset the clock before registering it instead of unregistering it when
      the reset fails (Vadim Fedorenko). New subject to match.
    - v1: https://lore.kernel.org/r/179801222589.3130495.14977763803577291865@gmail.com
    
    sja1105_ptp_reset() does not use ptp_data->clock. It only needs
    ptp_data->lock, which is initialized in sja1105_probe(), and
    ptp_data->cmd, which is now filled in before the call.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/sja1105/sja1105_ptp.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2a..36042251db55 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -879,6 +879,7 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 {
 	struct sja1105_private *priv = ds->priv;
 	struct sja1105_ptp_data *ptp_data = &priv->ptp_data;
+	int rc;
 
 	ptp_data->caps = (struct ptp_clock_info) {
 		.owner		= THIS_MODULE,
@@ -905,16 +906,18 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 	/* Only used on SJA1110 */
 	skb_queue_head_init(&ptp_data->skb_txtstamp_queue);
 
-	ptp_data->clock = ptp_clock_register(&ptp_data->caps, ds->dev);
-	if (IS_ERR_OR_NULL(ptp_data->clock))
-		return PTR_ERR(ptp_data->clock);
-
 	ptp_data->cmd.corrclk4ts = true;
 	ptp_data->cmd.ptpclkadd = PTP_SET_MODE;
 
 	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
 
-	return sja1105_ptp_reset(ds);
+	rc = sja1105_ptp_reset(ds);
+	if (rc)
+		return rc;
+
+	ptp_data->clock = ptp_clock_register(&ptp_data->caps, ds->dev);
+
+	return PTR_ERR_OR_ZERO(ptp_data->clock);
 }
 
 void sja1105_ptp_clock_unregister(struct dsa_switch *ds)
-- 
2.43.0

