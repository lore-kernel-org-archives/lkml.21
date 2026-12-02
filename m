Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214931;
	b=ybhct/9Kr7f1ARNw4hDJ7EfuBSMi8usm438TUR+O0IUgGO6C6pmpmuKQpfK7a4OEwUav
	 m4PeFeAzC1QbTx5FbjkWy6WSMe95G0F/SGG7y5eUH8XUL7WZMyDoQc9JDfzpneFbMykj1
	 8nQFZtYEO7ABH8cklZJgE3f837hkQNN1f1cGbAJqG2b3lprVdtwiaBYi/OwTwNNmyjxrE
	 ZWRF/uISiIgy05wNveRrCyqaTtN66qBZlzjKbLisZBEWASAPJHi7tsdVfBVx57zWkKKh6
	 h3BhQ6lF0uNobvc6ZQJwEQk7yTGqtoB7lzuCrgdmEH7DZiO4xCMRczm1ad7uz0RcW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DDrwaBwXQifPQUxgMqpHyVQamvqgKcX5EOe00GB8+sM=;
	b=tis64sJ6oGDdpbOpuqAMeE63UrPSjYR81j5j3duYpznJyTkUWeOdFoKpFa/1Z7gMScKj
	 t41gN/GrLs2IOJtciOHQTFn4Sa7N6l38v+zqrnSZCLePKcE8dXJ+kXcfHyqGVJ2t7SlAd
	 4C1CthV/1tdDIH/TlalV1/kUzJPAnmWat17H0rtlN3BIAFo7DZmcwBP8zbckdEVVvS9KP
	 3/cSUEv6v0M/8GvYk4OaiPKs2Qm0plXi3zTaV/CGfa7CZ1MmLEXveH4woo9q6u4D8fc0d
	 P2UqAGq+jD/DzYm6YYPK5241QEsPwrcB1iEQ3eAcyKij7xGf+Do3KUW/zmvN5IOZuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hNtR9za1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D05606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hNtR9za1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02f04a426so98279805ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796214930; x=1796819730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DDrwaBwXQifPQUxgMqpHyVQamvqgKcX5EOe00GB8+sM=;
        b=hNtR9za1TlUnJJywxX8xndK6/KR4lDEhOQUpCXU7CTHCrDgGTioNbS73Xp7AUQ91Sk
         h+a01jl8MjMcUiTFXjjkrC3VwhyOdF1Ad1WXuLTGe3bBI3XhniyxgZE3EbpUbfNmqKax
         RJ1QQZnBl4oJe2Et2p0aSRQKWbv2ZQvZgLIrMFvmj89afCSNvY9WNLBIma36NnreQRct
         wA/aRrI6zVgXhpfhG2CLcuqY8yd02ZyDyiAqs68Xd8QL+dGFhFvhtD9Me8l5iyS/4IYv
         VJ7WnjqkC/NpGtz9Q8qdoIvBSnp/rsB85/+mPOa+xdYhhPdkfHVi6QqhBUVLGBEsgQ/8
         CDdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214930; x=1796819730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDrwaBwXQifPQUxgMqpHyVQamvqgKcX5EOe00GB8+sM=;
        b=bNedKNV/fZp0B+QHRQ6LsA631xsN0wW4syrQGdJwXhDmIisXbtUKrvPpFNgv14KlM0
         zb1W6FCsYyR6vahi2tazhX3u2K6x0DLRORBwfEyFV273eBk3LFGEsE5VNH0ouKyAZj1/
         cP+lE0KjGeEPmdmc2KeA5f9QOw9GB6m1GMM9fLczQ5S9u/1KExiXujTC6cbyNto6w8sd
         6lSY8GD9vGGaSqiE9tJ19i7HVBKe52x2Klq4S4bkPrMckmnfQRSTQEZ+W3pDbo5OLJrg
         9u5mDdXAcOHCwdvSBYXtRwpBFIA0TZJQL67WW9SOc/mR2bOsTIn7ZVkGWNyRxuEcInMO
         txIw==
X-Forwarded-Encrypted: i=1; AL+hErGuxZpqBXiBZlreq3JFClt99vJ4Uesy468wYM743dmZHO3xcpvZyzDdE+L9XvsXJj4xky3+DXRE/NPfF+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z96MYlKrlJdg/YNp/dRqev/pvlXkU9t2PDEOZMWgEgle40FBlye
	oumi7YAic0v7rfUkB/fy70PYaz0lTGEIpSV/wx+2+FeJLEnNbLgjScf2PMBN3JhKBE4=
X-Gm-Gg: AZFdTZcUQEYXCpKERcPk1SsUs2VFysy+nbnsi5wIO2ZxkffowK3efqnZHoEvICiwEWj
	l7SET+R9HUCWaHqrWlfg2IeE9rTDmlHBT3/5/Qvx22+9iciz7OcK/I7F6qXiaKqY3KR2JQePzNQ
	3L7+nRMGJQ0ZWPtD5siwAUpRYO7CylSLQxCh7P/0Q+qCnDUrO9ZD4ArAOMGeleCxq2co9NG6VkG
	5zwzE8s4fRk79PHPOp9YRdvJiwESkWa7MEMRwbw4e9YkCcc+KaiAaKhK5VdgV+L3he+UYmoRE/K
	U3zR9AQ+DFmEdAPeuTmZostkeJmCPTIeO8E5QNPuSO+rhNhl3+Vu2j5u972J5yKqfoxg86bmDTQ
	WCQFP4xgeHqUhyxbrvXFPwrVjo6ZwjjJHwmXsdf3Sgr4e+jed5NeXqWXUeEl9s79F7TpRnHIX7R
	+5LNkWx3uHXCu1H2VKLYWFuKfFTOTK8CXWBw9QCJNKSTkB9j+AI44A/hTFryvOsFkyiw0Y2/ELY
	5YHLL9WPbTG3pvBkUR8fHPjKVDC7fAfX5ZZtGmq08xl+X/rMCQV2qbCkFvWboRG8XK49SDijcv5
	dEZS0ipxLIv2SJm1EbKIqp0MF9JHrB4JZXxxbOqWdUYWRYYRgeP7kND7BLpx2O0=
X-Received: by 2002:a17:902:ec8a:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f03efb015amr443922425ad.5.1796214930213;
        Wed, 02 Dec 2026 04:35:30 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f15663fsm200500925ad.76.2026.12.02.04.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:35:29 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: jani.nikula@linux.intel.com,
	rodrigo.vivi@intel.com,
	joonas.lahtinen@linux.intel.com,
	tursulin@ursulin.net,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-kernel@vger.kernel.org,
	Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH] drm/i915/panel: anchor to highest vrefresh fixed mode without a VRR reference
Date: Wed,  2 Dec 2026 20:35:23 +0800
Message-Id: <20261202123523.1181723-1-cengjianeng@huaqin.corp-partner.google.com>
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

intel_panel_fixed_mode_vrr() picks the fixed mode whose vrefresh is
closest to the requested one. When the pipe is newly enabled, or when a
seamless update has no compatible reference mode, there is no
vrr_ref_mode to constrain the choice, and the closest-vrefresh pick
happens to select a fixed mode from a different pixel clock family on
panels with non-VRR-compatible fixed modes. The pipe is then anchored on
that lower clock family.

Since VRR can only extend the vblank to lower the effective refresh
rate, a later seamless switch to a higher vrefresh cannot be done from
that anchor: the pixel clock differs, so the switch requires a full
modeset and the panel blinks.

Instead, when there is no vrr_ref_mode, anchor on the highest vrefresh
fixed mode of the requested resolution, so that every lower refresh rate
stays in the same clock family and can be reached by stretching the
vblank. The seamless switch to the higher refresh rate then no longer
needs a full modeset.

Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/i915/display/intel_panel.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm/i915/display/intel_panel.c
index 81e638d0c7b3..3a6ed5c5a8d8 100644
--- a/drivers/gpu/drm/i915/display/intel_panel.c
+++ b/drivers/gpu/drm/i915/display/intel_panel.c
@@ -115,6 +115,27 @@ intel_panel_fixed_mode_vrr(struct intel_connector *connector,
 		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
 			continue;
 
+		/*
+		 * Without a vrr_ref_mode (pipe newly enabled, or a seamless
+		 * update without a compatible reference) always anchor at the
+		 * highest vrefresh mode of the requested resolution. VRR can
+		 * only stretch the vblank down, so picking the closest mode
+		 * would anchor the pipe to a lower clock family, and a
+		 * subsequent seamless switch to a higher vrefresh would need a
+		 * full modeset and blink the panel.
+		 */
+		if (!vrr_ref_mode) {
+			if (fixed_mode->hdisplay != mode->hdisplay ||
+			    fixed_mode->vdisplay != mode->vdisplay)
+				continue;
+
+			if (!best_mode || fixed_mode_vrefresh >
+			    drm_mode_vrefresh(best_mode))
+				best_mode = fixed_mode;
+
+			continue;
+		}
+
 		if (is_best_fixed_mode(connector, vrefresh,
 				       fixed_mode_vrefresh, best_mode))
 			best_mode = fixed_mode;
-- 
2.34.1

