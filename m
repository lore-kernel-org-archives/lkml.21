Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196947;
	b=KMxwGIBq3uaZeob3JC/q11rRMNNQhrhrIOC/dDLAGX51wsavVf6buCUieowgbVMCBWqL
	 0gzuju4NtYtT2DW5YRzf3vkcGj7iIJAmW7eS6f9552BtQoD4E0HGp/oVpFn6vSaB1BkJE
	 nPygItLOUAKkawZtHXDFLDKKuqYzZ8feEYEWhs7hpL+wJKCXclmc72KJTllBdFzCMgonE
	 Bz5bAGzH1XUWc0uJJ+u/lFdaC6yc61yOtPrOSLxCGYFAIObwQjHhtH234HGr2VyoAiVUK
	 20BMMazHHl5pLd4BuvbpxdsQJJj4lVW2BkN7XovjibpOqrHrTkK+s/4M68XFqJLrS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NXQCGmEj9tUDYP27BgfWBzK7eKTTtV46oweoasRD3ds=;
	b=imTQfb3RL4AaJJonaSzevFJnfZoTTCng2mVrZRw6kPI3kimTVbGSGNU3rWOnVFz3mNJq
	 9Gmv8BekII+lTTDzQn8DLq/BfrzadfZFU0xLo9c3+J8zGslzHegRl9mi5bCw63iH2d6FN
	 nr3wmTqmtKMqc2TatxoUYVhYtgODPwf8QdZ0Q+ap8o88mh9po50PmutAOJ4IB8jnqKF+T
	 zRd5seLOMek4nD70YcTZaQMQehOYacIztn3rVUgLL9eAxg46rb3pcjARVcfDP3mZ98tik
	 CfQ20bu3S/skwUsWyRGoZB22Lv8JoMNW3d8zj8tfPnTuwBNG3utdvTlBa9N3Jsawh0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YLkOCuJb;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DF8606A696
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DF8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YLkOCuJb
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1296399a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798196946; x=1798801746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NXQCGmEj9tUDYP27BgfWBzK7eKTTtV46oweoasRD3ds=;
        b=YLkOCuJbqhclw8MXza4rtcG/uYcoqn4o0JCn1qjeBQRXS6964K7DWhohRtG/GjOoy6
         TFmipC6ml5VY/AXgDlmL3OqVInpWGzXfGUv9M4wnJWEnwh8GUMwPqYmX8weHp9CpWV+G
         MJSij016QWnQ+4GVNkpF9qQh/8eqICGh4zdXrBwLzxUjPzUxbj6s7fwgpsQVRHiKVAQo
         aEvZWHJV5bktWg22CAivqS9bj2D/bERLwTwHbGGAfkQ7F/AMs3Aq+R9zt5DV6fOnjyp1
         01Nsp+OgZVkv+18P1sGcoNx+g83NmEpBowkUXYqp8eQkFgdpL7trIFGQ8NELV75A0mHT
         rstw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196946; x=1798801746;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXQCGmEj9tUDYP27BgfWBzK7eKTTtV46oweoasRD3ds=;
        b=lRsg8ko4f7QqxPBMnt/SBkW8eLlrG+Htb9b0yzm/X2Nz4RBAdLQSiPxcrGybpm4Gow
         afoJ649u6Sjms94Z+PhFbIXzSiuAyZiVBaGLHnIk+Red0e1FOrUpfWTsVMvhBeJJDKLP
         KK7nhQb9djpE/XK1z2kBHJUgwYebFChFJu1+C/xCbZ5sa6NaaAs8TWU2W+fZA7P9b22J
         2UD27MEBx8KaeH/VN8PKgtXXV4eAz5AYzBGz2Om3vJV/dDGRaMek+si7QAXl/axZ9Qly
         AO/lfm5MGsT50Vyndih8e7f5hO8m9QaTa6lw5aO6RtqB4zOOUGAkGaknoNCSLJbsXdGB
         TU8w==
X-Forwarded-Encrypted: i=1; AL+hErEX6Fg4kZ8NeSimKtWyy9uRJu8o2FFUuoxI3JQw6RQMH+gvvmwUfy90kQgdiRKwrGNXLXdix7tE0aXMjVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHShXgeNRR3AYGnh2ocMacVp0MncpOAmXf2M7MqT4hTs7pGdKM
	4zW2Px2Rq68uYUK2+Psqpp2Hr3Rkx4SRtX0XKLaoKp+9WKH0rLLM/qV9MWKu/wP2Vb0=
X-Gm-Gg: AZFdTZeMr12M7HClNDLKcPDY35R/sR7vLBXyQGEI106QWEqKHqK/UTTq8+AgdtkvkpD
	uAbUUqR85bPUS97ljx9olh25c5301/loH1VxD4/vSdUQAVXRxgVP8fo/2wkRvxYz8vTPw0+KgI1
	uZ48uut35j1f0D/G35K+z7JsG0DIaiXZDryOVSp11EV9kV0SanbabDrKgTZd/TrXub5CMX66Ndx
	pGwtpXRZCzgHT2kBk5xIsFyItlyrTLx+Z0/TNOFMwd5bvQZwb9cv1SF/R+x2rfxOpczLzXeH/Cu
	Plh0vi9DE1HnVKfPjH9ixu6Nse937h7Il31pP4L0ZW7Pw2cxQKMnehCEB0qd1IS9aUhKWaMcNP7
	sh8MQPH2Ei+e7IJP7xAfjYH/a03mWfZ5lpEYHZupw0+RKquiWrhlFQMXL87Q+gUV/4E6rZDKNJO
	Qq9W5sA5MTimaZdLmuq10S8lrpchgtJ6PKRGGfqudoMO/X5LlE0Qjuwcmv4UsAB34ymPsTfwtdY
	u9rcouHDwllB10SydRPbQIZYu8LfoCi9tw7zcE5eprLS13JKpIdibYotpwn87eueg1kNnlDTFvQ
	6nNLgIbjSVfNfyM0BPehKzqIvOE1zs7VjslxJ45t6rtJCCPl1vZlgdvCcqzLwjlN4gR7qP5Kedv
	QWTNsJwgi91eT8LxZ5nQvPiwP1ktZkaIpUhejStguWdJSWEJ2qw==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr7772041a91.8.1798196946374;
        Fri, 25 Dec 2026 03:09:06 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au. [112.213.188.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.09.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 03:09:05 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] drm/amdgpu: Skip the noirq reset when the device was not suspended
Date: Fri, 25 Dec 2026 22:08:46 +1100
Message-ID: <20261225110847.37243-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225110847.37243-1-8@tle.id.au>
References: <20261225110847.37243-1-8@tle.id.au>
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

amdgpu_pmops_suspend() returns without suspending the device when
neither s0ix nor S3 is active, and amdgpu_pmops_resume() returns without
resuming it in the same case. amdgpu_pmops_suspend_noirq() has no such
check: it resets the device whenever amdgpu_acpi_should_gpu_reset()
returns true.

The two disagree for an APU without IMU when the suspend target
is PM_SUSPEND_STANDBY:

 - amdgpu_acpi_is_s3_active() is false, the target is not PM_SUSPEND_MEM
 - amdgpu_acpi_is_s0ix_active() is false, the target is not
   PM_SUSPEND_TO_IDLE
 - amdgpu_acpi_should_gpu_reset() is true, the target is not
   PM_SUSPEND_TO_IDLE

so the device is reset while it is running and is not resumed afterwards.

Return early from amdgpu_pmops_suspend_noirq() when the device was not
suspended. In every other case where amdgpu_acpi_should_gpu_reset()
returns true, amdgpu_pmops_suspend() has set in_s3, so nothing else
changes.

This was found by reading the code. It is compile tested only: I have no
machine that can enter that state. The check is also needed before the
reset decision can be used on kernels without CONFIG_ACPI, where neither
flag is ever set.

Fixes: 980d5baeb25c ("drm/amdgpu: allow more APUs to do mode2 reset when go to S4")
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5bd34ee2717b..5e64119ac739 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2723,6 +2723,13 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	/*
+	 * amdgpu_pmops_suspend() did not suspend the device in this case and
+	 * amdgpu_pmops_resume() will not resume it, so do not reset it either.
+	 */
+	if (!adev->in_s0ix && !adev->in_s3)
+		return 0;
+
 	if (amdgpu_acpi_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
-- 
2.98.0

