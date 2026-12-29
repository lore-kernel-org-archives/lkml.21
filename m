Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506114;
	b=uiD/8GGGQ2Qtuv4xumdtr0pi2HO7GiIVpgzat4NmDK8sVybGoiP+fSDGchFh7pECMAoH
	 k7/5er1LJiQ9aeDQlAXCkvuNBq2+VT4vaTYxNJD2ra87KuiHcwcPbThuby5fSxSOHv1LO
	 dvvR2Cx/CYQt23S++YfkuG1D9XXhOD6ZAXQ5R6nQaXGKuA4qeq6g73hsu9QpQFxDDN46l
	 AtLJjJDpvmdcsrT+26G6I4a1S5QFAL5g7TfCtBxyE63oApqWKOEO73dG6cSP46r5EpNHR
	 pc6P/1vDAueJjKQn/bIExQNJrRsr7ByvrSw9r0f4lT5s7l6QFJZDytmwVHg4yKrRsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=uFJiDPXt+m4Sfc+sqY1GaZLEp/UyHOHbv7JV8strpT4JI5gd5idOSsEj9Bn6/Uom6GFh
	 PPjozHsXZc3i0zNb4wYjfa8TGa8Grh2jIWXEtCzjX0qf0nS4ijsxoJyEX9V5pPzRSCyG5
	 RMRGL/qUZhgNgRg38zaaxqx5VrB5pbU1IEYD6CqloO4dMhjy3ew6Lk5/eweMpkDQgbRmd
	 f+p9kRPw53HqECVcKfU6I1bePAvhMiqqSAjB3XW+kwQ0ZWWSIvIoAI9mA5KkC/ewFyKRE
	 VxV3YnB/pkIVjRR44u5jAQbYWv2IF84SCnybq3hnW4cRmYnW7FZBqnI0XX+RJ25Xm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7637C60A2618
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7637C60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-722d0f567c5so3037116eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=xLD7r5BBpCLSnmN9pH5eA0tJKd0KI+SkwHTNWll9Qs80NPqfuvPsQiVbHut3oO9/RZ
         qP9roVbzXqiJreLGhoM3pl27WsnQdNmVGt/h2jfjBr2oXmh0aWwsKDx6ifxH3nZ3ukF4
         H2KqyUWaDRsEkg7DkmjW/vyKdwWiL8RKxvqxanF2NwDJG1WCxxyecyyyX4eHmZKZdPaP
         9WBU8vg84BeeRF+gCTB9at6gTdQ9aIM7HSmKJ/NzV4m0U0Nf1EP4DjNrIPZfUaBzf3Tt
         SXPyk5YNCRp2+1Ei3LgZBm3i6p6qJNMvfw9KSde4mGlS+g7rNXC689B+hVxFkc+uLRqg
         yy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=jc5+7EQBnc03QhXo/hAG6rJ1CvGjHHB/5oknxl+BIFYKOzyvIuCnkc5YqTvbiRE73H
         0S3BmyerLIiTvyV0s0mq82hQd0zxYL7342nTR5NZNrp/uakLE88N6lOJojGC/8n8/z3N
         8/PmA2p63Q3ZbKL3cnoLZFZNnIXVhATDqCtv2rvfKi6KThKUG1lMqKRAptPo/2a3Adbe
         Sra0CfX5ctzM++KnTKcU9eDxteE7y7gREnPWFEIvVzBa0i0zR6KR5OlP+r4bqcRPBG+e
         0vBIEwg0TPHjUezFGfvxpioha2D+nBpb4XRkiB+RIN2/twizb5wtO2WQJYKPSofzBgpj
         Fjtw==
X-Forwarded-Encrypted: i=1; AL+hErGFP5/L2hK+bVFxS5bCiOPqKWBT7pwNR5PsHcWDXcBxc9uxj22ZU8rclEnyq0lbArOPJinAdFXkRin+kQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj5WJycPeAVYsoUtHpIp9bNtVmb+Lqojyfpr7mZHoVCr+DhKJT
	fpUJmVhrzz5vl6mpKvy0Qx6XBB2Ud7N+LEzPQhyk/YQcYfOp6ONJwwUWiNgVLQ==
X-Gm-Gg: AZFdTZdkaDUWZowuN+bHpBcOoU3NW5VtD92fCcotTDXbHtkK4oJ2LuYsg7zCCj7qb+/
	Inq0pRPZUSU4PCBynrz2Jnin7a8lQBItwa6rxufI6H2Ii0SwtVhBzC580DGQmw8Preu9kO5SRZV
	vnNRfzbWStWjLccwsXjXSXM0g6E19tgzLWFLlNOVmIv8ju7Zap/U+xK5xdYGKw98BGA/2LoXE2T
	cUZf8ag/3sCtHfOtKaWv7xGaAsL57RlsU7ZZPcVvlx7hk3nXmfgT4h+hu/XIoMbmxoh99bC6b6O
	0PYIyaBTZ+OPUbIycagBXWyCkZ6XtEteaLV2pozj5c7TeFb2m6I11Kfe/8zzWG3giPy6Kl3YfmX
	TS0NH08ywvawOPwS9AHrRjSXEuIXtL5Isn9CtOn6DncJ/n2V6JH4m0YA9Gr69gdJp2RAYKA0ASM
	ws1H6Hhvgt9/yqz2ymplujxbsnjZmPjTF1TCVqtUF7mhxrUwtN9Eo3Dov5JIlmF3sKn+P77Z0GJ
	RRNfPZmWk+LGYrWSIQk1AnjEUpGT0+VmpGytE9TksDKYwMKXtYCgaNA2WvKCQZ9cKwedk2fYKe7
	G7jSz8pHU1g6lLvAGAs4QH5+lTF2ikHiLEfej3tQH/nhYTrBUEweVHEphVomxStE4QoZl5pq7kk
	vBDDi2ULgowxqYBbH5stQ+HAX9MZSd0dPr5odACY/qIOLhOaj5xzSJZYz6k1eYDTfl1IvuBpsOW
	EqIrTvkXUThxTrVMqiRcVd9GWtL3BbjHJ9wIr7Cur98tTlMv16BIFlNTvLQk21YN7+KeG6K+zZC
	o9X
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr17838928eaf.81.1798506113478;
        Mon, 28 Dec 2026 17:01:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:23 -0700
Subject: [PATCH v6 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-16-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

