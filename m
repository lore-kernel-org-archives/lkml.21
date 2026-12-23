Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013017;
	b=J0r9ByGkJ9QjNbUwoQmHmG//8MOrjsGhsuVpYuq9JbrOIlSbmtvZqvNKLBnZL03MDYAg
	 +C5ra9apT9IA1CwruE0rwRC11toiAya2vGCk5qPEWlAm3y10tKMONo5bami4JjoDv+swC
	 SZojWk3/lk3P18GghcwBoNMzJECLmc77D1zfBjFW7nkuPPm62tkMyIZFaUo//qmu16XG7
	 2LC8IvXV7t3Rrcpgc+H+i+5izqYrYGKYyCCeBiBfGXpIXvyhJqZ0lgb/amn/MWO8dMIsT
	 CwMLo94n8Gc83A2aPHCgoz2WghUXIZSd0xrtKHxwxhWsgdGf1viZB8XDVgIpR7iPcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
	b=B2Gk+dPVpBDbSFMLtk8b/80us0mQd34V6GPkBxpt3OdwoOQ2qYCdb1Lt3twVgYehZ9cM
	 UZBcbbgOWPYH4Psb90Rxw2ycMpYKL4kPBWCcEkKia42w1EI6OCXqC5LkH2gdBqDE32UM7
	 /m31EJzPj0kXkB+iOH+RQfTlmyQDgKcePYY85BOg8FRIEpIJK1adYTWlUWiNjlWx+k6B4
	 bPnpt0QQZkYWxNHAV5YZJDDN7FPEBFXbGyL1I9F5wHnneISg2A7K9UJvjaDV/r6yZxOqw
	 zzE39p252KHbGuorhR0H5hlDOvr6oJOF7rrHfeRxttHy9X5XSG76wbXj0WgpjOWH4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7iYHrA;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24061606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24061606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL7iYHrA
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso870499a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013016; x=1798617816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
        b=eL7iYHrAosNZSN009tiW2FvOOkWixQx1YYtje38EZSKxzce/MmWZTQW55Ppp2Qei+0
         7zlSN459/aMYxlVWvpLB8pdASEn+P6pyckWBHz8mhH0yP266ikTZtwKr9U6I8uCnx8Q9
         icN2KqjrRY7hXX5Lqq/YwGfHso8IZQx5kRZGZoMzRcdoaAQ6Eps0EJ3tbgRteTV5lHev
         whfajm+81S3LlDPsZIwnYb7kiQ4XNswOkzbaaLdKcPLpUZk+gHhNp8/VgnKMz3wpNewV
         oSfhW5FytXMrHnVAdPKyhkNkaNaQcBMN8kbQIm9O2cXr32sWarG5wQu9ugnipx7GNqoI
         LA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013016; x=1798617816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+IlUkXQGYg/TEwRUSoJTC/zb8EuJ3l5bhLl6dZRJhg4=;
        b=hvvyxCJiDudY/FySRadfCcKkYHMVsRTdSqODChEyordlxtm3By/SmerjdSffJkQK3K
         Oi3b1wrwv7ZCS5ixg3T9pY49pdvknxeow3NVeRBPAyKnKAQYlu5eXz+sHKpJ74m8GGki
         /Gq+ZLIR7Uq6ni3RtyFcnmzcmvVk5gLz75nEQRQBX8O5BGUmzIhJwdLybUvedUgGmuw6
         W/lnEm/Xq5jD5PmlVbMd256id/U8GE/71ZMFrx1+v4q6HiZbG0AEfYSeJxmDc0K/9ucK
         k3xpYkbdQrSXrBGZcBMuYMs268EXdRDi0QvXTT8hND8ws8mVSar2ThgRUTMwKPvnndbA
         pR9A==
X-Forwarded-Encrypted: i=1; AL+hErEeFeY6ETlx+RWK4G5g49+qmrScssiYXwnQ+ugauIZf8+FclLk1nCWvKUFTS/KhbEDKuT7bu2TW+JUJzpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeQH9eMaEvFAwxUYlX2Axmp4Q/YH9r/ygrrKxDh3h+IRQPmgEo
	Vr5n5GI9u0syQQdBSPmRYnqCm9FBAitStH9kbbKsbXIoei58NioCMVle
X-Gm-Gg: AZFdTZdwxvYaAppJUtZbU+8fGeVPNa1UQWMZSFbgvT2xFoc2bRilHUHKVMcyoUJPO5e
	e9waXdk2DTppGOteoJloef2p8R4FWJvS8PSI8Ao662y7KCLks4rwly9b68VnNkZvPHIfAYQVG8a
	CN1TdKYtJYvOiRmC63gkpZFOPFOG9RhW31D8YCG0f7O7SUiJoU7DdPHsWZpRpZrnjNpQO9sVy9X
	7JCcAfWtT0ydVYey7irc5IrF6iY+qSonQIcKoa4ZUpGolNd34EAz+EBUh5dh/AaBv04ZvXKW5Kz
	6ULqSNch5vJ73jRBuJ4AktmsHtCVOLOQ3FwNCnUBlR60fGG2yRUXAnMNBKHUobu/ObNq8yGpCTO
	f0oA+fRldhBxfhATmunpyuNe1Mla13nRgDd4JSr9hTUojkAJNjupEHMKpgrGEW3YRb/cL2x2u21
	LnujoUV4/viNthsTgm6+M+4zpCCsvPBBv6cWw72ATLy6cFMVRw2SN+gY6VzM/kr3ZbiSrLDZdhh
	AYK32tpp4Cwbl/tF2o0EXR1mDzkDDcPKD7MLwT4sxpp7vsZyGOnD4uAfbeSD2W2NRx4K9I4RQe0
	Dr4qelpoK/poIh6nUWQ54pGXjpSNw6Hx+sU2svvYQ4IjmQ89wz4nfukQ5aROP5kafwqMTw==
X-Received: by 2002:a17:90b:3d84:b0:3b9:90e1:f4e9 with SMTP id 98e67ed59e1d1-3bbbb6bc275mr4179286a91.27.1798013016066;
        Wed, 23 Dec 2026 00:03:36 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:35 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 3/3] remoteproc: core: Factor out rproc_release_resources()
Date: Wed, 23 Dec 2026 16:03:19 +0800
Message-Id: <20261223080319.1633948-4-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223080319.1633948-1-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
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

From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>

The sequence releasing the resources acquired at boot or attach time
(resource cleanup, device unprepare, IOMMU disable and release of the
cached resource table) is duplicated in rproc_attach_recovery(),
rproc_boot_recovery(), __rproc_shutdown() and rproc_detach().

Factor it out into rproc_release_resources() so that the teardown
sequence is defined in a single place, and simplify the
rproc_boot_recovery() error path accordingly.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Tested-by: Yonghao Zhang <hyz3367@gmail.com>
Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 66 +++++++++-------------------
 1 file changed, 20 insertions(+), 46 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 1abe640ea3a2..a9adc1fa9aba 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1775,15 +1775,9 @@ static int __rproc_detach(struct rproc *rproc)
 	return 0;
 }
 
-static int rproc_attach_recovery(struct rproc *rproc)
+/* Release the resources acquired at boot or attach time */
+static void rproc_release_resources(struct rproc *rproc)
 {
-	int ret;
-
-	ret = __rproc_detach(rproc);
-	if (ret)
-		return ret;
-
-	/* clean up all acquired resources */
 	rproc_resource_cleanup(rproc);
 
 	/* release HW resources if needed */
@@ -1795,6 +1789,17 @@ static int rproc_attach_recovery(struct rproc *rproc)
 	kfree(rproc->cached_table);
 	rproc->cached_table = NULL;
 	rproc->table_ptr = NULL;
+}
+
+static int rproc_attach_recovery(struct rproc *rproc)
+{
+	int ret;
+
+	ret = __rproc_detach(rproc);
+	if (ret)
+		return ret;
+
+	rproc_release_resources(rproc);
 
 	return rproc_attach(rproc);
 }
@@ -1816,7 +1821,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	ret = request_firmware(&firmware_p, rproc->firmware, dev);
 	if (ret < 0) {
 		dev_err(dev, "request_firmware failed: %d\n", ret);
-		goto clean_up_resources;
+		goto release_resources;
 	}
 
 	/* boot the remote processor up again */
@@ -1825,22 +1830,13 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	release_firmware(firmware_p);
 
 	if (ret < 0)
-		goto clean_up_resources;
+		goto release_resources;
 
 	return 0;
 
-clean_up_resources:
-	/*
-	 * The remote processor is already stopped, so clean up
-	 * all acquired resources.
-	 */
-	rproc_resource_cleanup(rproc);
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-	rproc_disable_iommu(rproc);
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+release_resources:
+	/* rproc_stop() has already switched the remote processor off */
+	rproc_release_resources(rproc);
 	return ret;
 }
 
@@ -2048,18 +2044,7 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
 		goto out;
 	}
 
-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
 out:
 	mutex_unlock(&rproc->lock);
 	return ret;
@@ -2140,18 +2125,7 @@ int rproc_detach(struct rproc *rproc)
 		goto out;
 	}
 
-	/* clean up all acquired resources */
-	rproc_resource_cleanup(rproc);
-
-	/* release HW resources if needed */
-	rproc_unprepare_device(rproc);
-
-	rproc_disable_iommu(rproc);
-
-	/* Free the copy of the resource table */
-	kfree(rproc->cached_table);
-	rproc->cached_table = NULL;
-	rproc->table_ptr = NULL;
+	rproc_release_resources(rproc);
 out:
 	mutex_unlock(&rproc->lock);
 	return ret;
-- 
2.34.1

