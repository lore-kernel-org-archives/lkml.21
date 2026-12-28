Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455224;
	b=B5jj2/lsbGwKgXgeXN25cMlz41S+QvnJZq2TP/iNxKsc1/HxCvSMA0EajttkKvx7isi9
	 kxcrC35WWdulWKZ7Bidl57S5JCO5fUM3TVwqGoG7cohTDfqA4UFdli31wBa/9FNfJ3xxw
	 G4sQSUdxl+Sn/EHpyGcGrtYK0s7Pux9vVTLx5MiKScqGrOnfqUK8W0yXn4A2Ipf6eZojb
	 OoB1/z9mXNHiT+37+dWQVo7RR0FC3kgnZsc9R6Gf6TEGCqI99hAQIF+LTASnK9fKnwzY9
	 KCyCigrZzD9gkhoNKLP8dsjNh2o+vweHhQZ61CFT4Y034hnvOxuieiYcyvLBtDjLlcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
	b=hfx9/vqk7ffCcT94UtbNomxz/cWoUXdXFotiSXAjbxIg7E1dhamZfVtEMc1xz48F9Tv9
	 Zo5vINk1iX9ZtYOM17zldJtkSmqiWHIfwh4IRxBrmO1OJDVwqBbp+RC+Hvm8elxlIIn81
	 M7wKmiUMIqXgAi/ZHjrsFQAaDl02AU/iSFR5FQja3A4ReHxWi64zeTQ1/6ZyyKgeE0znt
	 2kApDEiykTXHSgo5aJxqEjMpxVl5Fe4pXICio4bWulKB6iV/g2icot0xxJzqd+O7/N4NG
	 BtIS+P5G+jDKHv+pI3BTFQnCS7ILv2vA24NSi5FKDzj8ONt5B6ucKp0uDglXU+7JIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O45EPq68;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5109D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5109D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O45EPq68
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12398817eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455223; x=1799060023; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=O45EPq68+v6CGWsizM7bvlUaH8+qOTyFvD/5P6AWg83XVW9aNPqHXOOHbAT4Pfz2Cp
         hwo7OBoubYxq+2IEKTNgmM588QogaT406NUsRfRsdMhXWO2nmsUVRs5fNDIP+L53CyFw
         kVd7f+2BkpxvKgYhN0z9Y78ZEJlwojoBTaSSg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455223; x=1799060023;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=OVnr2Z1UCz85bfPsmKVoR5naYoIfxcbqga3yJDBen/HnWqdNNPjOjrDscT3R7hNU/6
         xoQsRpculMQCODIe2/jBAcpb2HvvHk9zgzjaMzqZQ/LRarbtyyQigyJF+9waN0D6cx/b
         SJTHfoxF4Z9KeuI0JlSt7rXaRy/JCI2/Z9u5AUs6BYAxEHiTNLzXrYGnyi+mBnhOwOCG
         YzEbA7DXwKjKSrYgy6ptwsVqrResW+5RrosCt57w1ebumQR2t4t8NkeWXX5CJqlWGINl
         hpUzWUN7pqdJzyOvtCd0xe96pvjqG8PLe7+m5CahwDw7bHb9U1q7Zs61S4Z2IepZqphx
         b1qA==
X-Forwarded-Encrypted: i=1; AL+hErFvkxpAvtbRwWIzW7pzolBgH+qB64q9SNSVaaTQh67CWC7x8InM6K3ImfWRop6PWGbWcKx/V0lCZ5mp3BQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQydpMiPJ+kBf/nhFk5l51kKkpcVNKI9La6eDggUAbyJciOxmq
	e2lRLOiVYzLAIzK0yjlnDmpVIm1iOaj3zi/0BACj/k4ZbYZSwB2xflN37P2dqtBEDA==
X-Gm-Gg: AZFdTZefj7MbIChPTQkUV9G2JqkA28zCKnJzA0U+h9jdoERiUxST4B32Y8bn41lmurU
	p/sWlmdmNOL025gzxVfTF1ijbcwGeExm/SmjKahOdHfj7kx5g1Tt1sGvmw/7LC19M9LkwkfvPLh
	nv8TU5hrmdOa4e1MNdTuBTR9PilIIBEZbOGkKTWWryQmoA7dM9YKL3JkZM3KKOPGL1t8qkJmABM
	6zxojxstNEK3WdkRJwhDF8wfuz82c0R+WYYwP+bLHHLn21aAQkgJmNjL+MS8uC7G/I4gGJumRd2
	B8aHoTE+SV/xcHtIThwjE1kmxZneEN8AKCFut9f3o3tsY7nq8dJ3p7EW9QI529MNkLvmTryOLnK
	6W3ads0XnQqVIuxNK4ZsiXzwEfjvi2zFrGtHEYNnzwH34WOtSgpAGeANN9ATFMaqimWyB1G9J6K
	XYTNGp+pLIznhOhDwDNFrZUY0P6gdP2NfhaDhNNHtIQF/YkER6/k1gLL+w2Y0AuKnToid+w/bkd
	5d1MiK41C9kGTGVMSMh5e5MdUuyuJrfxykk6xwqf34pDbdeFXRTTyELEm3Asa4TpMfXRJrvVgPf
	e4Pj20fcdhI6kMGKvRekcnhQ+hs6pDaMG1Fhi/SXM0QsKXH/VKMP6xqdNnA/ux6diUhmlJ9GrD/
	ynn9Qf6q9IDtct8QP1jXNKzSWpSfr884AfmM0hzdR
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr30031008eec.5.1798455223347;
        Mon, 28 Dec 2026 02:53:43 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:42 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix IRQ lock safety and enable
 wakeup
Date: Mon, 28 Dec 2026 18:53:17 +0800
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIAJ0/MmsC/yXNyw6CMBBG4Vchs3YSKAYvr2JYlPYXx8badOolI
 by7VZff5pyFFFmgdGwWyniKyj1WdJuG3MXGGSy+mkxrhs6YPU9bvpXAyQl4RuxZgyRWFH7ZAMa
 h7a0dYL3fUY2kjLO8f4PT+Lc+pitc+VZpXT+aQsP4ggAAAA==
X-Change-ID: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

This series enables PCIe wakeup on MediaTek Gen3 controllers and fixes
an IRQ locking bug exposed by it.

Patch 1 switches mtk_pcie_irq_save() and mtk_pcie_irq_restore() to
raw_spin_lock_irqsave() to fix a potential deadlock when holding
pcie->irq_lock with local CPU interrupts enabled.

Patch 2 sets IRQCHIP_SKIP_SET_WAKE on the MSI and INTx irqchips so
enable_irq_wake() succeeds instead of returning -ENXIO.

---
Fei Shao (2):
      PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ save/restore
      PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system

 drivers/pci/controller/pcie-mediatek-gen3.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7

