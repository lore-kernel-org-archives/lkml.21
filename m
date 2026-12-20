Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804801;
	b=IBdutXLymSon6rhDIQr+FgivhTybbatsEL6sP5GkhzdD6f9BxQOZ1/RVtrW1ABYybKOE
	 8aheJKybDhHpNbiFc1ZIg3qy82eB0D95LdmPhfRrT/Fr4gq6Qeifs7PgZJTo312o7k46F
	 lZ283+y7Wc6z7AN2F6j1uq7UbQACF9XvZsUXwG4utJqtkOirBCekkLhyQe/0/2Q1puzLH
	 bkiVT9Xc/8V5e2AHT+R11OWbKxsvpybYVxwz6jQVbndrseMOTg2cLntD5OY+PFhNrqUAg
	 vYlmQfbN9Vl35z5Ig25aXETWUMNoWtoiFt/vyiAIpmKdPCAhSxPjacIIqjoL5Q12FAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
	b=ZpOlFz/KN4bCwgdKoCTwSP8t0yyfcItHEUDCbtfHeBNhx2qSv3lDe+XGZQnAaMSLq1hk
	 aBi20C0MivunE0dXcWXZEuyiGoGomIFiiRPT8nQTyGxQAxQd7IrEymG/m6WwMwI1nwNsb
	 sXgxyyVFuj8k0eubg98bd4tF4ZOFaURjIbCvvcfs4S+x4Y06b6pH4h/dtIE1F+hgt5uXG
	 /YI08ZnxeeEMs3x8/HLaEymzloRGPcxfgpfXafsD6Egqqm5M2P8pqeHVi421d58b1j5Si
	 dUUJT+apn6aSUf9yXfJINPnni19mViQ1ro1dXPJ1KU0CzpqnFE7ERFP6s3YEEWgWA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gok3lWrw;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2555606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2555606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gok3lWrw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso277469f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804799; x=1798409599; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
        b=gok3lWrwI8xTaRco1Lp/Cd4auD6XSITW8YQWZIvLuvtCq2OY39kiIIoeZSJqgTvpW0
         V6UuuEfFmLg4R8hb9jyUeJGvf2KAfa+X5pXSYbGEwFU5TO76Hfkn3kmtZ3tvN6UUJBJ/
         BEo3smrTWGoOwOx+uXshB5u2gAkEnIee8yDQB01diLjlZfDiW5alLCFZWuL1Goy215P6
         RK0WSzaQAOMsuUvfDcdMhSdjRRYxz6FOHUXQ71VhGYZjYN+YondyIYZna8RLrLbok4fX
         5FR1OeyPYXOeojZ74oRSyHdCHiwjHdszNhP2o6C0Dc4IZaSEPRDm0suWljXRHkMeF1rd
         HHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804799; x=1798409599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
        b=mJ2eO+MlB98JWgiYozpcZUdGrwoI4hfudRkRPiJAcfBvkhv+ykiPI97hHlVZGA8LUt
         turV6DdquTvnCGZLaZn2cxO1y28oLV/7t80td1mQRzFQ9Dsqs0v4GfIDpJbFejHkY+dI
         56q9JUHCdJL0BV29IAdQ91aqdsiBSE2RCG7qAvCasEt6JruAXhLIUk6rcEkEZpdwGaeO
         dl+bwhrWw8qJpxQFJCxuAstCyvjfpWumba4kAS+RrUmPnB4bPXGhnR/q7h0CQHXmWfhU
         7DqPANM/JNq75XISNqYuICJxBhzGE7oPmBMAPGf+cp96xpGORQil1IiYTfayFAbp0t5P
         leEA==
X-Forwarded-Encrypted: i=1; AL+hErF6rv8WmPM8n2GRLErV8LTLVzSO7bSe6FdZI4q1oJImaj7c774VqMx+zx/yCcS9CSWbzHtEkavgPjG93f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsnVkQnpUbbbEZHgWwon4z+IIvhYjhWnHcyqZL96pB2W+mslCp
	Q+sbozQcENbCodRkATFVjW5ft+PsLJhs3BtxH6DVmhKxvltSoK214vuV
X-Gm-Gg: AZFdTZejke32kbkgdv87DYWQb0JiwmbMIvkL0mDq7svpUMDxg7dW5WFouK41U1nz5re
	R67VS4LdvAkFroK4AVNqlRyGstPfWHSPe6EtYMLKOorVU6D/npT8j8BlvSz5BV4JLKPHluS+vLK
	N3CkOunK5FBK/dHxhxHV6supiPnhj+4HbZkiduyynbqRD+Dy3/a6bGr3ktraLJ/1ZuWs3HAMz41
	frjEQmK02QO17EOWaSEaKe5A38f59uArOEq9tvLd5OCN3xpwzT7Yh5xkuXQKRWRBoWBG+0BkvOi
	K1I+zXbJlPdmRH1tzlO73wnLE4fvielGyu5sZrqlykMDvnHVh+4Jec5l4W+Eb3XnHjgZEZLlKBM
	ONwgGgiNTZ3wR5wDXKMSBmUXoATUf/2rChhybSlN+/eEBqP2CsANnzDubZ1zWlNr+gYesJLTjet
	QFhI4LHCrZFC3RxQt//9SqrgxNFNaTgfwIfQuSego7w2z42HWHcr+fSbSnGy/RzHvCpTPvIcLBT
	98OZhPXQ++qhFD/KWRwnq4OT/ohIPhRDRJef1qHhZ/STJbSUU18G6tpIvLMbgDJQ1/0bnSIpo69
	u3FhKIes1eJHhb9dWONqH/O8/cAPcqitkDDYt897NXEr45tdTY5TJMu0AcQNahxO/U3Fp0WN1C1
	lC+DLbRGz4V6lUjp3Jyn1CASKTub5uR6RrUOGylRsj8vES9Lae+coBszCgAsT0TXyBN3+M03+
X-Received: by 2002:a05:6000:2004:b0:4ef:d963:2ed4 with SMTP id ffacd0b85a97d-4efd9633549mr1749531f8f.9.1797804799236;
        Sun, 20 Dec 2026 14:13:19 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:17 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:11 +0100
Subject: [PATCH v3 1/9] drm/etnaviv: Fix the event_alloc(..) error path on
 a failed runtime resume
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-1-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

When pm_runtime_resume_and_get(..) fails, event_alloc(..) leaves the
events marked as used and etnaviv_gpu_submit(..) drops a runtime PM
reference it does not hold. Take the references before marking the
events and drop the extra put.

Fixes: f098f9b8042a ("drm/etnaviv: move runtime PM handling to events")
Cc: stable@vger.kernel.org # 6.6+
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..5ddc8175dcd5 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1236,6 +1236,13 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 		timeout = remaining;
 	}
 
+	for (i = 0; i < nr_events; i++) {
+		ret = pm_runtime_resume_and_get(gpu->dev);
+		if (ret)
+			goto out_rpm;
+		rpm_count++;
+	}
+
 	spin_lock(&gpu->event_spinlock);
 
 	for (i = 0; i < nr_events; i++) {
@@ -1248,13 +1255,6 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 
 	spin_unlock(&gpu->event_spinlock);
 
-	for (i = 0; i < nr_events; i++) {
-		ret = pm_runtime_resume_and_get(gpu->dev);
-		if (ret)
-			goto out_rpm;
-		rpm_count++;
-	}
-
 	return 0;
 
 out_rpm:
@@ -1431,7 +1431,6 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 	ret = event_alloc(gpu, nr_events, event);
 	if (ret) {
 		DRM_ERROR("no free events\n");
-		pm_runtime_put_noidle(gpu->dev);
 		return NULL;
 	}
 

-- 
2.56.1

