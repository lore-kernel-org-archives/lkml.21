Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209396;
	b=IQQLNyQNM8C9BYHKYAl3sUe3ynfrYawBK2xLqWbtQWBQxOBeP8gSj8JVT1vnDYrcy8+B
	 BeiTNLR4NqSDhKJt4+ns9ZIkcpaUfuYr1/lldnYrNjfRarxCMHFUZajWO+rX2zcu5+6gO
	 1e1ChHTMYYnsXtxrfvdmu510CkXbKdoKCntPA3M621Yuy2GV4dTl6tbDHemoBMIysgbwF
	 hCzslPqhRtbhzxi+/lBiqpe0Su4VIOK1U314WuJH6hX7msi2Su+kziHRUod3iMFoLSQCq
	 +FnhO8TvBW6LNlmKROtfLi+i0571SCiWWTmk69QYWg6PepDHkm/feGtgT0znJZd8YbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209396;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Lnt5obw9vm2SoSKR4zC3Q01kHjzB1VAq9fcXHMYfTPM=;
	b=y3WdC1Rhe0hCfLjCCrnh15pxYCQi+9KvlDHjUXA9EenJGGJY3Ifif5WpP5fnZ0DFkuwB
	 dXD5/xv9QQ7CI7HxT+oP99IGFkVnWQB862a+YpvW6ArELLJAejWUxqPCoYwhZeAI07prx
	 889/V/FugFI9VEd5Mp7MO1X0E7OKPEshFPzCWv49o/Bjk3L6pMy8DXdwH5hox+s6KFnNQ
	 9qVt5pJ7QTJxywAd+3L6/E9vXou6/t4qljsK13MRmzuSeziG93yn9/2z/tIPNmZo0XLiB
	 YR9oFkjL5ya8ZAzNCCcW2R8YlJ1SNcoWO2HYsb11SaDOX+JitC33ryf1I0Qt2gbY+LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NydO+Ufe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6DE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NydO+Ufe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209396;
	b=t4n99YVfmU7spQXRfjDaD+UnfMQs7VDPMbE+58YWDTCau/g2v24mXppMdC0tvKG0CzX7
	 mt5b/PQ2VwDsq4F0JrPeWBtpJFSbtTURGK3DI5ALnUuKBROyo2JeAjFVWokf76vpl17Cy
	 UxI3MrZbaKT2NhppK3lesZiCN5xaEdAQHChB4u5sMj0p9BwSos8KJG+1D153fp2QVcUKg
	 exH3blxlQDRIHLbeFwJaD3E6rMdD0aBa/pQTgHS465wmISLWvXKeOMdVERtKLtGFLbi5v
	 izPMx1hlO/eew8S2aPgQvysNK25aA+SJyLFYQXlPxIqStHz07tZlFOQooJ7K2KTd9CQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209396;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Lnt5obw9vm2SoSKR4zC3Q01kHjzB1VAq9fcXHMYfTPM=;
	b=0ztV9FXtFYexcZxfJq0S+CVsfgxQ7ONg8SFySrLxS2cwejQ6mWVr3l360mPRpfY8OyVq
	 X1UxWhygj+XzboXUDvMeRPG+uZeq79uvZXDDm3YAP5A0cYmneBkIgYB2T8go1xspoi1tP
	 p8/p+uvvuKRWxLxYhsSPHWBT6kFdMUHAkeE/wI/1MsaPhCXjA5WRai8rM5TM0i4tROVZi
	 cg821exv/AO/63ND8t/23wBFFZ9fO8u2Wzckjt9P4xWI2HymzqCA7wubVcCJfdoi6ia4O
	 PPgqnSYH29O4aslkjoEqIqY2URaf4YYivA+haTwmCFSlVXGvUy7dobP/ORlkNmHjjLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96F5B1F00936;
	Mon, 14 Dec 2026 00:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209396;
	bh=Lnt5obw9vm2SoSKR4zC3Q01kHjzB1VAq9fcXHMYfTPM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NydO+UfeFfNFkA78aI4R/chPtg4DeSVCuRk57WcgLdnHu7TbtffWHAF4kYXXM3l5u
	 th5N2cYArtFqDjkIykQDLFhSMeU/CkbTjDcUlnn0Hg1ZlWuKEtJofS9X8/6ls61Oip
	 EruhztWMVm00nR1FvgDfYmlX1gn4xgwIWBJurA/7uVhpUwOh1saRLDWXcvf9tk7O9U
	 KKXpMhz46W7Uogm5vWCdH2UjVB9ivRTbWDieFo9khPf4tJgUh65otKYIzv0jz161gS
	 cfxXDMx2dUE4dyxOa6YCTTV0dSEVWhdKF/IJpbK15ET4IVeDcKRd5wkmlbrPGbtKvB
	 L4O6aaTccAIjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F033D537EE;
	Mon, 14 Dec 2026 00:49:54 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v7 0/6] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 08:49:51 +0800
Message-Id: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf62QJlleJVpYTTUbCwUJorsHv
 QO8B4WzcEGgB5mrFDkTAnlFWI6YdtayIhBsYztjjdN52XX1erWmnY3vB+8iFOHKvMn9R+P0vh9
 Yc9+xWAAAAA==
X-Change-ID: 20261214-rcg-v7-d213b178974a
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209393; l=3554;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=qzKpRZrpuMWcl9aa4SX1Hw5Nr6WXMpdDN0Td5LRox1Y=;
 b=ELQRUdvZ2QkywW2IV4/9q2hjP8GsPR8bT2QJZHxrec2+eZZ4i+KhxXUOruXisZG3ryCIMffRB
 8dWIk+oRELzDEOUFQEOJDKal7U70eAhlLn8IT/NFCdHzGHkGPVwxaa8
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

The DISPCC byte and pixel RCGs are reparented to the DSI PHY PLLs at
runtime instead of through assigned-clock-parents, which are applied at
probe time while the PLLs are not running.

Patches 1 and 2 fix the clock core so that the reparenting code and the
late init pass do not touch a PLL that has not been powered up.  Patch 3
allows the additional clocks in the dsi-controller binding.  Patch 4
marks the RCGs with CLK_OPS_PARENT_ENABLE, so the clock framework changes
the PLL rate while the PLL is stopped and enables it only around the RCG
update.  Patch 5 moves the reparenting into the DSI driver, after the PHY
has been enabled.  Patch 6 drops assigned-clock-parents from the DTS and
passes the PLL and RCG clocks to the DSI hosts; a bonded slave takes the
master PHY PLL clocks.

The series has to be applied together: the DTS change needs the driver
and the clock flags, and the flags need the clock core fixes.  The new DT
also needs a kernel with the runtime reparenting; the DTB and the kernel
are shipped together.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Changes in v7:
- Restore CLK_OPS_PARENT_ENABLE on the four DISPCC RCGs and drop the
  explicit PLL prepare from the DSI driver.  Keeping the PLLs enabled
  across the rate updates reprogrammed a running VCO; the clock
  framework now changes the parent rate while the PLL is stopped and
  enables it only around the RCG update.
- Fold the dsi-controller binding update and the two clock core fixes
  into the series.
- Link to v6: https://lore.kernel.org/r/20261214-rcg-v6-v6-0-7e9915cdddea@163.com

---
Yong Zhang (6):
      clk: skip used clocks before enabling their parents
      clk: don't enable parents when reparenting an orphan clock
      dt-bindings: display/msm: dsi-controller: allow runtime reparenting
      clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
      drm/msm/dsi: reparent the DISPCC link clocks at runtime
      arm64: dts: qcom: reparent the DSI link clocks at runtime

 .../bindings/display/msm/dsi-controller-main.yaml  |  45 ++++++++-
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  32 ++++---
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  32 ++++---
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  32 ++++---
 drivers/clk/clk.c                                  |  80 +++++++++++-----
 drivers/clk/qcom/dispcc-sm8550.c                   |  12 ++-
 drivers/gpu/drm/msm/dsi/dsi.h                      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c                  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 | 101 +++++++++++++--------
 ...03a-clk-core-skip-parent-enable-when-off.msg.en |  19 ++++
 ...-core-skip-parent-enable-for-used-clocks.msg.en |  15 +++
 rcg7/0003c-drm-msm-dsi-reparent-after-phy.msg.en   |  25 +++++
 ...-arm64-dts-qcom-drop-dsi-assigned-clocks.msg.en |  20 ++++
 ...ndings-msm-dsi-allow-runtime-reparenting.msg.en |  14 +++
 ...0003f-clk-qcom-dispcc-enable-rcg-parents.msg.en |  18 ++++
 send-apr-v7.sh                                     |  12 +++
 send-rcg-v6.sh                                     |  18 ++++
 18 files changed, 382 insertions(+), 111 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-rcg-v7-d213b178974a

Best regards,
-- 
Yong Zhang <zy349931@163.com>


