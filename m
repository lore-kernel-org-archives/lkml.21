Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534645;
	b=LkXo8GejqHN/AgtGXWtRb3G8atbEFxceUBoBSd4qQETMowyl6E1Hl1dewZeXYII1Re62
	 /eJoQRjvbTNOcSgUsncExAMtoPtydTd98NELrSC/5TQ+H2o5n+5tdpiIgDIPvxxEqn12c
	 FdP27yOCfagXo9xiEFGosuuCPYdiPa7a3Xg6LpVxoNlm3DJzXCrLzc6bt14dR2hjTl1PK
	 Kt/TUp5gHTpMDbl1L7Vv/F5L1Nu77rVL+hRze1JDyIb/rlTXDcbh0G4SE2qzyIMcXTQ6x
	 YMXK4PHVAo3DJ+SuVPgRDbSFwHcc7aEYCBt7z19WvPumXr2XfbcAlOQfGShFP5Ye2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fRJTjzhvzhYT4CYnjtpbaKqeXmnraPjETPNnbtr9Q24=;
	b=lsCDYRCwuKk3BWDQRJQGchUfq2AhMSkYwz4rEfH9ha1BLOcCmgNzq/T9Vb5lIX7DFdd2
	 2+YHpzcTC2jrZzK05Yz63WGmyUyOoYuLXeI7U14nZNnHO31hjvW08v2aDIuF4kaAa8Z4V
	 FIDn0YVB5du2pv5z6EyoVIcRMB2cBmznhYzjuDHdnhvOvutxz56LvskDtpAux4fhrJ0t6
	 d4WEw8gbM4474gw72ywBZHafKNILx+dAPDJhGC0zYn/TOmoJ9eK2O6zJBKEMcxMPZwalX
	 EpWY2ky6syIxGkqq9Un0YwTj+XxcjD05lbIUX9ZAkU1/9IhGxUV+YQZtt+P8BFkCL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5v7AIBA;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3AB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5v7AIBA
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so13197275ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534645; x=1797139445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRJTjzhvzhYT4CYnjtpbaKqeXmnraPjETPNnbtr9Q24=;
        b=h5v7AIBA7+RmXseJSLMQVq5nMUjq419ODlZdGEb1171YGjupnbIW/JYgo99yeOvBXb
         xHpzkqEOj5Bokc3i5N+CeIJp83ECRQWIQX0pHyREGey6iTycwNNJVajQqxgEpfBjRofs
         xBWXjmbUpok/TrMy04ZZbCZVXexo06Onhs3u3ADKyaT213AmIsaVP08WfxHSLHFFalnQ
         h/QukG+ZC3qtOkaGJU4yBUrpUqtqAqYqI4EIAfAvZXYkRxRjDSVFHk168TNShergIasn
         wDQtkWSuWMYInuV0VAlGOReiE7ppfsjdtCCermbJ8kflzTY4nAO97wFxRvr1ZFCgxraP
         rCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534645; x=1797139445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fRJTjzhvzhYT4CYnjtpbaKqeXmnraPjETPNnbtr9Q24=;
        b=QKvvh2pet5vrr0jQFSdmc6YymTIrcYnryK20eTwbt3FQjOoe15Ai2thWyiS6+jQJB5
         nfA8nZ3epUs+J0dedpL2B0KNWKY0OJysvl1OFhyDtPxbR0QArNOZHl5STOiVJFjJiCc+
         AtEgBrem5szgXQtp5/AOq0AHRrvbhUoCGulEhdaYloDS3f+Uvc1DDpR0IPiQkmHzaWDg
         f+pDO9l6UxCLk5ZrQgYMZ1gd3UR9JpIcp27Iy35FCkJKqA1vAiZaif+Df2vpXsm45qSO
         klPnJ1xzZ+/SVffhT4chpox7F3Jgqcemo7bnblnk5de2HYYw8bbNamSHhpD8hpdYKLj5
         jZDw==
X-Forwarded-Encrypted: i=1; AL+hErExWdlqQ0akJRi0dCscytvesZWdF9Xq5CK7bf2hvhosxLXAuNArcmI+y/UFi7m95AgQGkAQyJsfeKcDcac=@vger.kernel.org
X-Gm-Message-State: AB4q+uECglVxX3SeaB6Cklwiv59mrb/ILfyQZlImjN4sGsgoOxUF//2J
	9SzL1QKDBWdawCMcYviNz7fhPxtze+stukxwl/+ga0rfvjPKq+2duca2
X-Gm-Gg: AZFdTZez8sQbP5UxKLLpoAvbgAgyQrquAeK4pUqZIHAN+kYbeFxE6WfjUatQi9Ed0G7
	ebRQ6t3EioTXM2MTG73XUCkAgSxr9KOXsqqt+bKGvDbWDdMjuQQx25MIh5e6Wd5DTpkFZinlqi9
	nPeGzsWfyOceai+AQCInkPlPhRHIfBPHTgtTD+q5v6P8fA+GJlOHt4zm18wypf67YM0Aye+nUvA
	X7w9peEratcqL74VcHOgG9LDUCt9kXu1U+G/WqSW5iGfi7XS5VTdYyNj9WtzhoDGXGPpamnyBpt
	8LFlCDrH1GwRZXExDTzneZXN75f4geVukUHo6KzI8KWXZGT3hb8HvbhDEmkNcWkEb727KFBes1r
	4bEYfi/DLdf2MF7++1Olu3ZpOWVennuHZbeSOfx41GH6TzLTXaQ8l/5+MNxclMMyPcJ2m0kpfb6
	QEjVLYMDBl/0t+pjrimHYEsTLjygEaVi6HStW+o1siXCE0JBZk46UBWaspZMnc4aEK83WNXmSLM
	05j0nXvsF5plr8XFEqsAZ1aLbB31UE47OLtKlGEUrIQLlAKayI54Qo3Wzsg3yf/JMlPmHQMJJyZ
	OJbkIlZzAtc7IsCnIjRJrmrIBHJIhQMlXrZuF/MZbZNh3tSNMp799b9WyzXn7za+QBQ6tOrAUEp
	YxBELw2n2E8psFAIcDaAWrv9VdGyCKfMTIgUqjgJN1Y9lpbadkR4W6xSMX7qe2dvZDoJHqn8W3a
	l9GTL1o/g0OXN7YDc4OjvK1A==
X-Received: by 2002:a17:902:fc8e:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f1ba24fe83mr65887805ad.61.1796534644685;
        Sat, 05 Dec 2026 21:24:04 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net. [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:24:04 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org,
	akoskovich@pm.me,
	luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
Date: Sun,  6 Dec 2026 13:23:53 +0800
Message-ID: <20261206052355.259501-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206052355.259501-1-hungen3108@gmail.com>
References: <20261206052355.259501-1-hungen3108@gmail.com>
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

If mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode() fails
in nt37705_prepare(), the error is returned directly without asserting
reset_gpio or disabling the regulators. Because drm_panel_prepare() does
not mark the panel as prepared on failure, nt37705_unprepare() will not
be called, leaving reset deasserted and leaking the enable count on all
three supplies (vddio, dvdd, vci) so they can no longer be powered off.

Route all failure paths after nt37705_reset() through a shared error
cleanup path that asserts reset_gpio and disables the supplies.

Fixes: 9ffe0df0262b ("drm/panel: Add driver for Novatek NT37705 panel")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-165407@kernel.org
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index 342e58591bab..a37bbd569ee5 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -209,9 +209,7 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = nt37705_on(ctx);
 	if (ret < 0) {
 		dev_err(dev, "Failed to initialize panel: %d\n", ret);
-		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
-		return ret;
+		goto err;
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
@@ -219,18 +217,23 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
 	if (ret < 0) {
 		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	ret = mipi_dsi_compression_mode(ctx->dsi, true);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable compression mode: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	msleep(28); /* TODO: Is this panel-dependent? */
 
 	return 0;
+
+err:
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
+	return ret;
 }
 
 static int nt37705_unprepare(struct drm_panel *panel)
-- 
2.43.0

