Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911921;
	b=ll3H+8SDVPTaGwOrQE5crmppVEqNz195jOuSKO9wpJnTgw5jUcplRzi/u4EMAA6MeSP9
	 ol2hwngsKMlNrpATts+o5QI6iuFsTnWgnZ8TjfEcNYCzMtpcepE3e0sdMcS1+hfiHstV8
	 K4qBA0Hz7ZvX2oXPz0QcE6/22P26EGybQ5pF4i0kZVxUCf5iXEyTggC5QcXRR1IPT80Es
	 5GfP/RsSEcJz1Q5N/sTScwlMYm9gJz5KhB9pan/RK8d/lQakkTSYXqyYGXsoEHCIIzoMt
	 zBR3neP4OkfLRgcJVgchc6uQznxfrSUu8eXYImwf++eUQIAR9Ilhz1lhG2nhgYxRQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
	b=M126oRejJl+4KTyKOLv7mak3OtufvU5RhkOUZZWRDExJZ08SZPLnrUF9NBBuZara6ulX
	 sbdTGD2pnH25cmSsIYe+SLdSztcOUEsHXFoY9bzo361hS0xBKD75VYIz2J09m075b5Vfc
	 cq4xNRRp1h5iRmMZANB46OMFBvyrqk6lAC+4mVl6C13wlnY/hldvMkuyPTH00ZQfmzA5m
	 +Ij+zt0IHBtG0nx7szqcmbqhwDJkJ1TRqRnFRkDbBR2GCrwOAYPSfTheY0HoTRRXt1wah
	 zCyhZFmxq1q6E75FF3Y/Pnoc3TnfnYhkAqe4HQeL7Opncne0shH3gTwFJMHghpr7K2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ViIQA/PX";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6381A606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6381A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViIQA/PX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso8126361f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911919; x=1796516719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
        b=ViIQA/PXLDg/WqSmCD9fje7nLL6T5BSRH2w3C9Q3xmpoCycyM0dP3la81gpi7ufNSe
         6Gbocppcrg5d3cD/ETi/XUkwVhzIQ9GQZXzvffkfzjol3f+b8b9wzZoLRZIYuwpuV58g
         jEN8OMdDfhRDlyyYiGUFjMgkJpo5q8cB0FLb5AYLCf6rZNkpZh3iqZD+FfECR28/j62F
         Tz3rVnWWvd5fi2TjjH5JRW4PYSHPQBTbGzcuz4IAi9i3QUjD8f40JlL6zcLIDpIJ3l+m
         Qbi8iPIgZTHhlX+emoA9nD8cGYWf50ThkM7U6ziLDh9vMiwffw1WNAitIF7Ki9SN65E8
         eTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911919; x=1796516719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
        b=gnGDkS7isuLxPyCT7D7X9hP+66ZIgx2BuUNxhB1zeU4T6ljUyX+O3DK9UbSu+EI6hQ
         Z6ofCegH8QVH05/rkyAumGgyWFxuINHaWda10WOw/yE7lMcbqR2/bD5wq1LmXDDzLE+S
         CgV/vI/Vq1ewNcQ02hBTQFwRZZZ/UxDoyq38KSO8A6fQWGo0BmKlSP0sVQBjCA6wm8qI
         9GbaupWlCsuiS6JMqGiiqlK5eaHmSEpb/7hhFiEJHieS++21oyncsfxIII+jxrXSLuvD
         cB2sF+19wzJqKWCNclS1DSX5ZJ4xdxA9QF+T1pQmo1eUNBlgiBMqAQ2hr7T92h2KVkMa
         w1HQ==
X-Forwarded-Encrypted: i=1; AL+hErGto7YatRhwbf6e4LavlBfjkS4ee5UYlJS5YdC8uM4hKwmlIM7iFUjuTs55GTD6L4kxDrf0O/h0GktIdY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F2CAgaV1N2x9hugSvaU/y5XpMW7keXa9O7I78tKywiGG1OWfm
	HLxpwQUyz5AUGiYd38Vo7uYQ1wpnlgj90eVrrVpAbtCjpYM9fZhH3dhi
X-Gm-Gg: AZFdTZexfmNFAY61XhxePYAmTfC5AQok9zPhmnPcE17yZCcMEjgjQEXwGgBfSEswf7t
	Pjbh3n2HorS8tiv+vfpioPSL8weNj1/g8Dk+LGDGrZc7Euw8Fnkp9d9nE23alYSebE4y0nDTG27
	eEkJWiAcVPuiDNz978T9WnpIJd1epeOBSU8N1DIHXyBqlxL7T61Y+zb9/iE49eDiKfveJta1xZf
	uin6rMoffuUUYduBHaUj4ff6Wu6FYxAgMfpsHJH2b2eMRmBkT39A++pPflHi3ibMjKYM1754/he
	xmkl7wfw0goCzeUPbUI+7NQuyBv7fPvn1yAZ4U2TWOxDLmu8x8i0IIdfXACBshkpKXbxBAQ/wec
	oaJl223n9z9S5jaK8UFuza+31YX2jm/VAD1SmcbovNiypHpHop+hzRrbTFFAJYpfXIAdXrgQz8C
	/IDPpxIj7n6TxFi504nWnGnpuK7cvvpV08nfLxFLRXCdl72pcePll1NaTR1IYGOQCuUAph3NR+D
	ky2zUQE9X1asY9eoYnF6fiRIF7QYzPzOBme5gMncDMK49H8l742NtRQEbM7Ij+j1ixVh3TOmntM
	RhjsTp1IztXxDu0Z9oUd1RDe/1f1PmUWTUWb2fQvAmjM91HQwd5BcUMlC6HS0VGvyC/25/UQU6k
	=
X-Received: by 2002:a05:6000:2b85:b0:498:be72:6371 with SMTP id ffacd0b85a97d-4abb27268f2mr36540119f8f.21.1795911918726;
        Sat, 28 Nov 2026 16:25:18 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:17 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 03:25:10 +0300
Message-ID: <20261129002512.993570-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

The panel sends DCS initialization commands in prepare(), which
requires the DSI host to be powered on and in LP-11 state beforehand.

Set ctx->panel.prepare_prev_first = true, matching the other Samsung
MIPI-DSI panel drivers (including the sibling s6e88a0-ams427ap24).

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

