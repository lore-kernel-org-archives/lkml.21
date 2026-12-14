Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280040;
	b=IC+r4ardtOAPlDHV/+T+MyXohGKRs0Z4/IdOwZxH6Ujm0ih76coYhsLYxbcCfoUQZenR
	 65P2avVEHMOtNFrsqYEMihNNnDtSp6Of1Ziq+59xMKvrW8bCRlc5lEml2Kxyzh22kwdZX
	 aV+nbSrbdASa0o0haHYPX3wMl21mrYoTqigAwVIm6JdsDogbuR0yriL5NkAd4HjTGqWNc
	 B4nqEuvNdMm/nRIodWs+cBW5sX0w4TfZiW82OC+WOJzya5rBriYPCGzVepJU/+FSa2KZF
	 DrCNTnEPFYY6pEvq477YfAYVRKsgUC5Pq+sWJ/656RrRtcTWXCayfKSj23rAYvjmh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280040;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=suTTR33ZJRqY/fzIptNfP4tIsxqcdH5vO/eQNGB6txY=;
	b=rqQBe2mWGjTQOZWa2YYuxZTSCsRvDSLLQC6LGOQibXSjjMiyfFOLCti/z7ErdZ0xnd2R
	 kJwIKMlzMbnFzsqkqwv2hbUZ1HOTlFSaoUm191K7NSNU4B5PXMwDwwhTyIRsVL8Tw2gaF
	 uL/W39EiGSP0byh1+pU6vZLW2qMLzHXVkZG+S4vLNtNdqoka04z153o6De1KwlkxWd69X
	 uysqe51gMQd/TEj9uxjUsUiVXWFwnHj2YBgdyy4tIREw0kwMU4JgTKZf/aoxqsx9/O4rm
	 V0Mh0ajdtOA7BmvKs8fvoH73OaRfbTdMlahJLJC3O3jIwV2D2PdAhycE0Chrgyk3yNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CD8606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961ed97bcso4234285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:27:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280039; x=1797884839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suTTR33ZJRqY/fzIptNfP4tIsxqcdH5vO/eQNGB6txY=;
        b=XsE6Q98RxoUIVbZH3kw4olWM1JqwG5rOSAal+U7reDlft95uwEsNnUHyuc5x2ZIyM5
         6wPTZpbzzlly4ZUoSJOVh11gX6tF4kht2d20dv4k2VntWgTKFLH0bjomroGEoWFYO4KZ
         KIvPloIfZ4kwmzeVrkmkic40IjW60gs25w+jhVWce7wh0pCW6PYg39YOmrmykEBQpG3Q
         P2EUWUbThimfR7QMPx14TQ8ORANengn+YEKL7ld1nCtIFgrGrywNcNRYHaoownoasoi/
         kdQwiK++NDapC7TWyVdFTOYxiQsUJVE43ly03nQHIm35Pl+sqLmwfRBXuiPuEsMPZ7el
         Q9sg==
X-Forwarded-Encrypted: i=1; AL+hErFccuLqR1paa06P3Y6RQk7IUcMCCzXvXsAk4/cn35+QhfmyK2hkyg2iFLRxDoshI1qIIRxTtCZKVoDY36c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DhAZ+Z/T3jgJ+PjWv0e32Mu6AefW2+bTFBTj+RqzxX3Wd1B/T
	7cwF4xo/gAyvr3bnc9nTqTU89T8E120+vldi2r069G0qIdwBLtJ/sqG6
X-Gm-Gg: AZFdTZcS1LIWPgyJ/jEX4nBlJQySdBSGkIXJHiSpGmqx0NUFstngpxTuzsNPmvLTGzL
	TSKEyV4o2eNTyUJ4UZ08gfI6+I3LIpSNrfJWb5ScwHiA/9wGPUpklOnJGAvRJxYN33O6WgrS1Ok
	JdZyayLvK/cur7BNfggMc0iMfbcuEu4/LPCKpURDxpA2tRtNXtx9NtdZwtQ13qVbPOi9RwY9D4/
	j1qYJWVIAzXwj5yOHULdB4wIgJ+2Td7NvjHjoqfGCgKeCRE3wzI8TLr8hieqEB5lpMwGhEocVRM
	biy497GnQhuAGVFy3h3YxpJdE3KmaZMFiFRVzNiVD0AWR0nBTarZFjN/trs2fMN8T5hHmK8KIzv
	kd60c6QqaZpHR9IMggzF5KqO2uqIiDSFnT1JCW5weZMlMQ4UDtlVc+vgObBx1aVW+a7j/R2dwLk
	ZMmyJohm0W1Y7wYK+3VBrhXAZxPQokbBf49hJa0ZPH6lYArWGqhZv8WwAox4vuSnPQgRF1g5GFL
	uvrMUGHkxz0hG2/a83+iBpHeCRTesvPNofbzhuKja1YpyvJNEBEcFOWZLOVQE8Wahv0PPoMdicu
	E90RHXQhViSJDQpn3w7jeT+57Y1eF9MwpojiTHXU/kww64BAIatPJEDX1BjgXFY=
X-Received: by 2002:a05:620a:414d:b0:94a:73ca:671f with SMTP id af79cd13be357-94afdecae63mr1569045085a.38.1797280039048;
        Mon, 14 Dec 2026 12:27:19 -0800 (PST)
Received: from 0f775ce96558 ([2601:183:4602:fe4d:519c:99cf:e2cd:daf3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad72bcd0sm8281385a.17.2026.12.14.12.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:27:18 -0800 (PST)
From: Dominique Belhachemi <domibel@debian.org>
To: Andy Yan <andyshrk@163.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per I2C transfer
Date: Mon, 14 Dec 2026 20:26:52 +0000
Message-ID: <20261214202652.12746-1-domibel@debian.org>
X-Mailer: git-send-email 2.55.0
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

The segment_addr and ddc_addr fields need to be reset per I2C transfer
to avoid stale values. The reset wasn't required on simple displays with
only one segment, but modern displays with two or more segments end up
with corrupt EDIDs.

This was found on a StarFive VisionFive 2 SBC.

Signed-off-by: Dominique Belhachemi <domibel@debian.org>
Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
Changes in v2:
- Updated the recipient list
- Link to v1: https://lore.kernel.org/all/20260528184145.384114-1-domibel@debian.org/

 drivers/gpu/drm/bridge/inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/inno-hdmi.c
index 9470d51418aa..a47e92010abf 100644
--- a/drivers/gpu/drm/bridge/inno-hdmi.c
+++ b/drivers/gpu/drm/bridge/inno-hdmi.c
@@ -987,6 +987,10 @@ static int inno_hdmi_i2c_xfer(struct i2c_adapter *adap,
 
 	mutex_lock(&i2c->lock);
 
+	/* Reset segment_addr and ddc_addr at the start of every I2C transfer */
+	i2c->ddc_addr = 0;
+	i2c->segment_addr = 0;
+
 	/* Clear the EDID interrupt flag and unmute the interrupt */
 	hdmi_writeb(hdmi, HDMI_INTERRUPT_MASK1, m_INT_EDID_READY);
 	hdmi_writeb(hdmi, HDMI_INTERRUPT_STATUS1, m_INT_EDID_READY);

base-commit: 76b6d7efd758d08a06cd942306c89077dbd46928
-- 
2.55.0

