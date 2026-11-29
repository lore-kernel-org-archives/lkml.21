Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957240;
	b=q9v7eoa3ELDdI/AuHpwyAqfVQtNdukvSqfC/IQRZY8Btb5SX8yh3S3qa49+y2zBjSnGM
	 7OXHQgo8YT4DEDjfLHmm3uzuspLOSexMRhc0Oq/SceqhebYSXMWKq5CFkVr4L03GHwpeA
	 FZv8BxAhee4k/cDHb3kYuUmWD1/5u89Yaux60O3XHey7EU0v0IPqUA4nM/6P5aIt0vlNg
	 Gd3LQ2AAbiQL30+vJn0M0sMD5clK+l1qa9hNcGbs2E7xR1z+qQaNzRo4VJr/m6Wsb+OOw
	 PhflvEb8mt4gMqUccPyf4AYpLQ2scHL4S9tXw6MujEQVhnvpc9ngqbkM1p4C8s/CbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
	b=M7TW7fb02/YdncskpNpxkRZhAGyq8Mf3lLhdo+YAi4f8mWMz0YSs/tLx+DgnlvzXmQ5o
	 CVECd9+OBCxPd1NlZRmXjkJDPbHKW9iVvoKPNf+BYvL94txHaTVRTFM3ajkkASkCB8kUy
	 AdtJpZdHNS4Q/9K6Y29+edRh98RDfBTLtHREuL56dFSAGg5UnpAvX97u3xX1CpsvkIU4F
	 ST9+ASkms1TYqpVYANFFqgCLEqkA7Sby0542Y3cVHZHk91+iWFeuPKaWnisw9sOIH816v
	 sKkQYtpnUcyYehB1S6fyRWlGFn3hy6/jKY/se4itpadU2lILWZM74cVJ7rBEpJsW7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMrCFO+9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79410606A339
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79410606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMrCFO+9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4224818f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957239; x=1796562039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
        b=qMrCFO+9p4YLz+/1hGaPI08ttIAp6deoCFxCWSfHrA0dfU+Xbrhr3e6D+ZGcRr32Ub
         Zb7FsQcqDHJmJdtL2P0vAM0XufcXQTg8iO+E6+c37JX87GeqSckLZHE6OoV7T6cchIcr
         T31Q92xJMb/RladjJNbumKGhE7Wct6ZvXW95Cxp52CObVqroNJ4GkEdCYdt/yHoNQjpW
         66pBNkUOn/VJ+iV9a8Fol9kcVjkpgaCXX/+0XFcW16Hn3j+JCMA5PwAPPhJNpGW7OY6l
         3nWSYkAlJUnFAZUObHtDKWgaXwxWnH9eiCjJUmssTQdvhIxBoa8yeox4vY+dsdDnXhZs
         N+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957239; x=1796562039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
        b=czlpK6DDFZDLYHCIX1Y0nFsvTGs4qkql6IZloMCb2EUG863o8LgDONKDuV1cTBhFs3
         DfGpDoUCE5c35ZztSsy2/bSdoDrvmKXQ+Y3Ul/X6j6FgroYOlHSBm2NWPSbF3G6L/IcP
         NNrM60pBRqhI3MKxTc5GDu9FSp4ScCnUWzqoOFtkhPQjZ7hfmisJZ2TgTNjAUy8GPntr
         ywVKExg5XgI5onLfEBlylzh5Q7vZ9kPgosRqVGa2jIEauXExlAQBGLhDG9VknDb166Rp
         +s9LgzHA6FNSexeWZgfg4F6riLxt7ZZ20vzlqHxMgu+zI+97Wte1cHdihhCcpDPwAdj1
         DRuw==
X-Forwarded-Encrypted: i=1; AL+hErE3h7ytUB7NjL+l3Dp84JVvL7BXnNxRymzZGAGhDyAtdhcZSGmi6Bwkr1yAP1fnc7TLrWqndEYpz+WLEqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oFdFCrU7n8fVdqmpefdtaHjNRFkkusT5wfszRjgOz7vLcCrwY
	NtB4G/Oo7mvawP5Tav4K6MaUDvC8MAh0xdrOH6gdhpNj7cNH63W/ur1V
X-Gm-Gg: AZFdTZc6o4+B/vj6J4YlCZd22j8a5rsWgc7jTP3r64peC0VwHNzjSjTWpYvEJSYqGcj
	v1h17XGQLFiG5mOF0ttbeg1Zn/hjom48OJmZqKwt9bSFrpqaQokwTnj8beCBMSX4bw6rFetTuOe
	CPwRB/0mZeqLM7YTDLRXqzBOPfLG5sv1ZEiJwJBTw1BgnY8Ex5ZWqo0CvUj6L5F1ZdtpK/iSF/C
	gAFae4cg/fV7nMYTafl/+MBR3XZ3UIh9HIVB1Onh9serKPZ2/N0T/IVUEFS+wW5B6PHPRWx4aNg
	txtv/5ihZxWitdEUXaqqhWYIB6/Y/JQDa5OV1CcEj0TkfDcg7IbdHov9iupYokMKKHRbXP1r3TV
	o10XKgQvM8TBGi5xcp0hguDxwCM5Jpw28NM0U9YPk+i59Ie2DkezfepIb69Usxmfo0uRAcwWocx
	kHrx3kwZQEi8xbXhfBSQ7gBtbntmfiVS1bvGeiSchd1JZ4jmr329D8Esxe/OsQfqmacyJYBBiiy
	Uhi6NcKfaGy02CTasg7WKTS7n42sNRKZHxJd9mRlHgJWrnguHVKc7e7ItMb9XZQqCvsW0p+KEnN
	BO39hGoTLuCgldOrbI0JP+VpvFHy/1ESK7KgWkYq0AJL61vNdj/XOAyfWlEf2S2RfDGPkEm1CpH
	aaPD+tO6EduUpmwtVL5gy
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr57195243f8f.36.1795957238844;
        Sun, 29 Nov 2026 05:00:38 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:38 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 16:00:24 +0300
Message-ID: <20261129130026.581466-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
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

From: Stephan Gerhold <stephan@gerhold.net>

This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
used, because otherwise the DSI host is powered up after the panel
pre_enable() hook is called.

Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index 2178e03e4..a4063a5af 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
 	dsi->lanes = 2;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
+	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
 	if (ret)
-- 
2.43.0

