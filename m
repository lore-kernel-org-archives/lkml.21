Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282598;
	b=KmveJqU/Re08j+KOfcjZpdJHCXTMwKaFSm3bBxnzV/+Qf5iVsbwee/fD/8/k3BD0JWJB
	 ft0qNKl82qOc/aleMiAtf1tbBTGFNUra2RpdiHCw654RAB9ppNdVsKDw5OMJovqFh9dWI
	 t7gPMxVADfBDRnoHc2uH1WVq3xI/KmP4np3Wertj+HBCDd0NV4sT0fp0XDyQOOZjOclAp
	 x/8zDJRoRMsfYgkk2iWBfLhpzZ0/KSLqjitgGb18Msd8QF5Z6m/hwRi8bdEzDUIC4Ytcf
	 oOue+c6tUxqcX8/iKmGY7t8d0RAIE6olNWIudrlprUO1qXDNJGn9b/HTIJRtxnrY76w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
	b=s4Flq+0vl24aDTQbvTo5Ebb02phx8/lXXO/J/vPDq8qwqRA/tRMwMEbbs2S7ScohYNhH
	 PhKMnmXfyAu9qA3/8nOCMWVFVtf/KnXCuS6notSYAbCT+IjwKU4X3TChUZbvPBU/0bmab
	 614/IfoHIerfivmrNYRCMPmddvt22Qzo5zzLZ/nngi01wXeJWrnAl52W/Z1VONCv4M81A
	 PkIM9LSPeEU1NDOPjoqx3aJEzjotq2kjhu3U5kqy75fxsda2FqBUdM1DSHJQZ8tMgTunq
	 R4EBUBHp74uRGTGE++bnB/fiH2KrEo7Y0U3fseNzIDWGip0XMWg/lHyL6sZcqoltGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P294S9TI;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B872A606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B872A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P294S9TI
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4f4095a7aso716187b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282597; x=1797887397; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=P294S9TIo4f3FLBRN6c+6Y7v9g86C7DZirY1OMJ6XWc9z0rSuezQObpM2bEY2YbHQF
         +COYiicXEy122o2mdE3cFh4LpwuxJ7CGyfAjTq80I5he3pO/Sa/ql51qmwRgnWVxx+6v
         S9rR2I8RmpL38c0nWGW1lcFLBRCeUf/vATFFsghtA5vS1GzEtXSxbyix88SmYuMUagRE
         UsHslL8aZwNu0J0GzJmDZ101Yxc/38hOdZRhz2fpzZzlxsZJuUgegdqTMcgzYYebFtaL
         tbGnCprp0pQqSaJlE6hcNj43L3zeAuU85XAKaSu13YXEWXTnxKg16PpEFYdhBar6sxgo
         V/TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282597; x=1797887397;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
        b=wAp07lMDYZh3HAbvd2ez9yAF7mEPLRy6DJaP8UMYlFQkUdRYSRF9Uacsmq4Z3XXOjX
         2aMGFTHLK388Qkb7MQkYAho7NR4o1gmrQadokoJFgZLAeLdlpMFavEgBRlYI7Nal1lt7
         Rkp+Vnpub0214BOxWto0x6q5xxFuKx+XCwp/DxIKJ3TdY84oZWzPICH1KTRV+aV2Nq0X
         0LYjhitX88W6M4gZssYCqZaLL8CZXH+ss77ik1Qf/UCqVRSyxDG1QRusaKiTNY2lGr5+
         JJDYhLrmCiAFOydJGmRcxR284Wh58i+AuvFZZPx13bavKkPtSun0+S+76Jj1gnVC/VvP
         O77w==
X-Forwarded-Encrypted: i=1; AL+hErHHswA+UcEFhRjrh7CQcA8EJmvxA4HjLeP854U8K/Tn8O8Q5WkCnmd6BNOsh3t9Cj5HmOWSrrVL9RMFlgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyU/p5paKKXmMPcChLJZf5aL50V34V6Qi7A7QFvCMN5KgkvbCK
	5EJ7oMkY1fn1OhisoeQA/jYu67pWYzIrAlCDTuHEUKYre7FA59Wdtspa
X-Gm-Gg: AZFdTZeJcz7z+cspGFVqKyGxQ9Jpf5/AMh8rurS8QIDhKf7q1MM7CaxE/ryoFTT3Hp2
	Odm3Nz/6O0qk172aCeGun4yKcrcm9duGt7y1mJPHkHe8HLTOhXh7DZRkJzuvQ+9kIP7w0YdC8px
	kBsJCHWlZe7boYH8N2DF3LiJ9lFiMPNvDkzbSGcvNVdlZyzCOqHH3ITfpZbTJdPCTdQq+sf20ZW
	nld6exWbDQSfnm09Nh1UB9NI0qhMTMNHu0t8VrDH6o65L4kboMXqxZeJi8lMHyWgxTkIOy/sEt5
	9g3YPvWu2NZLz/sMpGV7GqNgMvVJzQA0KLFysR48rWNRqR98NVtOy09sndSMy8rz5fK/Tb77+qj
	2bCPKvXSKdA0UgjcEM1hBOQn2urdpc83vVkuLh7qkm5L3tHwpjQVhjV+Iuvep6bfAz3+dQFe5vx
	tlDoRKZx/TrCqenpEuIJOV3dDf3GAYOK9iHO2Cp3c1mdQYyXRaQqZP4kXpowlX4ZZdh05GMqRSe
	UYa8f62X8qG5GkQPCJdeQBXpNRm95+XPWL5NDundD7QewxSkoWYOUURR72NkSdFj29L2TB0vKyD
	j5S+TIr7R7Vhi6Xc4hsNREnA5X7wxOPh6idO+mXXRTDwn6RMXd+F9dsIBgRGhLrpmwkYfy5OUQv
	QzgXNHOQTsmZBl8W/ByBtVlFQ9TW9UtKEdR48YHkQ7qo8cJW/Vua5NVhJ8/fKLAU=
X-Received: by 2002:a05:690e:190e:b0:67c:1aa:2030 with SMTP id 956f58d0204a3-68093d01756mr40421d50.67.1797282596556;
        Mon, 14 Dec 2026 13:09:56 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b867685sm30440077b3.45.2026.12.14.13.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:51 -0500
Subject: [PATCH v5 4/4] drm/amdgpu: don't unmap legacy queues through MES
 during reset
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-4-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3534; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=A7anqQ0uYOmfYW0SgW5O0kZJgv4F3VxeGcAFNF3p8Kc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomWOLqoqv9KUvN6u8OzRHelL+P/eZXq/c93hiu9Tk
 s2+Ge7d0fGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXfNBiZLj88E7T/B
 2NMvteCVeq/li69uGVBovs9onLrJ13Hkg2FTjCyHDvK99dM4WDN0+GflaUfLe5wPKQUPjJe+t52
 9Y8PONvqcwJAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. That runs after a reset too, when MES is
back up, and has to happen then as well, so do it through MES directly,
which gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..49058043544f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

