Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211267;
	b=LIqRQQJmQvKmMkeSz3lCke9Jo3ogFlwy2/VMX/cSmLiJdc2960qdvyYlf9JxhUT2JiNE
	 Pi16j/jlWsJugh06YCFnC18GLNBCv36mLmV5sGSR5kHzaLSETFIcpNmlXkU1QEGXbOTYj
	 lZ5i2WKe8hFHbEVcWFEd3jGiH+Ne0qt726MUtuTxit9VUUKMivnlAtrAnegzBAEYImcad
	 guH4gaGPcibRMvGqvTh3TDmvheicaiFQAhGZu+mg56VMIFF+FV9exG4tc4Mz0osLOqAOF
	 CphERTp4hMww+SKHnzNVGRP1P3VYsZVh3HGmMnzKWuwoeEWZj2kcEhW9haGnR0dUBzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211267;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mWbMUfhI7Zu6SXYA/zGpK0krfZ9e0tFaObarSvFjJkM=;
	b=G7dNrjMvZ5edwjSEgOTtfrBGLShUaGAz6Pd6opM1ns5jsgeM4/Z+eldhlafRxwvoW9ZM
	 uHO8RyTn0xaQ8OoclJishtQGy5KbQ//Olf02txffr6pilaOT3RvZq4jPdhQiWjvnYw5Lt
	 MfBG3X+mRmgLHbQjfifjjsSIRYXbcI5qXeTd79t+P72Brd4gAI7Wq1IGq21YtaJgGy5RZ
	 C3h8i8D2MFUI2MazY6WaeONCzO82oKbV9QcAYxX9R0hJ3AtXlUkhDLsi30SI8SLvoP9wy
	 pj8T1q41edJhKzVH44XdGdqGu9xg1MStW0Y+8J+TzpCiqe0pXI3iyCRWZrLdObH1m5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msrpFTPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4682606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msrpFTPI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211267;
	b=yR5z3H03x9s045exd4Y/hOtZT1QOgxA8pWoEnMrs9ffqBk755X+KGVpdbUXolc3/AnYa
	 +Q1jQT/o9PtT1rnFpp0Skp5PwB+yrNg5IdKqh+oXAAJR4bVX1tb/dQTOh9R5yF63ChCQn
	 VD8aBOp0DGGT2oUxZfin8Tkwas2SIiiAoIFU1WfUhi1YDafriu7ao8Piky4BRcP20yKo8
	 K80z+iSP3IgiZa5jxD/0tiKGnBjpQtaEaE63/2f9fTmZ0fKn8mJVcHZk/zpzj/hgMqwME
	 YsZWiQ1nuz8pIdw+n76FhHxTXih0CU5cceP3Z4MzyxtbA6eLbDXf6RzQoWicKlkzxhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211267;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mWbMUfhI7Zu6SXYA/zGpK0krfZ9e0tFaObarSvFjJkM=;
	b=N8G7nzeqyrgVtN5aaeAHK8eyTwdIoh++9+81KLyjwYn9UbmGmlod3+rC64Nu5FYgFaei
	 HDc1w2+2XBREbOFMnNtSyThMoyp3rZziMavfL+UctgszR8dtHLJydXrCtZiXWg34dWi8X
	 VpldbqHFI3rxxLfc9NgLUFGqXRc5aPIdypnPRsE1pSNcfiIskZjh9m0Jqb3eOzBhBs0Cl
	 YMMM4I3yy1qVhkKbkwKHPIQoIbVZm0z3IPtrUp32gzgqkqAIOFMe8gaEa6EsESEIQgIrF
	 lq8/CzL1ZlbbVHfdUOj6ixDs/QCLhIOqh+vPrrp3qASmjWXgS1URSojiUAcAxMR0naA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CFC41F00936;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211267;
	bh=mWbMUfhI7Zu6SXYA/zGpK0krfZ9e0tFaObarSvFjJkM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=msrpFTPIVtcUxuOiDNc6ugIUaSM8I4yspl74pvu6C2ARXa4VpDuScQcyfsJqr8vgC
	 7gYkHgUuxPMqpVSpa3qLT7yn1DB9nq91696omqx/yELwWzzh+QHl75B5vxI0WXNoe2
	 40j66idiyxQPlb1yXio2Joq7XN05PDnEfzyan/VgcPRz9ZtHKY3JJHwnTcnn3a0RHs
	 ATmLrcHqNVIkWXOnjkLpt+F69fD584NCFQIrKKURtRy7kZt+O309eZ+6sab8QVKqvp
	 4YoU2NFQpGv7CVWotyL3LaRq9TUXnI0rbV6btNyXH6pQQUDuG9DUZcUJ1VWywXF66r
	 uiKxmuZIP3W4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C12653828;
	Mon, 14 Dec 2026 01:21:06 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v8 0/6] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 09:21:01 +0800
Message-Id: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XMuw6DIBQA0F8hd+Y2PIw8Jv+jcQBBZag00JA2h
 n9v6tr1DOeEGkuKFSw5ocSWasoHWKIpgWV3xxYxBbAEBBMjF3zAsmzYFAbBpedKGzU4oASeJa7
 pfUX3mRLYU33l8rnepn76VzSFDL2JzEntgl/NxEd5W/ID5t77FwxWEQOaAAAA
X-Change-ID: 20261214-rcg-v7-d213b178974a
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=3805;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=aVn97eMw1YxYn2G9/HVNF5waG6N+dHxupWI4G1+mzJ4=;
 b=pwiTOn94OPllYKTmtetwHPUSxJpMpgozSHckzwewIMrC0VJW0uxNcOVasc4NK81JHaLNsPy7z
 UHRRa9uaQibD13Sxr+BNK9TxLTTrSLD+XKOTQ45Nym7sAKBOgT7phG/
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

With the new device trees the RCGs are reparented and reprogrammed only
from dsi_link_clk_set_rate_6g(), after the PHY has been enabled, so the
parent prepare runs against an already active PHY.  Orphaning the clocks
during clk_unregister() no longer prepares the old parent either.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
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
 drivers/clk/qcom/dispcc-sm8550.c                   |   8 +-
 drivers/gpu/drm/msm/dsi/dsi.h                      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c                  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 | 101 +++++++++++++--------
 10 files changed, 237 insertions(+), 111 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-rcg-v7-d213b178974a

Best regards,
-- 
Yong Zhang <zy349931@163.com>


