Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216451;
	b=XUxVF9DcikfBdC7+ClqO7u6CNuu6ZPFQts8f9MklgfPErv6Bi5QbN5qBnSK/LVqMZ8Z+
	 TYOCjmE7dk0Xt8YHigFc5cNzaGYlakx2TzGRItUEjpHB29lYc6ECosL9uj03I0K5aB9q0
	 iyCzpvogpNyz3gi0aLL5CN8DaYQTatoUHkhefXBmYkf06hKC2uCXSfUB9u3fisBCVOtzM
	 /hvgcX9D9IuqCLm8wUYCecEFxaVWbZhXDf519WPehRNztPxozIvSsNYHfB8p6HfMP2zQD
	 JvM9HySsrTMTFaFYj+Y8Em0sCPIY7OoZ3deTIR3U0BqgG5Z4GC387ANujYyOmqw/rOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216451;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aFU7H8qTYwiWbTkU2rpe/1OxtAdV5uOXC6QPkpfd+Cc=;
	b=GV6FsddInXHYhihuGeGzRtOJLYJmIGJjpjzmaRynLcL486feMaLZ1wrDxFJoS8fZVekx
	 kCEHjIZM48wCk1ASH1cMn/lqCqWnYU+2wR5y7p1gHYKHgnVPFNcKA5UfHC77jB7tPEFWQ
	 FGKkbzA8HQFfHEgIL8zv90Loniv/csi7z6GTFivTsBElwRCgXCYHjIy0OmyP5OP9Qkv3q
	 lcZyQtMTDAehO7HwIvH8EgP6X4PjgxQGwS2UkHA5Y8gyTCOOsWIY9JNHxrmIdyCysDrHG
	 GGqw459PyZRTU5rBOv6Z7DfGUFjRsKeLoTM73Uu0/S2IqWJ7Dxyhteh+Aqt9xo7/w8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Vs32j3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB24F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Vs32j3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216451;
	b=jfAlgP1T/8vUCdo1VA+QiCTQf7GFuZo5SYFT5qzxZ8j+zVdSD2zFXsn13K8kjYi1JA0C
	 dm7Opesp7KGb0RoGWMi0fKmdiN9K7PVKXWk8dmcAW90kyb5EIsbFiaHH91bd8Tc54VD3R
	 rftu9v15dErnuS8IRm/CKMoH4FZH4khN4PDSO8e2H3W+N1GtJ8Jqu0BzeFlZWBoi+aSDD
	 5VJO3XFx0qFFpzuOcQDZGjL8sbyhPbq5Uem3okc/dIBPqxscEeaimn8G8KDDjyLrwOX5M
	 VFfJTfV6D+PDe8J198XZR6d3j3uGwzi7B17tWgbtWbgdVTwjYt1RTEo2yR+r+O9gviw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216451;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aFU7H8qTYwiWbTkU2rpe/1OxtAdV5uOXC6QPkpfd+Cc=;
	b=qgZryg0OGjQ2Ve9asrwAhKHy85aArKeDyCnPFubv0BmkVAOtfb6pVePZTSMNauwmCb5l
	 u8xhRQWLgW79wsLtpTK1UYGdAvWG/wfu1T0nHKKBtyqJYU58M+uw6IGyNPdNcSubZzjT6
	 SJsn8ddNtpTFniMpQAd1XUQhrBEctdo5CeP4BdLrGVoRaIn4ENMgN/Vkd7vZoOJpZOSOO
	 shK83MxnyUxnP7miwNXmlZIEYFYr2zgN+AzJtR1cn5FvVQj72Udyfw0rCAWDDdZmJ9+zA
	 i/q84eZZq3QME7iJXPZTpmUxSQHrK3afZ+zB0qW5EW+JPuZcaT9Ib2wOUCWWFCLaPFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25B461F01563;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216451;
	bh=aFU7H8qTYwiWbTkU2rpe/1OxtAdV5uOXC6QPkpfd+Cc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n4Vs32j32wD76CnvjoK+su2glyfqioJ+6+bJN6QJb05BpvIATKvICCMihew4cRz68
	 WRZ2unniZPghahlt26TPGZB7nYyZTZKwzVm+Me7ZERUz7O+R16Iblgek3yF9UzIztk
	 O0mgrMDfQ1NBRIs/+PLaqrJXNJ1EZ0oq9gEyVPgUkpNGBtAd9tT+86zhvuab3Yh8/L
	 jmWMgxc+rNiZH39zP2HYrSxR6mphLft7Qa+al1bdbD9wfN6+K1RZSmKMvEF9eF1bRe
	 /QKUd+O72aNbFGzLc/r3T6/2eyuZBttVKFIm548OiN3tdcMZNAiF0ozXtYxWN5JA95
	 JHig/MSBXG2Fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7939B53869;
	Mon, 14 Dec 2026 02:47:30 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v9 0/7] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 10:47:25 +0800
Message-Id: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MvQ6CMBRA4Vdp7sw1bSn0Z/I9jEMpF+ggkNY0G
 sK7G1gcdD3J+TbIlCJlcGyDRCXmuMzgmK0YhMnPI2HswTGQXLZCCoUpjFg09lLUndDGauWhYrA
 mGuLrhG73isEU83NJ79Mt+qg/RNHIsbPEfW183w32Ktr6EpYHHEAx/yeDHL3iKhDXSjbNd9r3/
 QNAbXhZzwAAAA==
X-Change-ID: 20261214-rcg-v7-d213b178974a
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=4446;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=o0NLwl6CyoOpqe7jILEh0M8RUWIKFEFdjn7OhjRUgps=;
 b=5MtIYJtGRra1Z/NUHHAO+M4hi0Y34si3LU2t1YzIOoK7PwalEX5kQS4jLpY7ufzihCoa+yNdz
 7h4slQWlODpCb6Lzf+H1nR6vmjpdo54qTGDsRSX/PzEBOaHivpId/+Q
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

 .../bindings/display/msm/dsi-controller-main.yaml  |  45 ++++++++-
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  32 ++++---
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  32 ++++---
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  32 ++++---
 drivers/clk/clk.c                                  | 104 +++++++++++++++------
 drivers/clk/qcom/dispcc-sm8550.c                   |   8 +-
 drivers/gpu/drm/msm/dsi/dsi.h                      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c                  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 | 101 ++++++++++++--------
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c          |   4 +
 11 files changed, 263 insertions(+), 113 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-rcg-v7-d213b178974a

Best regards,
-- 
Yong Zhang <zy349931@163.com>


