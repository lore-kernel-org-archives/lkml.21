Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387701;
	b=C6UqZznk7ZanF3LBdW5o6215jpVmnPQXY+/amHyh2IOaE8AsVfkS2BsRrrMoKNAtqVmj
	 bHVq6rC/Y5Uyo+YExQG+tpldT/X5DpsQPZnF1/H6PxqArFTz5nYZKSZUsx/TmRjt0aRvV
	 wd92YvgOLTEOEEJ3YDrhKA/B0IwTZzPGbwYuouc0WI+3/x/hf9s5k9yrnynPB5Zac36f0
	 pVIG/ipaP9N0SWV6p8NEF4d6cBbInOpuqP3lwO9mP8n0ZFXrpr7ZXy7vxZdP0ZDoR/jbY
	 76bPg/piGplIVEGDenN5Qdlvcv+0xJashqJkfIy06i88YcHoiBZ8gl56mlW7EVXckTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JxizwOtwsM568+SNjXdN0s/7bu7TaoWiRDkxuTb5BJ8=;
	b=alt0Etm5+qyyHj9ArFexnqgWq+qsjdncFWKN+wZ5K1xRJaVxZ7YR2b7wEKx+o3CNANj+
	 HBiou+fCvdambhdDtevUPP8T6wTC2iq9LNo3yZRF2e+W2isW6zmxEPeXbkOcBXu3BkQl+
	 nUoFi3047MQrjLwPQ2Gl67bZF5cY2Vto1ZnmBtcnogEdOA90KqyV/3BStLJMku9xWCxjZ
	 ETteiNHBm0tobIXmwxjzwFj00q8+Bdzk6dHU/iRnc3hnmYoorAF1n3bAphrRDSh/hoYbQ
	 9z33OeTnc7X3QvGILpC8cjoTzS+XZdibMB8eNWZ7pUhDgM0w8LUT98TOP6NRFC8VS7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkodGaiN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB29606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkodGaiN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso1769566eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387700; x=1797992500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JxizwOtwsM568+SNjXdN0s/7bu7TaoWiRDkxuTb5BJ8=;
        b=wkodGaiN6HD/XP9fzlUCJZB3RJfebKkH3pepntKh+tIudqBNK3184AXQTk1DG3REQy
         NEfepHwcdafqHDng+T86cYgRMQ32lbS8LWtTyibG9f4oxtNmRZuOsxKpJG3/I7ABky5b
         bE9q1n4Wu020Z6ZIZNDDfvyTg/Uh+6mSH7wKl2Vqey+qSB2aMKHpEShpx9XsLacC1QfW
         0Z0Vy5TopuQMUkjsO4LmLQtUpcOQ3AuI0CGRNUUAPM5yxAlDrbjncU4V05WTS2mFIH7d
         L96rEgz9rgKYU07LJ4qxbmlRTbeC/rpolDalx6bkhyU2rFcXRFzBSiSq64IMzNs0H8ds
         F9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387700; x=1797992500;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxizwOtwsM568+SNjXdN0s/7bu7TaoWiRDkxuTb5BJ8=;
        b=JD6ir4XdQjrALErX9m2aS4/W+qAu1gTD5PZka9rrddsq2lZ8hXMjngHyLOXXTSgbJi
         JeBtEcFPFJXGKeY7pQkNRBPQwLBkWm4WaJOqYvYSfjE0pLDKJ595t4pAsjtATZXzRIsD
         EWQD2B2I9/BcR+SkJSj304Sy9p9l2l63rHOo6KYYLYLhaChapcKfQV0T64GrM33ajS5R
         86AqeBH7JmTiTOUaKi6yTQlGbu9jPWqyyZJdKk9aUmvp7z4FURFikjYwWV9mLawmad5V
         VNI3ZuOwMhDcic1hQh9dHj8n+F8PSo28sTcSgVDLuMW9CVbLhKxcIcg99rVL4mKlg/MZ
         J0uA==
X-Forwarded-Encrypted: i=1; AL+hErFM24XuWp1upX4r8Y1kY59OWrNzks3g650tfetwmiSeoOOYqud9ruihtU1bbd4cpqQ0j2e5T5V212XhEOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGECGNkQam/tYiUHRUrpP1ph+X09idol2Yv+GJmAqmXkF6H85fL
	xitTIlZL7o+EwDysMnFTqW/SRZjFuiKRBeEEeiK3qPwIgRDwz+FO5j+a
X-Gm-Gg: AZFdTZdvZTaI01ZwT3bCG+m/Cw2AO/jmUwlIWnZ9o7aqmkKuwiyd3kuTrcydomyA/hV
	0iqXUfUBBwoSbB0fCjR4VBLzTFJ5oqCJPI2f9QO6/k2c63Xk/OsomxR5LUfqRu5aEMncghOLCGG
	XcvL2U1K0bkvzmZLldzhmh+1aXYgK/fS43hhMocc8Ey2iSEmYdCu9fia7eEcPcBdHCEO0zNdZtU
	AkDnC1WvR/pkgxruFe6HzcihsAgetda4SBBRi9lpie2g00rFRyOCwGYvhwrn/XwHxYw+2KtQIcj
	pI5yDGjHMxGiyiYP/Pzj7ijNRh0jHOzxIoyF1CEjOGZ3x1AHkEF8YxkfsWAOx/sSmH7ezMYoWyn
	p2cYfjC2OSFwp5oz459Dxp8HIrJiiItJu8QxPJla43bVV0W++lbx1Bh5ZbFsyB5VZDcVWz52QpT
	RlSXJsgOdncZcE+cua4ZWuwtvB2zuVGVEcASYU01QbaG2IGvhov8EIY1pBEJdJ9cu99yN14Om++
	zGECJl3I5YmZuw3DjoCbtKS69XXfY/c6QlcCnCmcCeHiOEk1bNd45dkGwoc0IV2PQOi7dFOQzgu
	vI0vq0WATaP1bsEXJJNNwqKTIgUQ3ThL5B7T9MNdzhpaOdz1J7v1ozpywFHQzx49wkZg6IlKpcP
	eiNvLGzjKWYUT1flcxnFF
X-Received: by 2002:a05:7301:fc18:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a57889f5emr508349eec.8.1797387699331;
        Tue, 15 Dec 2026 18:21:39 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm8207911eec.28.2026.12.15.18.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:21:38 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2] drm/panthor: Let devfreq report the OPP frequency
Date: Wed, 16 Dec 2026 02:21:25 +0000
Message-ID: <20261216022125.2109695-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Since commit 3dd4844ba04b ("drm/panthor: call into devfreq for current
frequency"), panthor_devfreq_get_cur_freq() reports clk_get_rate() to
devfreq. Before it, panthor had no get_cur_freq() and devfreq kept the
OPP frequency it had set. The clock does not always run at the OPP's
exact rate: on RK3588 six of the eight GPU OPPs miss it (400, 600, 700,
800, 900 and 1000 MHz run at 396, 594, 594, 786.43, 850 and 850 MHz).

Each time the GPU is runtime-resumed, devfreq_monitor_resume() takes
that rate as previous_freq. The next devfreq_update_status() can't find
it in the frequency table, so the transition and the time spent since
are lost from trans_stat, and the log fills with

  devfreq fb000000.gpu: Couldn't update frequency transition information.

(237 times in one desktop boot).

Drop get_cur_freq() again. Without it, devfreq reports previous_freq,
the OPP frequency it last set, in sysfs cur_freq and its statistics.
panthor_devfreq_get_freq() now reads the core clock itself, so fdinfo's
drm-curfreq keeps showing the rate the GPU runs at, also when something
other than panthor changes it, which is what the commit above was for.

Fixes: 3dd4844ba04b ("drm/panthor: call into devfreq for current frequency")
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

v2:
- Drop get_cur_freq() and let devfreq report its previous_freq, instead
  of caching the OPP frequency in panthor (Sashiko's review of v1:
  devfreq already keeps it). No new field; 23 lines out, one in.
  https://lore.kernel.org/all/sashiko-outbox-270099@kernel.org/
- Subject was "Report the OPP frequency to devfreq".
- v1: https://lore.kernel.org/all/20261215065505.2002257-1-weihong.guan@gmail.com/

Based on drm-misc-next 49f94d85d7, where it is build-tested only. On
7.4-rc6, which is what ran on hardware, panthor_devfreq_get_freq() has
no devfreq-disabled branch, so there it keeps returning 0 without
devfreq and reads the clock otherwise; the rest is the same.

Tested on an RK3588 laptop (YourLand CodeBook), 7.4-rc6 plus its board
patches and this one, simple_ondemand and the userspace governor:

  "Couldn't update frequency transition information"  0
      (boot, glmark2, idle, pinning; 237 in one desktop boot without)
  sysfs cur_freq under glmark2               1000000000
  fdinfo drm-curfreq under glmark2           850000000 Hz
  trans_stat                                 8 transitions across load
                                             and idle (runtime suspend
                                             and resume between)
  each of the 8 OPPs pinned                  cur_freq = the OPP

Not run: the devfreq_disabled path; there is no devfreq device then, and
drm-curfreq reads the clock as before.

Left alone on purpose: get_dev_status() still gives the clock rate to
the governor and to devfreq_cooling, whose power lookups want an exact
OPP (get_perf_idx(), get_voltage()); with the power allocator they miss
at the six OPPs above. That is the same before and after this patch and
would be a follow-up. The 900 MHz and 1 GHz OPPs running at 850 MHz is
a separate clock question; drm-curfreq keeps showing it.

Build-tested: drm-misc-next on x86_64 (COMPILE_TEST, panthor =m, W=1,
no warnings); arm64 on 7.4-rc6.

Claude Code (Claude Opus 5.5) helped me find the bug, wrote the code
change (the removal Sashiko suggested) and drafted the text, and ran the
tests with me; I checked the code against the devfreq core and the
measurements on the board.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 24 +----------------------
 1 file changed, 1 insertion(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b0..9a8e399ee3 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -114,21 +114,11 @@ static int panthor_devfreq_get_dev_status(struct device *dev,
 	return 0;
 }
 
-static int panthor_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
-{
-	struct panthor_device *ptdev = dev_get_drvdata(dev);
-
-	*freq = clk_get_rate(ptdev->clks.core);
-
-	return 0;
-}
-
 static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.timer = DEVFREQ_TIMER_DELAYED,
 	.polling_ms = 50, /* ~3 frames */
 	.target = panthor_devfreq_target,
 	.get_dev_status = panthor_devfreq_get_dev_status,
-	.get_cur_freq = panthor_devfreq_get_cur_freq,
 };
 
 int panthor_devfreq_init(struct panthor_device *ptdev)
@@ -323,17 +313,5 @@ void panthor_devfreq_record_idle(struct panthor_device *ptdev)
 
 unsigned long panthor_devfreq_get_freq(struct panthor_device *ptdev)
 {
-	struct panthor_devfreq *pdevfreq = ptdev->devfreq;
-	unsigned long freq = 0;
-	int ret;
-
-	if (!pdevfreq->devfreq)
-		ret = panthor_devfreq_get_cur_freq(ptdev->base.dev, &freq);
-	else
-		ret = pdevfreq->devfreq->profile->get_cur_freq(ptdev->base.dev, &freq);
-
-	if (ret)
-		return 0;
-
-	return freq;
+	return clk_get_rate(ptdev->clks.core);
 }
-- 
2.47.3

