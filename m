Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274627;
	b=dsnY8BxcjCyOuKqmK1YqhEQzNMY5psF5jciV9/X4xCZxSKaGIJziQX3M8ZZ8wASNotd+
	 0Ba0qtJZVSYq0h1pkGWOkgMzbNvNEyu0kvdkKHLwm/9OjY8Z1kQwsNH/vEWAd88Ec0cix
	 I/KkCWLg+WP9VIznA//MuhV8grQmGkdPL3j1Br13ELheSgPLmSH4I27JLKb6CCGG4MCp2
	 gdOgT03ww0T2sfBa8AjKgcJSQ2SVBomxTo2X7Ut9XNG4c43ce2NmHVQD8U/0xfLdwM+Ua
	 zuJldwdglbpW4iaNcbJ+pwgqYZNR6FCu5hbJMnxLX0hXogvSvFmZrJe2lU/ChnxExwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YP2vyUqAkfLl9Sf294hNZeEN886zp7BDnFDh59ofuF0=;
	b=yjiMAluEvW3twJ4BO/RxF189dXV25wD6utklO2GtqFINLp06g9YnZ/pMwlg6ytQC6ql9
	 9Un5dKAgQ85DgXUT7HouV7IGehklqEgs59XGL3XSSoAhWjTz+l/JrtJZ4L0SVQp9KJtNs
	 5wcPmkiGRTbE32BjrKiSOF35dUM+ZpGy+R8tCfa9/s2fjKvtDS+DZNL17E3ijtE3J4VA7
	 ZOBWT5nnOHlWolezrkcfwfSrCvtyigEC3dTxDMm5Ud5ZfcRT4Tv9RnlMAAirFlvARH7Nd
	 Ig+1JdvoqwYFooBFU9kARe+mibsGG5nV2lD14oc+kKBddWWZSwT6D9dDEWmV1sgqJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5rhJGCg;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B370D606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B370D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5rhJGCg
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9638753b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274626; x=1796879426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YP2vyUqAkfLl9Sf294hNZeEN886zp7BDnFDh59ofuF0=;
        b=U5rhJGCgzFlWqKc9g/qt0cPDX4CLBhmauqqPmNUDCITm0MmOTWVj5CwrFJ0y2Jxuix
         2LCwEl6iVtw/Lei+uYPljELbroqRTItdDL9kVeODpajYlIfrAcSjBvhl4Qlr9+3s8z9Z
         KQ4nDHZcdh8wjUjGw8rUSosdv5HkIEpcH0f6apMqRgCYusdky+Q7MW8gk+lDkeJldTdK
         gyUfsyJpt/wL5JjCiHWc9zeeSuZ6qD1d0s5M3FMZvmzJGXdtLQ/5r98o5pO3J7pzjiDE
         ghpD+O1GCFzfuP3ZOOTemmIlLUY2MxcYYUymIehrIRMti0i+Ow1ZSE7/2U66kRYQ+cIG
         WVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274626; x=1796879426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YP2vyUqAkfLl9Sf294hNZeEN886zp7BDnFDh59ofuF0=;
        b=puZVRbQHCS6vqdMtFfjAncZGW3k0oZ8DT1hgvtB3G5NsowCm9lZWRjhTKCN4q1l3te
         KLPVYhMB4HcfyjEVc0dc2uwBai8ynDnZIKiJGslPPNA44kcZF+oXDgPEpXFlkIma9A3i
         tJEM5PKi6ahKgbQZ+0Iz7uVjW1++rA3LDsrktNOT3krrd0GoKL41NeUkR2SYJBCZA/h0
         TkwGAywyyFWSny70Ya4RXS7B4vvGRhw4OFTmeIBzFkYaZ7G48+GbKtrXOvPTRWKaKVRF
         Sd0PvIgpK0gv3kctjByxaA7/vkhBg8tP2mxMEML+36d2Bth+BU3PY8ldZuNtascV08Hw
         u4Gg==
X-Forwarded-Encrypted: i=1; AL+hErEiiA1SDYICT8RAscDLnqsNZhmHltRz7xOKBYHlRSD3YTRBU8JNcEZnT3jWqnMLFK5tDUBwMDNrbVx3m1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yBS202uzhRaZcEYaS6sskmip4dWvfOlX9iIhLLqqnaJZkGAfB
	OsiNmrEy68KSoZFCXmUYuQuWtYRi3v+GMoUfEAKK4V4MDFVy7SS32cfX
X-Gm-Gg: AZFdTZegcKVN2zLWEDRml6GMZGR0gQZi+f4bUl6Ndj1nugjTv7BDI5yD/+WVfUP6ERO
	CAviD5cvYLL6o7GWZ/bACVWLaoL9dFc9sDIZpnqeag1BBalzO6ldaQI5FdHrqPl+y8+jyJDmNbZ
	ukEEb+v6FIqq8V/Plcm+ZzH4MdEArvLoMTsIW9RztEQbbnRFcm7WFMnbqD/8jnbBvARnrC8J4QS
	B+9eSLM8sIoBb1L8Rhdc8bzj4AUBezXanrI/AprekAVkkXQallwBXZagRzUnt3SxN5cOaYF8X03
	6GPBHzsAb6LYJUXagda51bgmzE/EDPJfaKUWvlg0y+6Ya65LXYxe0P059u9yHlhIMC8xA5/dbfR
	o9UTL0Ncs1yKQEIBeYjOHtqesMcF1WRYVRE0ozTxxraNbeHav5uw5gBjTCpc4oY1i/cLiCnA3ke
	H4gYh7CQlOhpmT0eD343hGyu/zrvXd3XmDMzy14dURljjJ8ytK5SGLSgfTi08OS5XwP5gBEXdCr
	pWPwmeKf/bGzapfOzUZu6aEwGv3sTcbDzMWzne42UhVGtrEs/y8kl/3ImA9SeYcQU1Rqqswf7Jy
	cy9x5xJNXZdm6+JBvNdmuJz71Si5Fp6ak3AD4pixPIBEobJER++IU1aMxHfOn6j77eZByMNgrqU
	XmrMDH1caFWPqpCtMnevoS8qe/ovpTEN9QcNqmuMwdA==
X-Received: by 2002:a05:6a00:414e:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8c8796a7bb0mr40531108b3a.6.1796274625970;
        Wed, 02 Dec 2026 21:10:25 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:10:25 -0800 (PST)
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
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
Date: Thu,  3 Dec 2026 13:10:10 +0800
Message-ID: <20261203051011.447841-3-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203051011.447841-1-hungen3108@gmail.com>
References: <20261203051011.447841-1-hungen3108@gmail.com>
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

Replace the deprecated mipi_dsi_picture_parameter_set() call in
nt37705_prepare() with mipi_dsi_picture_parameter_set_multi(), as
suggested in Documentation/gpu/todo.rst. Also convert the subsequent
mipi_dsi_compression_mode() and msleep(28) calls to
mipi_dsi_compression_mode_multi() and mipi_dsi_msleep() so the whole
DSC setup sequence shares one mipi_dsi_multi_context and a single
error check.

The _multi() helpers log transfer errors automatically, removing the
need for the manual dev_err() calls. As before, the 28ms delay is
skipped on failure. The command sequence and error cleanup path are
unchanged.

Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index a37bbd569ee5..55abc4034823 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -194,6 +194,7 @@ static int nt37705_off(struct nt37705_panel *ctx)
 static int nt37705_prepare(struct drm_panel *panel)
 {
 	struct nt37705_panel *ctx = to_nt37705_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	struct device *dev = &ctx->dsi->dev;
 	struct drm_dsc_picture_parameter_set pps;
 	int ret;
@@ -213,20 +214,13 @@ static int nt37705_prepare(struct drm_panel *panel)
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 28); /* TODO: Is this panel-dependent? */
 
-	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
-	if (ret < 0) {
-		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
-		goto err;
-	}
-
-	ret = mipi_dsi_compression_mode(ctx->dsi, true);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable compression mode: %d\n", ret);
+	ret = dsi_ctx.accum_err;
+	if (ret)
 		goto err;
-	}
-
-	msleep(28); /* TODO: Is this panel-dependent? */
 
 	return 0;
 
-- 
2.43.0

