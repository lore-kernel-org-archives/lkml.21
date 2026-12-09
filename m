Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791273;
	b=uRDnMOJt5YQjDcgEAo13EIfPg/LIXSuCUdQ6f2kxadUGPf0XcWouGs5GYCPJBN/PmKB5
	 fTH6S2L7OssK8Te8EIlIwR/TUuoPbFGH8TG37h2+kA5Pb7OMpeMys6kzwv7nBva7b+mFf
	 COm/I3l221s74wirpu3AeYVOdXU8el7mBha3O5+nDUDr9xsZBovDxMfBYx6LuSXOZd+r0
	 rZz+3H8vHcz9qbt/xjNMYfa9MAwBawNFrDg7KJaYA/ZYnBVSo35P2uuP8vWwNbiATaouZ
	 3F1K+zGWUlf92MB2yts+Ftl3KcJoaoFT9IaJT2s2AryclKLApnf0NoXLIJZU7quByfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3DTNKVOj9qQz5hbN8+ILFRH3l40LHSiYrFAEmyr7C6A=;
	b=Bn1TXXG3eWQ78JlrLtpwgttFW83qPpkFPWKFoCyVC+OS4A4NVSoAL/j1x8oPlzrHQAo0
	 +Mbm7mOTqsrH1R5HTmZ5JpYpSs6LO2lxUPKfesjSqaXwlVsMBza7+rQr42sQ8dkXCuLeF
	 8Q2GoCAUES88l6iO8qR2YFewO6lwL8USMQ1zw3Ftox91W66qiz+zMWSUmQT/6S2wc8YJF
	 5kw6wmF2YeesZTxHQo0Y8P44k2jAw5eULzdPvJmXGUux4Iut5/5ln1/2M51PpR2OeQTfW
	 zLAlR0Q77jwddmkCRs9nYTjaAyJDeAJv0IJujwnVuqM2iC6vJiFHJpqdj56DbJLEp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xsl6nbee;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0369C606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0369C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xsl6nbee
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b7b706946so176480eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791272; x=1797396072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DTNKVOj9qQz5hbN8+ILFRH3l40LHSiYrFAEmyr7C6A=;
        b=Xsl6nbeeaVBBotVAvQNvuX5RreoyBQ8T8eyYSD5p5d8nuEM3zo68K+1RHtH0xJP7hi
         HD/VkOgB89jNHyXO8LgIbnjf4WZ+WjpmGIEY6mwnYvXlSdonqfDluk4N92GbEDsPT20w
         uEiXPMPWhXvlzGkAG2IhC6Uv4iL3+8s29DwgkY5rryDS94v/ZQO9m7iUp6vs5gFEe/Np
         A2+vDF2RJyyPQd074jA+TC82+JYVySzNTYh0Lfi140T5i8fTthlry4WdUUJGhP/ZzaiG
         c7qyFcjVv5LIkd4SNqtct2J6cbjnMzT/ppVasMkDnzcsokG2OOLJyFevLAUIolFO0C9l
         PfIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791272; x=1797396072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DTNKVOj9qQz5hbN8+ILFRH3l40LHSiYrFAEmyr7C6A=;
        b=kA5topLq9brKlMyhFdy3sUxjyoFu9WUD/NCqXsVRmMFp3sEQWZyKJJNWe8IgFNdfNW
         XY98cWIG4JRDcMnsyP0av0KpvzvxQxFgyXbwmAFg2+bmJAoJe9ygJ2w01UGaVPM/KAOf
         oVIGUwqIS4VN72Ap2PvlszyKFSdWISIf+u8zLGAsGipSFbjEIYiufmzVoOI2k6Otj9hm
         Rt3/3+QtJammqSJTK/gAcITvhMK13qNj45uYx/MRD4n0P6f7oJJ8hdNpGVfaDKgtB4In
         Yfuksdxp+xbzpr/3cCSHAgtT1V48vdqXY4xANMd9dpSuXHYeQi+B2CPCrqYQRp6RF675
         JpHA==
X-Forwarded-Encrypted: i=1; AL+hErFMJoJ7QZEilEiYSBYKIbMl9lmPJ25aVrat5tSHFaMS7Ja2cftQ0gfAIHYwGN8pnrhzWU3QO+lDuPjZpwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yk+iOnt6f5UhoD5jy0R80EetJ3ANDcmVEoupG+CTBs4AmqX6w
	2DwvFXL4u29x5aeakk3YqmdYDIbvCxieRiI7SGXU5dOSKstTJtbgkDil
X-Gm-Gg: AZFdTZemof9AkoI3BvShsVZD9WTF+VcVLfRHLVI2B+f3BGoanNZjEI9oDf8+aDX/PiL
	SR2NLJ6wXW4pqE418IAsnbLPj32I+ey0dvO1jy+SsqjO8KhlzyZUbldIsTw1gxnZd9+ckiR/oMx
	spZND+qEEgmTHWk3qSQc/NKt4DwgwBLYzI7mpWWbZXs1xILn2tNJMg878qn+3vDvmJBbt518chd
	gy09Z94Dwv+pNgObGWUMzm/7uhNGjM0woXpNpPEjfLWvdzPSoGo6WneThq/eJWOpOplJMXGw1jw
	IebtwFxgQwQ5SRGfOALeg1jRXiWF5ZaRGAn/556EbOXOMF/Q+WrtTCWVB98hTJSJVCan0RZXfv4
	fuiIV0j3beHJwujv9pvx2+DD9L0njfmnNPnhRPRgfiUTTBGEtHS65IZiaK5QTUvitOFKRH8UxSi
	6b9/bEqu9Wiv65fDfiJ4MZA3ERkN1a5MJb6IZTaTzApE29JLVxh5M109CeoWzyEkX8ta8l1GHnL
	ZRumXQabRzRRFfeJpQUUJZxe2YnZHB8XvCpkcnfPxpS/U879fYOZP9eNo0eEgYK4XwPXVz79FKv
	jYtMkMSNeo0p/BxHn8J6i3XRRp7VF9oVG7tlL6jerQHkSHm7ZPJupMW8ACM/7cKJDq1eiChMgmb
	AT7QjsblK73PVyH0I1/bDii3/2BlnvUlmUnp/7xCiqbFhtpB1iMIBkxmWO44g7rxjOttqNAnmuM
	sKRc7gmtuuzZCXMym2UMYaTHxwsBkIUI2+pkhj4afsmIH2YmGOpSMnlzk=
X-Received: by 2002:a05:6820:2204:b0:71b:7b70:6716 with SMTP id 006d021491bc7-71c29b7d947mr1253327eaf.69.1796791271904;
        Tue, 08 Dec 2026 20:41:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:41:01 -0700
Subject: [PATCH v4 3/3] mtd: virt_concat: initialize the master state of
 the concatenated device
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
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-3-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Every ioctl on a virtual concat device locks the device's chrdev_lock,
which is never initialized. With lock debugging enabled, the first such
ioctl reports the uninitialized mutex and turns off lock debugging,
including lockdep, for the rest of the boot.

mtd_virt_concat_create_join() registers the concatenated device with
add_mtd_device() directly. The device never goes through
mtd_device_parse_register(), which is where a master's partition list
and locks are initialized.

Initialize them with mtd_init_master() before registering the device.

Fixes: 43db6366fc2d ("mtd: Add driver for concatenating devices")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtd_virt_concat.c | 1 +
 drivers/mtd/mtdcore.c         | 2 +-
 drivers/mtd/mtdcore.h         | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtd_virt_concat.c b/drivers/mtd/mtd_virt_concat.c
index 40b300021dda..7c2580563388 100644
--- a/drivers/mtd/mtd_virt_concat.c
+++ b/drivers/mtd/mtd_virt_concat.c
@@ -337,6 +337,7 @@ int mtd_virt_concat_create_join(void)
 			/* Arbitrary set the first device as parent */
 			concat->mtd.dev.parent = concat->subdev[0]->dev.parent;
 			concat->mtd.dev = concat->subdev[0]->dev;
+			mtd_init_master(&concat->mtd);
 
 			/* Add the mtd device */
 			ret = add_mtd_device(&concat->mtd);
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 2070dc80d943..1b08c8cf6684 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -923,7 +923,7 @@ static void mtd_set_dev_defaults(struct mtd_info *mtd)
  * Partitions use the locks of their master, so this must run before the
  * master is registered.
  */
-static void mtd_init_master(struct mtd_info *mtd)
+void mtd_init_master(struct mtd_info *mtd)
 {
 	INIT_LIST_HEAD(&mtd->partitions);
 	mutex_init(&mtd->master.partitions_lock);
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index b014861a06a6..55467bfb5f46 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -10,6 +10,7 @@ extern struct backing_dev_info *mtd_bdi;
 struct mtd_info *__mtd_next_device(int i);
 int __must_check add_mtd_device(struct mtd_info *mtd);
 int del_mtd_device(struct mtd_info *mtd);
+void mtd_init_master(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);

-- 
2.53.0

