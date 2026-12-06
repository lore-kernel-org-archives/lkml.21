Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555837;
	b=5mXL1jTD3s8X/rUcMk4Y9YiCS+QoHmzjt/AHuKELW7sWQBo9PEXlSVLNV+uM5UV757RM
	 Y8HtGyRzC4yhRby3bl/KIz9Gty5Mrm8cpKB6jAGFZVRbub7fkayR80o34JIxqbClViV5b
	 QI2AuXV/LFKUAYVy1Pppe8wsVggAa0PU+Hvl0EpDc5qYgH8mk6CWbvWS19Nzef7gURkMe
	 Q0WE2v5z35DLGIHxU7yyh1og426OtT0hYe/exiYvGCTry5OAHlyOgjUSyNScZI8GgGodD
	 0NNuZrnjrSV5KP+0B8ejGbfEjRfgWsx5nHuchMB+BQh8xdYvhTGnAuj5J4p6wC3c+Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555837;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=On5rxcpaaLSIRUy6+zzl+jqEWZ333IhRtBhvkXA/bnY=;
	b=NyiksYsrFkBC6jciNkS+nCZT9pZYEqb3BWQYXME4mVvkc5DJqk48iteL6+7WNL/EeLEX
	 pAqLtfOtYb12nylh/hJsUcKqvHPWw25o9DBz/0zY1c/0Sxz5IiqdgdmbivGlQBv8appAJ
	 GupZI1SRvqe/ib70xFbmAShW5vPwjQb5Yvoj3XIRA2jRR44bm3m90nP18C3z1/tfRSi45
	 deKKYQ3SQOsGrO5BMnV35csmwMfM0CQud97SbUlaUXlAD+BE0EDtehmPhGHHAbfLR7zoa
	 wt95EVgFyQTuWlfzMWk/EcSdAbYPWrQQ8++JSR7BuihpMgLIRiCE6udHAfQ5IAny5oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhTnhmfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C41606A330;
	Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhTnhmfU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555837;
	b=w3XoQ2klA5kOt2KEqsqkSgCJpadFfv6Wr2j62U/9ut/azX401XF3wUWv2zvtwIPc45Pj
	 4l7HS/J+MVsDClbIqThaT9sZmE9TmWWlPrSgcSyuw1qD5R/SEkI58zKevgPN1SC/inDOK
	 U64wxKwbStX2OOYxsBzlSMv0KCTcV6w4WRCKNrE3F4HX1Akpo2Zn89kLVoHRTNcckPKbb
	 ouUfl1uDcWSbfNzbKwSOuMDduLiSh2Xvw2aUKywnnDgZm6ecYTQF9GJ8dfsVaaCQSBtca
	 KrsbdBHgOnZFN9mIYyRap12eZkBZqH6Mvc093/C6BTVdRiboe5VkStqmw6q4ISlfS/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=On5rxcpaaLSIRUy6+zzl+jqEWZ333IhRtBhvkXA/bnY=;
	b=R2aL2ujmBiGJ35NDObYfjrhRyO7PJBbAmSuMdtwSc0xefTRMgPq1pGtrkpAKHc9R9MPC
	 hOxkZv3istIHAkBXT93msuUf0L3xWqY5LldeEC8BAloMQvqKxS0WjQOgHkNS9aHEVzhrm
	 MRkV6xB5fly6DCr9+hd0weEzHWhXYKWxnqOObzcgGrbO3d+ecrj3NRcLrr9LEF8YboXk8
	 z+cBggBYvcXS6QkGcfjYZJkJ9TPEGO5HrQPJKC13BKf8wiBOyOejmLjzUA7n/8mj1w0cm
	 cu41ugEJxy2YBLOOLZFaRcfz9BnY1tXn9obwIFPrC68j2M2fma3kN1cKou59cYBDAHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC6AB1F00A07;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555837;
	bh=On5rxcpaaLSIRUy6+zzl+jqEWZ333IhRtBhvkXA/bnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hhTnhmfUWO3RJvF4/iK8tgqkO9XpWlnMLR11V1b1gOcnye0mn1waFo8KPuZUbUxMz
	 B1shuZnNX/yUSzhDqrRS4oKGDU7VlBwm460fXTA5h+6WiQeXrv2vRqEBtztQ5Olpla
	 pPhObsnTbNQfyLC2SfG+vMc/vhCoEekdaikBGFOMJmGJUczMvu0v81UyQ8ampAnZ75
	 oq1yZh286MXE9+FmCvYbcpfqR1TU4+QFtoU4zfYWMgVhquKRs/et2/yfhGlW5+V6sy
	 vnzfydBpURd9T9ktXMj6HVL5/ySO488dd/OCes1E4AWn4vilX+buXFZDda7ge3vGdm
	 KaGQh/GB7pr0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34EF250740;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Sun, 06 Dec 2026 19:17:11 +0800
Subject: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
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
Message-Id: <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
In-Reply-To: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2715;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=7WocWWs+QDsgufxjT/TN6+zRLkZlhHCpKH0+zN8NLL8=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ45bEirSuW7UbtU22pdYt9RZCTFYLJUxJ37
 bfpC6eXkAeJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVEOAAKCRD9EFkXzkin
 QlYCEAC3Gc8oe1sZki/IjYUfJHEAIUDOImC4O4M4imHxdziUkGgchUkTyqYPucb3BHNKI7epMVc
 LTJaQWJaqeLMT7B2oiB40mHS+vPAOcI8TucplguiKxPz+oLd2XN30/DuFZAj3wPdvXqWysgKohv
 XdWzlkQGewsmNQMBLAZc8zj2IOxER+jY87JC5+j9tbi1yow6LjFb638HHwglWVvxeHH38mUKIZY
 7wj5r+TVQgXRHfVXuZIE0JBsAhMXMqZx/2rQreJRCPHJFVojvog3hx9dLIXRYocmSOPcbMDQyc2
 2O82D51+U37WI1CED1x/4yCHtGBbGZAd4SXLp89YuJeZoFx4WyttaBD1J1+25GBhi/qJSXk7VA3
 hztCd3tJTzI6d+UHpiH174SF9erSiVe98p3fvBYeHJlSIt3iZmOVL9X8bwimNUo5Z7dzbzpYV0F
 F/IOj3eOiVewAlFGHAnQmkWBQD1XIiymKd55PesnZ9IT/7L6EdQre1jGFZ0NCuZz3TH5+tm/DwP
 IOVOkbsbwjrzAN9q4obXCKNM3wYcuYIZnvrv3qKGjVUeCq9u9x9RjbY4jj1BcKJ+uGTGMT2L631
 dlP6IHg6NKlgmNLm/797GJH/vNStcC3Hi1n1AR1Jgo2CkaDQki+PcJr+pXxo7oVr/oWHTe9wjmW
 cgff8Gp/YmfN/Gw==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org
Content-Transfer-Encoding: 7bit

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add VOP support for the Rockchip RK3308 SoC:
- Internal RGB LCDC output interface.
- WIN0 (primary, with scaling) and WIN1 (cursor) planes.
- Max output resolution of 1280x800.

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
index 72301e0a3..ebafdae4d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
@@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = {
 	.max_output = { 1280, 1280 },
 };
 
+static const struct vop_output rk3308_output = {
+	.rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0),
+	.rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1),
+	.rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2),
+};
+
+static const struct vop_common rk3308_common = {
+	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
+	.cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0),
+	.dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14),
+	.dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8),
+	.dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7),
+	.dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6),
+	.dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2),
+	.dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5),
+	.gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0),
+	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
+};
+
+static const struct vop_win_data rk3308_vop_win_data[] = {
+	{ .base = 0x00, .phy = &px30_win0_data,
+	  .type = DRM_PLANE_TYPE_PRIMARY },
+	{ .base = 0x00, .phy = &px30_win1_data,
+	  .type = DRM_PLANE_TYPE_CURSOR },
+};
+
+static const struct vop_data rk3308_vop = {
+	.version = VOP_VERSION(2, 7),
+	.feature = VOP_FEATURE_INTERNAL_RGB,
+	.intr = &px30_intr,
+	.common = &rk3308_common,
+	.modeset = &px30_modeset,
+	.output = &rk3308_output,
+	.win = rk3308_vop_win_data,
+	.win_size = ARRAY_SIZE(rk3308_vop_win_data),
+	.max_output = { 1280, 800 },
+};
+
 static const struct vop_common rv1126_common = {
 	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
 	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
@@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = {
 	  .data = &rk3188_vop },
 	{ .compatible = "rockchip,rk3288-vop",
 	  .data = &rk3288_vop },
+	{ .compatible = "rockchip,rk3308-vop",
+	  .data = &rk3308_vop },
 	{ .compatible = "rockchip,rk3368-vop",
 	  .data = &rk3368_vop },
 	{ .compatible = "rockchip,rk3366-vop",

-- 
2.47.3


