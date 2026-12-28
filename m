Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498136;
	b=BWwDIVaKN7K6aUUni/HG0x6kJM94lTcoqN1lJdXzvcmHsccJPUtNtwcEB+WuVhBY15+i
	 fGXKRsxw642FASi7XZiaOwbSi5UcTKYoshOu5G8fum2NphNsxziaIGMAF/aUEcHzWEAjO
	 4SdqSOoSilHKLFu3agt5TvuWIyOAEz3txGJcOSotj9rA2RSgRipM/EhsIP1Dx0m+RWBWj
	 uFywXy1ZP9iFoP4hNNinynh88SqNV2TkpVGYrY3q2PZ46TA0l3m7VjdCoHmeRMAnYIHR3
	 jASmnK5gjfBWeBpVavj9WrHEg8uOoXTK/Ls2iRMB6GQGWa6EGpPJzIZffUHxAwuPzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498136;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
	b=AvgW3U9o0vSwt8ynNz70Yf1QjpISRD0L5KxVX5W0sBf8xEK6aCi5LyiBlmHmodUielep
	 +gdgGkC5kxFI+TXO+DwZ2LmAdZhy+fM6/6Sc8He/JBBae5zESJPL3SphfAuuXn/83IeVd
	 8ZWWXx94cnPMqjgKJzyYFU8mMiwdjlrcZOIqkHBTt8QnYhcZW9RVF86MRYs22ndTQdIuT
	 cSbz2v3SpgG9Ep0lNrKgI27sHlrokJbNFb5vImIe/AOeV/KPfZv5mRdi8GOn8j9Qj+8M1
	 sK7BM/PHxoauivvu2/JtdL/sTh1JBGODJwHVaCJ13vuiTYL1nR1SSisz/1JCYkvFjBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TYU6fu9D;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C4B606A6B0
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C4B606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TYU6fu9D
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2531426a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498134; x=1799102934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
        b=P+1kF6xmzN79+IVC6iLeL7Bc+OzN1cZ60SbgYgrh6yQ8fhdTBjZ6z1FqL9TyXmUHnu
         0tgVDmH9LPll6OzFsucRo/yDYUT4s17s6ppEtMsVgzba1h5X8wv7sjZWMXXiRz5bxXYe
         kxTKpAJWyEWfcaeVlx1sRLIaLTzSqUoK9AdeJWjH81yIdMQJkNAhHkTspOe0oqW26ZVC
         OrvVKymid4QnFnvERskfSaEyf3WIfcBcgZOyK3qBmvEvyLsqa38IugoD+5EQVQbvpWTV
         NballA1q5fJ/B4DfJLyhd6cJKer88TsZ6MVFUYDulHX6s8X/6Q9BKjFG/Zi52vcNgt/H
         svXQ==
X-Forwarded-Encrypted: i=1; AL+hErGXSolqgZ/rsrvEZnpzakar2vqU4WgVlld5V6LE+XcTDa8FS+k/mYr5Ot22S7ve0cbGTOfe05XA1VjjnOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEFamQd39vUiEwHdSESSOE1cJhmRmVyp5Xjhiu0q7uoRZb76le
	i2kUFgo9uJt2YpJM//w/v2Nr4KcgL++DPIOV2NIl+Lsp2tjbzgdY7/kNQBD5NSbvLURATKB0/tD
	Vmlcns1VeJk2Oxe0ECjGLQSIqECHmXoHCGHAir4iudc4u46c1noDUKSEUP5zAHhJUqv9oKwGf47
	34jjXqGW0MlR4EFs4mDJmsI+634ZjkzrFTx30jO32PSseE7X4lwjckthpaZmEvnU4ql7rA9Cuz6
	cCMx7A0ob1PtMcB
X-Gm-Gg: AZFdTZeFDnqV4o82toc59ZAcMdeOITMfYONWnvuqoCftV1mgEBO8hg+fKNu5k9dNOH9
	hdHmwWzFuHUnreRBWmz8YeXQ0p+MRpdOANpFhha5sw/VHQK1KxfjMv3+HVgVzG3dj9YXJV934j3
	z24gZZXQfYcQwwBWCPdshY7E6QPArYn42xyKIyzpF5RoPI7h8L18kSKjgiiNP31OH4IriDxV2rA
	hA0eA9NhuZxIEJUQ6ZodI9f+9eTmtYRWVB99R6+x1+/Zs16I0p77gzG78bOI6zh2BDrXZ90WjN6
	DHRVtmPV5++loxnaryQCrEsF82Csr7wU+4Tn4X5h4czUbkgODV/6SumV/WIqJu/fWSVymBXWsw9
	eMS99qjQVPoy6WMrlLwy21U+1s4ahhgYuKxi8F10Um5ZtDd3qv/oWps7i0bEWwnrJfZH5FFi1Em
	q1ZjJXp+jgqqQlC1FU/jlDQ6ZLNOHBpxoS71iACj/S
X-Received: by 2002:a17:90b:1c09:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3bbbb8dd542mr16798881a91.52.1798498134377;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbe7c506b3sm12554550a91.7.2026.12.28.14.48.52
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92499e7d218so97682436d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498131; x=1799102931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
        b=TYU6fu9DU2zMEwTZ2oA2nJYNUe9vBR+9c7DFtjQSJV6Tuc23SmLZ5zLg7Yxx/NGukM
         DA51e95AmK4OtFIrmii4SVnPU/ItxCaIbIApKOFpGwuFJHcmERNNFjylFj7kIIPSs46y
         fxZqkzUEtx8GoYkNwfiJCFpB/iYXnzp7hvD5Q=
X-Forwarded-Encrypted: i=1; AL+hErFcTR5BUZhoYQJuasFpoa0Sjf+GTDOWfgJqWV15Q9ld+7Y/kyBS7pWrDyXbDuIg1+jjoS2vKpbzwpBNLQI=@vger.kernel.org
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id 6a1803df08f44-9264d4fd930mr350954166d6.58.1798498131522;
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id 6a1803df08f44-9264d4fd930mr350953986d6.58.1798498131056;
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:48:49 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/vmwgfx: Fix a NULL dereference when disabling legacy display units
Date: Mon, 28 Dec 2026 17:48:45 -0500
Message-ID: <20261228224846.1197321-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The atomic helpers install all the new plane states before they update
the planes, so when a commit disables several legacy display units, the
ones updated after the first are still on the active list but no longer
have a framebuffer, which vmw_ldu_commit_list() dereferences:

  Oops: general protection fault, kernel NULL pointer dereference 0x48
  Workqueue: events drm_mode_rmfb_work_fn
  RIP: 0010:vmw_ldu_commit_list.isra.0+0xf9/0x3d0 [vmwgfx]
  Call Trace:
   drm_atomic_helper_commit_planes+0x28e/0x310
   ...
   atomic_remove_fb+0x321/0x380
   drm_framebuffer_remove+0x6c/0x240
   drm_mode_rmfb_work_fn+0x77/0x90

That happens when a client whose framebuffer is shown on several units
exits, on unload and suspend, and when user space turns off several
outputs at once.

Skip the units without a framebuffer. Their own plane update takes them
off the list later in the same commit.

Fixes: e9cebe837be7 ("drm/vmwgfx: Fix LDU X blank screen until mode change issue")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
index a7828b8ed68e..814f1ddf1ad6 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
@@ -92,25 +92,35 @@ static int vmw_ldu_commit_list(struct vmw_private *dev_priv)
 		int w = 0, h = 0;
 		list_for_each_entry(entry, &lds->active, active) {
 			crtc = &entry->base.crtc;
+			/*
+			 * A commit that disables several units takes them off
+			 * the list one at a time, after all of them already
+			 * have their new plane state, which has no framebuffer.
+			 */
+			if (!crtc->primary->state->fb)
+				continue;
+			fb = crtc->primary->state->fb;
 			w = max(w, crtc->x + crtc->mode.hdisplay);
 			h = max(h, crtc->y + crtc->mode.vdisplay);
 		}
 
-		if (crtc == NULL)
+		if (!fb)
 			return 0;
-		fb = crtc->primary->state->fb;
 
 		return vmw_kms_write_svga(dev_priv, w, h, fb->pitches[0],
 					  fb->format->cpp[0] * 8,
 					  fb->format->depth);
 	}
 
-	if (!list_empty(&lds->active)) {
-		entry = list_entry(lds->active.next, typeof(*entry), active);
+	/* Skip the units that are being disabled, as above. */
+	list_for_each_entry(entry, &lds->active, active) {
 		fb = entry->base.crtc.primary->state->fb;
-
-		vmw_kms_write_svga(dev_priv, fb->width, fb->height, fb->pitches[0],
-				   fb->format->cpp[0] * 8, fb->format->depth);
+		if (fb) {
+			vmw_kms_write_svga(dev_priv, fb->width, fb->height,
+					   fb->pitches[0], fb->format->cpp[0] * 8,
+					   fb->format->depth);
+			break;
+		}
 	}
 
 	/* Make sure we always show something. */
-- 
2.53.0

