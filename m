Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754422;
	b=V5chUeCIoS2+RLOu99plv7x4U0XSliP0/nBPcq1sibz3RaaogT2HIJV4mXMykxs7qSXS
	 /0gtFoLydqY1owPj/oKJgR0e3nqNTiFpl/gp7tY2T528A9JxN2jPlM5Bb56FXPffIwJFu
	 9+ilFV/z3nSU6NHxlbFrDxdEubyOMlxc4deq6EbL+IW4fcHppAp952uPBhJR7HIl7Bk7q
	 sPWTBnohSaASHvM4jz2NzPmzpOgLRLEF6/eZde5uLv1Wb0pKUfLey0wDYk2ifCrmlefMJ
	 9YUaDU3ONSUQwB/3DlSoQuXVDjTyayA4iYWtm6Thx90ZlVcDETzkiu8dCxVqwC1IRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gQuHZ8TedwloQGWOlRgeKSHIyFS1SQXBqBMPwXl0UeA=;
	b=JMeYCVzTJunpNZzjznTZzRqD919u5iKAZ35m9G9HqOhvzZZO+rlLLMj+bOBcQEroXfkJ
	 eum67az7+vC6z0GTC/5IBdMIMJrFVXGw5SzHaDVTaqnHUyto5DJHp2o2V3oiH/R8kOpkV
	 AWjvVHispOHxWS3upRdXJm9BD+4vIUcx0V7VP4HyuA6eoPfikdVW7M+fGeSl0QkqxBXHE
	 8rDdeZKG6EW3+BzTxCAScvxWs6N/0BURAX8BPGWsVVqwdQAQlWbpRX4zTHYyzvYqXNo+7
	 xVa1IAv+s4vRGiB1W6TU2FQcY1XZwfvNzpgyke7LcNv/JpMM646bbH7EAi2FKLxf12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Fk9jkd+a;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DC8606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DC8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Fk9jkd+a
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so155155e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796754419; x=1797359219; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gQuHZ8TedwloQGWOlRgeKSHIyFS1SQXBqBMPwXl0UeA=;
        b=Fk9jkd+aWqMNpoMHeiPsP7fgezBR3tZkzrGMeEdZeEAGEw9w5UIgr8G8hvYCDxk1Vc
         8jYCdNyN6sdgjPIXAWcyQvV2jX/dmZrapyCp5Kvbc/zhzb2wHbKBu2v4BFYStCSwUrdm
         fZhKQbi5eZo6rw1SEH2hQ2A6ybsHOa/AkDqTO0axHVwcKnCafQsPTzIX94FlXNyf6/zV
         hMPANHS9OBiYFk1HQHDd8DluWJwbhe9onQBeNSwmsJdbpT8ElLXBvCsKBembmeBXF1+X
         wWAygnzNZ3g92gKg75I7Hia+bj2+YZBkoC3Bk0xv/cetQUpTgeK35I/Hc5LYQWpCUBoa
         Lq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754419; x=1797359219;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQuHZ8TedwloQGWOlRgeKSHIyFS1SQXBqBMPwXl0UeA=;
        b=EamlFqxdfs0lEE/iefmku7awxRLGFuyd0uV4yO2UwILBBU4XggNxbsOGKnwKhmMOEG
         zjqBGsU18moun/YgzADKT1YVH46lEWQmJK4tHH/yjcPLnHQlU8vEUI4yHrc+1mQR8Fj4
         mPEpkM8cHtbVvaLVzd0TahGqWAMxUHoN53o+rymVXDuPrRisapsetuaHveo/G0UbYWRD
         MS7w/VY/w1IJ3GWCrFipt4r7KBOO66pl4x67AWsLzNBd13J7uQetFp7tC/Z7/8/a8fT1
         2wtRImegAr0zUrpn0v1GnXj9ZCVekVDB4nShw19YF+AjM4a2BY1v6K7wDlMM3ZtRE0wK
         yQPA==
X-Forwarded-Encrypted: i=1; AL+hErHBadtXwBJSgRa6ZxIDyFR84A6nOmnNF79Y07KdBbD5BATDeGbZtCKaxb6f0mF5YJLdfb53j/TzjEudgvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zYXaXq/lHKWvfdK1A9Sj88lzJyUiegPU09t0YDnffrImV6JuM
	ASoVLOwSd56Kre9pQWc0NTK8NLi8oGnpRpdX566peOpFsNoWZ4Xtwm2CJGbbnGnga8M=
X-Gm-Gg: AZFdTZfVbD2/KI5wrz0Vm5NLZToBJicnohiuymgdQLBKZ/6NYPC+Da3WiIR/D6cFifK
	imo58nCmbuvVvpWARLVhb/5JaKfaqiLC0JZJ7z5aJee11049lkMRkgbZEkzEX/LwGV55CWntorS
	SP4q4in6oHiPAEGss7ud9Dxu+mPWxGrMw1ti+Ga3XCEWvMgFLlb4V55YVBAgqilkX+TGED1nHtR
	oLDWb9ADnyqgND2+LLTMCi4A5PFRRaL6wC5X97ZDia2U4kJ5exe6UFm2XpZ3Nsit2qKte9t3YU3
	oy6WTghoFeT7wAALaO7f72NwENGiSlPZD0vOZFVCmg1mHGWWDl2S29HXALMs5x2LDRnqADK97u7
	YjFOD/O6cz4tOtKhI3BQ3XxV5NmF9dRa25hvwlkgSjH8vLP27xHPQ4IUZZEiMyOkpX5GLAezFbG
	QtAe3wvX3OFUuGhPoaSSky590DpJrznsF3vnY6sYmcrtvgocoEvw8hRGEKTNwYX+lDDlvZQ3BJ+
	YpB/tvs9eFd6VXn6nz2Se4fOAK9y79HiMLUfyWUCVhPoTX2/Ay1V4tlmdOUi2ELPmd3FJId65pL
	DNAhJZ2i53NFbCCgO+BokzXPbwqDUgkr/DtoBpR39GgR5irB
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bc0ed1114bmr4225545e9.13.1796754419502;
        Tue, 08 Dec 2026 10:26:59 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed61f92sm2665725e9.0.2026.12.08.10.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:26:58 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Tue, 08 Dec 2026 19:26:48 +0100
Subject: [PATCH v2] drm/etnaviv: hold the core in reset while runtime
 suspended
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
Message-Id: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6toYOBcSV9zAsaB1kjBQyrY2Ec
 HcBXbp8yfvvz8IjE3pxTmbBGMnT4FaAQyJs17g7SrqtLCCFQqWQSQyuiRQlj71k9BikhrwyYHN
 VWi3W3cjY0ntvXusv+5d5oA1baDM68mHgaT+NavN+/Sz9049KKtnqvCzUSRcZVBfTTE8yjEc79
 KJeluUDIiQnhscAAAA=
X-Change-ID: 20261023-etnaviv-rpm-reset-4259b2c517c4
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Simon Lenain <simon.lenain@thalesgroup.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2879; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VrWyQNfuyj0qq7UczgWaTNqWnhL8nQNaItDbTExUaVg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkS3h+zk65mr87kbnD9vGT2ki2Nes23Y9JE0vhvP3C4u
 3ylxqMzHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIcSAjw5I9Wz0WmfQU3+Lj
 /XGLb/p9aZmA0G2Bnxsdo7uPXnrXK8zwT39u/0N/Zs1ux28PBNo9jyumK25ZMd9G51z7b/MGzf3
 n+AE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The reset is asserted at probe and released once, in etnaviv_gpu_init(),
and is never asserted again. Runtime suspend only stops the clocks, and the
power domain may then cut power to the core. On the next runtime resume,
the domain powers the core up again while the reset is still deasserted.

On the Amlogic A311D NPU, the power domain lifts isolation on a core that
is out of reset, which locks up the SoC on the first runtime resume after
a runtime suspend. Toggling the reset again solves the problem.

From an existing comment in the driver, the reset must be deasserted with
the clock running, so handle it together with the clocks. This way the
reset is properly handled whether or not CONFIG_PM is enabled.

Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
Tested-by: Kevin Hilman <khilman@baylibre.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
This was found while running the MobileNetV1 demo with Teflon on the
Khadas VIM3 (Amlogic A311D).
---
Changes in v2:
- Drop the _rst rename of the clock helpers and keep
  etnaviv_gpu_reset_deassert() as suggested by Christian
- rebased on drm-misc-next
- Link to v1: https://patch.msgid.link/20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..9faf52889922 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -842,12 +842,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		goto pm_put;
 	}
 
-	ret = etnaviv_gpu_reset_deassert(gpu);
-	if (ret) {
-		dev_err(gpu->dev, "GPU reset deassert failed\n");
-		goto fail;
-	}
-
 	etnaviv_hw_identify(gpu);
 
 	if (gpu->identity.model == 0) {
@@ -1669,8 +1663,14 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
 	if (ret)
 		goto disable_clk_core;
 
+	ret = etnaviv_gpu_reset_deassert(gpu);
+	if (ret)
+		goto disable_clk_shader;
+
 	return 0;
 
+disable_clk_shader:
+	clk_disable_unprepare(gpu->clk_shader);
 disable_clk_core:
 	clk_disable_unprepare(gpu->clk_core);
 disable_clk_bus:
@@ -1683,6 +1683,9 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
 
 static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
 {
+	/* The core may lose power: keep it in reset until it is clocked again */
+	reset_control_assert(gpu->rst);
+
 	clk_disable_unprepare(gpu->clk_shader);
 	clk_disable_unprepare(gpu->clk_core);
 	clk_disable_unprepare(gpu->clk_bus);

---
base-commit: 1fc19b0580073a577dd996939b57365958ce7354
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261023-etnaviv-rpm-reset-4259b2c517c4

Best regards,
--  
Jerome

