Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611106;
	b=B0SIuKCDqCUXEzB5BCFX/M9GhX1C8H5kt775nZ0nFLhy+1SovFY3EA+ElA5I4GIWzVOG
	 1XN5eJLrCmEsf/9bXuGOElgkvL7cRW4Hqabn5+yyVW8qnfowETPUqLggFQpbVreLMr4cI
	 oq+p4nQ5c/fhKGHm+173+yTqBlCVDixTVE5cNYMIdHhjvFQFYoMNxnpG5Vb4AFPASAVpd
	 iwrn7yNm0DL2CLBMSB1AG8p81RF6Ly07flvRTO/VlAaFlL/ifjg+RQPI/8g1IqXbxudDt
	 ilN/PW7mR+qjeR/BEtRRyqdlKFfoZqvx7/A7pHZ4VkyxjPQtxli+1XInwvuhZnNYETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
	b=CPnUq/OCgCfqNiSIL5XZL0sgGEBktsGJPgoQyh3I1KQ320YsotW4g8fI5N0zE/8YytY4
	 E8L6wgveCY5DOE7z0VNUu1NQmBcM3/4DWlfFb39aDFAgqLA36s4gabOnCVfAh7y3tjlNh
	 xfjk/c4e20LMqC2qTcomNA+P8skyBi6TXKPtelP2hwBl20IpF77TzhEzHHFRwSkxcsquO
	 FNiGKPrW1wALjdTERG9gUYN5XiI8hVr3L2GIKMRtpg1FXAgKahdIWEzMcDwoEMZewMrcI
	 wnno1mpnIT/C1I6uiyG3uDS/ig7PLQuHFbHWrqE8o/lKhXvdOtCFsKIyc1/vDSFLtaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qe1pGLsJ;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C912606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qe1pGLsJ
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so1321889a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611106; x=1797215906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=Qe1pGLsJRlqUs/kcWGyw16t3vqjHGpgstCchzU2bwu+DUAb9R8PZs1wpryfAQKdiV3
         rrxR+ynqvaV12lnTx3Lxc0fT3tOs4KDiSRK80Ud7fsAlHZ6uTFchtZ8NPql2f7UDP1/U
         ouFysIO2R6loQ8aPbHLOw3+LVNtlVX/WPe41/CvIiQrMVNkHuhLgjL9P2G9JDbLY6J0g
         CiQJRDTSCo87k4eri4QyRs1qPyf3XEq6TP8W68uBVGat6kq6kULbiwJfN4kbzKH4DIyc
         fZmKLJUfOX8in0THdMmmECdpFNSGIvBnky2tdfTN8qe+YgxB3f37qlY+tHX0b3pdayJa
         GSTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611106; x=1797215906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=RwDO0+AXnMnEqaWbbtqsI5IJpfxfZiI98Vk6aDfuyOFQW4tFXGRDnDirBM+N4d5+OX
         0ZEAZjwMGq1MW9I3l3IMOYdXlnPKzOMKprRgnmQ2+MDp+g8P+QHdqbQDpR0Lx1OfKcIY
         No1321YxfcZ4h4+W8DykAQnJN8goUbiUaxxVWtwPw4orjbY5R5RmhHCysiL6S3lyXT9p
         m2MyHEuqdk10h1M2Yzkp8yKIZLE29I7j7mkO9NkwF0IraLPUHw9Rjprcj/IlC7XaWCFB
         NwgwAqetlcNAGyXkrl49RkskOLRKkTCDsPMedIx4i1xyOPMnYJjVHU+GFl+6xTH+DHZG
         CNVA==
X-Forwarded-Encrypted: i=1; AL+hErHfNqeqy+TJDNLSIN0f+4SCo6BtJkW9PkIghaf2KhTj6XSA8+vx91915EYHIhkMmcYy9ROpkOPswIe11mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH71TpjvWOMo5T4KKZjh5hwUoTbsDSnYWTpz0IaLhDpZ/et+VMH
	1/M4jUOiiYBJtX6jWjb9FtrekvIelZ6OvUPFlZsheuztjkFxcxQ6q+Rp
X-Gm-Gg: AZFdTZfQIxMRU6an9uGY3OmkYDMfp1s3H5MAyJFvfGIwKJZwKzHRncn601HKW2SEu+r
	HHrvdqYv+aj62o7pdB1VXsz+IhIBFjuXHinm7hAtJFvKtoXLHLs1kycXV8BHl3rSPHXhp544L9l
	2vPFV/f0EHvg7zqTIbHbq/+WnHJs87Cv+z0qwQJZAoLzCFCjrCpcDru1H+tMXg1r7uAdbigVAGm
	9Nk5s18b8rJb9zM1g7uYx3GtkknzPUkFPQGs3bfTRfymF7wHr4vW0hEHU5ssKj8GH5p7mPYrRqf
	zlwfvsSmo3W4Id4o1uemIkQGAydix8lf58LSpvRuFw5UBBbES9me/KnsM4oNuZpjW4PSUwMh6sF
	e7RFJML6sjlKqm2dRTym0ofSYYrWdwdHP0oLmAnXArLl3Ty7puE4KBmJJ0vZcwhD7O+IakFN9Xp
	XFxXSHsdcfLOFiHO3DN+dvYEJdNndndPYkZJXjf4GyfQ+yTNRjRAh7n22/TMFRwDkc3E5nEnvZy
	IH3sR6sz4zu3rMv15mKm3qX43Qr9j2/eKdWHkD4hQHJS8f1s3w+YgaHZDPlwWkuA2HpMAHhZgCo
	59CUwChk+3hCT1+bHqzIL3ZEA0r/tNI+uw==
X-Received: by 2002:a17:90b:248e:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b7dc53da9dmr2669481a91.30.1796611105787;
        Sun, 06 Dec 2026 18:38:25 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:25 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers
Date: Mon,  7 Dec 2026 10:38:01 +0800
Message-Id: <20261207023801.1784434-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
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

rpc-if copies data with the CPU only: bulk reads end up in
memcpy_fromio() (rpcif_dirmap_read()), and writes go through
write16()/manual transfers, so vmalloc'd bounce buffers are
safe to hand over.  Opt in to keep large read()/write()
transfers in one piece under fragmentation.

Only rpc-if opts in; am654-hbmc has a DMA fast path which a
vmalloc'd buffer would bypass, so it keeps the default behaviour.

The flag is set on the hyperbus device before registration and
copied to the mtd_info before mtd_device_register(): partitions
are parsed inside that call and inherit the flag from their
master at allocation time, so setting it on the registered
master would come too late for them.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 drivers/mtd/hyperbus/rpc-if.c        | 1 +
 include/linux/mtd/hyperbus.h         | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..be6dbed113385 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = hbdev->allows_vmalloc_bufs;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382d..dc172709d1267 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -142,6 +142,7 @@ static int rpcif_hb_probe(struct platform_device *pdev)
 	hyperbus->ctlr.dev = dev;
 	hyperbus->ctlr.ops = &rpcif_hb_ops;
 	hyperbus->hbdev.ctlr = &hyperbus->ctlr;
+	hyperbus->hbdev.allows_vmalloc_bufs = true;
 	hyperbus->hbdev.np = of_get_next_child(pdev->dev.parent->of_node, NULL);
 	error = hyperbus_register_device(&hyperbus->hbdev);
 	if (error)
diff --git a/include/linux/mtd/hyperbus.h b/include/linux/mtd/hyperbus.h
index bb6b7121a5427..c753cade9d82f 100644
--- a/include/linux/mtd/hyperbus.h
+++ b/include/linux/mtd/hyperbus.h
@@ -32,6 +32,7 @@ enum hyperbus_memtype {
  * @ctlr: pointer to HyperBus controller struct
  * @memtype: type of memory device: HyperFlash or HyperRAM
  * @priv: pointer to controller specific per device private data
+ * @allows_vmalloc_bufs: whether the device may receive vmalloc'd buffers
  */
 
 struct hyperbus_device {
@@ -41,6 +42,7 @@ struct hyperbus_device {
 	struct hyperbus_ctlr *ctlr;
 	enum hyperbus_memtype memtype;
 	void *priv;
+	bool allows_vmalloc_bufs;
 };
 
 /**
-- 
2.34.1

