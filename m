Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976539;
	b=b419dalWfuyub9+O4JvVUjiteJuQ3X28kqz1/iGe12TB1kNzRdtYht8i7c71ISIjx2Sb
	 csloqmbArgLOz+1BPwaM+0bdjnOjSAr1BKRMkZDzmcmp5OEnLPC70xp8ExUGiMmjURQyQ
	 f73Af7JEMkXJbQvy5i1+52OxoTgRA63kBpo9f7/jjiavTK+ljFyDMkQLFSD/4kweo5a1w
	 t6PVzrlmh9YZ5Kiw1qTFWWKvaCi+28oDcZwroTOTx7CKhCSIiE3ZGridHwh+5+dYmdBpv
	 M5AAWD7A0L+bXzmxLcFprOWHqmf1gAt8D8joWvWid4Q5L2ZP1MI4ASSUAyACe24yKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
	b=YTgC/XWqeUBcNKjoAhjvyDf15VZbP00xQ4dLWom5CZiY+vG1W9jbOxdoHf9caqEfEDty
	 ifYR3Fs/FM6YOmdtDz5U0d7N5PKkGcN5Go0F5cOA7ozH/AQclhTPauEbxwGfShyPjSZq8
	 zklEnqj5bMeYX3NVWaxyfsSW4zHO5wVbqYtIurub4K9DcayFhTgpX76OoZPu4BvjQo+PA
	 TG228Eqr8yETFXB/EegkDQVSGF6QkEGzuZSCTBCRZEfQQjGqrNS7RH/gYam+JlNtml6uX
	 iJP5gNYqVVS1fbAOZM+rPQHsxCbNctzTcDEeBy8/pIegBinO1ZBxqNld4X8dvRQ48WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B274E606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B274E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ee4098b973so771131f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976537; x=1798581337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=VGWqYr5nzr2ogNSuNxBPztowiTPFPPF8nCSbc87GleKCm6v6bx4QwY6cWwLxanM3ow
         VkK2aKugQq0NTyuTu+XVfa1rl75dCD0UIr5iuch3PFcgoSlSgFQr6EsS1K7MQB818mar
         GurH/HTZU1kJGlk5xdZlNRWyX6kDpAFCAQ4S6ijD/MtSC6yhPAGASg77xQn63Hfg3Pey
         kcv1jWHvWvo/WsnW6SQC+dMhoogXtG++O1HTRTP63H5CiBxrbIW2SNDvr6SyyM3qaK4a
         CF4SIULjRFJdFTagjxw4J+tAm/nf7eK/V/Olop1qG6ZlubRifWGHRsSTtWSnV1fIWWlk
         EBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976537; x=1798581337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=L0Pl3vt0dI47WyMWrsfuDaM/40MW8Bf6C/uzjc/Q/EuUGcFkdQi3KMiHm0RUes79lS
         KdFq0QoAMXjJiMxMJ9r/RELlZV19YTHh0iSIcd3gf3MR6/wpkhFaNsuKr7T3Olq0aycI
         BMqdeCD0bqWgtutGNpWX4qUis2F4KGP0oIZ0Uhh/kksb/dVIybgB+ht24hh/g4tomrw5
         fP0Oam1D63QFQt+rUsilBDl95AK1CTfepJYZzK0bBrbllDFc3nhk5rOPLSVE0I1gONpG
         3rkVWhBUb8GUKmeEU4RnX50BIdf0JQl747RUS009hyjCcO3MvkUayaSjVPYz+bwyljX7
         F4zw==
X-Forwarded-Encrypted: i=1; AL+hErGDQdAm0SoVhaRX60mSDNaUuc5mIJwQWp56KDgAZ+UiOrfkOW5yYWYcMVvnhESAZPQ7/STP3CXupBmEWX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAbhaW8QMoZxh8+UPK6XeI+l5CcPeKsVbkINfNcT1I3ebNTE/R
	BDaQIcfNw8lKaxndBl4k8AOWBlRFgElID4CAukoEmt1tbBXx/1G7dew=
X-Gm-Gg: AZFdTZeZc8raPgAuYo5IMmXenTZdAB5x9rhdsHypbFns0ZaA2Wu9t/K9QEPqdhqNpaa
	sjrhTjwO89eWv0f1I357DkkmBXXphTo6Vjh9HhO1KSV0dVubwU3EDgGdt466wlsoM1b/OWywrw0
	8zrti9GjyjrCkXNq7H4hoRmdgSpGGwZFhC9vbkL2190nmKhhm1YhRqABO1wPWpbqPeM61uL3+LP
	MHibEzDEYRja9+ufTB2ecJm5lZSMcZR2EibRVyur7ejv/sksKK+XSBSWiUpxcvt3D4FFd+NFPyB
	uckduyItWlZFoFpK/uFrHucakc6yb81bxtHo8UI4owmhKRArpw54CQS5jPGoKJaIbzpRXKmwE1q
	sZGPJT+LbTRss4n9YKmbI6vjs6Rg+4K13shuxWFfAReHSes+Jw45yyE2M3foKvJnFggnr+WI8zT
	7XDfNyKni9F/GpdfCNsKyAOIZYh3HO9/iNYQOoWagMmOWhC7LiRPsbf3LQpt7Q+pyDxjbMxjA2q
	gA0n0KBttoUBKU2m5O1Hc+msemy5Qi4lZKUC9iPcyKZASSrLvl5Dj8cuUyvHwAebymcn9IBlnTg
	fjh/G6d0S/dZeJd61WLhoY8B1GjJUC42P4ugl/KlDOrNedAlfN5akyCTtNxJ/zVKO82qOZsLnWl
	VPgmNd3/W25xNibIOJheQjgq/ALniaEfS83zEJPDHxbkqrbOJzryzO1ESqf4uZ1U51tcLu9RyKO
	y9qe69pcFLqfiXvbV+H8zYBxmN9PGg2pw=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4f00dbfd842mr6776464f8f.18.1797976536979;
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:beb0:f7f8:dfbd:609e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm5189479f8f.55.2026.12.22.13.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lukas Wunner <lukas@wunner.de>,
	Theo Andersen Carton <andersen.theo@gmail.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: skip the suspend state guard for a switcheroo-parked GPU
Date: Tue, 22 Dec 2026 22:55:29 +0100
Message-ID: <20261222215532.1231420-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

amdgpu_pmops_suspend() refuses a suspend into another state than the
previous one. Since commit e6d737e50a16 ("drm/amd: Apply the suspend
state guard to dGPUs") it does so for every dGPU, also for one that
vga_switcheroo has powered off. On a MacBookPro14,3, with the Radeon Pro
560 switched off through apple-gmux and the panel on the Intel GPU, S3
fails after an s2idle in the same boot:

  amdgpu 0000:01:00.0: [drm] *ERROR* Unsupported suspend state 3
  amdgpu 0000:01:00.0: PM: pci_pm_suspend(): amdgpu_pmops_suspend [amdgpu] returns -22
  PM: Some devices failed to suspend, or early wake event detected

The guard is for a GPU whose S3 attempt failed: it does not come back
from an s2idle that follows. A parked GPU is neither suspended nor
resumed: amdgpu_device_prepare(), amdgpu_device_suspend() and
amdgpu_device_resume() return early on DRM_SWITCH_POWER_OFF, and so does
amdgpu_pmops_suspend_noirq() since commit eadb85cca111 ("drm/amdgpu:
skip the noirq suspend reset for a switcheroo-parked GPU").

Return early in amdgpu_pmops_suspend() too, before the guard. in_s0ix
and in_s3 stay clear, so amdgpu_pmops_resume() returns early as well.
last_suspend_state keeps its value: a GPU that is switched on again is
still guarded by the state it was last suspended for.

Tested on the MacBookPro14,3 with CachyOS's 7.4.0 and the Radeon
switched off: s2idle, S3, s2idle and S3 in one boot, all suspended and
resumed. Without the change the S3 after the first s2idle failed as
above.

Fixes: e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
amdgpu_pmops_freeze() has the same gap: with the GPU switched off, its
reset fails with -EINVAL and the hibernation is aborted (seen on 7.3).
That is not part of this patch, I have not tested a fix for it yet.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..30d253caa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2665,6 +2665,13 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+	/*
+	 * A GPU parked by vga_switcheroo is not suspended at all, so the
+	 * state guard below must not refuse the system suspend for it.
+	 */
+	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
 	 * Don't allow going deep first time followed by s2idle the next time.

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
