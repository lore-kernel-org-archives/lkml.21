Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=lLQoh1KnekSc1sl6Hu7PHdgiD8d3Sn/nBIKJi2NicpZxu2rwWqN9NE9GveES6dFnlnej
	 zcOe9J+kr2trhinFqYx11irej4YsjwvjfQrkTvD5Nt0msOV4pS9Fd4K4jDBzCyc4zHg9s
	 j+nU6SA1BXyzmowFc4V5jj8U8WATIjbRTAc9yfY6SG507CbeSIomGzo9i2JMa0G0qBUuZ
	 QY9X0MH75diZJa538CJ9Z4mEXw6WZVqNPDEtgfACW0yI5rVLo+fFaTY6va0Ev5G6TNc/n
	 v1v0r8MS4rbtUF52bsdzu+mUdUYgR0vXp9f403kvxHs8jX7fkzZT5YqEOY97Rl+OJ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
	b=OH1b8Xy3OPfySYJArvh18W4ZPIMBx941T1ZheR5ZCPrGKjjSft1fZddUzEppV9k2dMY2
	 N5HfHC76OYM6s96GMDw3pMuXNy/q34/cVZqJSYFX3Z+ri1C/e4x6BqjHW7LNNJb/MDhZS
	 xCh0329K+lVBX7yN1dDTHTjdLdflrkfaqVvCCcdTyEOyi5m2Gn/ieaYYHS9GcF/13oMf3
	 bNtb8TS8RqwOnQcdoVyTZ5pn/578VHt7HigXiFMiFQp9RZacOZVw0ZtUPXJjt3Bs3+5sS
	 0Md4PgfhFWMR5w+YkhNIXCMwuH0KejFxLAE53XRMHg5ad0wIqw0nROp7saUhb8UcIeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82E4606A6AA
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82E4606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so34533185e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411628; x=1799016428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=B6W1QCjAMFQcPqhyHgQTngTkq9lWUFIh0KIwBgEL6fC2bkFg9SZtmh9QF93uIK/O2j
         L0m2E+vS8u37CWi3TFUFYfrq1PB4/xkv2wWhOhCORHdUHs7Ohq/Apk7Sw5+MNElkV0/G
         z+YDtM1f5GotDYnbUThnUq0s8rgdhix4D9ud/cK36qZ5Y0INrapguaEa1aePzLJb8jbN
         BqRH+zIb07fNs64gMJIYUP+EhHRXjjDzgDbhNm6yRqyfUXyBaWJ0GfkUwQAh0n5Igzpe
         rmbgcjeowsSAnf4yo9OxKPLZY1pppqYoLkSK0Fs7/blJ39LEAnGtySvwy/eVZ2oFo1X4
         udiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411628; x=1799016428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=ou9Rjf9NPM3YFHxQcHEm2f6ZM15kFYd3+IIJRgIg9Pi0DxXrPjqcagmhtl7vf5Hsa+
         LpsdFEYe4nfgSD3weX6XwAPUer9rr7yiG77p2R0gZN9dP41vTkRnrBk+FCLgTRUm9dFB
         Ex+o4yGXQBhw4JrNAhKmCY85eUU5dT6fzhwvTRhrQQ4n//6OLgtoWKQf5QIs9ZOPmt7q
         UdecP2+wzi6WAoh8W/b1vgORpmswfpLKT2hd68vTTzGV7sMOrZzDZAgL10IVdMKtFoxc
         Uf2FHgRgXymLne1KEHuIPD8+oSEYHGLqL1IQsyqz0EVnncVN60YkM0cnFl105k4QIIvM
         6kLw==
X-Forwarded-Encrypted: i=1; AL+hErExXwOWppbRTusUXGUoF7gA8ReR4YugEcI8d2jHUI3Ylo/XSK7+4Pw1CWLyFno8w1rHsosSX4WCzwxqtHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtvKdO2YNT8OB/jKLfd2BSEYfrLGLLGHjXvZFn1xlEE1UltjmU
	/BBwshXuyJj2VTKApXJdkRDi7v4KFgnh+05xFh2SkP29LgZI+xDFmkPw
X-Gm-Gg: AZFdTZesQEvKPorx3RGNdHl+2GGN5r3/c7n2bcUbX84vjITg+Zwx1uWXCWRBXGJUsSI
	Qgi/cVg/T6PqlBFHEcBdU2e4lyMpNswqqFZsIZa0NhzZnrvaGTEZmKtCdpYWxSGT+FcBE1jOj4q
	NcjrdssMwUxKxXrpkBXJzPE3UUv1BLUSf6ftlskcmHULsi5fSQbGxhpBILU7vLBsr9mj0BuDQdN
	+AtyOLhbjU53XrLLF3v1DGehGqbWWGUNl021e6nmV/PPG7JXqTvm/0/vRp61a1TdeEySk3Bnepk
	lbizDyWKIZk+qJDAiY+PtIcvpg6o7CZP4oDUYO3ec8SpjueMQvZjpZ0QxaNngejp4okulbde1dt
	huGkiFY6y9YAn24lWr1CmdeVDZcml6l2ikSnQ/DMyqMb0y0TgM6C33xpwtlINxDDKmHoX6xecdU
	Qq3oIEOcpJuD+dJMm0eRHL8dHEExaHAlVHq8cAMp6Qo4JkF2q6nd8FTIQ9JKjMj2s6NzOCBLoVn
	L8dRX16E0PMZnS8if9Esf7LfvwYaBftSfzzpql9sKyg4z+FcaXL2/KTUeRJo8Fv4M/Np+tcVuAR
	5Pv2HRM1kIPPAIelFJDueijYqE1yj6waUWBuSYiTU4pC14GnaNRGFWtrfqi2jgyTrRT76B1EPKk
	VhDwyfMwjL4IDw5XdfXFO0NZaiZWYPECLMGpY8K4ZOwPkfvUKhWoSQV7t1oOxctyNwGtJ8pyWtQ
	NBzJhbVg41+SRGSADxftBmb5hqhi9NYg==
X-Received: by 2002:a05:600d:8492:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdcf8b5ac0mr206450975e9.15.1798411628218;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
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
Subject: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
Date: Sun, 27 Dec 2026 22:46:55 +0000
Message-ID: <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Program the RZ/G3E specific XCFGD10 PHY register during PHY initialization
to apply the required configuration values.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 1edffe0b90fd..551206bbb153 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(struct rzg3s_pcie_host *host)
 							      host->cfg_resets);
 }
 
+static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
+{
+	/*
+	 * Enable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_PCI_PERM);
+
+	/* Apply XCFGD10 configuration */
+	writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
+
+	/*
+	 * Disable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
+
+	return 0;
+}
+
 static int rzg3s_pcie_host_parse_port(struct rzg3s_pcie_host *host)
 {
 	struct device_node *of_port __free(device_node) =
@@ -2123,6 +2143,7 @@ static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
 };
 
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
+	.init_phy = rzg3e_soc_pcie_init_phy,
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
-- 
2.56.1

