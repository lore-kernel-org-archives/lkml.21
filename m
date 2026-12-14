Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797286061;
	b=J8W1vAfnsqr4k1AvoXYA2S7nmaBnsXB+GGhesSo69XWZztO2lcbWxJeOxSqBpzYzAWmI
	 qo+lVW3m2L6esZBFCzdS1BIMAIRfQLC143G9sJ7uvsGdyfXkUQbI7L3CpujYQuv+cTJZU
	 hI9eEEJmnY5r2rfZOo7zdvVlIy/dIZxNSKfEn3OJOFj+o51pwpgfPjsJmxMs5VYIEBRFp
	 tSNfNVagPGleVEwE2osTd0LrLDMPiubAFqxJqOop1F5WG7qPpUG0KYILZsZyRPtGUYvsV
	 eCSpqysU0rDNglaQN1FqhFO+n/hylQ5ehY8rZ3yzIiDhZypEDBwO9WwL57ih0BIizZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286061;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jpmts/TjYF95tAJ/z4MDnXCFug+r/evLfn0ILls5JFI=;
	b=fC/kaG+M7qMV+IGlCCoPnj+iQxKbKzUCsDy7mjo8mYuRKRJ12lc5OyhRUwInTmww6+Kl
	 5iBNouH7SeOOYPWkEBSD41/Zz2WpAqmyIn4Dmpd6Yjzy2PJDblMbTT1y11jH0bRtE3aS3
	 tWba05ixVBXXc+MCkIX1tyUMfkxevIw1Ncjrc+ZL3/14HqGv6vh5v2uNLC90saPGn/wbn
	 os5NmWvKfTvctrfQWfHB0sBchcIEnrhVxUMXG+nI8YOz44HVMQ4+BQDZ1XFUskgF1dbZ+
	 XTqDnu3JIfjL2GjttABnUM6je8TPji+wYpqqq8z7LDoKQz5wSUNxLq2LO4XwTjDiTcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zrowsj+f;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F56A606A329;
	Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zrowsj+f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797286061;
	b=3UXA6t1H9AH22gdUuojUoo/t7jJtKkvKvTHbXrZupZA7PkTxe7/CBhh3x4c6OxRxGWDQ
	 Gdr8M2U8A4x21pMY9X4rn8f/qrXzpWNFhe6rc/sGZggrpKDCZYvP46UrpJOeNvHaRV8cI
	 0JR/iuE+auYGZ3TKjwFyw7XF0Q10PC1bpnROYSVqLuFi+Bbw9iBdTa45WjOorEa5ob1bM
	 M8pbfspk4S4vIwBnmvj3tQkT5v15z6uI+7Zg1Yg1kocRSm8hJWu4Jb9VmAZTmWL5taI85
	 li7Y+Bf3bcKlX1X2wrNcVoe5ciHi1OKZkpVskOUsrHhjGydexOorWv/k1WsRt0X53RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797286061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jpmts/TjYF95tAJ/z4MDnXCFug+r/evLfn0ILls5JFI=;
	b=MIUPYzK3i6IkM3KxSVjmgm+lIOLmIHKZrbLym9KZdxMYH+SLQ6R6FbWI2VrMMptJUZza
	 vE75jR+GLBU5lPL8PxLVQH9GLPLvEPeu//wSgcN854QxiazjLALNmhXIDO5ejL9Z5aXi2
	 2sUmQe7RnOgcnyWlg2fa99Yp+10JxlG6l5rpZxd5EAUlEEHoWWAVZuqvruRXFhbGpI5fE
	 Tl/KJfixMzBiXF70s7Ztq5BonRUQezBA7uWPx9ty846drhkYJ5OvH+VPAr9LGFyLTFD+W
	 KXZY2hygvnmO/Jl85gAXXPbMaUavzMUdsvMTYGchVxgoTtAEwIatoelJxRVvonOnUhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B07F31F00936;
	Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286061;
	bh=jpmts/TjYF95tAJ/z4MDnXCFug+r/evLfn0ILls5JFI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zrowsj+f8Ovk+NnJvKt04QHUU7cGXYioAAlxGUERiNo5K5ASxo/hD7xCly4I5e7xY
	 bejVAFeNOlDh3JJ2+4qsHBnmI/CtAg3l+uJJOwX/0rU/NKuq1X6Gim/QWgl7Enwi5p
	 zymi6Z+FaOrMZH2+EdeItz2EItV8oe+HKKPRJYH/rksHhuk6TsHCpykkW1vACL+sZp
	 iI0MX9k1AzoS+Hiy1tFY3XY4ToGHF/mi9QbkEUhglAPK/AD3njzLMIf9onkHPU4ws/
	 nZ0EQ33nVeHZQ1aX0cBX2Rbi2e8iE16sCFG0+dAaoi/bAu1crg6UllwoJaaQL8r28J
	 o3qOcAbJhTD7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37BB353D7B;
	Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 23:05:20 +0100
Subject: [PATCH v5 2/4] drm/msm/dp: manage HPD_REFTIMER across AUX enable
 and disable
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
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-2-335e447a02e4@gmail.com>
References: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
In-Reply-To: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=3215;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=myWyk6Rmz5/4/jP+ZvkEpROWl+I8ZPZujnZJbxN/Dyw=;
 b=W+9s+DpcdNydmUf+g5V4lXKPwfT8UZPv0LCcFKH8i6lTzSweZkdIRN/WNJ68E2Hk5HBX/3wVG
 gCpnzBIhOM0DNtxVoebThlBG/GlOR1bmede93nphRN50pZ2J+1P7cBg
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

DP_DP_HPD_REFTIMER_ENABLE clocks the 1us reference timer used by hardware
AUX transaction timeouts as well as internal HPD debounce. Currently it is
only enabled in msm_dp_aux_hpd_enable() and cleared in
msm_dp_aux_hpd_disable().

On platforms using an external HPD bridge (such as Microsoft Surface Pro X
/ SC8180X), msm_dp_aux_hpd_enable() is never called, leaving the reference
timer disabled after runtime PM or s2idle power collapse. Conversely,
msm_dp_aux_hpd_disable() runs before AUX host teardown and stops the timer
while AUX transactions may still be issued.

Since msm_dp_aux_init() always precedes msm_dp_aux_hpd_enable() and
msm_dp_aux_deinit() always follows msm_dp_aux_hpd_disable(), move
DP_DP_HPD_REFTIMER_ENABLE management into msm_dp_aux_enable() and
msm_dp_aux_disable().

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index c48e19f0b632..f16717fb328c 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -90,7 +90,11 @@ static void msm_dp_aux_reset(struct msm_dp_aux_private *aux)
 
 static void msm_dp_aux_enable(struct msm_dp_aux_private *aux)
 {
-	u32 aux_ctrl;
+	u32 aux_ctrl, reftimer;
+
+	reftimer = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
+	reftimer |= DP_DP_HPD_REFTIMER_ENABLE;
+	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
 
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 
@@ -103,11 +107,15 @@ static void msm_dp_aux_enable(struct msm_dp_aux_private *aux)
 
 static void msm_dp_aux_disable(struct msm_dp_aux_private *aux)
 {
-	u32 aux_ctrl;
+	u32 aux_ctrl, reftimer;
 
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 	aux_ctrl &= ~DP_AUX_CTRL_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_AUX_CTRL, aux_ctrl);
+
+	reftimer = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
+	reftimer &= ~DP_DP_HPD_REFTIMER_ENABLE;
+	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
 }
 
 static int msm_dp_aux_wait_for_hpd_connect_state(struct msm_dp_aux_private *aux,
@@ -599,12 +607,6 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 {
 	struct msm_dp_aux_private *aux =
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-	u32 reg;
-
-	/* Configure REFTIMER and enable it */
-	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
-	reg |= DP_DP_HPD_REFTIMER_ENABLE;
-	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
@@ -614,11 +616,6 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 {
 	struct msm_dp_aux_private *aux =
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-	u32 reg;
-
-	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
-	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
-	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, 0);
 }

-- 
2.56.1


