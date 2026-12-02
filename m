Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205895;
	b=sdaWzJKKg/GgpCAD1pkta8kHL6WCIuLyQp3pKOtqA1/l01RV7WSUAerPtxicplnXBVo+
	 A+gIG2n7DamU2HGrpw4MGCq3KDI6FB8YpOveKgWVZqFh/Csf9MqFaop9Do4UIenIltfWS
	 2JJvsdUCYlTHU6zq/TX6vDO9TMqXXDJP8xcTLfuZAXXwGgIj9WOdQYRDhXX+sLtM+PTmW
	 R0TrcBPN00Jcr7NJoq9jymzS6Is1b+Sa1g4frb+fgSpMYl7CW9yoii6T8yaw7iFD/gx8H
	 qhK8J3e+6iqLw5jQzSa9xeR4D4OWUwPn+JEuJRrhp5X8wCEXOVw+V4K/vqqaJV+WRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S2oBWQY4YC0ZjmEWrtFcuQTkmGpbio/fVNTY2Z5vFzM=;
	b=BBrKI1BiLt0k6gKZrx+xa7QEOBpylEQ8zcjUm4/4v1Oc/FIjoglPQyAhmZiNgPWI4aTs
	 1tGcIRpA/PSpq3xsxapz0+bige58cNBZfmSZcd4JVu7FZHulXsuqUYneM0d+RFeklI3dX
	 iUsX6DjIjFBPGtfBHYsT9N+t7RjsdGtRdeGgrxIP3sEsmwEyx3YKbta4H8bshVWKcq9bu
	 E8fdgdba3fhhxtksvX6VT4RAcpCIOFMdGlFRU919iyA94RJNG0FHimNWFN2sF4jYYf8Px
	 R/OHjhBrraEujZucH/I/cAwIVa1mLqHncsSVSw7rpXr4qe+zzpGhNWTM30HkCPGNjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EkveMhUY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74762606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74762606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EkveMhUY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9255827f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796205894; x=1796810694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2oBWQY4YC0ZjmEWrtFcuQTkmGpbio/fVNTY2Z5vFzM=;
        b=EkveMhUY/JjWlwUtDK1VplgL060r7wpAJZm60K+80cKafAra/HkRZmRJG0mimP9Zc9
         JtM9Cl9AfYJ5P8IwWN0XWbY9F8Rp+n2KY35iTOqiIFvKRoqoUvQ41FUoXXwDY/R/Jtmm
         FtrcJ+XlQT5wL7CMLiCWEfcnOYDqbRtKbKww8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205894; x=1796810694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S2oBWQY4YC0ZjmEWrtFcuQTkmGpbio/fVNTY2Z5vFzM=;
        b=agAZAD50UNUKGR8PyznoDL0zu+gpDf5jrjkduWwKRxq5IbXdi2xReErGMoVwX7lYDx
         uIeVn752VJ5D5gYdQ3u2aYYQ5Wj0W9WaKc1NnMfdfz2kUmtZZ7UUOd/Dq6lJfR7EB8NY
         70IMU+MDaecmwl6f9cP3epwJiDCtq4NHNNIjWaDZlQmrnUggUBb2rUNY200DrcxPsJrT
         OltIPmdyHpH2c1ePoryqwppzuowDeYY7ZYFAK5RxDSF8D+B6x8HGbIyLCa229z/mOc+I
         auGFdvqMW1IMsAwkvxhd9FAiHXV4HWRnI4fuK0qvMQm4mjkP9tAEOIApUBOiSlPFYb9M
         08lw==
X-Forwarded-Encrypted: i=1; AL+hErHeRuzfHaSZTNShTC0LEkymeds8+U/XdPeTLjGruXpCdEEE6CW8ill+UCFivMpaxsbH1F8ixWhokeOJm0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u8ZbE5RJYLvjMHa89s9AFW93dtcGwu/Jsr42XfeWJPnDDkXQn
	QOToYV0QeuTU1q9ggfisWzl/BgODrxf5oc8AUlh4ljfpFlkDbI8wkwq95sZvhzoY2EU=
X-Gm-Gg: AZFdTZff8nY9cgnSYY4zPlFuTf0otE+EOZQHzyv8PRf4OvIq0/BKzta+1eRHpar9IWo
	QFdEoZZ2gmG9mhvhVCStyHPe1NiFY6HT/t5uju4o5r8HF0yc2C6qBmpmjq5LcU9CGCeRstg54XO
	cfgdVNI4JLRGdWZ+72M7YjGryskyFQ07ubcEbc6yB22nuLkDiwne1WojsZhZ4Xqm4OcygITm7gt
	jwVezgeULLxbcrjjBPaXw7OiIwZRvs4mZVj46m03Wi10gbbqPBg5XUwrpqi4/JOZgJtVLvejIwU
	w5QYeckwWAnZAB9AuabIN3/IgvJN+kwdV5HABBITA25tWULxjJPzTsqyaYKXg4+msHsNGJjMuUv
	6huU0niX0Di28DBpK59inoDqBTjkJ26oLM/W8s3Vshx2wVJdi8c42zfQOjPzVbnKhIKKqu/qIaT
	+4tacGTSnefj8ZN/xSjKKURONAiDdJfPgiAUZiyKn92KUiK0NqjBtBbx9eRSy1hDuQcY9Is6tSE
	nlq2EpN1gAovc6JVsdZ//VAYlMXrYvjJmy8gvcFo+9vXFjf/VlIHMJAWm5gvgik+D+BoGwAZ5k6
	mvWt9xCrUqpwdblbhyzEHVb2lR815kpx1HKW1rqFUs0nMw597lxcI2zOYNIoRMxx4IcC27GjTzk
	P/bRBvt3eb+tHxxSv5yDl
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr755343665e9.9.1796205892720;
        Wed, 02 Dec 2026 02:04:52 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:04:52 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	simon.holesch@bshg.com,
	Valeriy.Yatsenko@bshg.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Matthias Proske <matthias.proske@bshg.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] drm/panel: synaptics-r63353: Fix the power off sequence
Date: Wed,  2 Dec 2026 11:04:23 +0100
Message-ID: <20261202100443.565075-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

According to the manufacturer, the panel needs 300 ms between the
reset assertion and the removal of the first supply, and 300 ms more
before the removal of the second one.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Suggested-by: Matthias Proske <matthias.proske@bshg.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 8c545e822296..d7f2499c961e 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -97,7 +97,14 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 static int r63353_panel_power_off(struct r63353_panel *rpanel)
 {
 	gpiod_set_value(rpanel->reset_gpio, 0);
+
+	/*
+	 * Sharp requires 300 ms after the reset and 300 ms more
+	 * between the two supplies.
+	 */
+	msleep(300);
 	regulator_disable(rpanel->dvdd);
+	msleep(300);
 	regulator_disable(rpanel->avdd);
 
 	return 0;
-- 
2.43.0

