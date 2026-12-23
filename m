Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046356;
	b=g5y++pfmQjohV7/BCTAk80bZ+c0KY4TuZ5jW0LvLlrXlOnznZeBvdaGk/GQJqStO/94W
	 0PscEzfGol6JgdDSwqXh52oKIaX9BvHr8eQOhxidu+Ek6B2Q8njH4Hk9PiZT4ocQw8zzJ
	 qyQX0bTwzwhmlBDwJjZObq5C7cPZ1rInRhDqXfUuHiYo/25lAC7Epo0fpehYoar2vKC5A
	 P0/xsgIl2fckK64jBtTQKj4ivxb4HqlZnYJ4CZRmQimT+ZYfaiCaVr5tOo6DCClNoX4lh
	 uW4iS6InJPYhfInyykfOYwX+ZbMZbFbe2yGi+Hj0eubuOPDt82f6VYMVnR7kVakaD5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rqDan0Zt4PDr2+xUN+rJT3EF/XgxvIZg8bM/UHr4RD0=;
	b=b3sYg8Sa+/3Igx7SvS3oEi8kQoqFTzOcSTCa5g5KeNRK45dx9nu1+tSGwrKXWnIapd4T
	 XWNXESTHFBLItJhTvY8+6B82cXZWfMSM9LorUsVvZ/+GMuOwYR5hCDmbwAZZu+Toh3Iv1
	 UToOVSs06Mo4FYbWqdPD/aMthIS4jNBEbTckyk5DltUv4LC2bN1jEfjFHh9Okn2nRfmWl
	 CTP8bJd62fcbG7owdWQcWxecsCeNThhlKqVYdeDaNSW7x84m10i/M55zSQhAAqf0Ao4r3
	 AZhlGL293lLpXirGpF4CxBj8TBhC4hKeJBNnu565vOfuVJnuO4+fqQn4bhRXHIxe//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfARWesD;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F7E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfARWesD
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2805534c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046355; x=1798651155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqDan0Zt4PDr2+xUN+rJT3EF/XgxvIZg8bM/UHr4RD0=;
        b=cfARWesDEy0QjWPHnvZdcvuY4EqjeS+9b7mxuEt+7LbH9pTvKJse3bEGA+zNhG4tmE
         p0KqS1+QErzj/jFpUCJNobIqURRMCkMuh5Ny5U66rLeX4IrRFzgrop9Swb4d41GeRALP
         ec9/7LMpCkh0Ud8HmhrP58dJUR1Yms5IVzTqOhRFKlAKk4ppgC+cZ37O4TUtUkiGI7Tx
         XPSisSQYJ1oaw3hgaEwKui94AfgQfrCUclm0lBlS3GMn40m+44hXVlT1TBKXCrjgSB5N
         Du9U62haCjK8vqs9XTOkNPil2xjGdULaZYQbeAH5e6dV85jNgw+MmTseaDxieFJqnsYW
         rIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046355; x=1798651155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqDan0Zt4PDr2+xUN+rJT3EF/XgxvIZg8bM/UHr4RD0=;
        b=l705JC/8kBzZJz+9HvIA3s+Qb7L89tvBPx5bRn28nWR6C7zF1gdOP4e50HZHYfx1yu
         qaE2ZxePM3sSp0/xRjl9EhgvWzvlXMAnD8Xzk0l0VeXSlm0dg0cO7T3XZhPSwwuk4J6X
         lWgiOTku8T/MMMBa0DNKygwSHqEmQFPclO88vq/YamUpC7mmA3F+AEihOGWWNb9jXr1J
         I9FFQ37VAIRVXUbXDU2Lacmcts+A+KEqjUUEAWPWDfO47XDPwaYnyvxtvwLnMoy3LYpz
         JYXEVyFOQJ5/dUZfrV0+EMJJ9hMDOf4pi/bN6n+3wD6u32Mkbr7wgdHk6gVoDDR9HqKV
         3rcA==
X-Forwarded-Encrypted: i=1; AL+hErFra6eHZ4BjRMRVeCmBvz6pID3zAQU5kvUm2GjFcON0emxKx2ISOPtYJjqxiDUhGCmyupNdw0Vhex0EFW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXM4HBd9dQuxowxa4at5uFFczwg1l278RhnfpBH+H0juuDLGm1
	7EtnAAggqni3E+S7emrk/e+0d6kv17HPOGkAPjlDNclXmU9/gDfc6e+t
X-Gm-Gg: AZFdTZeePYY3YnCZa9yTO+I2c5D4W5CxeXdFzaxUvDN4coc3V85KjDPum2jeq9F/QrY
	+OJPzQBqZOlNoa9XUGxCeg4aUf6oslsXWcDDOjz5/hkeL4ZaQuQuBUfeuuvJ2uObPyFqOfbOYYP
	U3LCQfaFt4dsWVoEId3CwqAX/X3RhOG7QDQGL6OG8z89gRmDaojlW78LVmwj2p+jSxLAIk1sxAs
	qzaFh7/hWkyMB4Gj2JWPVLRAkNHz/ouICgC9ncEcA37K7dpBQu4fV1KLFOG5wx0MHXqxQO10+ew
	2aPeVSFn0rpN2soEVW+os6mOM3yCg6+hU9vei0yRAyk+NIjrYLZxqOYaZl+ZvuYo53hbzBxpn/w
	maoDrqRmj26bWrreIi2aQupvoHFDBKAwsaC8fY7/r9nH8qfoWpdNiWvEUnrJu9MYgNsSmDA7Imm
	sZT58CqMXC0lV10UaRULcEmq3o5QFcek5WWFuhqSjFSH1IPx7EaqsodDTHlbNXmKjMcaew4z/hK
	LtbShX8gdSDOU1x7YOEvPlzg2D7b2hUwT05Ns5wRblfulIF/zPjrzRA3hhb6wqDuE9Rj2sXJ8KY
	8B59K1SOcYqE/SzjH6bNG4skmqXUquHJSDmSL35BpcU5IpI6wTlSTMoS5FGPCAjM+54w4r3WZXJ
	pXhEu6vqQKe0=
X-Received: by 2002:a05:701a:6956:10b0:1c2:ea20:e51 with SMTP id a92af1059eb24-1c9b8376324mr5453233c88.8.1798046354561;
        Wed, 23 Dec 2026 09:19:14 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.214])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47565776c88.8.2026.12.23.09.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:19:14 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Archit More <architmore303@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/gma500: convert to using is_hdmi and has_audio from display info
Date: Wed, 23 Dec 2026 22:48:44 +0530
Message-Id: <20261223171846.17323-1-architmore303@gmail.com>
X-Mailer: git-send-email 2.34.1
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

cdv_hdmi_detect() and psb_intel_sdvo_hdmi_sink_detect() both obtain the
EDID through drm_get_edid(), which already calls
drm_connector_update_edid_property() to update connector->display_info.

Use connector->display_info.is_hdmi and
connector->display_info.has_audio directly instead of calling
drm_detect_hdmi_monitor() and drm_detect_monitor_audio(), respectively.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_GMA500=m); no hardware available.
  
Note: hdmi_priv->has_hdmi_sink in cdv_intel_hdmi.c appears unused in gma500;
happy to drop it in v2 if you prefer.

 drivers/gpu/drm/gma500/cdv_intel_hdmi.c | 4 ++--
 drivers/gpu/drm/gma500/psb_intel_sdvo.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/gma500/cdv_intel_hdmi.c b/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
index 757ff9408250..4ba511e4e35e 100644
--- a/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
+++ b/drivers/gpu/drm/gma500/cdv_intel_hdmi.c
@@ -140,9 +140,9 @@ static enum drm_connector_status cdv_hdmi_detect(
 		if (edid->input & DRM_EDID_INPUT_DIGITAL) {
 			status = connector_status_connected;
 			hdmi_priv->has_hdmi_sink =
-						drm_detect_hdmi_monitor(edid);
+						connector->display_info.is_hdmi;
 			hdmi_priv->has_hdmi_audio =
-						drm_detect_monitor_audio(edid);
+						connector->display_info.has_audio;
 		}
 		kfree(edid);
 	}
diff --git a/drivers/gpu/drm/gma500/psb_intel_sdvo.c b/drivers/gpu/drm/gma500/psb_intel_sdvo.c
index 3ca11aad569d..1a6826b671ee 100644
--- a/drivers/gpu/drm/gma500/psb_intel_sdvo.c
+++ b/drivers/gpu/drm/gma500/psb_intel_sdvo.c
@@ -1289,8 +1289,8 @@ psb_intel_sdvo_hdmi_sink_detect(struct drm_connector *connector)
 		if (edid->input & DRM_EDID_INPUT_DIGITAL) {
 			status = connector_status_connected;
 			if (psb_intel_sdvo->is_hdmi) {
-				psb_intel_sdvo->has_hdmi_monitor = drm_detect_hdmi_monitor(edid);
-				psb_intel_sdvo->has_hdmi_audio = drm_detect_monitor_audio(edid);
+				psb_intel_sdvo->has_hdmi_monitor = connector->display_info.is_hdmi;
+				psb_intel_sdvo->has_hdmi_audio = connector->display_info.has_audio;
 			}
 		} else
 			status = connector_status_disconnected;
-- 
2.34.1

