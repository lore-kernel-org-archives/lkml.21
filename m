Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309489;
	b=FMFXwI5g/hLmCeWjTcbIh1WHMHz2uzq6wOEWeDAUCvmLybVYMaslpdHNXhJDntV6OsxB
	 BC2fkG01XTO9wH3Go2VPhj48Z6bZRKlIsP4FBGrEvAXwE67q1BsGnQ6UjEkLnPAsbuVc0
	 09Gp6anZnxo0e1pOli8G6BOH60SVO2W5JL3kIahxXqTrfzMUUkEv+GJxIVz/gOVvkboII
	 6XKzhMWZUnbJkJ1YWOnI94cChAaNq/r/7ccIyu1l9kBz+ssBuVv6jgqUe9IZfd3BNdPLW
	 /cfZZGI4zc9N5iLm5nmMHvaxRZMC2ajCRomVo+M3vooar5BlT2oM/xZWCGSeO3Avlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
	b=dLuqJXuRKw9AaSGu7nx43TkkNPW8NNM+W5iIRyyKv7QjjXlam6t3CsxJef/A7PsjULRH
	 i95NF5T0km2H5SaEY0KYW5VD8SH9HYWCHoxl7njRcB6fiypiTwejBtRFz5uGX94DEjhl+
	 RWof6qC8Fep3iFcpgnCMPxFQqSdj0ugq+hoxtM3QYx75Cs/jQRmLiaRGPT1zGS9PEGzDb
	 dBUO864w6sY5PX88fnMoY6UJxWV4Yfv0TjQrm2dnVkAO8lZId3RK998b8STwDt/3MubOo
	 kTRpxTswuYN/R4UR/JK25p/AT8YmVFNKeHdzksRPLSquq8ot2Bhbm/Td5zHawD7mi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE7C606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE7C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9835518b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309488; x=1796914288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=jGZplFIXGZDL5JdS+uZoiSgoEIhC86lpCyk/zlDRk/kE/VJYUd9algMvIqZAiDiBX8
         hJJLceBT7htLbZV17bsFNoO2zfHARmdUgLptpQttdEqVh1FBEj1BbbJ/iHdH+r9Q/yrO
         KnOtuLVvJAvk5WAj+2LglXKjvhAD+KMRa9ECUPPMvZuYg3DEAoXIlfK6g+A0x2QcGEcf
         qiJN2OrRQK2wgLc7aVc0o4KFnehbrV0m7cSzyow6332CehHhKS90ahnBJcWc8tTm7Mwr
         oxgCYqLOW6IRFaclZFQUSfba8PrHJO6czOC9oFObWkWKDssHFIMbVQKZpY/u/SEN3bFD
         RoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309488; x=1796914288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=nwUehw9iiau50dcYNvDEhFz+hZk8tagZOJ752E44J3CjWcmNfBrkq1j9LB3RR0u393
         9+m5CX1/3OBuhTQFRvfb4BUZ/bG+LsIEhml8WmsEdkMvcW1btla4pCdDJPrsjb0VLsym
         DSqeIthChvGXafhyLt23c8zqRFlYTkapqINaIscRz3tf4YEYf4ICHSn2f6iTHMwGxHp9
         hkemZKUY33RXY2zK++odUKT/yH9apw+ZtHDtxt5C9fOOb8YX1u+M51ZDDZltNaoZofqz
         bKomCM6w1N4F031/3cLGrOvPD/9ynSsrftJzB2cHjnyAcdiP2kR6myS22zM8DqV1eGCN
         Rc+w==
X-Forwarded-Encrypted: i=1; AL+hErGk0xU2IxHgCr5/Ho6yrUmQ3UsO/peV4a6O7JhPuWFSSOAsQFaaGFSAzo+S/v1kEcsDPu9aJxRhs/T/7MA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ji0pH0yfdxi7FnBFpQMjE9Z+kQ6bTDZWn9quWYVrrrChWRn4v
	BhRsl4oB+8/wD3ybyv80wZPcMsOy16AG/RlMp7y034FA1Ef+BgJx1mU=
X-Gm-Gg: AZFdTZfC1yiEkXUe8sgLiUks3i0ru9+EFstqWNlXKjS/sD7nE6tijS2vDW1mxWkO0CT
	QjXToeHm7pRNC2X9mINEGAcpHB2JgcCAXU6Z+ImSnNvf0qSnUSbTt/a1My42J3xexZoLJuBZCTh
	LFDtP+Wd1wVliUJTfSifPlALmx5V7Wi7Ezvu1aYLo8XCrPGgZlAad6ilYJuMaqhmACdoml9xE7P
	xbiNLXrvIpH7faO8cJ22gAQNLhW0aGskuqQpAYE+dEfpcc2vb9UgYTUq1qvfl2JUorlpmiSYhU9
	4dGfr+BsIz7zEWopYdU6jKShcTb3ZU0Pre3gYQJVtxgDGR8G+zXBU9Zz9TF8u/DtSUIjwGBI9o3
	xYP/j6U7kbl0VDxHYautmKyxSBscPU0MQgCBLjhDbrL7ab+QhUCxJIH9H2urYQ3UE8K02vLnrO6
	hqREohhhYpDPxQeRobJkEcn5kZMP3GM62d6ngkcEBpTm/8p29DrgjxlcMKt1/mCNeTZ4MnH3qsm
	/fbbHa6kJ5Rjli6eZunee/9TVvh+5RrXNYuyhDU42Sol4jzaFkWpN63vhvLV5aPvOGh8hKitxoP
	hhWcYBVLBkF/RVvpxODEBAuimwxHhbYxc6Sjk7FC2RTsI83h8qQwlh09GhWw7aUiIkFm
X-Received: by 2002:a05:6a00:8a09:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8dc926f339cmr2077633b3a.10.1796309487677;
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm18114545b3a.20.2026.12.03.06.51.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: mt7621: Release port reset controls on host registration failure
Date: Thu,  3 Dec 2026 22:51:20 +0800
Message-ID: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
error from mt7621_pcie_register_host() without releasing the reset
controls for the ports on pcie->ports. A subsequent probe can then
fail to acquire those controls.

Use the existing remove_resets path on host registration failure to
release the controls and return the original error.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Drop the change to the device tree parsing error path, as requested
  by Sergio Paracuellos.

v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.com/
Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com/

 drivers/pci/controller/pcie-mt7621.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..9ee0961ef050 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
