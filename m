Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206617;
	b=TmqmZpuEI52eecGTYIFRgKfK7VH+DjPovp7PjIOd9qSwH2jecPBNtYh3VE3wr4h+Vo+V
	 wijI1fLKM6UwqWfsCrDajaWI4t6owKoUp4DtSZi7u9nh8yXKrLhr+9TJiQ2TkRiFBALCh
	 P1L6/L4Grgifh7/dfeFf6lQE7ujCGwNHB1D8YjNxD8XszkwH9sYPRZR6nDhm9oJ1MZBAw
	 6MtNw3ApSWxcShxKikZvNPzfdoP3HHifdCZsleGVIHBQX2B5yZ1zpYWO/bT0IeOPgpu1s
	 XS1B11xgofKHy/kgimc2Ne9Dgzc3gyHexAPJxLkPHOtEwcKbdsH+j0J9TD6DKAqxDMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206617;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KKKou1z0b63s23aq/oukZZI3OTFPB2o2MVWYx4rUIas=;
	b=vnaxAbSS9dEpQtD8cl4lsPLNyBlexRIee0bGGqofd6Z15WoddOH/4dTFpC2K5I3blKqL
	 j4fvlH7+ktlvzEY2EabnLggYaOrRPFZ6SIcXQlCwuvFS4sklE8qT5G9kEbE3lDvo0a0P3
	 +MWmfvRkgX2DrBD/srKF3RaEHqabV2MaVtVjfWRZ/nbTXkK6L+3p/3zkz4HMBiH3G6E0H
	 jlhX59asa8v1sQugu7t5E3Jha1vM1hCMQyEx3dRZp0p/sSqI0d9yoyGPmMrco3bSMcbBK
	 4nFvYzZw59Fn0zTqu/VI9FerqVF/ktXJ0cJs0OQc8A2/CMF9UypzsRG36YeoXeo4IbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/C98CDB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE21606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/C98CDB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797206617;
	b=3lqtfopQpBZMtGge7QCIbV8Lt79aokKlGSpriJVf8tCQ1FnOBlPKxBLVMoM/T2CcI7lp
	 xjIQ0ZsGkOQFZPJKPRhPInDs6jXnJzwlB9wtt3u2HJDqcfYI2Mk8WfuYAusLcb/nlTXZS
	 d401x8Hqaf7KNihD92xWVDHVIZsvfoKxARuS9FRmQaAewoNcH8qF/iHCXnQIYl8ODh8EN
	 XWc+ojORKjELDZAc2jBg9ba+2Lv/VJwHWszNdhkuzE4udKYzyDtr8omJNeZ7Q7dASRvqw
	 a9mfZ9tEuG2fYRG2kaC12iezghQ01xXND5yLiPqILaDhVWsNZj6CZXp+ZGwpHiuIPYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797206617;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KKKou1z0b63s23aq/oukZZI3OTFPB2o2MVWYx4rUIas=;
	b=QzSJXciAChl7QwAr+XybMOm3P6oyTL5fTITLuakbK0iTyR0ySdLNzM0gV8pbx5I7+uLg
	 moY74lOI6Jy3s79Np5SYvHXcTqDZPgX/fBffZ+gOex5RF0EHYZYUQXvS3Oo2TNgPyNwJZ
	 EoGvOUH33jDSige7mDlMfvo7E/uTUYGIVxV6qzK2m/BHdUGk7cDC+NQrTHNesvuGOZiUj
	 8rIXSAgCDw++PsbEm7RnO2hgXvWukjY3p/J18AMCFAQDvY6qkZeXb1E5QDy+jTk57qpIV
	 LNOb1thgSRG/h4eEt3wMZqgUFsP0fJw2EaUKtFU2X17o/GFr58w6z35RaOndoq/rRpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 791FE1F00936;
	Mon, 14 Dec 2026 00:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206617;
	bh=KKKou1z0b63s23aq/oukZZI3OTFPB2o2MVWYx4rUIas=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=P/C98CDB/VLBfI29RIilBwr8vqOfeF2Y5MS0Sr72eUsOoyNxJx9tBnmHRj5yHV2rp
	 diELHtvEckwtRkbKfeCqcifZPI9YgIBHsyXTHov1Vh3wkz8s9HwcSX89gY5axoJm8l
	 +GvCzzzAuGhhl53Yg+GhWORiTOrPd4oxStR8sS86P6lWDBlD7hSQJnn9QCFGnV8X+u
	 XQ4Sywb/VtDp82hYiZz2CV2GoJHxnQzxweXz+prEdI4I5Sh0uok6IPZ8u5aq5tCjBC
	 fk+CDTyynbF39pm1JsgM1W7oHvWfDmaCGOD7oZUELRPG6U/4BgHoImwAwzc/SNOD6j
	 AfLIZGC7EisbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1E59537B2;
	Mon, 14 Dec 2026 00:03:35 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v6 0/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
Date: Mon, 14 Dec 2026 08:03:31 +0800
Message-Id: <20261214-rcg-v6-v6-0-7e9915cdddea@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf52QYiN5lWgRNdpsKhQiCO8e9
 A7wXlQpKhWRXhS5tep5IBJ3hHVfjixGN0SC6x1bZ70pazY3mzEMdrTsU1gYHeEqkvT5o2lu7QO
 4eXrVWAAAAA==
X-Change-ID: 20261214-rcg-v6-97519164f7a6
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797206614; l=2276;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=ENxCvFObwvrMOHXJQiTF+cs/PDLXANBZ+UBnyhTKOG8=;
 b=wVnYiVAQCV8aVEpsqONV0XhEw6ONMiqhH16i+3xJc1CyoBdLm8D/oomYHii+AGk4cWVzzK3fa
 K+MrCNJlYWUAZzwjzSFHKoTad5hdN6IF5NiDZBXY5IiSQn/8/uzmIbJ
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
PLLs at runtime instead of through assigned-clock-parents, which are
applied at probe time while the PLLs are not running.

Patch 1 moves the reparenting into the DSI driver, after the PHY has been
enabled.  The link clocks are not enabled yet at that point, so the
driver prepares the PLLs around the mux update and the rate changes and
drops the reference afterwards; the link clock enable takes its own
reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
PHY PLL clocks.

The clocks are fetched optionally, so platforms that still assign the
parents in DT are not affected.  The new DT requires a kernel with the
runtime reparenting; the DTB and the kernel are shipped together.

The dsi-controller binding update that allows the additional clocks was
posted separately.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Changes in v6:
  - The DISPCC RCG flag changes from v4 are dropped: the DSI driver now
    prepares the PLLs itself, so CLK_OPS_PARENT_ENABLE is not needed.
  - The v5 cover was posted, but the follow-up patches could not be
    delivered by the mail provider; this series is sent via the web
    endpoint.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
Yong Zhang (2):
      drm/msm/dsi: reparent the DISPCC link clocks at runtime
      arm64: dts: qcom: reparent the DSI link clocks at runtime

 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  32 +++--
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  32 +++--
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  32 +++--
 drivers/gpu/drm/msm/dsi/dsi.h                      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c                  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 | 134 ++++++++++++++-------
 7 files changed, 163 insertions(+), 85 deletions(-)
---
base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
change-id: 20261214-rcg-v6-97519164f7a6

Best regards,
-- 
Yong Zhang <zy349931@163.com>


