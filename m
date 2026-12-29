Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557688;
	b=Y+XjMZh+ljJUHFzEHwn6rgczNZelIeKH78tReVgr+X7S33YZzjAep1xWcXWz0VryHtH9
	 /ErtndWnpjrz6GqNh2BWLKo2MunD/7ugdHYZ7+Eg6hwUXfNi8TjXdOyn/pAi/ZUhvf1db
	 Xmx9pzzbwT746zJzMpTbajFTvWTQZ+6pLAaHCOTQLmIzGLc/GwcKuBwrCsoL70HR5vAYt
	 ERQJFXXsMNCtsMgrxP+I1Qvl+awTTKlSKJtgMLuAm9UIuy+7+tovyp9FJzVugqoBwC3bM
	 5GnAu0+UXzaMjW4jP9mcUXt7dpE2kPuleWDk4kJ5e6jeliEry3pjHS649apva9GIhug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
	b=Sz0BKTfs5McFllTB3/ljSqdI1WydjUmIypJoCk0ui98o73fWC+UbAdSdM/ZrPHYBKWoO
	 8xSk2Zt6jZslJIkrYPwHr3RV1xnoCjTorsOe6Y5JZtBRba82jR2W5rZmaMqvM5dO7+vI+
	 fXzJmmFaJLajjW1xKzy5X/q/Vrlv1LoagWKjwp1f55UKR1u2KCDFaN7wftbpq6jOpU0t6
	 uxnZrHcYzPm6mBNmGpFD2wcmIWQjYE1/ggx9o7RL15ZRowPHGsYwiupYf0BZ/+5lQcbqp
	 QoSMBCvAJkbVz1Tod0bGlf60iL4XPlYnp2h4hIZl/sCU37iABXQVcxAXzPtjcX1MocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui5CVtod;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596B7606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui5CVtod
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f775b08c86so35141865ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557688; x=1799162488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
        b=ui5CVtodMy9FN1noa/IQI3nsVyUawRU9lI5O5HlAaiR7ssu2SR5VnimetpjNqBv4kT
         dp5uVgPGJ3vMuoGrrFAJlK3snXEr+VQ2jh5Ro5EzUiLUr5irz+QhmaHPDZ4YPOSB8cgD
         2DJXAuKDbLzkxv3Du5u62ue9TnE/BbmyA3kfS4yICitcaIGUCceR8b10TW2k8UJXHCxZ
         Jo9AAF77w2lpame3/hTpxJtLFcjwgH60ZwW4krJ0hacXbJFoSpHYvbkhx49p1jtXTn7U
         JkxPdgzaS2zf3WO2nQZ0ljYzcqJ8d6wfzdR+/302ieaP3EQaUqfp3egfCAmeZt69jWmc
         tDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557688; x=1799162488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
        b=ZWZxxdVNGvGqAK6pwkjdUUBVb911gUhZtiilThIEnkCsjjL+JQIsgL0EGjD5n49YZl
         yWEjMOaF7oImrXgv6tu9HZdqm/DMI3LQ2Bjd/AraM0+5O8DogYmTfNxDHKMEG4ggHRiq
         15D9A3MdIUP+Sp6qcCx9oqU4LKw7J3b6sJYnarhJABK0Wypfm7jc9/QgKcAFhkkA1/2r
         UUslrnMISoGildwSnXC++5Hyn/GggZKLZzeRGedIdqrss8GpOc+7sirLd4tDVUGBy9GW
         QyBk8a15P2Xvc0LTEUnp55jefR7gASmVOYSOQ4jvuFZxuBOPomH2e9CBxkqqJTXsvuVc
         gHCg==
X-Forwarded-Encrypted: i=1; AL+hErFRFeBQi5w9qvEJXggEEaCHK0QMQMlReEM6sOlRYY4LNOCV1L6GoVtq1DfeeiXByttsfJ1a8BKJYhaYxes=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw154lqV/DnV8Q8aPtIgJSWH7qac+Tl2ZCDrYr8dQko73r6hk2
	zz9PKOaMxiSIS+x5pdMumLlFouTp4FmncJUNRqqfEKDOd0omozfESYIxgJGH+w==
X-Gm-Gg: AZFdTZdKB8tofPjCAInpTHVhHC4Edj9V8x3RZnIrHwSBtGUGLeBAEJ2AqBaeAuXJSVG
	axjsMBBvs2CW4OuN+K4oDjDuAvRLJv52Grp4PgQD1kgn9C35Mq9DxPOSZfAic9zW5+WpSFhRz3e
	PJZ0+QajKQ4Hy2LCs1VCwWrxA0RJz1Po99iXsnjV8PlKgajpFD7oDii2FSWXb2gdKoAUPVMqqvY
	HqhY9bWju6Zq6U1ZyfLNqqFxcRghlkDQlEDGDZcP9GoQqjZqhnEgjaHWa659sPuzZ09HNR5mE5o
	p9QoLIiDTP4FnFC+EJ/Qd6jH3OV6x8oQV0OIAuLWsXncxnOSlwDPLWsOL+j+s8IsVIVF0IgMCo6
	DsDQqOXW1EfMrnREEJ8nYusgRKtpvLql7qtMIZUP/BB6Ak9//kZyWcfhDUt52ngJYEqtbKyBzaY
	j0AHalXvAVT1VVURXPH96N/+yjU6D/BW9+vhSvuyElGgUx/TBIRQhdOfTrCdupX8ZO2BQ7jpWO9
	6wFSWdnD4M42fNXJOTNrtlvlOrNS0Tqq0YO7EqJrPKRSNrKynQL9lCr1KnNuWjZHLhsZfMZx/CC
	Z+1ay4gEEtHizVJw6cbrpC/UlsziTl9/8CiHYqgMbDqANQ==
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr168490015ad.17.1798557687574;
        Tue, 29 Dec 2026 07:21:27 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm75996845ad.23.2026.12.29.07.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:21:27 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cxl/core: Remove cxl_debugfs on cxl_core_init() error paths
Date: Tue, 29 Dec 2026 22:21:19 +0700
Message-Id: <20261229152119.1555907-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

cxl_core_init() creates the cxl_debugfs directory and its child entries
before calling cxl_memdev_init(), alloc_ordered_workqueue(),
bus_register(), and cxl_region_init(), but none of the error paths call
debugfs_remove_recursive(cxl_debugfs).

Add an err_memdev label to remove cxl_debugfs on all failure paths after
debugfs initialization, matching cxl_core_exit().

Fixes: 9b99ecf5a316 ("cxl/debug: Move debugfs init to cxl_core_init()")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/cxl/core/port.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index fffcb9954dde..86d65d3793ff 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -2645,7 +2645,7 @@ static __init int cxl_core_init(void)
 
 	rc = cxl_memdev_init();
 	if (rc)
-		return rc;
+		goto err_memdev;
 
 	cxl_bus_wq = alloc_ordered_workqueue("cxl_port", 0);
 	if (!cxl_bus_wq) {
@@ -2671,6 +2671,8 @@ static __init int cxl_core_init(void)
 	destroy_workqueue(cxl_bus_wq);
 err_wq:
 	cxl_memdev_exit();
+err_memdev:
+	debugfs_remove_recursive(cxl_debugfs);
 	return rc;
 }
 
-- 
2.25.1

