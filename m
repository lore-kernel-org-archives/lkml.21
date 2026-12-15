Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317723;
	b=MPkIukJKTEn6jBx/8/HMIG2CfwXvxt9n6kfrXJb/LTMdMX1uHvUpRL4JzT+50B08gb/T
	 whFzkenDWhXnaR+s1IeiiB/s0yfjlCNyD0yW/Obqh7bwJOw+sKzRTV9SI0jqbyb7T6mQj
	 iL2GqDKF0cNDiwwPFanzfhdYgp2pOM4WWDniE95kaaF2JoZ8yTcaLJ5gr1GdkVc3d+Fjb
	 XRGupWy5TPsLjfWfu0ksKxfJtLjdc6rxGdjYy7sv3TTqxpzvYYeNM4J030UEa807g5b8o
	 YYXxGqw4o8hxHecVt3nG9448R1mWJTpdUdvWoFq1MLGOOd+7tOPyLzcY3yxYMvCcNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ytHPZGPORksCcK3hlnIIEeED1r4Nd2K0AsOxexOaLBA=;
	b=VvKRhOZkRsQofWPhbQNtvJkIommBIvzGEKbNsywVBk1QTp2z1Ro/dDsWW5QDABl07XOG
	 OvL0Rk7LGurvFCij2sDYBDApPlaVikqiHY90u4x8QDSffbt1LHKa46sj0sVz6gmRr7Ve3
	 W04CAoc4v74XfnII4CgWwMuIMxBaVeuAXcQTV2y77dul3k2MDvmPyFfR+JpWKPxK1ABWg
	 xuk8gw7dP7ILnpCVNJyRUnHfBnmH7zGHtCX4mzwlx+Akk/wQ8nV2PaEr7uU8jEtDd0/P5
	 MmJBkZQoQXsTVpCTGb4hsvdyj8DZTMsLSFUgubToUEoJYFrKsUI8DWJDYE81pGifnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3OeOcVg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFB1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3OeOcVg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so825747eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317722; x=1797922522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytHPZGPORksCcK3hlnIIEeED1r4Nd2K0AsOxexOaLBA=;
        b=M3OeOcVgUk/f0krwNyoaT4dqgv2mpKfUyHUsKW/ybpbvswgkw57vgdrK4o6IRstc40
         zfsjMRy9u75fTP9lFwyeQvo49VR+fc1HEEnNu8MHsMV8v+COqN+c6gYqEeBZlqnmu6bw
         9NirYTL7856hLO3UhRqk64St0iB+0wN/I4vjYzfpdylFWyEPu4lZllPw5uc9JqPLYRtX
         dQXIJC+tDKQ1mK6D+BhT2flc/7FdbG7LjD/KBpzU4PzLXVhjRJMUX1Ep4Z61Vy3Nrdub
         zgfl0uPIyBEBzc+8Xims5mRHPiGMqPbk8KfPkQYIBvpk3VMcfGaJAH8/ZhcdHztL3l1y
         9U3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317722; x=1797922522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytHPZGPORksCcK3hlnIIEeED1r4Nd2K0AsOxexOaLBA=;
        b=xf4WvoImgo4OB1I/AUahDHLna8X99NKsw6MD/p7GZMr/y9LoEha1/26XwVgBdNCYqv
         ELjvFCcEiqVeSKvO1pOI1XrPchUjQ1gtfmD3lIAC6CcbjX4gouoavZfIR1Y2vyFuE6O9
         86YmJS8ROYHg2d2zDP2l3S4QsrhPIGSI5Aish/J+8GY4krNoAEn3YjaxmZwIE6cnHl/X
         2RpheZb6BZZ89qhKQ6o3vQrppPwIIZzRB06qeGOMHjgLsesx+X46WqFOV4lioHs/YnUR
         1/E4yOna4WFJZxjal/fujuQcad7kRsxbLkK4wL1Q9HabaRkH9mpW9Yty545nrDgF7WiF
         Gu+A==
X-Forwarded-Encrypted: i=1; AL+hErE3uyJ3DFJeyKipFdbBbpiARGZG+9K1BL0gHqzyfUdARib8SnRqTtVG21uRv0M+RGTcxaG1zd5aRlodeyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ/19HNDAu+e4a+1EEIjUKb1RsPz0Sfz8HYAwvYb03bPPcszxR
	1ZtQtjge9qgGDbaE2Xk+56hmLK2VnlFKOwRhw7B7NScJTmDUTxrz0cLE
X-Gm-Gg: AZFdTZdk0J+b157zadwNV3sMJVfbhcLUCoVYRLTc5M0IqMxBLt3unZafpr70SOuHvqF
	I1a4RgFvHVJXb7NZwv78l05OVaKKPQEYAdzq6T3bQNTVzVgMt+5X46Yn/peO1kw4X4iZ9gOOtwc
	FfN2Glk0u6aPEzJZu2eD4Qo4baHeWRQnWmW6bK5B1KAgzPcW+3SpX5kssVGwjeNPGC/5Fg6w2IZ
	P85sJv7k/iso0bgLyUN05/KKCiVORR5wTcON3vGcO26Qxyjww7m+gXRQZL7W3TkKxbWeOSB8wsk
	Y8mIW10cA74ZoNFF6gBbYubup7cTKnBSh5u50ienS0y5c0/TydXs/kwD6Ow3exdOM2E/21BkHye
	j1VV2ru9SLeia5MdPQ6gQjIbE5tY3NEkJYi0CsA/uXdPT9av3oTltSQ+tRgtPjRbo58lKdA6wZ9
	0ZBbVU0r7XLHp2QwA9EtdqQovLz0AXFDi/E/ht4bULHZEP42R6QxuyDXTd2jONcyQLGY116FBik
	CeRwEhqj7i9SURkpWl9oxawGUmx7o2eiv8yO4Kk3XEFwozvakIAYC1UCpH93w2AT0mO41vGKdeT
	Nt+9BKHOqK65l/bOAGL35S0PFB12vZfH1aMnKFdShzFPwgWiM0JwT0KZKu26yd+FFtAJjDodnQ8
	C
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-389fc95355emr10441249eec.26.1797317721785;
        Mon, 14 Dec 2026 22:55:21 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm2875888eec.9.2026.12.14.22.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:55:21 -0800 (PST)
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
Subject: [PATCH] drm/panthor: Report the OPP frequency to devfreq
Date: Tue, 15 Dec 2026 06:55:05 +0000
Message-ID: <20261215065505.2002257-1-weihong.guan@gmail.com>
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

(237 times in one boot of a desktop).

Report the OPP frequency last set to devfreq again, as rk3399_dmc and
exynos5422-dmc do. fdinfo's drm-curfreq, which the commit above moved to
the clock, keeps reading it through panthor_devfreq_get_freq(), so it
still shows the real rate, also where something other than panthor sets
it.

Fixes: 3dd4844ba04b ("drm/panthor: call into devfreq for current frequency")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Based on drm-misc-next. The bug is in mainline since v6.19; on 7.4-rc6
    only the last hunk differs (no "drm/panthor: Skip devfreq when
    explicitly disabled" there), and that form is what ran on hardware.
    
    Tested on an RK3588 laptop (YourLand CodeBook), 7.4-rc6,
    simple_ondemand: panthor.ko with and without this patch, swapped in one
    boot, six vkmark runs with idle gaps so the GPU runtime-suspends
    between them:
    
      "Couldn't update frequency transition information"   4 -> 0
      sysfs cur_freq at the top OPP          850000000 -> 1000000000
      fdinfo drm-curfreq                     850 MHz in both
    
    On a desktop with it, 0 warnings in 713 transitions (237 in one boot
    without). Not run: the devfreq_disabled path; there is no devfreq
    device then, and drm-curfreq reads the clock as before.
    
    Left alone on purpose: get_dev_status() still gives the governor the
    clock rate. The 900 MHz and 1 GHz OPPs running at 850 MHz is a separate
    clock question; drm-curfreq keeps showing it.
    
    Build-tested: drm-misc-next on x86_64 (COMPILE_TEST, panthor =m, W=1);
    arm64 on 7.4-rc6.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 33 +++++++++++++----------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b0..6c4e493de9 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -36,6 +36,16 @@ struct panthor_devfreq {
 	/** @last_busy_state: True if the GPU was busy last time we updated the state. */
 	bool last_busy_state;
 
+	/**
+	 * @current_frequency: The OPP frequency last set.
+	 *
+	 * The clock may not run at the OPP's exact rate (396 MHz for 400 MHz
+	 * on RK3588), and devfreq expects get_cur_freq() to return a frequency
+	 * from its table. Written under devfreq's lock, read from sysfs
+	 * without it.
+	 */
+	unsigned long current_frequency;
+
 	/**
 	 * @lock: Lock used to protect busy_time, idle_time, time_last_update and
 	 * last_busy_state.
@@ -73,6 +83,11 @@ static int panthor_devfreq_target(struct device *dev, unsigned long *freq,
 	dev_pm_opp_put(opp);
 
 	err = dev_pm_opp_set_rate(dev, *freq);
+	if (!err) {
+		struct panthor_device *ptdev = dev_get_drvdata(dev);
+
+		WRITE_ONCE(ptdev->devfreq->current_frequency, *freq);
+	}
 
 	return err;
 }
@@ -118,7 +133,7 @@ static int panthor_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
 {
 	struct panthor_device *ptdev = dev_get_drvdata(dev);
 
-	*freq = clk_get_rate(ptdev->clks.core);
+	*freq = READ_ONCE(ptdev->devfreq->current_frequency);
 
 	return 0;
 }
@@ -223,6 +238,7 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 		return PTR_ERR(opp);
 
 	panthor_devfreq_profile.initial_freq = cur_freq;
+	pdevfreq->current_frequency = cur_freq;
 
 	/*
 	 * Set the recommend OPP this will enable and configure the regulator
@@ -323,17 +339,6 @@ void panthor_devfreq_record_idle(struct panthor_device *ptdev)
 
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
+	/* fdinfo's drm-curfreq: the clock's real rate, unlike get_cur_freq() */
+	return clk_get_rate(ptdev->clks.core);
 }
-- 
2.47.3

