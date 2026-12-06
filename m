Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585422;
	b=cZ5II+9EtnRR+iVV9jGqh9/kUhpT5RIZbo65mQ4mjPiGIso0PsURgql9JQg1EwtstsKH
	 L5iyRbVkM5tgDnJAtt3WxmPCMyU4CT4S2Fq0Y9DKaZw0IEpMff6L4fhUFNrhskqICzytZ
	 f69H25WNxkh0npmnJulbzKkW03a18SEf3UBGMjl7U3UUg/VzXIcNbwo/0NT2fiSYlYU5+
	 1K2ag3dWz+aVtw3HpQqFo+MBb1W4tLui2wz9whjSPKuVrC1qV7wG5C2Ovb0jmKu3lXgPa
	 /yaeB8WKJGcOcAMjYJUdyQb93id6vZXB4ENglKwexRTW84j60Yx3+VzUErRgDUMmbbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585422;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	b=HdqhYo7EDVa31nS6HJu4V91l/A0ufr9y0w6vbvD34Sq1AZJgwm3SAs+V46qHBbDsRpVI
	 NvTZJowENPUi/7vzaHw9PPaKQCzyKyf4zZsB6kVcFUYWfyK2Js6JsJ+NyyuyaLBdo+YLX
	 egIv4JtvfKJALVU85GGdQ08UKRjVR219y7z8A3ynnFj/IXrCH+A1oDzk0KcrbG820/H46
	 PBbQt9rRmKVsehEjEVt4OG7c1PidWFAJTzpPzpEqdRcwoW6kTRZ77uqmWvbVCgajGPoSi
	 PgMvx4rf0ruu9E45bxcsGxWhWgLQhnRH1zMT1rCLGq+AaQ7AXCV6UrZXNGQXKKWY4nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRLmc5Gq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBCC606A321;
	Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRLmc5Gq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585422;
	b=jpLrgo8GS24GbGukE9pe+o5zPhsnqrVSL8E7TEliMgWzdxwb4Zxix5/KreqqsMaVYkzq
	 Wr+8nkJDkOjhBXsadpIu/BatEZtkYJPBkeXPZU2pX7yy+2nXTdC2mLNmo5T2HmSzIkhC3
	 ClGfOEH5Eg+qQQlOqDT54HXxwFQk7I1Nwm87ceBvhMNS8Aus91FwQd3dszFLMTHwky627
	 JvYn8NXWZyuJPCJ/TpMT6UN7dEnR6Hc4QiLdLlR7+QiUUile4kvTfd5aeNCMKFg7l8kJB
	 6+UXrQ5Bk/2RU87BJwPXe0gNRSNagIfOcc7E8uz0imtjGSReJ6KsYXrVbRbhUEWcTpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585422;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	b=sGCBSOiunP0ayuOPwySv0UwGdRjk3qslCUUE/wKtrzOLwgOLy70p4v1NZ2ZzyaCxud/z
	 4JddE9AQ45SXUj5o5vb3hM3XeY0mDFunEn8XJpXAItGVvm/rZpneJ5rW2eIVWH2ss9UD9
	 eqm3YOFEIm1sx0u0oreG9eIa3wZ8vwOPrwLRImCHVkatdmYV2r9NdDrfHOcqKGgsBNmo2
	 3QJ4mTZyosTNnKBIx2jKXjGyuYbBY/Zwi/cufgx8kEzmV2uxIuNVCW1LztZXV779eZrsf
	 9S1fsQk7tu53SSGPGpzNzIlWHdapYJaobOimPn8OZfLU2G3zWwY/4nr0pMb7HRpE4tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F5C81F00A07;
	Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585422;
	bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aRLmc5Gql6uXkCiROop4xziwHIrJYhxIbzsz/bucH7FroULBM6AaFkJUwepLy8XUJ
	 ME9vMeIJJNWdZw5yZrc0+wkUs95VRKR7pnvducM0SdrBzQfM7+/AII9MVqhd8LLtGl
	 r7VW0zTaJv/YKTW8j/gD0LcyLHwiotgJE7gSeUoPHY5XvpW83QYKh15hsdgYa5TejZ
	 jIzLO7dt+++A9bS2FsOAfPLtgAmacXI4anKVoM0fanS0P5BBinZv6OUV2ZYx6O3Clm
	 T/qr7Y+gB9R4HFiPnOIB+gPr2Dn8H7ln8ttrx4DdNe7VvA3l8SgjGqvaEzyc0QgvuP
	 27K1OsU1+lrbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B829B508A6;
	Sun,  6 Dec 2026 19:30:20 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:18 +0100
Subject: [PATCH v4 1/4] drm/msm/dp: clear REG_DP_AUX_TRANS_CTRL in
 msm_dp_aux_reset()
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
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-1-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585420; l=952;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fJaehFNouKqkkXvtu/zXv5onlS81+Lrgyrgf3MBigHQ=;
 b=Sc5OCdUBMYcVqo0lnz3tHVRh0f6usYEO0ry3aOH1Pt/fzXbY78aPbMhz00HyamAQ1C+TUfOo/
 no1Rn3h8HZLD6UvXdUpSsYXMUd907Nw/QXiqsCHS1z3Wn8Te0/7v7Mv
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

msm_dp_aux_reset() pulses DP_AUX_CTRL_RESET without clearing
REG_DP_AUX_TRANS_CTRL first, which can leave stale transaction control bits
latched across an AUX controller reset after a failed or aborted transfer.

Clear REG_DP_AUX_TRANS_CTRL before asserting DP_AUX_CTRL_RESET.

Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index b52393dcc067..c48e19f0b632 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -76,6 +76,8 @@ static void msm_dp_aux_reset(struct msm_dp_aux_private *aux)
 {
 	u32 aux_ctrl;
 
+	msm_dp_write_aux(aux, REG_DP_AUX_TRANS_CTRL, 0);
+
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 
 	aux_ctrl |= DP_AUX_CTRL_RESET;

-- 
2.56.1


