Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212926;
	b=1K/CQZdni/+OaxHcwVXNb9OWcjLc8k6JF6dJGXMfUoyrqoE19DZMHNiMDse7efUkdL83
	 e7xe0t2Vk85P5e0L6fPItjTea4hE2231WZXldF7djWA5MtvYSXO5OEI8fLqGDxxteX9IW
	 +LavA+n5VTOJ1fF7k1mXoLo58P+yYhO0whQffCgeBjqlcljmUpn6kW+bfXdrB+IEIXspz
	 iwqP847HvMbaK3Cjd5GEjritPLEPDFUP6ofUSeasKO/uuhx6KLwWNbMKdNY6UrBh1xDY2
	 KrBBVVhA6Q07104Vv5zEDw134oAJX0lckhuSrR3p7h2zYKjTr/vwNp3FeoEgVPkW2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHqR9BEIVwwHccRp2eVTohk7UqTmMflgaYwny2fotbQ=;
	b=S1xIXZ8pJWyQAqXPzU0C7gE5pt/HzrG4N5UpaOe/bu/qcsgx8Quvn5MjvtH2/m7jq7aP
	 uOQDCI3YdTVspJNHgXDyOSizuAxpoX61KjgLslaqKabk7Cz7Y8lNtz0tJeAw66SUQbfWW
	 7vJPQgd+5wlFA1Duisx8W4MvzDSvvykgtJTc9j7iXZPm2KEpvkPBSU8aDF47svfCWDWFi
	 GiDYp/wGOpj91R23OVWUSgu/oOWahzc8B0pmLxbkbjFL/KntBY1uj94Byzkcq6XZIupIk
	 Zorfyc5XJOnXXWdnpgenWJbAAOKpc6IIyjYibqgV1JfidHmf5UBrHSWQd6wE3YndYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QIRzgCqD;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E361606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E361606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QIRzgCqD
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2375512a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796212926; x=1796817726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHqR9BEIVwwHccRp2eVTohk7UqTmMflgaYwny2fotbQ=;
        b=QIRzgCqD4cxl0cCPMn8D/DeDRfo6hB41PInqczdVa09MiURrlUn74yOyNvxu6xNE5n
         GC5UnH3Cp1hi81hLh4QyJmbHoyRgJTV52wQR4r4AHwH+UhPNCEGTEzOaxzQZEoYfj4Tf
         OPuf5Pe9pXRX8CUJG2p0St1E9fPhliOFI9metyNYXqFLa8ViMA/ug7pezgwsr8po6phj
         5h2O0rmy+RhRDk9HaA7N21AcLwQjV+LDJLTB110UK5jkV9wdQCBdjfVXam6syTomgTC1
         P8pb/1zsBulrhwmacloJzYVWHq2Gp7V1prr1ApoNme5IOr963JDucJTAzdBWkL3FnHJN
         fNvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212926; x=1796817726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHqR9BEIVwwHccRp2eVTohk7UqTmMflgaYwny2fotbQ=;
        b=UVA0fu1YgkhbiVGr7jvR5Idk4aIHFi7VROD52TUj16Ay1B5neJ2GIBwlbq/1Hy/YCg
         OkamjLnDCRIdk7th85jOovdFE/QARD6sATcDQ9VkSHCfOlYfsMiTeXa7uAYopmYLkRjf
         2N8RK/HHmy4BWLCcRDuHrirP1OdlQQrSlYJpwrOiEaji/+c6iGsy6awRqpafQ4tQVzpJ
         hHm3Bry2NS6+9v/oY0Aa5dLp97ZDhB8ex/oWTldzjIjXARuRBzfxRlDepcqi50JoMBVF
         A3jzl5J8pxO+/Ub/zvN8RA6VVvLImr5/indyia95GiDHkpifSv18D2IkP0fCcw0xvZcq
         cBgg==
X-Forwarded-Encrypted: i=1; AL+hErFgSxJc8WEL2xVX0OmmAJ99BBg28n0u8oPC6kM7P++1H1/+w8SZ9RZlLdfFgOv+kRchn1s3xTmKOADp/Iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y5/cGXhJ/Xac98FgXv3go9kaxLodNwv3VeBvjEfOWMLW1TvYf
	DPST3fnUxj6s1EjI+7E/ibOgBxB1A4K2wMLzqFcg196cDdWtUZa7hbviArYyrBJITLE=
X-Gm-Gg: AZFdTZfMYWFlJLkJnYH7MEBPIk4EVCPM6UbyaWd0fTdFmfIq+PRh/wdAYdhBZmOX0/n
	6MccPLRhBoN4SCwBsXJt7iwraJ93CbmIxs5zwORnL0kuHCN//K4UDC898rDw9NLDtNqSUUtKQhB
	yqP5SR7JCbu8vKflRbjOj8/u4zO1WPjK3DVHje571wWZvtI7GwD5mSIVtWPml4pmdrZwgIPoprf
	NWp25emUymzWsT3nq0iOKfzJLXjU/ugLPSPhDznJZLzVf8kZhxHMGZgR6P+1VFXu/meSqz7r+SD
	PEDXfuYSpQOe8A6tHZHGQuBn5CnTY+kwOKwagCTynG3oFwnCCaI/iyNSu7zjJOQNSEMOtuZ0OtG
	20F428Pkjw/mxDlF61O0TFKTzBs1ti083loUZvB+xoA0mcqaHIqoZ+CCwUXvhuNHeKIzs28Puxs
	y4gbvbJxvtEn6LrORN/aOsKsK18N8yGZ4sItqgXUTRFyZ8x29OGK7hCTmfm4FWI+kCKZ3bBGIS4
	xzCCIHki/2lu8eCjmzY2qrLpNp42Gy0aBx7h5PCk7sNyJcSY1xF9cwwGo0V3XJCegZ48DNQgSKd
	sg0lWG22DR9D3OFjnRE0xRiMpmd+xx2DOCZPuGYAyTkCLa7G1OMr8h6+bOZswyg=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b41c994355mr35866747a91.62.1796212925361;
        Wed, 02 Dec 2026 04:02:05 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm3328981a91.15.2026.12.02.04.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:02:04 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-kernel@vger.kernel.org,
	Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH] drm/edid: prefer highest refresh mode within native resolution on eDP
Date: Wed,  2 Dec 2026 20:01:53 +0800
Message-Id: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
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

From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>

Some eDP panels advertise the same native resolution at multiple refresh
rates, but mark the lowest refresh rate (typically 60Hz) as the preferred
mode in their EDID. The panel is capable of multi-refresh-rate operation
and is meant to be driven at its highest refresh rate by default, so the
kernel hands userspace a preferred mode below the panel capability. The
compositor then picks a non-preferred mode, or keeps the panel at its
lowest refresh rate until userspace makes an explicit choice.

Re-point DRM_MODE_TYPE_PREFERRED to the mode with the highest vertical
refresh rate among the modes sharing the resolution of the original
preferred mode, for eDP connectors. This keeps the native resolution
selected by the EDID untouched, and only resolves which refresh rate
within that resolution is reported as preferred. The mode ordering and
the panel fixed-mode anchor userspace sees then match the panel's
capability.

This mirrors what vendors ship as an EDID override for such panels, but
handles it generically in the kernel so panels cannot regress on a
factory EDID update.

Tested on eDP panels that report a 60Hz preferred timing while also
supporting 120Hz at the same native resolution: userspace now reports
the 120Hz mode as preferred.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/drm_edid.c | 50 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..e8a6bdc00e32 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -3076,6 +3076,53 @@ static void edid_fixup_preferred(struct drm_connector *connector)
 	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
 }
 
+/*
+ * Walk the mode list for connector and re-point the preferred status to the
+ * mode with the highest vertical refresh rate among the modes that share the
+ * resolution of the current preferred mode.
+ */
+static void edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
+{
+	struct drm_display_mode *cur_mode, *preferred_mode;
+	int hdisplay, vdisplay;
+
+	if (list_empty(&connector->probed_modes))
+		return;
+
+	preferred_mode = list_first_entry(&connector->probed_modes,
+					  struct drm_display_mode, head);
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
+			preferred_mode = cur_mode;
+			break;
+		}
+	}
+
+	hdisplay = preferred_mode->hdisplay;
+	vdisplay = preferred_mode->vdisplay;
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->hdisplay != hdisplay || cur_mode->vdisplay != vdisplay)
+			continue;
+
+		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
+	}
+
+	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
+		if (cur_mode->hdisplay != hdisplay || cur_mode->vdisplay != vdisplay)
+			continue;
+
+		if (drm_mode_vrefresh(cur_mode) > drm_mode_vrefresh(preferred_mode))
+			preferred_mode = cur_mode;
+	}
+
+	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
+
+	drm_dbg_kms(connector->dev, "[CONNECTOR:%d:%s] preferred mode: "
+		    DRM_MODE_FMT "\n", connector->base.id, connector->name,
+		    DRM_MODE_ARG(preferred_mode));
+}
+
 static bool
 mode_is_rb(const struct drm_display_mode *mode)
 {
@@ -7242,6 +7289,9 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
 	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_75))
 		edid_fixup_preferred(connector);
 
+	if (connector->connector_type == DRM_MODE_CONNECTOR_eDP)
+		edid_fixup_preferred_max_vrefresh(connector);
+
 	return num_modes;
 }
 
-- 
2.34.1

