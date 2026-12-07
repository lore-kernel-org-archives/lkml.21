Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611103;
	b=kKq1vlzmTgh18dbI3WiXm1OQvYvXg1LnPxlnoR0RXRd3QmQczxQtWukvyDvdTguYdCqP
	 1cbUW5OuzLMajS8K2y7xpOblKR3TUpMUMu6bBldDQa4bMNZg7mfXfnoROtBxb4ulJfmC4
	 BXrBlgT1SBJJ7xKQFGOdrwKpARawQdjcGB82OhdAZ5K+B2ecjSygVQMbLO2j5ZYqWaOKx
	 u8ivyoZWiK6Esxq0wm214NkZo6Cr/AzEJmLEave+IXNd1ExiRRjC/4PZ+ZGYOd+9IlMJp
	 jq9940cqEX4xBK/bVwu199yJCHQNC0x/apZ81RtVrJBnSsym/8EKxika4tqforG1Nsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
	b=B9/RNd+RdJmi4f7meIJCI0slGLsTVitkhk9UOiHkiOaYUojw9gsJ1v4MGcFECgHxf0UO
	 ukwnsf6mc3ygnaRP7nm2H+CjgNgoxqt2cF2+yfv+dyGPsJzmcTkbJdbxWZAzYxhjyKIgN
	 lzNEpyyzeNnCds3f02sVBf0VfV6pPBbZ29NVO75Hv/p2TRq+F+t9X9LkaR6MoDs2+y+b7
	 dWEbPnEb5PKbeto7mbWfmS5l/QqeseKHctjUe0DDl5rvOQmPYq+oI6xa8UKKair6BCyv5
	 PoYRMuTXIetNxABiICMRdeD+9KvomtId3FcYyc4oKYLutfU/+ADebPwHM5FBC6//0Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjK482UH;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958BB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjK482UH
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1499825a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611102; x=1797215902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=TjK482UHHVENU+SFobIgT1SW1gV/HXER/ZZiXMee2zq9qh+Mi8r0SK+mOjVs7NGnSg
         TcwySBbtE5bU0vrmfQtD5Qkuc0Wb5g0evK6tN9bOZs8Co1iOVJKOfwo6Yz0z/lnPcJO4
         vsjjgxevtluyiJX/fb4CQyy4oo23IzAgmS+02F8A5tWtRqX4OQ+vY0ixn+4Y+TURK7R7
         l88+9binAdQllh+EjoUMSnPSbsLZfUEg1KK5sO8LaeUqQPaXAZDxBtePU+QxcFku783O
         8Z6nbIIgsznpt36xnsbaMPsBhfev+ST1laSW+ICU2K09kymQrKoSHB7hzy0UTHQVTXfx
         kbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611102; x=1797215902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=SMpuIAGlS+c4JcU2t3/gswxHuIasYcubcyT061zIIiE5knpaaqJF2wAefajgDVIq1P
         9FkHEZlO80xHGXmuypnb6boSuDD7OIXhr63riH3npv+KOFtwHPf8DLsmohcvaChDg3kM
         G0NuINz0LMB/1mCImJlXuTip9yrIYuG8hOwLp2ypLkRva38zgM0Q+GXEXu1kBSZAZ/GW
         ZhsWVq5UWP75Vhetjy+OMd9v5rVVY7D5Ose4/LzRPxZZK8fRQQbvADNOI1WWp3XhfK+M
         jxUlp98GLdQ/XzumhZJqRzX027h0gYoDPSe0Z13bRbYcuwXwIJTuDqO56IzVdPlVP256
         oaTw==
X-Forwarded-Encrypted: i=1; AL+hErEGVP7NYKGAROiJ2KDeZkT76eRpHTEV8gkuml5OlJL4+2uO9K3F8MV9jz+QZ+WZYqJX/jfEeXHDige7dl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8s3/tKpNtRaojUltouE/kn8G6e0GwSic7TTORx0mu0rqyBwD
	80QV/cXPCOcNddHwD1w5WYK4rKFF1wPZV5bHpG4GUzJ5x0pTbs6MjdRm
X-Gm-Gg: AZFdTZeVyu/MM8dTX1bQReIYZogcM7VUv8+bBOnF/QG1BClo1tzsB9AvMIRWu2qKjE+
	YsnYiPKnZI/gig5qwMhH8fSoEhnmGdW+ekdN2j5DLoFO16htaI6XsYeo7FPAeJ5AVyVs4K4yFOQ
	gA0YfFZE6+Q3JIa+HsZsDOpromYqVhGlvn/PdP3lE0fTJdsLwc/BP4Ds3XNM6i8tUbLZQhS3O5w
	grPZ6r7R+twKv4774oebfHiUo23IFTHH03wRLLSDyT/NQDhJbUEve0AEzOLKXtumv3H4hH3JLpv
	T20BFtDftwh08lElKMSkU1zonvyqIpdDm5q+7MT1URHK1kxy36p8fjpw5HnKXQQbw7wmLS/W0kS
	bIoqA6jLjlBBHGPvhBTSgnJ+Z0GzIC9EEVkiVqGl1SvLBF+RJ2jzp9FlkAklYCe4dE7xvjjc8q1
	uejiJEhDFb2qovx7f1qIA21Z3iCsqX4ShlAe4F542GZJNY7MJlcdFkTb8WB/qWTLWK1jstj5vDQ
	9bpT2YBJoEjOugBAtUOI2hpIAVbcnAsYQCEdM3toLEjOWqJbDVlazK8njek8nVthqn3PfwBeBQ0
	41RvOM5zr+saE+wrvicmMNucVnBTDNuUHJc=
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr7726094a91.58.1796611101674;
        Sun, 06 Dec 2026 18:38:21 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:21 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 3/4] mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
Date: Mon,  7 Dec 2026 10:38:00 +0800
Message-Id: <20261207023801.1784434-4-leeonion.muyu@gmail.com>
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

mtdchar_read() and mtdchar_write() so far rely on
mtd_kmalloc_up_to(), which halves the requested size until the
allocation succeeds.  Under heavy memory fragmentation a
multi-megabyte read()/write() thus silently degrades into many
small mtd_read()/mtd_write() calls, which is visible when the
low-level driver cost scales with the number of transactions
(e.g. drivers forwarding each call to a remote controller).

Use mtd_alloc_buf() instead.  Devices whose driver did not opt
into vmalloc'd buffers keep the current behaviour; vmalloc-safe
drivers keep the requested size.  Also update the comment above
mtdchar_read(), which still described the old mitigation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 2b6e70864bfbb..047540e24b01c 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -111,10 +111,10 @@ static int mtdchar_close(struct inode *inode, struct file *file)
  *   FIXME: This _really_ needs to die. In 2.5, we should lock the
  *   userspace buffer down and use it directly with readv/writev.
  *
- * The implementation below, using mtd_kmalloc_up_to, mitigates
- * allocation failures when the system is under low-memory situations
- * or if memory is highly fragmented at the cost of reducing the
- * performance of the requested transfer due to a smaller buffer size.
+ * The implementation below, using mtd_alloc_buf(), mitigates
+ * allocation failures for devices that did not opt into
+ * vmalloc'd buffers by reducing the buffer size, while
+ * vmalloc-safe drivers keep the requested size.
  *
  * A more complex but more memory-efficient implementation based on
  * get_user_pages and iovecs to cover extents of those pages is a
@@ -149,7 +149,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 		return 0;
 
 	size = count;
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -193,7 +193,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 		if (!ret || mtd_is_bitflip_or_eccerr(ret)) {
 			*ppos += retlen;
 			if (copy_to_user(buf, kbuf, retlen)) {
-				kfree(kbuf);
+				mtd_free_buf(kbuf);
 				return -EFAULT;
 			}
 			else
@@ -205,13 +205,13 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 				count = 0;
 		}
 		else {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return ret;
 		}
 
 	}
 
-	kfree(kbuf);
+	mtd_free_buf(kbuf);
 	return total_retlen;
 } /* mtdchar_read */
 
@@ -239,7 +239,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 		return 0;
 
 	size = count;
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -247,7 +247,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 		len = min_t(size_t, count, size);
 
 		if (copy_from_user(kbuf, buf, len)) {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return -EFAULT;
 		}
 
@@ -294,12 +294,12 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 			buf += retlen;
 		}
 		else {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return ret;
 		}
 	}
 
-	kfree(kbuf);
+	mtd_free_buf(kbuf);
 	return total_retlen;
 } /* mtdchar_write */
 
-- 
2.34.1

