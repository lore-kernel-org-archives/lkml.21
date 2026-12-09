Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791271;
	b=wUKv0yMehvTM6N65Sgy0weQDtx3ZH1z5dioV3RpsBdOKjCWS4ubpSAqSjShcojBztLrT
	 LmscpGfxkU0BkZfP6d155NdINZC+ywY0PasZ6pp6p9RpSg8tBPuy52TSjAWzKQtNRqz/M
	 TBck/o4w4gIniBIcEXmkXWDCGvaoK19dPCpE67HZKol0vpFBOpYdPu+xLQVCGByzXjcxb
	 +OR0xNT2BolsWBi6Xl+ADj04qLPD4YEqRA3ePB3x8HLX/7s3fbTGVnc2ng0hKsAmYlPvh
	 ii5OxNRChR7JmrgnSfqGwrOjF2gWpq/MSmQyTTIawWlluerg041/d79HqzfcNYvxQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RqeFu6RFkeay0Mboec1JTFfV+PNhHI4wlz2/6vX0n4E=;
	b=dldY6NJnJmXOzXYtGEZ/xH9TsnbWXxYRb5pqjvx/DRBkSJPVbdWC9NSzF6FoBJ2m8WMs
	 lUqa2dpM6e8lLDovcALLnHCdJfLSMOFsl3Yqd/zbPrbRizBldEn+kUg+gPweYuUmIMKCw
	 H2bj6xjgiLjcTPubTAt9KYGmBt+sw/GZAUMnNF4SdUXJS+kt3ws++91HaATjK1MZUVeS9
	 0/AO+f1XVgkxMDRy5p2mrOqoM4R8X3HgwiGU3h2jJHmEHRfaVT7i8rKBosIfm6ytndap5
	 vrgXfz6ISKheGacJAV4sMTS8qAiT54WIYt1bENNDR8OLVmGsOIOt4DFYdJYtnafsRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+s8eAyS;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D32606A691
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D32606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+s8eAyS
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4911df1e196so326349fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791270; x=1797396070; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqeFu6RFkeay0Mboec1JTFfV+PNhHI4wlz2/6vX0n4E=;
        b=j+s8eAySlQeGZG7+g90M+HN7sBc/R1BLDJdxZpFJe6D/VYd6jvHFJJkkTFpYdRmM2T
         i9MqoCipmHwRGL7OQOgp/zMyq3zQBGAs40pkVkQLp26Jmp4JrNQs49pRCD5ygRBxHY/P
         XmXkSy1qy4l1UpYDl229m7De+ANr+tSubUv2XckbWtg1JLvxN9y22H44iuJgiIspzCSb
         fbfxjcTxuMONqts10GfW2HnhQOm8DuplAqoddXw3LaR6LypPh43xJI6nZErJJsMOVu2o
         FF2MQR7pjLvbm2IAzyFqdC5eFLwoDDoYXoHveOSoJHYwyIKZoYCUH8LfvGkbGSIvF08U
         x1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791270; x=1797396070;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RqeFu6RFkeay0Mboec1JTFfV+PNhHI4wlz2/6vX0n4E=;
        b=PyQ1K3aMtV7DX2m4GUuDFBnbeIw13+eGs7hUNmtt6aN8pB330tiIFT7xMcCvdiuy+d
         /MxJNcN0bExWWwUacmvxFbavIEUKysrvMrwlQjNyF51ztiBDI450ny8aNy8iGuR9dMBZ
         ZGuHWya+oS/cAW49AMNloBds0IVKfWGqos6fXP+CJ7LmFJNKMO8LmpAhDBiHshJfRK5p
         HwnptbTXEI9qCGxGsXMhxLmdg8AMPYO3KRbB6qC08JGahvMkHNjIuR1TOq3E2lyAkai+
         zuaXQybZCDlpt+phZWXemz8Y/0TjeNw/xupWU1CBilQ7kQQckYJMUMEy0wCU4kP53zyv
         Iicg==
X-Forwarded-Encrypted: i=1; AL+hErEEVV4beFBqy/9uGG7ynSFwfhvExItEHM0MwDOl6hibOtTWTW8NIYby/VNR31lVWeBKvshdLDBiNvQ5BrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFNTdvR+MDZCpfNXM55WuM5l6WsNqaDCRONq4PxAg1TL7imBRt
	EyMSzU3DJIp28+ny48eFxuH3GrlzwLNOpDLMgk7tJZG6Br2tTHFtHI2D
X-Gm-Gg: AZFdTZc45QuojtSo4Z5v0RLlC+6IIqfKFHdszpVABIpwePZAZfbskbokQfcI9NggPG+
	NdaBTzB7b8/8oZpg7sp0+N4TzsqVZx429316zWj6l3co3AKYbeoLbVuiLoYZ8jU08Uzyj748iTc
	Ji6y789v0RuwYoXcstV+q9YSG06qhbtJDUZ+GNbz73YOFSe7rxFq4MdAMw48+4oXKao6CQK3zu2
	ndLRAWBgKxg6SE16CA6JpErnfc1ZQ5PiicnIJuc8Stxs0rnMGJlCT4B3xAkh9aEx0+ZUrgP6EyU
	LWtmuuWRKypZ+2Ia1xWAvpeRiUhm3PDO3TZ+5oXRIjHHRNzbW7/s5ikMgekGcf8R08eeTsj/oOL
	HL2PUidxVaWQtOZp4bDkmoS4rmcrLWBytFZ9iftvj37L+/Ea9S1HpdtFwQLDph8msceRrsuRzNb
	LpLXEfSxO676BGNTWrHV7gPHj2X2+Pl+xi30Tit1sdbvUzH0m4RK2yWh57q2XMH1J9U1Zexa1bk
	H9ncR4CDa1H64LbtgTiFPtJp38/SDmXimYr4nkUl/jtfQRfT4ZwM4YcRN/rcdLpue5c3xBnUfzC
	DQdCqamD0PHKx6sPg2rBjmdxCqltcfXRAjuMcvrm+MqtxlVpA/73rm6x5/YPMZChgP5ja8zdq00
	OJl8BOy7KoW4wkP1MFjLQjKvrBhlFQ1ALM7t8iV4Npfh0gJnDAv5M4Ty7trnXPm5pfInYTCA23B
	AcREOXjpjRt5q3ruj1+Xd/us4EZeaOC63izkgE9rWEH2IcgdKa862LzD8=
X-Received: by 2002:a05:6870:7020:b0:48f:e137:dc7f with SMTP id 586e51a60fabf-4f51564c60fmr977789fac.57.1796791270357;
        Tue, 08 Dec 2026 20:41:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:41:00 -0700
Subject: [PATCH v4 2/3] mtd: core: initialize master partition state in a
 helper
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-2-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

mtd_set_dev_defaults() fills in the owner and name of an MTD device,
and also initializes the partition list and the two locks that a master
owns. Move that initialization to mtd_init_master() so that a master
registered without mtd_device_parse_register() can use it as well.

No functional change.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdcore.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 3033e19ae35a..2070dc80d943 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -914,7 +914,17 @@ static void mtd_set_dev_defaults(struct mtd_info *mtd)
 	} else {
 		pr_debug("mtd device won't show a device symlink in sysfs\n");
 	}
+}
 
+/**
+ * mtd_init_master - initialize the partition list and locks of a master
+ * @mtd: MTD device without a parent
+ *
+ * Partitions use the locks of their master, so this must run before the
+ * master is registered.
+ */
+static void mtd_init_master(struct mtd_info *mtd)
+{
 	INIT_LIST_HEAD(&mtd->partitions);
 	mutex_init(&mtd->master.partitions_lock);
 	mutex_init(&mtd->master.chrdev_lock);
@@ -1126,6 +1136,7 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 	int ret, err;
 
 	mtd_set_dev_defaults(mtd);
+	mtd_init_master(mtd);
 
 	ret = mtd_otp_nvmem_add(mtd);
 	if (ret)

-- 
2.53.0

