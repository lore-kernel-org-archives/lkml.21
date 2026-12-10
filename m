Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919225;
	b=b6rJ7/Q7d3JUL+hClsN3Fj4L81Wea2l2u3/8pvg6O1D3JRAzGsjJK4uNpFi8F5opkEhB
	 QMvl169nmgkauaswzcAUZaqqgsX2PvXZv25LZCYFiQoO8ctA7pzGxMKkqEfb5eindoDsq
	 wzjdeWPX6+75QtI1/sBs1F+71zIUv8VCR3WM2Z8XVSc4FRRwRBkgQaY5PfdvZkcqSZ626
	 N9Cm96OdwKEZjA0HEi+MEBWiDiN/lPZYbrDxTovYPstLpEAF4dB4LNyWaCWQcbJT0tlsC
	 9q10CvrMSV55kzVPMJulVlrL1r21TdVYipZ3DKCgNYziMgmwnARRxBWi0ZO0EnJzILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dr6KdgaQLgR4Taxwu547MMel0CPng9hdEG0//CRBQDU=;
	b=qcZTrTywcrZUQpdAcmxGGLtTGbuFVjqm+hpjUdAlyrai8yGUVNAuMJwVOem31C6csDL7
	 +xBVwyBYhyR42GfLIBB7G5A5triuuE/jJ1oPuN1sm0gLxUh06++R+lMESXrtv60sqysbF
	 v4ytJPE3GkbpekORjBeYKP5k91qfYrot/UG78egg45ZytoHVIPD4qvIUzchoZU+YVFCBn
	 QLtj2PtC+gtJsPVw5ss8w02rZKRMDd1aHGli65dmoi12nGWrJ07HFE2mDwUo/WzPmNcrW
	 qW7Eqz7qvII3rWAQYloNX8OBpWoIT5KX+AdqQDLRMKmmnsB2MrbXfFnJ6yte1Jsqk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/att0wt";
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63295606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63295606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/att0wt
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so16772337b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919224; x=1797524024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr6KdgaQLgR4Taxwu547MMel0CPng9hdEG0//CRBQDU=;
        b=T/att0wtozcNXgM1IUXKu2+rBD+582AAXDMlTofIGYeYAvDFHFlGlN5rtqYkWLbW/F
         HnTC/6OyXSF6kkoA/aVog+hjU2y/2biFiyvMcr0L+Jw8tsyLG9Zdq5wkVyRMAVkQdIhe
         w5+3omBmkVAl4EgLrzGH5JQpIjpDTElcSnF5k/oQLvfS15kLSF/+G4NeytgDBCaMFKIa
         yfBOgB667DMdvCFe4Xkp0g73tonqPFX3dxZhwaCYJBpw/zdkWRFGuHAa9ECkqw1MN0SM
         21FbhwSxR8exWc7J7iY+ozb+ysnlP+wsaPFdLpdnJb6QrSJpEa560l4dmbMK28gFzZG6
         rRug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919224; x=1797524024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr6KdgaQLgR4Taxwu547MMel0CPng9hdEG0//CRBQDU=;
        b=pKBk59GQHTwk80y+nypIq/FHoRgzI/+RqLocyOw47mJcU72h3o+OeCFq2zJfXpzrCn
         SN+DsNWxeD9am3nbIR0CNFt//iMQtjC96G5TAi17q544skzMIuM3aeG2kCbhQWLnanHy
         oXepQYS67auM7nw2gnQJWXqyRxzJPZ2PEsx8FWsY37vhvBsQJBGv5IobYMpEevcrOP/2
         p/Khl9HEKKfhXgr/oPQS+/3u/LT/3txXUWowL4VWblcgKpXZ2VlUl2o/8/SfUA7AXay5
         BSfvfRg1QnRc9HG0Q6Nznt98NJ3cLyBPRTvdNMYjqjuo0TiQynZTsVo+R+QRGNeBJ8EG
         drLw==
X-Forwarded-Encrypted: i=1; AL+hErHf2juT3J3C0WP7hLtklIAdzWbhfL+g/SbUPoaslQNPbs0lWbhNHwGz6McAVTYjP1IVInUZEl+Exb3mN6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i5a4F/IUg39fefNdRxT/DH8wPcgS8/d1bgfpzt5rC4zj6Eodf
	1iTFiPeG9ki2B6HoCOyN419qNoE17Trr8x/ZwD0sf1HWCrutmcpwb9bB
X-Gm-Gg: AZFdTZcCNitHOuNVGZ7rV0ul9hOEWtl4WJ3s4HmwEpeVfZlzWqi0gGlGI9NROXNjCul
	u1P66XhvW60yE+FtuoVOQsqoKOJArfwXH0iAP9s0TmD/zkAI5ulZGw38Dka/7/Kf5NEPuuM2qqG
	Um471rkrDUQOyRd5wtKCpARKP3PM+DfZNads8hng2zJxQNflcsYbGPdlFe0W/Qu4opDUT7nfmEi
	3pL+FDgu9mC8dhEpVhzN7LcA74GJE5cQWRMdKg9gb2Gmwnqd9+o2F+nJn46/j5F64DCSrutn/mI
	djgZfim2HuaU85o9i1iuufrqsvYg/f84gwS18NA7TaYRetXpLSImvtaW0e8gHqlNKc5zxC0FkEU
	ts+hgCAZ0/KacVRklgyfbqzxiyyfFRk4Ca4EWpcaE8nDvBNK5FXbGBPgx7hfeXPU9aO2c23Crfe
	pnIDbs/UZiz4FhQ3dKwQz2g7tZk5BznN1bVvV2yY6Gc+RXKEcdJGHC9TKtmIm55yTxo8qB80I1I
	d/HjBcUDuwnOyjNPan2XgWFu+VGOTrA/zhG7qcSSLs980qYu8Wk4ncQMlSpag15Y1hI5P01jBIK
	Z8KqyoQ+kvUsMMWpiMEX0KmvckZGPE2D5y5sI+IEQphMb6j+2u/QfZatqc1wi0TL7PVtxexUEzt
	uyFUIWhgiCvmIHXTwQjnZ9ImpcisCyesXxp9T1Tcg/Q==
X-Received: by 2002:a05:690c:686:b0:8ae:a9c6:2740 with SMTP id 00721157ae682-8b735b8d55bmr29679857b3.48.1796919224285;
        Thu, 10 Dec 2026 08:13:44 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7367010fcsm25925957b3.40.2026.12.10.08.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:13:43 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Thu, 10 Dec 2026 11:13:40 -0500
Subject: [PATCH v2 2/2] drm/amdgpu: don't unmap legacy queues through MES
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
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-2-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3276; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=E/iSnMUG/G1vffu5FSGE2rk7tIQC5rQf1llqfJyT7d8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm+uv84bc3CNnGXzleKHOx1CD7/POpnZM7XtRsjmd
 VeyFXyZOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYarSCGf/ZcPruY9z
 x8pRu0S3cuR/iTdVsXH96qNLU8rsjplVT60XuMDHPDHLoYW35b/m3uk8i4xz7nUATPxJSZzHpH9
 PcVqzD5MgEA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
made amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() skip the
KIQ unmap once a reset is in progress, since the reset tears down and
rebuilds the queues anyway. It did not cover the MES branch that
commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") had added
to the same functions earlier.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly.

Fixes: 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 12 +++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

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
index 570f0f3a2ea5..09a0cd8f7254 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,17 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		if (adev->enable_mes)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[0],
+						      PREEMPT_QUEUES, 0, 0, 0);
+		else
+			amdgpu_gfx_disable_kgq(adev, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

