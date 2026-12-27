Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411628;
	b=13dEmm/Zr+2GZqqbS35KT6zvY7JkVSUL/j+TRqr42SDpn8M4lf/lzGs77FGCottsLmSt
	 /Pm3W6+t9Fb0Te8fY2K3BLdG7zAsjBOQYURtcZ4rjTD7WPxiEJ3jVCIM0OxxRtlli39Ae
	 nh0irNJUXhnHY1Bn3GpjbTj3/HvmDdKRAz6szqtuLGlkgfmRDPE6y4enaQhYKB1kHQ/FY
	 T+ik6SY9570ghjphuHIvbmoij9ZGYXpYX8bNBAyt1vOjxBMIERKdPRBU4Y7ekAQUaqlR/
	 1LVUnnrqVwkmMu5kaNO4VuCCbPd7xkhENn/9ebTW3aNoMZqlBl+BS5L8x2fYuM93TeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
	b=vGfu+/wr9oW6liHQgHOjOmJiZKKfKAlv+eXAXNIL1SUS8l58dB05NKlKoBGlgmW7UI7y
	 dfamHjAq2lDVY/pYBrFt8F1wJcI//ZN/ANpZg+aZ6ZCy4oYRK6o3aS6T8BB6G7SYGicel
	 7ZR93qA7TWVI6PUkmuO3fJjfHGuTNgHqfpZneT7dGudnZVvjlhhetQXtFiUXyLDk9BDKY
	 HZjeQzrcmbXMTw1prAajjwewLf4xA9aD9JmPlU1TbSj1FiWVcwDKri3z3FJJdNBs0J7Ky
	 037FMvUNwtZz3vOo8gfRiapmws87cNPCbpL0gt8DcKLuEPQCsCqZDGWFWWLSlvorejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx8mhDRQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB1E606A687
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB1E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx8mhDRQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso44976795e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
        b=lx8mhDRQ6IhmhlXSMivWmfi8etCTpIc3HHdzD7Y7dqVaIsa7KB0kM82bZ0Hz4PbIR8
         Pvia7BOgp0R69uXxKPFbRo4ULV17Q8z89/L0mAePzqE+FEDVXIQNNIK8FWl5CQRQrjfG
         2KTPWnZo/lS5DbCk+kHgSjwsdeIF4e1kUno/UEe+jLWkPXyynT19PsxFuPHZj0LMY3vE
         dOLnt+WX0HPB9DJGmRDhsKAvPzS9s7iglZiZt6w6sjpbRFdQIBFUBZlK/cbxdnbVrILT
         tbb5f8i9opZ9p2FVG/5D/5QHjoyRqOAixwGWu7qn4TXhOLQHqV60tR1dXmE6nzHJ3oAN
         jLrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX8RsKbLmRA56ZiQqsIR2j7wZrKTkfWxxXu5RRja6XA=;
        b=F3IeTY1gwYlyGXODACHON9UT/5Khg1hXiDOVCUVMcZ6qsaITqMZEOtaVLv+DfYTL5g
         NHDWJoYwZ/vd62YcJALzrwkb1/X3Cplg4+BpBiQSaOQfQOHzXOFpq8d4hK7Vg8377x7M
         FJCXrJR12v1wdctMtKpnS03B+XC6EypL2Z+5LmvB0eTO3of1yfm9php3ZDRiTOKy49NR
         q6ffpf84eW/+rvNLC4LOxPcU8v+TuZmcjOIlAGKeimfrIwz8A7F/WlorxHzjQvOXqVQ6
         6D79fB0Kc1iQyzJRu73iUhhPIo6CA0A2Wfyz/OSZwbrPsuP7uuaG+h33SFk0pvzCet6o
         m/Xw==
X-Forwarded-Encrypted: i=1; AL+hErEWihX/1B96TsZy5TN0k6tBkg83X0jI/UxAdX/k1O7E9tMiHGcOUZEqQgN8eue2N8AHvym8LpwT9gB6JSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW6FVUCFReX6Yireg9CMGUkHhqB2AJQcudCIn1Pe6+kRy1GhfX
	mViRwMlyfb1+H4Tz2VRpncR/hLIUjVMDF3Je5iuhe3z4/jZN1PJJz3dV
X-Gm-Gg: AZFdTZdNtQjRcpsDiuGoYgA5y248J1oylT9+/+hdHBaJkStbT9VPwTb7F163aeyaiqU
	GcDqel1I64h2pDvDou1V6tAfgiKI66MqhtpvdhUC0NzLDlSia0BRKDxMcVqIvTd6bcEgPNxWmyC
	t76zjNNjDb+Fqq9gIxLTwTxsc/0rbXWq6FuvCqmZBWFRmQOU2VjeguoZmNmMY+MidUD6Y9hFMIM
	euFjUvnDUQABlc4XlpF48NMJBcJ6iRrPsBA5nLA2mr2KAmsTxGngW2zSmnDk+wLRqyDqpBmJa40
	NgJMrQZ1TemqFJ+c2R5Y/bQJ9WmpMT0hMatSaoRDpBdHr3lyz1W2VaoYApR/zL1kD/j0d4AhZxM
	Au5cDp5+Z4LObxX4kcMRQX8JYQrwP11gKM+rmX6Waxg1Rwp8oltx+QTmR5GI4myVuTBZZOjxdrq
	gl0TPd/5wBxpL5VlgBa4ZOkqa90uF+lNS6E7TqxOcs4UC4gJG7dY5L2O0rOQTw+VDNE93l1Tf8B
	bP4T39cwbVhfKGqnRTuUPKmMOiS3hnZS0FibssjBZtGYbsgDhCeipNEZ2m3xyyFeHZh1ux2kGFT
	a55gt2s3StDJd9yr8wS2DRLxzy7P0ihWzi9uQgfyuF06z1QGRX5rmvXhA8Cke7++7X1CGdo3Ew7
	tLXj2v/OXsiIIztq8cFOHM79cjRr9ie0aq1xySqi2YEA9AKXnP1RJBB8eF3e2WGXhJiFYwm28VR
	WMMN70yVbCFax/zf+kcpLjws4bq7ZO2DBh3MMQJURZRPmeDdUrYcE=
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr312441265e9.8.1798411626563;
        Sun, 27 Dec 2026 14:47:06 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:06 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/7] PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
Date: Sun, 27 Dec 2026 22:46:53 +0000
Message-ID: <20261227224658.152862-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Program the Upstream and Downstream Port 8.0 GT/s Transmitter Presets in
the Lane Equalization Control registers before link training, as required
by the RZ/V2H(P) initialization procedure.

Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 0be786a98700..313ffea6a57b 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -9,6 +9,7 @@
  *  Copyright (C) 2009 - 2011  Paul Mundt
  */
 
+#include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
@@ -238,6 +239,16 @@ struct rzg3s_sysc {
 	const struct rzg3s_sysc_info *info;
 };
 
+/**
+ * struct rzg3s_pcie_leqctl - RZ/G3S PCIe LEQCTL configuration
+ * @offset: Register offset for the LEQCTL configuration
+ * @value: Value to be written to the LEQCTL register
+ */
+struct rzg3s_pcie_leqctl {
+	u32 offset;
+	u32 value;
+};
+
 /**
  * struct rzg3s_pcie_msi - RZ/G3S PCIe MSI data structure
  * @domain: IRQ domain
@@ -283,10 +294,12 @@ struct rzg3s_pcie_host;
  *                power-on
  * @cfg_resets: array with the resets that need to be de-asserted after
  *              configuration
+ * @leqctl_config: array with the LEQCTL configurations
  * @sysc_info: System Controller info for each controller
  * @num_power_resets: number of power resets
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
+ * @num_leqctl_entries: number of LEQCTL entries
  * @autonomous_eq: Flag indicating if autonomous equalization should be enabled
  */
 struct rzg3s_pcie_soc_data {
@@ -297,10 +310,12 @@ struct rzg3s_pcie_soc_data {
 	int (*setup_lanes)(struct rzg3s_pcie_host *host);
 	const char * const *power_resets;
 	const char * const *cfg_resets;
+	const struct rzg3s_pcie_leqctl *leqctl_config;
 	struct rzg3s_sysc_info sysc_info[RZG3S_PCIE_CONTROLLER_ID_MAX];
 	u8 num_power_resets;
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
+	u8 num_leqctl_entries;
 	bool autonomous_eq;
 };
 
@@ -1219,6 +1234,13 @@ static int rzg3s_pcie_config_init(struct rzg3s_pcie_host *host)
 						  host->num_lanes));
 	}
 
+	/* Apply LEQCTL configurations */
+	for (unsigned int i = 0; i < host->data->num_leqctl_entries; i++) {
+		const struct rzg3s_pcie_leqctl *cfg = &host->data->leqctl_config[i];
+
+		writel_relaxed(cfg->value, host->pcie + cfg->offset);
+	}
+
 	/* Disable access control to the CFGU */
 	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
 
@@ -2139,6 +2161,11 @@ static const struct rzg3s_pcie_soc_data rzg3l_soc_data = {
 	},
 };
 
+static const struct rzg3s_pcie_leqctl rzv2h_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+	{ .offset = 0x1c0, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2147,6 +2174,8 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.setup_lanes = rzv2h_pcie_setup_lanes,
+	.leqctl_config = rzv2h_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzv2h_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

