Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230053;
	b=Q2FvHwE2705qGFhJkrQZ1EegXx9tx9M7o49SNdbA8z1i/zsNbI1A7WXqiAHnMApPT4Ay
	 GzeT515kW8SKQkYlreVtm3ecFGyaegmNsKorsF+kUwHXQ+9ObYdAkO1HS+pBDNLXJKOV0
	 QUuXwE5Ix91hl3U/hDngqIBZAlx9MaEQ33K76B7QJdQmhqpXmWG43gjVK95LcLfL+lZiV
	 uVGZKDsxHz8YXN/g36B2eIj9WphrHGbgm0Vv4n76ReCzSU36L8CWfZkcZti1DDzD/gi+B
	 e+d4RNCOvjchyFkg93mFohnpfXRswTzbXoUaE+OvswmKv7ujg1kYz2dW+F0HhGTnkJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230053;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pOsQ9BJk16AdpN3qEIdOPEwrsbhNKFuv+mBcwnA8k3I=;
	b=2LzAzR2GEYhRsuYdj3t7KPviwp/Qn9PS4R5J284Eh3kd1QbO5u2XTOEH2VdvWbQXacqu
	 TV3iIEMxHK8JTKJkYVVcshPIddXHqp6AWWtFGygmaez1/e/WnXMuOXcPuyz3Z2NoKfS2E
	 UC8EQDHI0JaBldRvXNK9jTxfn/o/90814LyszqjsFhA8kx17Od0D5EvsHebb9qM4EiF4M
	 FsDGEGAcxIvf7x2zSqYJCHBjMCUlCZ9RXSzvOvAIFRHT6HYhZWfX1ycOlFc0jPfov7d5Q
	 oBoON1jQhDqVnAqRoVIqIS6P346lHmAFCK/sooGQ86vSgTgL53E6UmOj/neoETpii4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SURVQ4TQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAAA606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SURVQ4TQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230053;
	b=wre+zj7b6ry9fbubnsn7FkuJQZ9a2kVPCkfLEUsME8Nhc5SSrw7fnwvTYi6DoRtk+C+R
	 wEySQBy2SoRi0+tfVgIt4F4DRDEp4+ysLkWYfk47sDU1IkMIMqh9WOQNaA4oAZTfezpIr
	 AmemvtEjTr6WGFiNAcAr9XVSqRQeaj15IhcrrwAbwlXSM46UqWFxjDcTZgE9arDido3e4
	 HOj1tS1vKTsnkpQVgWOClkHc2lNku13cbSe5njOVZ8XzmpMUt++RtZ5Qejs7vMMGKr37f
	 TkbLFNewG/Lv3X76X8oFL017giKjZYIn6FkFaFrQBHudssk13oRbZZXxD/0AlBOYLtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230053;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pOsQ9BJk16AdpN3qEIdOPEwrsbhNKFuv+mBcwnA8k3I=;
	b=YLYfWVRX8ZqbY/5T1sWnHEDmT4jGEByL7VzScArXLYS7O4FgtQ3td/FIGZo0L7IQRAwD
	 UCXz7w1zfiKg5G461yAjjCUtQ+1UKlknj6mXLu5d7UGpifhGVn12ZzuxHbcpFM2ziFavB
	 Y8N2XsM6qAJAo/ri4pwUqVxSb6R8+vJnhMwjIzhYxMRimZCJ733zB0v4g+JtEybXptFt5
	 sl69ZlYPj4g33bE/fShS0X6Zjprt1kaECJzBXApYGmBmohkC1n8RbXvxnpnOZAQE1zrHZ
	 VNKo+EfRIOr7DF4oZLHIHB/DF4HiwEoWDPK0ps3M1VLQOOwHvT1zpuzled7pmVVQE8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E50B71F00936;
	Mon, 14 Dec 2026 06:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230053;
	bh=pOsQ9BJk16AdpN3qEIdOPEwrsbhNKFuv+mBcwnA8k3I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SURVQ4TQ9G6K5qquyNe19m1+oMblXXAuEDdPVIbr5NRLCGoGdtmhaHn92555V7WZF
	 HBpcixHRRliwOBdiKuBxL2mOhRFF0TIyEGBLZrfVoQpsKKCIbp5mInK2rdHZLd1Y1Y
	 Vyd9uQumGXv9arLSLBlC6zwkl2bPTxuXOqkyADXO1EWjnYHOyEPrjcf4ubBQ16/Icf
	 N35EJsI3d+9VoXDRvLK3000k24EqznpWUeDFo+V6y7/8Z2T2FXq6f7itevAbyywDV3
	 p4V/UZOHtpKfy+AnFnWFx93i8o9HetjXfnjXN00FwYvTCd+JwuXXJEGIU6JKSgJFzl
	 /81WUBEDjOwfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7487D539C3;
	Mon, 14 Dec 2026 06:34:12 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v11 0/7] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 14:34:07 +0800
Message-Id: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MQQ7CIBBA0auQWXfMDKUCXXkP44LCqCy0hhqia
 Xp3oyuN3f7k/RkmKVkm6NUMRWqe8niFXjE3CuI5XE+COUGvQJPesmaDJZ6wWkya24Gt89YEaBT
 cihzz43PaHxoF5zzdx/L8jKt9179FtUg4eKHQupCGo9/xtt3E8QLvQXXryCFhMGSikDW6636RX
 0ceCU0byEiy0TH/IqZ1xYSEVot0PlHq4hdbluUFbtAe2zwBAAA=
X-Change-ID: 20261214-rcg-v7-d213b178974a
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230050; l=5193;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=eonSYFo4ZmQbx1MKYSAsMXo5xk9EIEd84wWJWwelaoo=;
 b=OX3F8vuhz0gKtuepA5Ah8Y41u7aM9+Tjkr5fgadZUGOcGflZgSI7c2BRL3DKMI/j5We0Yrtl9
 145Re5EB5fVClefSI8hWxw/4ERSNP841CrQ4KHRU3LFjaG9qAVwYFkS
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
late init pass do not touch a PLL that has not been powered up, and so
that a parent that failed to enable is not disabled again.  Patch 3
cleans up the PLL when its lock fails.  Patch 4 allows the additional
clocks in the dsi-controller binding.  Patch 5 marks the RCGs with
CLK_OPS_PARENT_ENABLE, so the clock framework changes the PLL rate while
the PLL is stopped and enables it only around the RCG update.  Patch 6
moves the reparenting into the DSI driver, after the PHY has been
enabled.  Patch 7 drops assigned-clock-parents from the DTS and passes
the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
PHY PLL clocks.

The series has to be applied together: the DTS change needs the driver
and the clock flags, and the flags need the clock core fixes.  The new DT
also needs a kernel with the runtime reparenting; the DTB and the kernel
are shipped together.

With the new device trees the RCGs are reparented and reprogrammed only
from dsi_link_clk_set_rate_6g(), after the PHY has been enabled, so the
parent prepare runs against an already active PHY.  Orphaning the clocks
during clk_unregister() no longer prepares the old parent either.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Changes in v11:
- Do not abort clk_change_rate() when the parent cannot be enabled: the
  PRE_RATE_CHANGE notifications are already out, so keep the rate walk
  and the POST_RATE_CHANGE notifications paired; only clk_set_parent()
  returns the enable error.
- Link to v10: https://lore.kernel.org/r/20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com

Changes in v10:
- Propagate a parent prepare failure from __clk_set_parent_before() and
  abort before changing the topology, instead of running the mux op with
  the parents disabled.
- Simplify the parents_enabled handling and only enable parents when a
  hardware op will run.
- Add Fixes tags to the PHY cleanup.
- Link to v9: https://lore.kernel.org/r/20261214-rcg-v7-v9-0-43a04ed7c811@163.com

Changes in v9:
- Balance the parent enable and disable in clk_set_parent() when a
  parent cannot be prepared, so the failure does not warn about an
  unbalanced refcount.
- Clean up the DSI PHY PLL when vco_prepare() fails to lock, instead of
  leaving the bias reference and the PLL control bit behind.
- Link to v8: https://lore.kernel.org/r/20261214-rcg-v7-v8-0-a404ce074255@163.com

Changes in v8:
- Drop the local patch-management files that were accidentally included
  in the first patch of v7.
- Drop CLK_IGNORE_UNUSED from the four RCGs; it has no effect after the
  clock core change and does not protect the parent PLLs.
- Do not enable the parents when clk_core_set_parent_nolock() orphans a
  clock with a NULL parent, as happens during clk_unregister().
- Link to v7: https://lore.kernel.org/r/20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com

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
Yong Zhang (7):
      clk: skip used clocks before enabling their parents
      clk: don't enable parents when reparenting an orphan clock
      drm/msm/dsi/phy: clean up the PLL when vco_prepare fails
      dt-bindings: display/msm: dsi-controller: allow runtime reparenting
      clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
      drm/msm/dsi: reparent the DISPCC link clocks at runtime
      arm64: dts: qcom: reparent the DSI link clocks at runtime

 .../bindings/display/msm/dsi-controller-main.yaml  |  45 ++++++-
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  32 +++--
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  32 +++--
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  32 +++--
 drivers/clk/clk.c                                  | 129 ++++++++++++++++-----
 drivers/clk/qcom/dispcc-sm8550.c                   |   8 +-
 drivers/gpu/drm/msm/dsi/dsi.h                      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c                  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 | 101 +++++++++-------
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c          |   4 +
 11 files changed, 285 insertions(+), 116 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-rcg-v7-d213b178974a

Best regards,
-- 
Yong Zhang <zy349931@163.com>


