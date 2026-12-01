Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152348;
	b=RlnM7lugWvGMsHbidJIBHVUiCVrDlKUMkz+nOG/JqqBJzmosnNoD4JnWCsWyLrmpn5bI
	 Q3wYse4LfhF9oDwX1uN4yd3oia6RyiqqQeD8xC8jeuXXpur9UGPMQSHj+hKxuyeijn0l7
	 G26bH8cds2w4pWx1eNICEESZcXk/xV/z6fbZZ9yTrOkXDaLdPt/AiyeRugNJA6jsijfKc
	 7K1f76NRRBNIKCiKMFG4ZCkMllC7bO0h96CVYUj0MhfEY3YZ2sIF7mJdLVq8ZbgaFXogH
	 tikEoduvWY4eyCi63aLRSyC2FYMJTbRS7ul5bOh7mEzxtdHwZilgjG/boHkqyiqYltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yVWtmjUDBW0ScVWuTkThrdS29a6HfCjqqYjSBP76u10=;
	b=XfhnrUhbNuWw2YdrNZmAk6eLrZSo3WLriOpz+Mlm8h+q7zLIPWPvJLqYQMjVBkckmg0M
	 PovVWrQGooo0x3AlXOoKLzfzfTol8zEfJ9+dl2cmvhzPIFEwAa4NJcLj7ZjitKd4sZJEo
	 +JpB7qkq+u2VSw2zSIZI4q6Y3ydzbBKecREHVLfaOjDS+6oQWQAVvmUYqxgiCvwqFsbv9
	 p1zzHWv17U10mM2p+346SL7jx7RCppb7IL3NYAtqQrjHuhT6ziBoHhkN3zUlX6jDRByGm
	 +ReZFetufE6zA8MsuzPECaEDiBlsSzux1HUg+KgYeS45o7VQ8NNV8r1iOg3aNjz09dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoDRW7R1;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6690C606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6690C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoDRW7R1
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso12329728eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152347; x=1796757147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVWtmjUDBW0ScVWuTkThrdS29a6HfCjqqYjSBP76u10=;
        b=HoDRW7R1VCYK56rU+xyjI+Zhj8vCQ2CkrREHORGoDfn4dRKgirjWdxgg+fNbDRi4mE
         VJciq5CcvbBHvTgBE9EiaKl48UsZHciLuyiGBl6NmA4wNAOBElIuTZ5MaCh9+PYXkijB
         rI6PBI1HcmAFMYq/KPtaR4+fv0NVSe3vDY/fEVdPfdGVtyGz6RmVhZv2dWSMUwDoZLHZ
         hdp8/pLbj9Qa5wPm3e7L4+8IqR0eCt2dMsS4cxTQe5kDuc3qLiDnHfmFeaRVehGa1/KW
         zhRG354HzZ0a/fXNpY2uQ12EwWb45layT/s5WV1rwOFVWCxmyEemh2P3La1zcVPPI+a3
         7ZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152347; x=1796757147;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVWtmjUDBW0ScVWuTkThrdS29a6HfCjqqYjSBP76u10=;
        b=N/5J3MirS/HzVSCCDZNNLpagLeKKPDa62Dp8W+ywbJO7EMQo98Bszg2+qNKc2EWIpp
         KdqKtd5zA9wcS3Zpt97g7jN8osKHVjzH6F6V6FPagwM8wkhtv+PZjigZT8jK8XbLRxvh
         ItciIfcTKZh6hDB+pJpR/2Q9MaPQMy39O9VBodeQdkIdARSbYnZpowmBJi9Gcq79Bdc/
         TuZkdF28cOL8xpY2z1Q2HrYSkJ7hkdFLwog/XOVhX8w3uxOIRi0PBtuGBoXVGGw3I3B+
         GAljZaYSikHA+KTpwz2IJY+ZnFOToAP1W5IHKGyghIbAJVe20Kjxw2yeGBCmbOobZH/n
         8LIA==
X-Forwarded-Encrypted: i=1; AL+hErGDL2gNa8JjJMj6XlFuQs6tw9Sv2r6JXYYeYyC9BTo8JjBZn7WRt00pk4SqnAN0XSY2Kg1X16maMrepv6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wwI+3uJjmXW2XquZOaiq/co9hAhuXleb5mjdJZdTPA4igWzAd
	KV3Jj7XPGX63MpqoiQmCENqxkbj+kosPDn/Na2nPUltUy5pbAzFSpc83
X-Gm-Gg: AZFdTZeQeh+LcBTyMqLpKlgBLco0LxDpkO0IwNYnoQXghIkQqC4FB+oQq+S3mZ6XMKm
	kr3LYY5FZzKo7YjeamFM5W8JT9RPXH5YM9gpz6FH3BX+Eo6UB/MfQZrBWdVlzqz/1Gke/hG+Xjj
	BE4cYPymWrycGRUlhh9F+KKD2Iqn+CEMaiDlkbFKKs9mJdnOERFm/naBFZaFk2LTQkqr3zxVT9B
	nRzp6X4JjcgvnHNGdnKmPS4cB31f36sSUdX/UhS69u2Vw+ASDYgbBgUwBc+nHs5F9ThflhaqEqu
	UTqZ4ZjOYltiB1d3hl2Qzxe9p6cQjGAxkVJ2c8GDjT5ARD0b+0yrsmC+8TCvU7U+/zyLbMfzeTb
	aFci+sxtku0kXDWFVhvILdRrkfPNqa8UhT3EHNJLXMydpbIvyC9Q0tgX13GEs+iphwhHfRkbb05
	yDlZ990CoWfJrpfaFnNgVDa2doreZp2pcKO46ngTCYBG4Ic14m95WxAd12H84FCAWmQ14MDT5dj
	PqLIeEC6MFfd9+eauW5PrZbOO1uhapl87o1RlNUDM2McZD+Ga1nXv7G2nk5f/Un9va9Qo/1OK1q
	X1mwBK00JiqJD+RlpCgtXQoNzEEm/EMKAJINRlLOwyKsCXDQTK282k9c9ib+ahaKi0lK9w==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36652924eec.11.1796152347307;
        Tue, 01 Dec 2026 11:12:27 -0800 (PST)
Received: from hp-OMEN-Laptop-15-en0xxx.tailcef561.ts.net ([122.172.81.44])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm117112333eec.6.2026.12.01.11.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:12:26 -0800 (PST)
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
Subject: [PATCH v2] PCI: fu740: Disable pcie_aux clock if reset deassert fails
Date: Wed,  2 Dec 2026 00:41:58 +0530
Message-Id: <20261201191158.34811-1-jayarajdmit@gmail.com>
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

fu740_pcie_host_init() enables the pcie_aux clock and then returns
without disabling it if reset_control_deassert() fails, leaving the
clock enabled on the error path.

Disable the clock before returning the error.

Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller driver")
Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>
---
Changes in v2:
- Add Fixes: tag.
- Rebase on pci/next.

 drivers/pci/controller/dwc/pcie-fu740.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-fu740.c b/drivers/pci/controller/dwc/pcie-fu740.c
index 00ec69a09164..2355243da793 100644
--- a/drivers/pci/controller/dwc/pcie-fu740.c
+++ b/drivers/pci/controller/dwc/pcie-fu740.c
@@ -260,6 +260,7 @@ static int fu740_pcie_host_init(struct dw_pcie_rp *pp)
 	ret = reset_control_deassert(afp->rst);
 	if (ret) {
 		dev_err(dev, "unable to deassert pcie_power_up_rst_n\n");
+		clk_disable_unprepare(afp->pcie_aux);
 		return ret;
 	}
 
-- 
2.34.1

