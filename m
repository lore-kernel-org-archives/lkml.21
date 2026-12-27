Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=D1VLScPbnAYHmFgm8e7ijuxgVNjqA+ZGDus65m2Z3Abr9mwvkPO39whRfVtvfrP2oqPf
	 jfyuebGFK15bxkWg2GPfCCzJ7Ly7dosvJDjgp+ZKNuRTfQskJ18SshjQFLUNK3a5MpTSc
	 QAdYEUycmw6Hf73IZXLi3/uYWbl7A7T+RzDk2OLZtXkwMzCiOO0A6/xlsTlelhySwPj7c
	 hA4nwO9cASyHfWX/R47KrpxuT1Fxk0KEPBJRUSLoe43idJnW9MGHZuktZvUNkrn2Yxpty
	 rV33/AuQuNOisIvUfWcIU8f7ySxinAhUYZw3GheqTvSOD98zk7+Bbmng5fT8FhkuE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
	b=2EK64o6UvbB6BrkxeLHSr0vfWI8igac4mVg9UzCVvfbNqyw7gdYAKL1C754GxbKUfTi2
	 BlS3pIoUgOY2kUPJG2zaKEEObBKPjBfgjLcQ6c4xIRez1OtXUIyk6E/UROn2zDEnER107
	 IxCw0AZ1ZCm5pYAsswT51gM4foE06NRFHWpfI+Kh7XjVc6mkS108G1jWJXKByZTaKBzKU
	 EmUk/YSKF+fUkwgeOytcchVzdUG7qHjKGKSh7yTQXpNkQTDRhRhVD72GhArn1bFO9AFYW
	 VrzkqOiYfNNle1cSLY933o3Mncop3gVmJ9kk8dlhMWb+3ptw/tvDLPiD4hWR/zV3FFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828CC606A6B9
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828CC606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1707008f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411629; x=1799016429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=mwatwuttWe52sYMvO8k+XfWiSSE65+Nv8QC5YPLvPXHC9OjwY7dFq7Tk4nP4/80Zxy
         DgPraBWEFgmvuJyP1CI8YYrz5wy7Z+DSem/nHAvx/6rSG8pqWPreu/nRwArnf/oTMhR1
         Oq+XVw/sGshd8lQ/LIoem0+0erB3sl/PArDDjsOuBzGccgpwdVSdno2iTWsCc9KQPIYv
         O8kzWO2W/krKrvzb3ItjocrfzjJgM+jgVaNbhiHjRfIJlvvo6n1g8GjOMRjjEdeZyrYX
         Qu8fIpQ3QQ/6/f/ZAVC1VHxy3GQ6nojvuR5j86hce5Kr2Sir/rQO6pKYyUJU6dCqDWZ6
         Acrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411629; x=1799016429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=Bw1+yPJD+19jzbtWjrxnk2zjTGCVfygubfBiG4GizSGuoGmAbeZeTe+V3FUPmascx7
         ErRsF4WNHemJUAFQmN3VE56n+kD/jea5XJlrsi5YLDRn6t/AZGPC/jg4CA+agf8+wYkN
         tCvRUhsktqz0aFjj/kisenydOWKwLe67tD/ZFGUTdXy9SKp36WaLpqS1u5NM2GCibTHS
         zC2bE6ncJwO+o4Xu4Nvb0/eqI/al1Hp7v7vt1ZZEGswcE/8hoYZCQEkb86eejCZCsKWI
         x/vZ0kNtyi9KWaYZysvi/dNPGudLfzhXGyLHZ8BRMPSKebj6FXzsHf5Exe9fNMtnGO5A
         crGw==
X-Forwarded-Encrypted: i=1; AL+hErF3Rz7GOaidO43kc/MMAEPVi0dB1HbdeTSM0MjMT5kufmLu8Qd1WqT3yEbZaBM/m7wyeXtHEFwn+W8YSVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP2pEmps6wgtr3owDx5H651lIB/mYqMhanrOd0/O11b6ZenURy
	6hAeg3hhGo29amR2CLq6ez+uebJX+cHvkHwu6+v0KazcIe3QAVp4UXPB
X-Gm-Gg: AZFdTZfQoJibEUKXKfzv2XKxFwa93w6W7mNcdnxY99LuUQt0CIQWWkJDO/CLLmrgNEo
	zA4On4VbvqMTF9zliMVuheQ7rj2IADPAJLLSEUnpFZEh8IVt0xv5CtsyI1em3WWMfZ86vHpfHnS
	SCOB3bOTb215/PzWs2D+ZoR5PpM7vmX8k0jTPtpZsP7WVwKgV5g0isLsogz/rYbPqUtCbrX+/c7
	xpWMUZkEYqqFUdWXaT+23jukNc523rOk6hh5pxYf3IkEIL2rCo47lT0UszhhOSZlaH/sHzJGnNC
	5WyGhIUXAU6gSUcRRrPNpCuTfWjko9tgH2lByRVVEpECGIQDe7tq5/wcmgt8ryeGZh6Vd5LXhKK
	y34aFOcQ87TSyDF5mFuWhOsBV+E9to0Afengay/Aa/nX0oE5vcLG8NMQHLU9cVAAqiW+7KRfOhX
	kPDdyo3XiXljrU14r4M3Ps76vR35QXaUNVU4jJ6wMmgnIPY+CpBp7pdIp5tEC5Dx0lcorWJOJb6
	Obd4G/1r+j47krCfKcE/oNASpP+5vEMnZu2SeFOO+3QHKtxQ2SNHjh1Q/BCgZKeplYaBZR8/DSj
	ZgIkWQJ04Xzhmx3lee404+jxmdyWS7Cw1pIPvuEH39lX60vL1pzqTDxH2LxlxmWSK8QrXhgW+QS
	wSIe5cDQ4/a9KsFul2kqCU2c5evw+75cvD+IirlVaq3wM/jOpu1+DkOh8IzXMq/f1qDSYKav4Xc
	GSxbaWck4Nf1nblus8nU0rXWTSE9tJLg==
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr267554845e9.1.1798411628982;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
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
Subject: [PATCH 5/7] PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
Date: Sun, 27 Dec 2026 22:46:56 +0000
Message-ID: <20261227224658.152862-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The HW manual states that no transaction may be initiated from the AXI
side while PCI_RC_PCSTAT1.STATE_VC0_NEGOTIATION_PENDING is set, and that
software has to check that both this bit and DL_Down Status are 0 before
using the link.

The driver only waits for DL_Down Status to clear before it starts
issuing config requests. Wait for VC0 flow control initialization to
complete as well.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 551206bbb153..0a2aa710fdb1 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -103,6 +103,7 @@
 
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
+#define RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING	BIT(1)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
 
 #define RZG3S_PCI_PCCTRL2			0x410
@@ -1517,9 +1518,15 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto teardown_irqdomain;
 
-	/* Wait for link up */
+	/*
+	 * According to the RZ/G3S HW manual (Rev.1.10, section 34.3.1.35 PCIe
+	 * Core Status 1 Registers) no transaction must be initiated from the
+	 * AXI side until the RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING and
+	 * RZG3S_PCI_PCSTAT1_DL_DOWN_STS bits are cleared.
+	 */
 	ret = readl_poll_timeout(host->axi + RZG3S_PCI_PCSTAT1, val,
-				 !(val & RZG3S_PCI_PCSTAT1_DL_DOWN_STS),
+				 !(val & (RZG3S_PCI_PCSTAT1_DL_DOWN_STS |
+					  RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING)),
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI,
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI *
 				 PCIE_LINK_WAIT_MAX_RETRIES);
-- 
2.56.1

