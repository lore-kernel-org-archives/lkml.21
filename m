Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798273487;
	b=YFr+93iC+gdG92LOI4dSesDzK7SFckywIsQFT1P29gQP9v3f4uFfWOeKVyfl7bweLCjt
	 QfDqWKNvtE9sEKdZJ5Vx8M+7nv2f9dndcHgyUEst7/4mfZv19OO3sL31YmKOx74lvnQrg
	 lxXkKl5rzoss54FdSvJOdJ4UzTSdmlK5Sco6z4lYhXIIY7n/XoiWJFER0EWmmIbFwjkxF
	 FzpMR5bH4flvAtma+MNkk4ngh98GkG6qe/8IemlGEKagSvdlcK9kcx1tgyb4/TbYGqlFa
	 bfFNHGYeP/x3bojx3+zW6UDCVoV76vOxcrCu28lz4cVGQLgOQkNdZWaPGAZcoz82BTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273487;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nrHW5DymS8L0NPvKpylmwUbui0iMUxdFiEeS3szKGY4=;
	b=ZglHKJfgSsLIF73HwiBPZspG1R8Lqh0vwWUTNSFuwik9hoqLIZ4OuphUA1R0lRYmsanG
	 s02jdvQHrJgcH1Yq0Go2KGXP65wOxnLzsEEH/THlsQoSRCGVkOjxXW+fJGDfdqgH+rcIH
	 9IdE6Y+WPCcKsl5PURZiWGlzBIVR7DE97nPSmwWBEr8HQ2lW/COmIQfUHeO4eas4XlDSr
	 wWzt8MfzjaJ/zoEvUqWqI3GM8xiJpDJC9/yC07FwhE6lAnJs9gR39X93HZBg/R8Eklbhs
	 ngqWKzm6gsd+/Vv2lj2+r4RM2nkuLLxYelxyvwC00Ved3vGw1SekhFkUFjYqVlBtkdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at662D4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95D0606A31A;
	Sat, 26 Dec 2026 08:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at662D4R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798273487;
	b=DycM24eWiXb1dhkT4IVMYzSJ0stXRQEfHAZNoGhcWp8l/RX3Gdll+GHG91Meuq63RVhg
	 0g5rWkrObnQnOWUpD3BliWCdpFl1b+pUhDzQbZ1x+3VCuEH0aDxD50Az1CvY66dnZpLOr
	 rV7Vo+QfNMfADmCnrIoErU4CN+mEopAjJYxfv23dF6ZMUr48CCpzhPq8KiYMnJVp03+4y
	 FXObXyq9RDxwOVJYL5yM5LfHOYmwbPaHkwtB4BrnUYor3ZLH3JzFZOlLtwVVNcaSWWYkz
	 4u+4fa9+pIqGS55TAVzjp0xxc8Wswjrp3CYF2MHCTnb2ThpNm+5o1WCW9qbFtNqh0OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798273487;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nrHW5DymS8L0NPvKpylmwUbui0iMUxdFiEeS3szKGY4=;
	b=28PcDTBereofsVzRMfe7LfBrJn3ZuSqO9I5tTCKanK2tiq0Q8IJRwJwUHkD6mm05Yg/5
	 rAeWYG/RzflncVvJPnpe1Er6tP24EFIjAyrwdziFQ2TnRoU3P1XoiRzDpyt7r76aUJvh3
	 YdST4rHGqHTt/F3g+VA38RU2UrJQZAonlPOp41zyVo+/nEmenXANJlbcx7JI30uuGAuAH
	 4Fhk90gwfcvEGvgvoXrcFKgL5ee5N4DMTIOkuEJb+DxYBar4DdvcsZT/lNcZBP+U6u99z
	 IjK3008e9xeLPcTKukKlr7J8ypWDw+vRRNnHACg7YuaRbK1tcMBe/QVlQ9pzlZsGqGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9EBB81F000DA;
	Sat, 26 Dec 2026 08:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273487;
	bh=nrHW5DymS8L0NPvKpylmwUbui0iMUxdFiEeS3szKGY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=at662D4Rj95JhSRpHHHFHNOX9BSBeakatiiiamD+dRHbU8qUtKiHYclpwQ4aOqCgv
	 vpbdHCJugpmfxeUfOJ9n6BHicaJ4hVuIUvfY0T855/4/R84NhfOeJMHI36GdrraXME
	 oWS7XhtHxOeDyQMD65qwWhsNi3JnCeD8q+4D8Uowj1kS9JQFlAX15U/avYX9xdmz91
	 bNiU1o+IptT8CFnEitemvwbYUMUk2blxOgjlbXap62aikNQ1Ct4ou/hJs+ALCMgFBA
	 JGlPB0DhPrV+XiHBnvbgasifUwTnOqEStab5BIzvQt2Xrg22wm5FpXO21S/QxWt7fe
	 GaO3sdbwH6gbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F09CA57B99;
	Sat, 26 Dec 2026 08:24:45 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Subject: [PATCH v5 0/2] Add Altera timeout bridge driver
Date: Sat, 26 Dec 2026 08:24:35 +0000
Message-Id: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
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
X-B4-Tracking: v=1; b=H4sIAMN5L2sC/33NTQ6CMBCG4auYrq3pTFugrryHcVHKVBujkPITj
 eHuFjdoIC7fL5lnXqylGKhl+82LRRpCG+p7Cr3dMHex9zPxUKVmKDADIST3ZLs+Eu/Cjeq+46H
 huTUyk6IiNIalwyaSD48PejylvoS2q+Pz82OAaf3LDcAFLwqZOwlQ6RwOZeyvFHeuvrHJG/DLQ
 Fg1MBlWyLwkURgNxcKQswEoVg05Gd47lyllvaaFoWYDUa0aajIsGF2CzbTCH2Mcxzd/ytuRgQE
 AAA==
X-Change-ID: 20261003-feature-timeout-ip-7a93630de299
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798273485; l=2156;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=G/CsrVlDY+ASoXLumzlF4r3Gz+sMB3adVsWmb6X5p0s=;
 b=6QJS9L52TjNrvl3uMG+5JoOZLkAp4X36cdylRG6FDKqQES/SudIHcba21f1rSF6u2XN/uoIov
 koIAf3eR78IA+KAp95XnnQcozpOIsXqxbDuw5X28R1SAYelBxPw5Vcf
X-Developer-Key: i=V.Yurkov.EXT@bruker.com; a=ed25519;
 pk=snJmgYVOKlp7aQtK9tWnEI7QTYxpPpJJvxdVsnxA7Fk=
X-Endpoint-Received: by B4 Relay for V.Yurkov.EXT@bruker.com/20260318 with
 auth_id=686
X-Original-From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Reply-To: V.Yurkov.EXT@bruker.com

This series adds support for the Altera's AXI Timeout Bridge IP. 

The timeout bridge connects an Axi bus to the HPS and provides a
downstream address space for devices implemented in the FPGA. The
bridge also exposes status information and generates an interrupt when
a timeout occurs.

The driver registers the timeout bridge as a bus and allows child
devices behind the bridge to be described as the child nodes in the
device tree.

The latest bridge documentation (as of November 2026):
https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip

Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
---
Changes in v5:
- Use scoped_guard macro for the spinlock
- Link to v4: https://lore.kernel.org/r/20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com

Changes in v4:
- Adjust compatible string to the Quartus version
- Use a new devm_kzalloc_obj.
- Link to v3: https://lore.kernel.org/r/20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com

Changes in v3:
- Addressed sashiko findings.
- Link to v2: https://lore.kernel.org/r/20261021-feature-timeout-ip-v2-0-a037be089518@bruker.com

Changes in v2:
- Address review notes
- Simplify error handling
- Provide better description for DT Schema
- Link to v1: https://lore.kernel.org/r/20261003-feature-timeout-ip-v1-0-8837c311d571@bruker.com

---
Vyacheslav Yurkov (2):
      dt-bindings: bus: Add Altera AXI Timeout Bridge
      bus: Add Altera AXI Timeout Bridge driver

 .../ABI/testing/sysfs-driver-altera-timeout-bridge |  21 +++
 .../bindings/bus/altr,axi-timeout-bridge-22.2.yaml |  86 ++++++++++
 MAINTAINERS                                        |   7 +
 drivers/bus/Kconfig                                |  13 ++
 drivers/bus/Makefile                               |   1 +
 drivers/bus/altera-timeout-bridge.c                | 183 +++++++++++++++++++++
 6 files changed, 311 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261003-feature-timeout-ip-7a93630de299

Best regards,
-- 
Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>


