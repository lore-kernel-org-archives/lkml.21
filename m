Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646786;
	b=AyzsMSHi+ZSyIaksXa9fms02iZvncB1dUw/W2ozumuGy58A9eCTbtQZox05GFse79+sL
	 xtsdRb9ZSMse14y8ypq/8DthaTcOdBCsmgpE5y/dBK7ngIF4dMPo15N3PLMXRwEEoMiUn
	 xfl39CMdnFaHoatVkeTQ2d5GaeF1txvC27ptyk7MG5pmsGxsrj0vHDfCmAfW1yuGAYMFZ
	 /WAZnzcn9uuwdSFk7IsghS8EjV8n+7GhS62rgmd8Kqg1h/L55PS2LaD/z55JJ1v7uad/5
	 qJ58VwsIE+FNQLHo/vtnsDAsxEarVHUAkdJFBxloa4iDI0rLQSrT1AHpblZVgO+HXiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
	b=tZ/2H8zcxUdceI0wdNygjgX0JwIvDy7N/ZGqLxWTWNxmZ3XU/eYdFtTICZv47PSSktD4
	 Ssh6JN/ovYU3thNdhWGXqRzOp2IzgjltDcshq58rH7n+Mgn9FAnZ0BEwQZZMdbeCTuaqX
	 tLOMtlDki/7XIFrBC2hT3UAAi2uHFJyR5+3SEkbMO5gkIlRa0xxrQc43FI7VG4Y7I2XYR
	 8OLJKSWqYX34PDiN4kYt1j8gLUplqfY9KwuOVgCn88vyM7ivYlljdYlS0q7Gpv4eeHmTa
	 ywYcs1ywIyAmNDevmjPFIiV9pEJ7+q+UArXcAvrFzSj6qc0bFrh5QMvRKRBrwQxyyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB4ec+dO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E291606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E291606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB4ec+dO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so12010210eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646785; x=1799251585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
        b=lB4ec+dOlMHe27A4rU5MQcQcritCCrPZakgm0ks055BR+ZzNtiEMDcY/pMK2yxGI/9
         cw1229bnr7iZADB6NR5K8J6aF0jHEafVySqve4A93OuhzP3UgYlc1i1xjKYFnprP947k
         E6xuKBFt6AKNdhaUlbAYYrY7ywin58K5tOX7PC5C/HMBR1sYOhW9RLm/WCgBG/90O3j8
         GFkn5i/QJxfVIE+1wOKnUpyQxnsnQgGaSqgFh8jVRKcmCvGZkSWxCAZDOZxcUrcyRrGY
         n98+Tc8pWyt5LzRqW/f8IUsti1W5k6pBnmijmiItR84QqFUbGNxEESBxKcU88N+bZLTA
         QJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646785; x=1799251585;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90HQJU3AqStGWvRXNvgJ4UIXTDjtXXEE1G2N25PvBFA=;
        b=rCBdVTFQhBSQJuezJGlxXRmpJVAwjWimrOQf087jokcv4NxUGnKOMlrqIQn02ZtRiv
         nrTIp5H7dF+1eEkoOoVnPyfpF1Xlqus+VlDqKehNwpJ5GuaNt95G4U/fwylB/YP7AeWa
         7ic9eNNwlNFrZJs+6eOfqy5wY5KSMUKyW4p5e6kvLQW+YdBb85ppVXypCTv0eD3WaG1o
         ZQVRX2k2fbQeDSEESXTETy7hhmFWuHuta2Us6mNVfDo+LPlc8m6tkxdZq1vpk5YQVLn6
         8zw4WworDLmY2XKaSVZJT1u7DZEqrmaghj0ZGBkLGwdp4GgZ46kH1raqQhm7c6YabjFi
         cy/g==
X-Forwarded-Encrypted: i=1; AL+hErHAc9UFUEa2MtmUi0DvvkFpTsH/R/BFUh2NxDdmRp9q1u/TT3/Pvoig5ncCkvp9qbL/X+Rj0/tHES6ZAWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECWmvEm5Zr5av/Dv2wT8cyOmvOpTbGy6Y8Xf8RL0ZxisPwm1GL
	xa/q+Elf2x2n+gfLzMSdqpgFJIB0FeSGZa8gzwl/YJbG8lOmu+/GnU5M
X-Gm-Gg: AZFdTZebsGyGOFNSyltGA6kdhmluX6brkc1u8Wz1U8bmhW5IvHgtzqZYfS0/GP9/A+X
	aBDL0LbXIrzohs6Pcn8ii9zLhrZz+qPI3Wxi4aCN2GcL3G8sCaQiXzEGUS990L1KXeqlcOoPMnP
	uo7PxhdG92atpEcehkUFV+l1fJqBl8ZePTC+k+vhSg6nRuZ6kls/FHemTEVAk6PnnZgYRLQvdvA
	d4XqwXver9/adjIpnMo4WIGf1I5en9jVOHgNjVBtRoI3keYR1KBlA5pZQrZLSlzpmnIR2YKy9OI
	QFgV54cWiYptVckZIOVPtv8PFwbH0dOCDdSb9/jP5Nrzv3Tiwr9zd9OANR+qoK2TD+t0rOvTBbD
	fMSzgLEc1mwMAvYKE/Uh/v8EY9XBJ7kYqAImSs/vGmUXvCkl4odLO0Upa3Nv+C8OTZnHikSd7dA
	P+fAm9igqdgCvssdJTRTFNy0VSAkZTkwZcCJr0ctk6XvUQgq6HyVsLOYVatHf7eSiN/JUGHcG78
	MZWKGd0ex2ZsgkbL7QtwJa/4JDfNVnxzGIJlm5Ni/9J0lQVZR9ZY3k9JXBHbfHSSV1Z3WODa3TL
	3oEB3Pk/gXIfQlh8N+T2K/B4TJ9c0DFvJ2o+X0wbnzuksPohPwWeY2+In0/Ocba6wi/I50K4RiL
	IJVtmr5FnAeIW18+v78Dh5vIa9yRLvMHIkW3iPxDy
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id 5a478bee46e88-38c6400f907mr25783689eec.6.1798646785306;
        Wed, 30 Dec 2026 08:06:25 -0800 (PST)
Received: from JoaoMessiasEdge.venturus.local ([2804:6b00:319:df00::4a6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm45078748eec.10.2026.12.30.08.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:06:24 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Messias=20Lima=20Pereira?= <jmessiaslp856@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	jmessiaslp856@gmail.com
Subject: [PATCH] drm/nouveau/disp: honour the display fuse on GB20x
Date: Wed, 30 Dec 2026 13:06:06 -0300
Message-ID: <20261230160606.27636-1-jmessiaslp856@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before GH100, the devinit subdev reads NV_FUSE_STATUS_OPT_DISPLAY and
disables the display engine when display is fused off. GB20x has no
devinit subdev, so nothing checks the fuse and the display engine is
always created.

On a GB207 laptop GPU without display outputs (10de:2db8, PCI class
0302), GSP-RM halts during r535_disp_oneinit(). Every later RPC times
out and probe fails:

  nouveau 0000:01:00.0: NVIDIA GB207 (1b7000a1)
  nouveau 0000:01:00.0: gsp: RM version: 570.144
  nouveau 0000:01:00.0: gsp: intr 00000010
  nouveau 0000:01:00.0: disp: one-time init failed, -110
  nouveau 0000:01:00.0: probe with driver nouveau failed with error -110

The same GPU probes with nouveau.modeset=2, which never initialises the
display engine.

OpenRM reads this fuse on GB202, GB203, GB205, GB206 and GB207
(gpuFuseSupportsDisplay_GB100()), and does not initialise display when
bit 0 is set. Do the same in gb202_disp_new() and return -ENODEV, which
nvkm_device_ctor() treats as an absent engine. nouveau_display_create()
already handles a GPU without one. If the register cannot be read, keep
display enabled as before.

On the affected GPU the fuse reads 0x00000001. With this check, plus a
line to print the fuse value, nouveau probes with the default modeset
setting, and the GSP halt and RPC timeouts are gone. Suspend/resume and
GB20x GPUs with display enabled have not been tested.

An AI assistant, Claude (Anthropic), was used to analyse the failure,
compare nouveau with OpenRM, and write this patch and changelog.

Fixes: 284ad706ad2f ("drm/nouveau: add support for GB20x")
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/538
Signed-off-by: João Messias Lima Pereira <jmessiaslp856@gmail.com>
---
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d036061..3b104f8 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -183,9 +183,30 @@ gb202_gsp_disp = {
 	.gsp.hdmi_infoframe_vsi = gb202_sor_hdmi_infoframe_vsi,
 };
 
+/* NV_FUSE_STATUS_OPT_DISPLAY: bit 0 is set when display is fused off. */
+#define GB202_FUSE_STATUS_OPT_DISPLAY 0x820c04
+
+static bool
+gb202_disp_fused_off(struct nvkm_device *device)
+{
+	u32 fuse = nvkm_rd32(device, GB202_FUSE_STATUS_OPT_DISPLAY);
+
+	/* A failed read says nothing about the fuse, so keep display. */
+	if (fuse == 0xffffffff || (fuse & 0xfff00000) == 0xbad00000)
+		return false;
+
+	return fuse & 0x00000001;
+}
+
 int
 gb202_disp_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 	       struct nvkm_disp **pdisp)
 {
+	/* GB20x has no devinit subdev to disable a fused-off display engine. */
+	if (gb202_disp_fused_off(device)) {
+		nvdev_debug(device, "display is fused off\n");
+		return -ENODEV;
+	}
+
 	return r535_disp_new(&gb202_gsp_disp, device, type, inst, pdisp);
 }
-- 
2.98.0

