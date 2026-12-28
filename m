Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478183;
	b=A/lpWYY1h/622f2i00ItPzp1O8/Uq/uhXaTj3LR93/Y0mI8r3vnoppPd+cgOjNxx7mGy
	 jQqN8bpMJibE1Nd4nEuSRwHEKZSiKKto2J7JMgN9LzOGnx1rxq+RJ3xa4CidZPaC10OGX
	 KGgPisdDgpp6TBcqzei01ac69LRQ/GOz/u0LIX1HoHrOswy60t1BMfTfBioneUzN2suL+
	 b15mUD+ELj0csq+s9U2q5a6BRvaY3Qsj0VqwtWlqnKkTZi6H/OTVUCpVYBDEKu3PyDaah
	 mdrnNSQRixuz3TPHeS3wFmPmS6b1lhrpe5JhXndeGR2A91NWmwOy9foWaQQ7J+obxgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478183;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=YpxXW2Z62te+UFBIaR5MtJjn9bhidD07qmNw9S8FtAY=;
	b=BGMU5K6zPUPk0xoORB/F5VzFkXYDuk9Xhmh7M+hUljQSX5u1jYGYFzCbV8WBDuO3vjJh
	 zQu6vcADpnMuFWXq1gBk5tibfD2x3h0Yu6fZUYcdl/xTTMkvVh3asdeJgTM8gnqaAwGYq
	 waEFeaQVLxVBisfG5mHIabahuSxCP3m+hhPcCLcnPUjuaibcgMdqtWqnrr1IGj1Mqvwjl
	 lBh0DKT7niEHhJYrqr8TJAYBcnGmh6KxI6HOWtPpUZon6R6gAC4a3k//5D+RsmhUCMKUV
	 zcOc5HwiH/Lvu+ixoCQcGvEazpt2HgkOlmFWbeIYswz45S1GOT1iqSdseAVKQtaXfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dE50/au8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFADD606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE50/au8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233EA1F000DB;
	Mon, 28 Dec 2026 17:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478182;
	bh=YpxXW2Z62te+UFBIaR5MtJjn9bhidD07qmNw9S8FtAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dE50/au8k1MlKu68m/vh6daYvLBsXAyFAHYQWMrmaVCQ/ACx/OVmU3Li03GBrwfNI
	 AmwWOjuyWB9BQ8EDz6a8TOGP/CbktPaDuUbFGRnhYwBUV4A5S51eczoATEIfsZPfp1
	 gtPWJthIfVO/2iKMeGSKBaBYivWOPksDND5UiVxusnQd/Tovwlmx1AQqZPM7LM27J2
	 gxTdWAjHIeEDtLYUYmeItKQrrQ3npyhUYHHyIpaKtzrC04QmRI2BtLv1Lar7DAz6fV
	 TBy2+Yj9Bdpk+1EnITvYYcvePE0cEX3FEogJqu4A7oYulB1rUiz9bYuaMVJN5t7nAm
	 OCgrN+5q1YvOg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:16:02 -0600
Subject: [PATCH v13 07/13] drm/bridge: add connector luminance operations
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
Message-Id: <20261228-superm1-backlight-property-v13-7-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>, 
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
Cc: Mario Limonciello <superm1@kernel.org>, 
 Xaver Hugl <xaver.hugl@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, 
 Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0

From: Mario Limonciello <mario.limonciello@amd.com>

Allow bridges that own brightness control to advertise a luminance
operation and its supported relative range.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

---
v12:
 * Add tag
v11:
 * Drop panel bridge declarations re-added by a bad rebase (Sashiko)
 * Document @luminance as the initial level
v10:
 * Split bridge operations out of the combined panel and bridge patch
---
 include/drm/drm_bridge.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index a22a0bdf32515..a6b77c07508e4 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -62,6 +62,15 @@ enum drm_bridge_attach_flags {
  * struct drm_bridge_funcs - drm_bridge control functions
  */
 struct drm_bridge_funcs {
+	/**
+	 * @set_luminance:
+	 *
+	 * Apply a relative luminance level to a bridge that controls panel
+	 * emission. Bridges implementing this callback shall set
+	 * @DRM_BRIDGE_OP_LUMINANCE.
+	 */
+	void (*set_luminance)(struct drm_bridge *bridge, unsigned int luminance);
+
 	/**
 	 * @attach:
 	 *
@@ -1021,6 +1030,11 @@ enum drm_bridge_ops {
 	 * &drm_bridge_funcs->hdmi_clear_spd_infoframe callbacks.
 	 */
 	DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME = BIT(10),
+
+	/**
+	 * @DRM_BRIDGE_OP_LUMINANCE: The bridge controls panel luminance.
+	 */
+	DRM_BRIDGE_OP_LUMINANCE = BIT(11),
 };
 
 /**
@@ -1073,6 +1087,12 @@ struct drm_bridge {
 	void *driver_private;
 	/** @ops: bitmask of operations supported by the bridge */
 	enum drm_bridge_ops ops;
+
+	/** @luminance_max: Maximum relative luminance level. */
+	unsigned int luminance_max;
+
+	/** @luminance: Initial relative luminance level. */
+	unsigned int luminance;
 	/**
 	 * @type: Type of the connection at the bridge output
 	 * (DRM_MODE_CONNECTOR_*). For bridges at the end of this chain this

-- 
2.53.0

