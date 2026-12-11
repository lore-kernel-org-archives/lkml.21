Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969263;
	b=PqffG5FKOVc8g4EZw5t+FSefrrv12q2buOD5wv5lIZw9A1uFQtbo/hvntBdCpaFghM3Z
	 LA8o3W6FP5fiPWLvA9nmDrKoRRKJgaD/jz7PAoU0yB6nTUp0AabPmfpq2xlDLwQ162ReG
	 GouMr4E67sND+7Z1gFXobmvzMW6o8kGRbIOtG9MOtqmpZkokYJHvUVw6NmAraYDcp43Dz
	 xHIjQDc6QY7Vyo9ZIZtlre2HuimFFwj7Uczfloq6BUivlLCOCPp1DItqSdOzE42HBYZYk
	 ydiB2eHU0XLpCZMlYK/PgqatN5j09oIej2RHQc7B5Ps3brv4O894OsuTmX9WdN0Yrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
	b=P9g4LjbJHnNlyFa1GucVaoVeSnEDrQcoGSFi8Pf2rkOAn/mfL5SN5hxzIGyjb6gnsJvo
	 QJ0FHMRDABywP6I0xVldWbb7nWy3j7VwCO7X2Sz5II6mT/CuiJe0q5XEM1ads2zwPxdjj
	 Lmq25lb69CR8Cf98GhKE+9dIYozpIpzoNl0TIMlAJ2Hx+7+SDaYs8jj1p1u5h0pP56GCe
	 UJS35nIfO1XsfQOEGzmAnKIOZhA11ULeke6/wiUHhqrOiUEFmLshCNuyeBjwqfzsgPWA5
	 8e37oFsQx7GorJMK7YutW0k09V+dAlCEBv2CvqtJ2h5gpAGKFqwXe5jbzgPhaB8vVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0snasBqN;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B3F606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B3F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0snasBqN
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f020d0169eso2723225ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969262; x=1797574062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
        b=0snasBqN2nA6Y/Q/6b001tFsqA7sEJHP5DfQ2iI1WLU0fvro1uOes+jzWjCZKjq5Xd
         Htxewnd/FPFuhyByPZpxJ8vDw7QpKRCtdNJmnkRlpsDV4mD5Z6s/EegW8hp0i7Bx0whG
         a1CFNfkC92Zpu2odVdXoNJJjju3uY9vYQ1jf7kqdjOBdxYTLg5KhxNefdHdDoHEytgtM
         0SPHY3EHHIlLlu6HeMoeMmw1lJmE27Z1QtRfK5ZrZM4OqqflmS9o471U+1fu9yTUNScY
         SamvPba0uXQE6U2i8wFK/6vd49gZFx8wLY3TYtP2R/U2BVZtvts1s8AtejKqflJo/2nn
         feCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969262; x=1797574062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
        b=QGoR/lcKHSvxwmv0xIq/ytKJI00MzaiRylJe1KnMJ9zRkR9NpAIJ0a21Q0dc6+fMcf
         hceWPsMn2biivpkzQG0+KczpKIkEdCTEa766QweasY7nKC3mf8cT9Txn1mycT2W6/qmC
         c56QEyWGphy3K8ERKYx1razly2vICVjGWAzA4PwhouRh9NRPJAOLVM8Qe00XH7q0yjw1
         H0/4ZQnk59z22w7pU6JHsPkmCXgPP6p+oi/LCKGN9CcbElPB+gy6sbdrms9r0y1hM6ht
         06v8qVvqy1cRrcsE+wFazpJszTRoJx9ZwLCdsaWjutXLjhWqfezXmPv2kWcei9oq4m3A
         Aqcg==
X-Forwarded-Encrypted: i=1; AL+hErHNJcEp5hTnAT7G8bPp8Qc/yOvENCmA3oaV9FbjC3mM+4j7ImxVAMVWMyOq/wtifwzL6zA7JKBTqP1PwDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiQsOrIOLIEA6pfel9GBSSvAc73Zi9TQLnQig/AautgDdAe9Li
	ijUnxxBR1nDhAWD5gMzruT1f0sXQJ537wxwdE7oCFqG+PzUTN0wm/FG688WlRljI1Uc=
X-Gm-Gg: AZFdTZez7k6niXwGQMzFoWNu9orxZ1Mm31tCC/iqt8jC8y08HWFnTHE4YyOuGeI+Hr5
	j/fwNDHRO8UPGC37AbU8L6cUGCMKjNFOjB3pIke+ifXEECKgokq9i4274u+xoz4hEeGtqsCPzaT
	BpGC2o01HNQ+EVAkg48ZrW7S5Wz1Gi7TQzsFkd6ia4yFaf7slXYZyH2LHmFoyBWdgfwASNNNKOQ
	yMNNg9JCSCDeSFT74niyf1FGzDztneJz/q5LKsUFUOWBXHzzKFegDcZsZYdTJMBi9W+Bz8l9bKC
	KFw4aHKVVvow5vsULcRQ7nKi0Cbxr5KGHZ+7BRR+91fbwffKQs/aF5m/WEQs7VNa/4AMfR/SJJJ
	5tM1yfMSwy4kOg+6+0zjFNK4KO/7iQsOREV5i5xXfY8a0HSELSmyJ1FjRN8h2ylwDERKp3xiw4d
	EYTuqYyYckYU0uPMuuKaAvpxFbhTg6ZvxIL0Yd6XUNMEdSyHcAuKigajorCGCP3RpbernFxckV2
	n6ibybpVRxCc/ibc7yNapof65CK+m1Bw1y72N6QxQPVTbAXtSCC9ADsJFicBkqCEO0yE937tsY2
	YF9vQrwqKdUkYcvUq6Gy4Kr/q94HgDfG+2FT6UEqzh2Bj/Lbgis/Go0moUFHndB387xfoQ7UKPQ
	VVA==
X-Received: by 2002:a17:903:2c9:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f47bc41e63mr17227325ad.38.1796969262490;
        Thu, 10 Dec 2026 22:07:42 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:42 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 02/11] iio: adc: ti-ads1015: Sort headers alphabetically
Date: Fri, 11 Dec 2026 11:37:06 +0530
Message-Id: <20261211060715.22557-3-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Reorder include headers alphabetically to comply with the preferred
coding style and improve maintainability.

Drop the redundant linux/iio/types.h include, as its definitions
are already provided through linux/iio/iio.h.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 7211cefc731d1..3c2f27f41093c 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -11,24 +11,23 @@
  *	* 0x4B - ADDR connected to SCL
  */
 
-#include <linux/module.h>
 #include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/irq.h>
-#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
-#include <linux/pm_runtime.h>
-#include <linux/mutex.h>
-#include <linux/delay.h>
 
+#include <linux/iio/buffer.h>
+#include <linux/iio/events.h>
 #include <linux/iio/iio.h>
-#include <linux/iio/types.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/events.h>
-#include <linux/iio/buffer.h>
-#include <linux/iio/triggered_buffer.h>
 #include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #define ADS1015_DRV_NAME "ads1015"
 
-- 
2.39.5

