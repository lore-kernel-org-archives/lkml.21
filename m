Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897179;
	b=EXCIyf0sl+X4l4/Jdp5xXFIFvMcur8ISb+EoQscmNkkj58LniS3hc2agPn+pTMX4N3ui
	 OCwmDWDi5jsaF0xD/2UUgtwrh0xn/h6GHeDeJV/YpoYT3fS9cV16YlB6p9YjVesrysDfW
	 Zo6RFRpDLLfUqbUaEuvbKaSj2rd/7Hi0DWKRHcaStI1lLd6hkdOhBHx/gSX6ICQbIsCNm
	 4IuSPkjBet9eb033MXHbzMdXRS37gaKCtthYogqrCkTK7Up/L8B6lpdJQSXWjPU7qbZjS
	 Ilj+lq8aLTZ/pPr8K+dfuDMFMpTlztrtafJn79fXCgQ77hdUGlnBPxGMVq0gvx//Bow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zk9es9tjeuG0+u8DA+ceKzysZAIRJAu1KumX1/MCptw=;
	b=lLwcLfp3cHQJzcTIdq+1JPQqtmaplqoJGQkaO5kS3HB8d/jp3Oh4NpdLfoKHvn9mStXW
	 0ZRdQWMdigYYLMIbSpR76jDWa0aIccY8TaVHZeSbWi8otKVKJ6zQkWUahC0EgxaWpeOPB
	 aXD649xgVqNVT9v4Egqyf6sRo8KhrZvQulJDVSQIiqStFAjLVWKh7fnQcrdfuQS2YLesM
	 7GAwatGoMhv0OohFikors1wXPP29XEDQw8fYvbIxpsqUifB0WgRn6ww3fWbnyVsJ7E62A
	 lKWNo8A3mfNxmij9G32o/J/JzCHPpyIPPNd29A8OW77RjsdAo1GbzugtHc1cKEbEe0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lX++/s3T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E046606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lX++/s3T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796897179;
	b=X37WfvMSTZQizegP98HT3B2AvPAdfsuqNNCAsHpwSirr8ggrswUp6VB7WmUTWJ5uKu7t
	 CkqRn/nwoxhvlWGfRfnNUZERBM358eF3TrI2Pkf7mG3CYSDDTXprozAJOHr+BDhjVAmf3
	 1pUYyXXvqvKZDl7Tp4ejcZ7KR+3in60ejGjv0VMbTkWc/oDkTcksfYBgmTINrN2VEUPZD
	 /vt/dnFoAG8fKwWV+9gSJU/Q0FELYkDnAXj21ozXc/rBriL01fGCo37v7ldHW+5ku/Vxj
	 XF9nR+F/8seCiQH2B0mTrm1ykoQrMfJZyB/JwEMtDkJcJevsHBqOtlrZnkABXHpA8KA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zk9es9tjeuG0+u8DA+ceKzysZAIRJAu1KumX1/MCptw=;
	b=gJu6F1JrLWTjzyCjWHyNmKwtvoewAlW9GhNs2sIFLsXRTXQJSlLWmtHP2WOWooZL49bG
	 V1ExOI5unSq2ReY+j0F6wvV54JBlv2Um7+9zQTCRMOmt6owS7RGJH9mtYGfA6nc+Lws8l
	 gJX0POexB95TQUiSUkXzYJjSYM600e+S3T7nvDGohiMduRhVSy/GJ65kTK6f3mwJiZQlZ
	 gF381dW9AlY0uzi9862PI16QnBLXJQgTEprblszxBl0CYEGnOe4V1BKV/e+E95cfjQ4Kz
	 zztfTRAmyErekbeZRnrMmOpdxvlzf+TQZAoB4Klsf2N55ICtSlQAFxV4hPyX0u8HqwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B6B81F00A07;
	Thu, 10 Dec 2026 10:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897179;
	bh=Zk9es9tjeuG0+u8DA+ceKzysZAIRJAu1KumX1/MCptw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lX++/s3Tkfc83YCyQQLKioNIl8c/8BPZBFtIRLbDXPfho4FO5H6GON7CHQuKdDvwk
	 d2UwqfxhtGnsMp61TCjit3DLM9nTxGziIYAfgiFZ4x+YSXM1Ub9fUyGGr3VT+X4i/U
	 2BC8XrI/EZnCWdwCq+UwTDGnurWVsoOkafa7/8eil+Edb6lVeKQD5XX83hIac9Olj8
	 hDZBJtdvwbgY1xA5gXbQhuRW/Ssa7kB17I/JrxwruoyhRvQkNFDASRycMLHxBu3W4m
	 OGx5hD4ljEGp5vOPXF9IwVUIbKGmlvcSZ2RF02zKEwMbTSX1hqtk5AC28WOoqIaSI1
	 IKCqX0ZQeKU0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B6AD51F1F;
	Thu, 10 Dec 2026 10:06:17 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Thu, 10 Dec 2026 05:05:28 -0500
Subject: [PATCH v4 3/3] drm/amd/pm: stop disabling overdrive on Carrizo and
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
Message-Id: <20261210-smu8-overdrive-v4-3-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
In-Reply-To: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897176; l=1846;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=JJ0RCnGCarb29LMw2jb0Ay8bI/MzXYU/QnOglze+L+k=;
 b=2Gac5nOSvTNFn8tc54T5tJBjrvUAOPglw1sLD2G5P5P43A3WRIl9yWvnfOJfKRukoMDKcY8IV
 sNys3YJm1ZqDCEh8oLd+Ttwa1rDmO/BHSVERAthoxI33ftwdkxqEWn7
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
amdgpu.ppfeaturemask decide.

Document the pp_od_clk_voltage format for Carrizo and Stoney.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c             | 6 ++++++
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 1 -
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..a05d9e3e03e2 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -705,6 +705,12 @@ static ssize_t amdgpu_set_pp_table(struct device *dev,
  * "c" (commit) to the file to commit your changes.  If you want to reset to the
  * default power levels, write "r" (reset) to the file to reset them.
  *
+ * < For Carrizo and Stoney APUs >
+ *
+ * As for Vega10 and previous ASICs, without OD_MCLK. The voltages are
+ * those of the graphics (VDDGFX) rail. A clock is rounded down to one
+ * the hardware can generate; OD_SCLK shows the result.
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


