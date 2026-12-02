Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255222;
	b=trtl8XkkYoP5SBf63JkVc2pqAkoTmTpba+A2bvrrtQvJOIp2ud7nDUK+UtrnhXY05JUG
	 +sA6WCzybJdLlt0xzSwR5crtm9suHh1GltbU29XGy2nqhMd7IESpsiSFGUxDkXGDGZaYi
	 58R20uj4LSbmpJiDS8IjpC/mRGq8S1I6X1TsY0GQNtAKbuLUjSmdvsC/qle04jdchZ3kO
	 YBtwM3sx1ED94gqVPriML/m5hsbS8IOcg3nUmIzHflgcfrP00t4tyT/esz2V3hIhxSftY
	 9Qkz6s/PoI/X181qhjDyNKCMwCdGaRREcb7eOWmmC9S0bMyXfVTSydnr9ZMCoI8NElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
	b=eYJEJ963JUGCp6DE1vwz+4vZSH+P4mmtWQ1t4eKB/qAlJWuMAy0RDVEJXesVgCIUt3wk
	 uIZ9PtPv4J2U0aJbaAGdyRRT9yM1tlA9onQr6HqhVKnU21qoBH1peIIzluBNnuyLPe8/1
	 ovP0cNVVwLeNXiILWX4XHGgX97HROp/C6cwO7HHQi6Nz6XGOJny3n8ROgn71CQhvDtc/y
	 MhfizegDSS+gH/p2unToKHFVQkgTZmKslIYgZOLQkUeDHtlhdUtpM7tshyrABLBXU0xDm
	 9oHKVORD1/w5UD+zOYzqWxOm+oNdMUpxzVSX0AWRDIj/fqBNSRJxr2e7SmjJoFdPL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLL25ZWz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B567A606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B567A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLL25ZWz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso82784f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255220; x=1796860020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
        b=QLL25ZWzAgYIjKINJOux9p7eXU+Klt5w2aYD+xNOpD+THoWsTtOXAAVvLvvuNys4Wm
         Qch9uMCPkJRU7WVicWUjbcxv/+KWRybcD72zC5giGD7b4uAnFccKs2hg2dsIly68b321
         Hmkv+KIjKLhaE7ppmYesbS4SOtEHUSrpMS4WXwyeM6ccUMQPU4jTV39zeyxngqP+6qaK
         Fu/udFNREXYQRh5f2x/xiV1M6/X/jLnNrWzxybpaO+XPnvYMQbyDRM2tVZYmUPzN0bi/
         CyUv+1l/Vw9qnOgRi9tlstglsAa5zWSDVO5Sj7NhQC3jC2tE691MeCecwSVW0UYBzMUJ
         KhRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255220; x=1796860020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
        b=OEEkxGNcREwM/grwI3BAYRcAOmDB9+CjDdwnAVOXqsGA2eGpi2a/s2MzNO9vkPB2QG
         XhCi52rnXSkMKCMrzO5hjo53QZD/+dl1EZAdmoyx4SA9dPfHTtgqXssh/jN4YJobVtvq
         ZRmTRGRbUe3L3Bn3h5d4glSCL2LNwI0JwPJJZAbothchd2a5uRi1SPEyq5WiXCJbw33C
         QdQy3sseqEk6hGLdbRrllDM8xhWvVfviRF13gAYZ2S92RyUWdWNrm/gFXBvIMq6S+PBx
         Ez4UqDXSvkaLMAkfNaNJg9xAdyJktNKQEe6tFa0NskwylThDntseNK5nmjpqb3izgx9Z
         ZDtg==
X-Forwarded-Encrypted: i=1; AL+hErEY/Et29Wq/waGILFLXlHGBuyXT3BkBf2Ml1EB9eH8sUnkr8aYjDsFQkW7gjTN4hZPgqfjYAqjMgkj1K3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sfNcStipOqFo/A57B4rPiQ4140hGTusxkBZrPNshiIOck5Tiw
	KZa1tsSSZFQL19faXo8kPzuVIBKttSKUdfQ7zNQN2oHcBlYrYR6Uhu0=
X-Gm-Gg: AZFdTZdCCtJIqTGT8H3hka7Rh/ILO1LV5tdAg+DvZPChz69zhW+dmRKK5fenSoZKvdk
	zVLNJ/BkW0XlUQRod9p1EixcMjK5DuR8JbH529wUHQRxVtOh+RaoMPvK+nFD2+SFbhCL0UPMsrZ
	523R8vBjtNN5ahNbnn/YlBKy60J+KmzCh/U+J7/FpV5esGjXQ+BtxCDcWEt5QzxUbWdK9FMEXq1
	5AOngcQOaJ0AqOXK9r8/vh8A7ejKDqZe0FdSYrl9/Q5JBxmsMQOUDDPM6DFcsQG5MYpFmyGNPhB
	/sViL+OJE0XlSmFFbQdHcTL9E+23CrgtAi2HI5HVRfVV6JB27C9T9fx1SCNKYNzCOQRkYgI8xB0
	kQQzhOCNcWtsno7U66T9xQH++3foJiZgvJGwMkbmpPhVBUYpuN1+MviwDo4rrTN6jLlNzrYsQYq
	hfHjWnmnAmU9wEN4piED7MTVUxk/NQXbNCe7lIDoFwQH6x+5jF3GWVKwDKtA9WAUhn0nIDZMBDF
	zWB1WXTkkanZtc4XtpJ2mOGZBQGagnpzb9s4gh7J2ka1NAC9YK/q5iTuxQRzkj+1g55I81UCE/c
	jrg4vytNySdJxLtGzm7U+7QeiZ8WN1Zq5vVrvkGSkbYSjF4VNZV6EJcfqIsTe/Y0FVTzAL7aPGK
	PA5BM+/bbP0HgWoEUwdu+SG5c1cOvF17+cMC1
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr68098986f8f.55.1796255220122;
        Wed, 02 Dec 2026 15:47:00 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:59 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put from HPD IRQ thread
Date: Thu,  3 Dec 2026 00:46:34 +0100
Message-Id: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
handler) and drops the last runtime PM reference via
pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
thread and deadlocks in disable_irq(dp->irq) waiting for the currently
executing IRQ thread to finish.

Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
msm_dp_bridge_hpd_notify().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d522b7d254b4..1b179596d796 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 			dp->link->sink_count);
 
 	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
+		pm_runtime_put(&pdev->dev);
 		dp->plugged = false;
 	}
 
@@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		msm_dp_hpd_unplug_handle(dp);
 	}
 
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 }
-- 
2.25.1

