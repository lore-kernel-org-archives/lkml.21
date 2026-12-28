Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498139;
	b=Lx/iaB8K/AlbzW9b6qch5pnRO8Kp0n6QGaWZ+a9eiOHc2Z3U6czDJ76NxMC1aLHViO4e
	 X8UKQIHD0wc0CWpLRSRzCRMDFdZjkhH1qXYaKy/pzLu5V3w8sMrt9zRpatbc+y/JbOuph
	 Fo4Mr6d+DvESRqoANgyXdbeXRyx0RKH2NsMwUgeaSYEdSCn13zi1dmtBN63uq5LeTRjac
	 0yRFCTiYG4IyWQOcWWP4besa0qCN4dT6LsacyQ5xZ7pg1UavtWCoovj4rztCyazKN9r6b
	 Rh7zQoUbknbzHBFlcktNW9LgQOrclLX7HzDcgwnseDEo+6FHGNRtOWDjN0gvBgl0hWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498139;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
	b=vIhJrSc/IRltROH5iDFyC10hcFkeJb9dsau+jWxAGjFMrbV/E1oV5p/in5DrMC3dDPVH
	 anIHiPJhB1z0j6pCBQC02m+NnbH2kGXP1dhsCHuu1gLj92UlYaIBuSSLJ3aPdX+5LJvQg
	 oXW0X8W4amzsy2XONDMFvx/DVHeHwDwXqzA78+9oFu/deY8hmtW6C4TeLA98bLmw9GCQu
	 SORabTGsM2m/OFY2zdEHKzWFEzvA2l8CbR2e7JC04LLNEuFXKHrA7hRJ+iIcvHp1iila2
	 0aZb+prOcc7oLg/uLZ7PyfIc7VLvP+ujImnvlWlCcAcMVgIyMLW2z6cidHeiuS2ToJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SvgQ+BIU;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68CA606A6B7
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68CA606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SvgQ+BIU
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2508815b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498136; x=1799102936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
        b=nErhK1IgCe4QJI6URvKE2c5i2ZziHZywqd9B9SeIFJEbZjv3sCJp+ceVrwdYrQCfVe
         hA28YKZUqDGxanStHd8Wjbhgo9AHJYezYXyGgkXtSSnDYNUry46PWCEbB0tjMtsqvQKC
         C2OxdKsvRia+FC5z63Eds3Mhi8w2I4FfX6ziPA7BQEijTy3pDgFhT/r9KWtzbP8zSezu
         KmAdCDn+60aCAlerjlKDaHMAdfrM4fZEfY7CY7WtB4CCm3rZ+EAdfATn/HGJZCtiWPKU
         anL/irZy9eVftIa4b3BnpzMSJw6QLaalXEmXTDbO51MRUYjryv/3qhELmhoBwn8Wf3la
         XKsA==
X-Forwarded-Encrypted: i=1; AL+hErGaxSiOdceaqn+JrwBVW/cW1Yf/ue8bSezeWe69fBozv4PmuaTKU0O9/JFyMY5xCjVxloSE3RyqQD+RY5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRYUoNCw9EaTe24v0KA8JN3he30Pz0nBuERuQ4nDHvtrRxfxdF
	QKKkc5muStWrCTNwB/gx86c4hGaNPwrG7f2uRpQnFfwb+EAPdm6cdhHHPg8B+ZAyB6plnIgzBuy
	pLzqYodZpQJhg9B+VKZ+PoHwqA7gbMeSKieS64lx6tSt6ACmoKMx89QtVqwl0zTqNAFE/aeFMFj
	4lAhjl1GGw6mR9V7WRhparvo27AGCF9K7uBMbAjNRY5RJR2v4eAI+fgi0QGSV6fcUgp9EEwTZxc
	bvbNaBTwBTYL8jU
X-Gm-Gg: AZFdTZfC7C72ddklovpvLBuYz+mYVr1NKIAgskww3uT8UcglPXp3Eg9U+BhA4+vD9By
	3B+/xZ7+10viFElXYgjFyDRO/hkly+NpKVO1tQiXAIa+oWgkuzF40BkFT3vF7V3g38urD98FnYJ
	b3Gx7KgIDkBSNNvIS9+sy0vuzdbycof1Xjuf+/dpfubJ5SxRmTEjB1z7PDslLxRlUgjpncCjaIj
	KJcJ8M+4iXgeGqwGq+vSQdXocb+USb1QS+I9eqmbtomfXSgP4p+fui8YWW8j1enOK2/YY/bTPVa
	vhU8577VlYj/6ASuBHrOXfK76SvNP+vjV5JnpYeM4iALxa03tihyEf4E8JzKrSesjfzNmop8H8e
	97DDqfKmo8mDD3F1yy41rlsVn4rvncjGiQ1jHt+ne4VKrMvR6FFGjBmgPUV+XB71vl9jXXImxto
	Cg6xfTZ7JRy9inU1TSPtswjF7Xzs7s3ZleLgjMRhdnT0A=
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr17093930b3a.57.1798498135961;
        Mon, 28 Dec 2026 14:48:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f246258b7bsm700246b3a.6.2026.12.28.14.48.55
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9264e2269easo87141396d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498134; x=1799102934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
        b=SvgQ+BIU7hGqrIF9YEMhySlRoPte4zcl/Pn/x8c93cqYrDxiA51VLznOQzBKvjpP62
         sqiFNhn8SD+UPff+iu9LP2G3qwizYL0fqp5Kcz/mVcQvVv3wdESUykbqBC9HHlNl/MbV
         L8VEChWnXl0jwWXObDEDt98x5lC4S/vWr6j3w=
X-Forwarded-Encrypted: i=1; AL+hErHGt6Ydz0e183vh1MY3ub3KE/+ccVowfyZ467OzJjedvOhgehJ+eOS6zT6Gkqzat8kdvh4zlYqiQs0/Z0M=@vger.kernel.org
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id 6a1803df08f44-9249fccef6cmr351537086d6.32.1798498134634;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id 6a1803df08f44-9249fccef6cmr351536866d6.32.1798498134256;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] drm/vmwgfx: Check the new plane states for the implicit framebuffer
Date: Mon, 28 Dec 2026 17:48:46 -0500
Message-ID: <20261228224846.1197321-3-zack.rusin@broadcom.com>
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

Legacy display units all scan out of one framebuffer, so
vmw_kms_check_implicit() has to reject states in which two units have
different framebuffers. It checks the current plane states instead of
the new ones, though, and skips units whose CRTC is disabled, even
though their primary plane can still have a framebuffer.

So it accepts a commit that gives two units different framebuffers and
then rejects every later commit that keeps both enabled, including the
fbdev damage updates. lds->fb, which holds no reference, can also be
left pointing to a freed framebuffer, which vmw_ldu_fb_unpin() uses.

Check the new plane states, and every unit with an attached primary
plane.

Fixes: 9d9486e43728 ("drm/vmwgfx: Fix up the implicit display unit handling")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index fed844ccd789..0a93897ee20e 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -909,14 +909,18 @@ static int vmw_kms_check_implicit(struct drm_device *dev,
 		if (IS_ERR(crtc_state))
 			return PTR_ERR(crtc_state);
 
-		if (!crtc_state || !crtc_state->enable)
-			continue;
-
 		/*
-		 * Can't move primary planes across crtcs, so this is OK.
-		 * It also means we don't need to take the plane mutex.
+		 * Check the new plane state if the commit changes the plane.
+		 * Otherwise use the current one, without taking the plane
+		 * mutex: every commit takes the locks of all the implicit crtcs
+		 * here, and a primary plane can only be on its own crtc.
+		 *
+		 * Don't skip disabled crtcs. A primary plane can keep its
+		 * framebuffer on one, and its unit is then still active.
 		 */
-		plane_state = du->primary.state;
+		plane_state = drm_atomic_get_new_plane_state(state, &du->primary);
+		if (!plane_state)
+			plane_state = du->primary.state;
 		if (plane_state->crtc != crtc)
 			continue;
 
-- 
2.53.0

