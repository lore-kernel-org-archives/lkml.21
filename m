Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532742;
	b=ovtJ7AIQs7NJyy2iJNCrVNJgVsiPuojUSdrhsOf30oA09C3zdmYsVHVWlAK0m1lZSvci
	 74lkjsVR4P6//KqPfepj0xoGY+25+NNIKAxZqoVCkqFF8hvM6Iyc/cb//ulwYVrN4/s+4
	 Nac125LiG/q76Si9s/ojNshe5RNzgkdQor05lbWt6poGgyQNTU9/IqZ4VSNVEIWdsCpX6
	 3ATrRtxhHF2HqxofA47NcaAA1RbV0ogMh7UbJjTuPcDG58Yp0SEHhvk9pQyX7BmoFWiNJ
	 OdVkOUZFH2f9bOtFpeomO4lGdwfAEiGJroZB6bJT8p15VKLV6jnCdSIWHtGm81qnqwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=67+43JsvsyrBiOZWVjHPf1UqUrcI0gB4fz18vyjWWLY=;
	b=dOzXLvDnSCEhM6ryI04KcnifCluUWeFIfbXVXkC9yXGfqJMEQODSm/KRenZjwQQgaX18
	 kzIoHML92vOuBpRuH04Lx1+G5jDRjTbfzQYBnyGs5Pxa1FfIYxcJLC3BLhd6BJ6fhNx6x
	 vxKlDodF0YGSTeyX781pxTqIs/xTmQH1+0aURR08s3gHl7Q6thAmwEfI5oaK8LPHXRpxZ
	 62gRAmwGQJRwKaY3ky0O5ZdrmlYGMBJw3JK7LKnoTu0C6wElPA/GLpE0FouQVpCntC/Ch
	 Is4REMJFx7HUYqEKL/j+OB6bvEOxbZftP9n5DCHfLbRxE466CAD8zpEEGn/tztTLf7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nojI0hIx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1CC606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nojI0hIx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796532742;
	b=QRCQl5RHWfVVTqbr6VHjI33UxkG6/IgS1XEk+qA35Lyy7amI0Y2qhdMbh0bHw5U+1vje
	 9AfdPMxLXXrOQI5huFUrj587AVEclemxvnV67/wCEi37N3rhI4aymOAN8VoXcfv5EzcRl
	 jUa8X8lVeVo4RLVydv392yx9uY+jFuDsx4dTBHWGX/UKLNSLe/YaCIwGetsCYOEo8B7Hv
	 AVosQprOSTCiOC7UNkDZ8PER2PmLAGvGEyLC5w509kAUUrAH/wS8g+SIaxVpgMxdHBk5D
	 Mbu+VpeYXJ6Bw0j297n1YUgUBwZV67EndJOhbMuiXAubK5uAYtkg4MoLmJmZxURzbWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796532742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=67+43JsvsyrBiOZWVjHPf1UqUrcI0gB4fz18vyjWWLY=;
	b=j9TauxC4XFXyFbpo27p441raW2XV1dMa3lYNaN9frV4R9iIA8YQGJEE1RkJGNXC+z20K
	 SkTwATq0ip01L9WqloGHJy8awn1GIWx5ok71XVAVFSp14jQkW21gKhD7BAWhMe/ojW1e6
	 B5t5EOSOQvGyVsk9bln38TTtvccoGG2+1xw9hUvPpyKckQInEdf/Wxm8iZIvqRGy/aYMA
	 UOk4EwKGuiu/3Pzrcm+FbW0LztoMQmOublWQZzaauL+dm0NXlRv+VHlBAUENy3a/UfqJ/
	 xo3nCgHsY5tIAwYx7N2dpy93FiCed9KoJEH5el4jPK7q2+b7EzCgoE3l+x3XodACDMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71F4D1F00A11;
	Sun,  6 Dec 2026 04:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532742;
	bh=67+43JsvsyrBiOZWVjHPf1UqUrcI0gB4fz18vyjWWLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nojI0hIx2O38oND8xMKc1Mf1ZMx253kizSIVUN4vflv/cRJC7S2Mobnl/NzZXs8sy
	 rgPDoSqWtl5u9fKEneDF4X3sG4MewO8EhxODdsFvGivBZ8644k+ukg0OD223hQqpQ7
	 CzHx/J5bptynehn4fugnakA0NscngpXKMlDgJzvnjzl+Gj6vuVHGpLsQ8cq8lTRh5l
	 D+87sLaX+kN3fo3khRxWUDTsImvgaYdekkZAICtRaijV26IndnemLrEhzaciVIEJjf
	 /T0IZSttZBgX8BR2E3AYyS1pxIkuWqJHevQwlJ1enheh/7M3yzPhV3JeV9O9/J/Zbm
	 D4IajN3DdNx/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3E1F505ED;
	Sun,  6 Dec 2026 04:52:20 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Sat, 05 Dec 2026 23:52:07 -0500
Subject: [PATCH v3 4/4] drm/amd/pm: stop disabling overdrive on Carrizo and
 Stoney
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
Message-Id: <20261205-smu8-overdrive-v3-4-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
In-Reply-To: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796532739; l=2145;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=Pl285zoSwqZD3KnhrqEt2N771vCoIU5h7qbquzHY4+Y=;
 b=aXPJ7WS0+j4Kdhig3G746YEytauCTqR48IKDHlNFlcJsfy/NCt50GbokdCRoj+odMWd7z9VdG
 VvlP+TcPnMYDwR2SNABaZKyj4JpRk2BiMRvjBDiQAbdCnWdlb3s3/nj
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
Reply-To: hornejd@etsu.edu
Content-Transfer-Encoding: 7bit

From: Joshua Horne <hornejd@etsu.edu>

Commit b7e919b9403f ("drm/amd/pp: Disable OD feature on APU/Iceland")
disabled overdrive on these APUs, which the smu8 backend did not
implement then. Now that it does, let the PP_OVERDRIVE_MASK bit of
amdgpu.ppfeaturemask decide, as on Tonga and newer dGPUs. The bit is
clear by default and taints the kernel when set.

Raven, disabled by the same commit, gained overdrive support with
commit 12a6727dee5d ("drm/amd/powerplay: add one sysfs file to support
the feature to modify gfx clock on Raven/Raven2/Picasso APU.").

Document the pp_od_clk_voltage format for Carrizo and Stoney.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c             | 6 ++++++
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 1 -
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..aeee31cc08c9 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -705,6 +705,12 @@ static ssize_t amdgpu_set_pp_table(struct device *dev,
  * "c" (commit) to the file to commit your changes.  If you want to reset to the
  * default power levels, write "r" (reset) to the file to reset them.
  *
+ * < For Carrizo and Stoney APUs >
+ *
+ * As for Vega10 and previous ASICs, without OD_MCLK. The voltages are
+ * those of the graphics (VDDGFX) rail. A level switches to its new clock
+ * and voltage the next time the GPU enters that level.
+ *
  *
  * < For Vega20 and newer ASICs >
  *
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
index 4d553be56396..1567b8fa2a6b 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
@@ -120,7 +120,6 @@ int hwmgr_early_init(struct pp_hwmgr *hwmgr)
 		break;
 	case AMDGPU_FAMILY_CZ:
 		adev->pm.pp_feature &= ~PP_GFXOFF_MASK;
-		hwmgr->od_enabled = false;
 		hwmgr->smumgr_funcs = &smu8_smu_funcs;
 		hwmgr->feature_mask &= ~PP_GFXOFF_MASK;
 		smu8_init_function_pointers(hwmgr);

-- 
2.56.1


