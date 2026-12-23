Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005893;
	b=rc6PvkzJgFK3gA+48/Z0Nudr7hvG7UCOav9P4fVwaFehqmxPUX+hJwzT5WEq3BkR2QtL
	 3Vdm+1qA+aZum8H/xlw4ypsgjr9UFZGeLr9CGtBF2yvTurgHNf8w1//3LAvD5sHPgXhog
	 mpV8vsGxuB55no817NnxoN/mpWFay2hCFWxDoJe4pfri2xHu4Li7TcOvnBl+qi7S0HWru
	 JG+6GZl9x0kRClY7eEHmATbCSEGqnQxpSf82bHY6KfMivjvN/i+CCyyCnvEmfA6r0Wqcr
	 O/tjMzTuPBL4D+xsTrkUBUbjTnYsDwuOSs2vOwpYHCyrRgQc2wXwCvTCWNftpmrTX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
	b=Tc1fQWt/SdwVu95Mv9WwEwxRhqWE+n0++z+GiErl3D/mKfGhnaN6ufW8x2/d6GlZx8Om
	 2K2HYdaJXUIw17GBY/pPmeRkj5ub5XSh6pCfbAqOrs7alq6ckfxZ0bvfrSDLVAYpQIs6J
	 xxcbXDeGQ21O5osdhdZjsR4EhDLe8LRr4f8/EcsgeAwmZQHbh2c+75NnNrsWWGRbI9vOq
	 xYiUj3h5TGj9nchOQDvdedyo2p2tBlHzYK+H0Z1ULtacAV109KsftKCDUv74/YhEGW5bk
	 Fd75Us/8lvjqwyJPsggavnNb5pmwSv6/W86diMgXlYOtpUOTlHrg37pdcyqTvTKFELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qh0oLaK4;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C30606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C30606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qh0oLaK4
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86667bee4d4so890544a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005892; x=1798610692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=Qh0oLaK4tt72qRhZef8BWPDDQWwWCWHktgGRgKwvMRuXGw6N4KoqD1PClijjyA6xrv
         Dw6Ac3+Pe1E/l+J7VEIY5hjRjdl9o0XdoRe3ZTyRx7M0yjHtTz4XQ0dM+AOFLQQ9/4Xb
         CRVEB3DeAlgjU5n3fXAhGcdS/FgWFmOPyrG6qGbs/rOI9smShIulqhNpQcCsi++kChz+
         7EF9tKIuGz/Ey26kfu9JNvrvfBhdEhFdoG+4+nlgeJjJNqqxLcdUY6IMusaYJpEc+NSD
         tFdNFQzUCSrcR035MHp3Rd4b0aczOGvOLO5VWd0kNaSmA7XyW1MUOCyv9tEZgX0w5WX4
         v83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005892; x=1798610692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=EyIXVjqx6j6Qp+RckdvkyZtdL+/V4itddXmW6C7MDFv1vRnEAXjI0vnD2QqhoKk0JM
         amM6ATfLQSTyvjAo/0rOul6c4vtJqkhe0vmE3/zPgxXNfejRpm3d6rRgyifAwyxK3lGt
         W3J/eN50JDr3s6495267eRtrEOIGRDv6u0QZeWznj4i2t/1vOAhKiDMUCePm68fkpUXz
         +ic38oBBzRRl4QcHHRGpUQX9SJRiWQMv9cMCIyJMwgm/uZa/7/HfjfNnTBuBtGw/7etS
         vreiHW8KarDoTqOwVkXxXPQqoRtBijfH546xqzmu1P4QVk2h3J8RMEj3F49trWj3supz
         qf7w==
X-Forwarded-Encrypted: i=1; AL+hErGhVLapgGuf/qbiHr9yyfw1xZVuO8/FepDE96zepgDABPoQja2DVrozE8boUSbsCY01w2JB0ezvp3E8piY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcQT8bc+d/ceWJTixVz5/YGApAs7x4fNRstjkg6+SdItXejo41
	RqIdpMB3kLKb1C1FUxwybW5GhkezfPHhLnQiiPnomo+SCq+gUajP2AdH
X-Gm-Gg: AZFdTZdoh7qhFR3z6GcVhp37rrA003b1e0+Z1E1GdCPetjjfdpU1u71s30wgw55eGZe
	XbhX59HhMex6Gv6GJ6+PTsUEUCMyb08itGiB3fi2hUZWgP+4Y2Z5XbqsVH0vJZqXVxK4DrQyQHz
	RqQ6whbE8JNrBWoAYSH4uiMa77ZtGRyCztRBWXq2Sh0Uj7zXUf3imvNH4dMY8HDNoQEOxpp7CGY
	6qbxLNu0/oIn14xJDMzUzJq9gqNhvFNJD3wZS2KQSesWWAwlQXtmMAfjZ8HU0/3ctivNcvPOnxK
	OegLrZ6lCvEk8h+5etlv9f7VRgCTvqmxg375vUedjM6D98hdHipAgdBELHJ3FXDda3p4Vj/txFN
	EC7yHbmMXNbecSru0ef6lZXSODcrOEQFMHsYufJ+cnOXByDwc9kmTq9M5/Vr4DIyCrvyF/XdDWt
	N5wS55uKt1kGyKYJS/iEOxjPnz67cQY/cuyBLvLb+uKYs8ii/AHfDyPwW4YS7brYf57Yza3qC5h
	2J7VwLNP6VX5/kB/sBK+/mCImHglz2/9VkmI+MeWbUaSxBVAD+QXP+gPu/e8FQd58lyTn9eUkdc
	aTUhM7Gt87Xbh3lejK8arduLu3hOr9V6zwpnQJX/nxSlnGE6P/yxn81Bvo+4WPYnoCp2cJ5Rl5P
	8eDyIoJwLngRYzlZmK3bLp99X05BU4JfN14BAiERxsA5c/3zJ1s8WlQi/Q6qZf7jYMqlj2qSUgZ
	7vbztXpuD1qwtj
X-Received: by 2002:a05:6808:6716:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5899b685016mr3831912b6e.2.1798005891925;
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/3] ALSA: hda: cix-ipbloq: Disable clocks when reset fails
Date: Wed, 23 Dec 2026 06:04:20 +0000
Message-ID: <20261223060443.2802765-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

Runtime resume enables the controller clocks before asserting and
deasserting reset. If either reset operation fails, the callback
returns with both clock references held.

Release the clocks on both reset failures.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index accab933f4b2..a57d80e03b5c 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -385,19 +385,23 @@ static int cix_ipbloq_hda_runtime_resume(struct device *dev)
 	rc = reset_control_assert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to assert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	rc = reset_control_deassert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to deassert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	if (chip && chip->running)
 		azx_init_chip(chip, 1);
 
 	return 0;
+
+out_disable_clocks:
+	clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	return rc;
 }
 
 static const struct dev_pm_ops cix_ipbloq_hda_pm = {
-- 
2.56.1

