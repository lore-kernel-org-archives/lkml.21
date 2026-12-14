Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227960;
	b=eda0DQCDKU1w/O5tyD8pYS3CqmjjmTKcfcs7lAq8XZGxjCxm6YhpYD6QEycGPw8Wgw8s
	 Rlo90iAAsXeIAI+LLvVxZnNT9kNsQ81yzAVlOJaWWcD2Lcn7x+Fj0d3OnVZTxPMyLmTL0
	 1RvTQtRwC3NHHDLVvzZY9x2ZGc8aWjto5K3ohyQ0+u+k0d8ypk/ubQ/nXRHp4385Hpx10
	 rmVcOSv8kVUH+ms+GywjXmkXj4/+0ZrUEXdwhY2N75YKPjpqxxwrRFIJpW8ZN4j7qy8KD
	 /s37HLayU0FHdj5kT0kv7aH83rCJGM1qiKYr7pFErPA3K2vFeA5izM+eudyC66Tpc+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227960;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DvmHZhxhZDwzU7AROsKoTF7lDeJdUtNU1flWY0mNot4=;
	b=c7w7xMwHsJ7Q2N3UW4qExqtHhz2hJsqZdKAvwVbY4vFW28o6XZmRvoHGjs5cM7nYJ3yp
	 9XocBHXibkcJXG2++nNWpD02/os9E+22aE3O6+l46YtAs7R7jUholzPKwB8H0g3OqZFHX
	 QNXU3QdvOFCIpJJTIsEh0BS1rLUuyXXD3e1DE8NXV7lLQvCFSdsv+/3bYxK2Tm9xctycj
	 9dJ12M17pFseda5bkKtgJRB1C92uVkFhYEr/o7TRc54FelAG642TnLYus+I5z7oQgwTpE
	 AwOhKgYl7WG/8/vrzlMH/kvhv9kiqP1Qh6svh5WoJSnSJIEZaeCFDyfUFciXohAuwOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abUc0SYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D67606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abUc0SYw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227959;
	b=L7r5BAWezvPxmAbLxtxIEDIfDMHm47Bf8eTddgXgDkQUktcMUXQL7i/JASQknbN5Te9p
	 txSTbqZlQMQ+jq0EFh29Z0eLXS0o7jqfvyIk6EkMZ05IpczGfMCkzQQrosQxO8/LRbcG2
	 b1w8UN6C5+pQYdWtocvFKA+ehJ1Uw+B8x1K9jJb0JWaby71PGR+OezmuyvNYAPtSTxRdb
	 3OXt/Np/kuCiAK0OtjC7+CDwnn5bevHljAZVSfDNAM0DX7P7xZz6JK5DH98qYTaHNNZVi
	 NPb9g4IGApeBnr3jisOaLw+kmRfll01UhuHDgYuo8EnnIU9B+IQw/5k1Zs4PMJCQdSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227959;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DvmHZhxhZDwzU7AROsKoTF7lDeJdUtNU1flWY0mNot4=;
	b=pJg+tPQ7m8WonLNxCbARW7E+0wZyJPqwmv9Sj1q6M2nH2sMGlbSRbZr4jWomJp9uQ8fy
	 9nWVQ5TDKN3usaBE+WK6goYiUIonclyEmzL99a44REpQbzmXPQ6RskFrrJAaMaohobvFc
	 4hQiRhdExuI11m0mtOd7SI5iPXINS72RNpXpcpLy2FA0AexpcTXkPC/X9EVxfbxbG5YoY
	 Yj8UGDV3+eLxeeLTn4DP7OgQbO+P8QNjsfLm1eg/tTLliJFYKDeCzquZ6HYNcLTevy7vz
	 MjoBSgiKzkBuWHyzwfIZw+TQHVppSbEJLKXXFgLe+JJ/wGE8Pabiury5vnihjy9JxaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D06741F00936;
	Mon, 14 Dec 2026 05:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227959;
	bh=DvmHZhxhZDwzU7AROsKoTF7lDeJdUtNU1flWY0mNot4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=abUc0SYwj88kFIT7Bq5GPV2ODsoqNXw3r6IB6dhthcQDX+n039FyNUzC1/kda3Tan
	 DgznYS80BArBFwAsAExTXs4TbGX61CZUzdk2aevFolimhmYI9tMmvXJxf4VrPU8lvH
	 aAiCuwQm3vmAajDbwORdGntqiKynHz/h/IjwSMjFkTVFLEGS1zFbiplkNA9Q55fhmV
	 3eBnWECojhZ5i9LgaM8c7b30fMWfBDYz82+Yrq/upQk4BOrvC+XLcnk9mluGbhFnK2
	 5GZJpIgBupb3vGWZiVVLazJbRsbll9RGkDLdwEh0bGRI02yHkbeCP7QZTiW+JkXMIQ
	 8F54Qktez1ejw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DAEA53994;
	Mon, 14 Dec 2026 05:59:18 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v10 0/7] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 13:59:06 +0800
Message-Id: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MQQ6DIBBA0auQWTvNgCjgqvdoukBAZdHaQEPaG
 O/e6KZp6vYn7y+QQ4ohQ8cWSKHEHOc7dIxTxcBN9j4GjB46BoJEywWXmNyIRaEXvO650kZJCxW
 DRwpDfO2ny7ViMMX8nNN7Hxe11b9FUUjYm0C21tb3gznztj65+QbboOhjpJHQSpIukJKiaX6RO
 UYGCWVtSQavnOb8i9Z1/QC6oXcdBQEAAA==
X-Change-ID: 20261214-rcg-v7-d213b178974a
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=4843;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=L7frSGp9L2RPbcyEBHlOfFvLdXLs0ARH2MHzbiVw4OE=;
 b=GbdwuiLlrEU7gcJzfGcV2DLNiHIe2erq880sa3VBFqXQHB/iwqVHX9dGAwVilSo6gCM1VdL3a
 SS8YlwxDTQcBE7Y6N95kmLfkG7/NlnlXuqydGeUEMH4cqEvcTZGFNI6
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


