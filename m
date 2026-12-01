Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152971;
	b=Pwm3CWEaGWXpAKGQKD8giS6DPgokdYdFZPsKza0DYuRL9iN8x0IxfQNu104QP3lICrE3
	 pbFywuSRf1CLM4DHTlF0NnTexV/tfCnkD1GIVGb6ee4kLnh8/AcXfVuQsGor3sUvBtPUx
	 fSQuIfGJAQyBHl7j67o6C5xuKh0SbpgL3yE6aOiP6qwwk/gSXRk57LRHngdKVCKh/2dn+
	 QTugUwuxFBFz6d6aXLPpEVtIY/rxwLsrT+AzU+5yY6CInbdWqomwBWBHz4wSOTRqMzUhy
	 Kl831eOPFLu49xZiZrZkIo55MlBfPr3LfqeTVeQqcf/sdyHRxp7ySGxHG5eS1+Qpx3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
	b=ob6oYllJoUl2HTxETMbBHRHBk7NeeuOUIpnPZOEtHaSGFHI3p4L0QgVlUmcM8rgem2NL
	 MeBe/H67V3qmMY5oGSkgQSkrKAMYCg5ysZcDbAWRo2S8ZtXIIqSnKlnibXxPWdzPjn++w
	 rzgetz/fJwx0O+JWgz5dgvfVsRVjJK08yszBJfjdW5GZgGrmF2WQAJa97A8P+4ySw+sci
	 Dvv5RztGbCYGtx/IdX/HLwYNx1X3cx0kh9liihusSQfHZAw70ndAI1sKTlEhvQutWQ4on
	 HJHCajs6JGBh3ChJ6mASFOMrsP3T2XO2ahUHCKI9Ce2m+ARau71/FXKRdDlXZVSpdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtCVDQmy;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10263606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtCVDQmy
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so3533294c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152970; x=1796757770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=WtCVDQmyfN759Q2hByms0Lz+76itRW5xd59DF/PEeMnLqr0/nLUc1ZRm26WHxu8jVp
         SonG0y+DWIcVX+hagTvDi7DowD+vV7Ku6/PQYhfpP0AJ0LAsMgYrrj2INRQpt3wRwI+f
         rJ0Cc+/KBqSqb79o1IfRj4qPEeJGX94Ma2mBbndf+a3+DpMLkswxQt8w5gKdrz1Qof+B
         WS9DOD/Tl9ptRfK9sHi5UeJh0g4SOXomsKTUfkfxCa71nnAH+gvU1rTozWclZHv8i46o
         BK3akcdXA5VAb3FOLDUEr2Q+g34go36LmpjS7RT0uKszgPy954Co/ddyCLtr1npAIpHE
         WmIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152970; x=1796757770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=Ia39zpGnEkXlFMONg+GEcvB7BlgbSVWmrlojUtSpaG0gamPY+2wYzLIusRpLvaWzca
         8APG/dr2rbChyOrP8YyobU3OmA006PPzDdNYIaY9EkcQhLOBkT8mJs842ekVTppekm9F
         Wgb/2IEzUCsSvLqSAzQs6jfLcxEtjCiKPucD6tRxWx5lbmz+P8mezIegpxxU5l4WLzoM
         s8BH3r998EW27Cu/9fdK8NbYiPyrvhu64XDDyO6sSnHz5CoOUJGKcK77JZpQdedSB2lQ
         Fm2X0tA08G1yX17WBykZBB7U+Wx/qs9w3z01zyMjehSCjyhfLKtgOHkOrG9O63JivT7C
         XnUA==
X-Forwarded-Encrypted: i=1; AL+hErFk6oEXdrbL7k1eKBCR08LeG4E3wA4ToeVSmSaAVV2Ker9y7RDlvpmT3mEhIn+UqSDXaXSrJuYaFEKMGN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WW0oiN+LM8Ocjr7lo5SZ2EHwAR90QwLd9tVt2VVUrkezbWhrK
	N3Gh3TwLh6avFDh1+Tehsswe+UNCVYgYB9r/PJuEXAT52ZAxnZ5jeFLp
X-Gm-Gg: AZFdTZffQQwlV2N3bAM71P7anMz6ne1PusLcenFALHh39DuypK/LKhxX2KQlRQI7RUq
	d+a6uVA0PVbOIkDkyC9ivaqtj/1CK4xTXIjbYwS5Uk8GAc1qkmPb/LcQ53Z5fmZ/nr0xhUKJlDm
	fgI8bfmj9UiJZBRWuMpcPAd1obpoH7PTvZmJk7JgELt9+Mw29Hi1Owrm9pNXnqlRF8xS/wQOJyv
	XQ5qOuUVh2mnIwCal6IousgnFO9n7S7qgI2OnRJGaOf08SLZUMjLBeKmmTFULljwMyWUjvzPN1l
	8KRAvVlXrocjiR1i+0dafQtr03erzQRKrOXj42v4Z/nANXypd/xI0X462qkQRsffAH57mY2H03C
	kbVbd1ltPdIVnQ3zvgib+tTsd6mhr72znWkRd1e+Pb/lWa0bTGCK4hFuDRH5Af1CuB/Jd3xbNTO
	D6JUMZ4lhZRW+NqmCBeAwF0IguTCurqFoAmNEzDFcI3u8RdP38fTdzlHEIIAtoFj1IRGD5T7Yhe
	UnRaQNZqPVBbChYBH6mhRXmivPXIXKoBRb0u5uyYomGKSiycj2rT7MGD5FDiEhQoDbe/Fr3se/6
	aAZmRLxvxxH/CnuExaTplFoCSaIVnRLwfK658Z2j1bfJfa/KGNq7m8LSGBA35lcUjmBy3Q==
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr55817481c88.17.1796152969786;
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
Received: from hp-OMEN-Laptop-15-en0xxx.tailcef561.ts.net ([122.172.81.44])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102740836c88.6.2026.12.01.11.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
From: Jayaraj Devaraj <jayarajdmit@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Greentime Hu <greentime.hu@sifive.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jayaraj Devaraj <jayarajdmit@gmail.com>
Subject: [PATCH v2] PCI: fu740: Check return value of clk_prepare_enable()
Date: Wed,  2 Dec 2026 00:52:18 +0530
Message-Id: <20261201192218.35189-1-jayarajdmit@gmail.com>
X-Mailer: git-send-email 2.34.1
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

fu740_pcie_host_init() ignores the return value of the second
clk_prepare_enable() call on pcie_aux, so a failure to enable the
clock is silently ignored and the controller is programmed anyway.

Check the return value and propagate the error.

Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller driver")
Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>
---
Changes in v2:
- Add Fixes: tag.
- Rebase on pci/next.

 drivers/pci/controller/dwc/pcie-fu740.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-fu740.c b/drivers/pci/controller/dwc/pcie-fu740.c
index 00ec69a09164..b2eded23b52c 100644
--- a/drivers/pci/controller/dwc/pcie-fu740.c
+++ b/drivers/pci/controller/dwc/pcie-fu740.c
@@ -270,7 +270,11 @@ static int fu740_pcie_host_init(struct dw_pcie_rp *pp)
 	/* Clear hold_phy_rst */
 	writel_relaxed(0x0, afp->mgmt_base + PCIEX8MGMT_APP_HOLD_PHY_RST);
 	/* Enable pcieauxclk */
-	clk_prepare_enable(afp->pcie_aux);
+	ret = clk_prepare_enable(afp->pcie_aux);
+	if (ret) {
+		dev_err(dev, "unable to re-enable pcie_aux clock\n");
+		return ret;
+	}
 	/* Set RC mode */
 	writel_relaxed(0x4, afp->mgmt_base + PCIEX8MGMT_DEVICE_TYPE);
 
-- 
2.34.1

