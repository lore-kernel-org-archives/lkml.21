Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410399;
	b=BYVe7Xbe5jic//romqsaJ/2+gGObshv/g41aZ2gVn+9FamFsTqeSmpk5M36roc/T+dsR
	 +l1vmjDT4DIjFpG/aEugRze11iYZUlWsr8e9suTbfLn5JLUV3pe/PnjyAV7+fox1/OWCA
	 RyYxgy1za+kOFm2A0J3rzcUkVNTW2dlZTupHSwPvHe137XZjofOH56pDp96hRTrC2dL09
	 WYpFnwweKJDhexJtHx+sh/kwcSM4eKYKXOyn96vta3VgaTzTP+XgSDANYuaujp1L9AdL3
	 9qK+Ewf4bOu0anJF8+wZP/H6UcKth32r2ANzMceHeiLYJWPSBlTMJvtsL0QX1LxTtHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
	b=gLLksu0z0tTK95sw5Q0d+kG3EFNO7X3oB61mPkKAq5nWkQkEHp3vlH5QzhvwNKxN7yXT
	 Yo2mNZr150H2l6KdBIToPR43e9WSnCJdixzSQncemuBbQMY/DQfk7RfoVx7AFmNJi1yju
	 yrr85+0xXSMdlMyzV8Q5ZK9X+ViadmW0kwyUJdU49EMNBLpt/HAviPQIiEptMKGMAAJJC
	 LYDziwG4usLr1Uu/Ghby4SyOfMenNFAAhZ5uliPLlrBiN117Xn4VCcWRfnD8lChmeA+hw
	 dgU2EUhAbHOrPgZy9fTgU3VbUYDLTm2nVZKGaW8Z8OfEBq8FCWQ545o1I3RWFRrYQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E76606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso14701375e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410397; x=1797015197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=dAB538MRbE4BAGEZYYD8kHUN7g5J9wIgnf5Eb/yg5oUFe+HbYq0ZGyE1e7kxDFvP/5
         LNE45m/2MadjKxrPoYYXBVhe4vn1g234iLHA1TjbBtFJlnRQrDev9EMYo7qJOfaubxll
         qBoVTc9BHVzSIP6zWKTGERbEcTVlJLgp/e0a1QqmmJKBKQOUg28Z1Q7SSEGANFGNikqG
         PQFQp87jxb/mIUNDVfcZRCKlOCq7uDoSwXY0X0XVSwdK7BWAUcm8qBfCHOrkOfb38LJf
         dZiOTdMzbm4prPFIWsbjAVtoXUQxMKy+lbj9nSzzIOlKAbZ06VFnzSNhbLCWpy+KEdzQ
         lSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410397; x=1797015197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=x6RNIeJKjsKt/AxQN6aNYwmi+bT2wMaeZ4B8Yp91bgAOlTfZOTqmYv1EkKj4Fp22qB
         g5JDop6mlMlq21lz0/lBNQilGaInpek7i/J3Ee8G1YOPUGiQhaoNOMQkHH4Dfg5k0rlK
         TqXPUp+2v7A2s8Mzq+u3U6XmnxSiBtVjrG87K53nigg4bwX5cnVSe2znPyXNwt08rARM
         ubPbNQJD0lXJdZXmjmWXf0FePlEgD2g7bUG/a+oMwl7uFXvHX8M6XwOSI6B6ahnp7GDW
         OYEp22GT3V/D4HqABjJn5aVD+/TLSsZiSCNP/X7gFUcEFziiIbKrVVlrWK7RnS799/J5
         OX5w==
X-Forwarded-Encrypted: i=1; AL+hErE5a83KoR40LUlrdN/BgXAYj53oYngmYQokBjrnG7NL9vrwGWmpr0E+nJk5yziFuUsrPNyAUIFiOwJqGlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vdy6ZOmdYQcB64hhW2ATZFJeHZ4/KolcrFNnMiRhQ0ITCCemQ
	+SEzAIleCaerbe489M/tW1eVTAVEaYDnL4DibHujrhd9rUxlMRDev6Ur
X-Gm-Gg: AZFdTZeGPkxkxhQFonxY1avcPXBMY7anMJHsc3X96RHd4NYSPYZnMWpeUKc5Gdupi7t
	ufV/TN9/bos3OVikG16kK2IbYNZeLn7SbjV5B8okEaR8yiHnGAhCdr9yp3PjBUik8NmxWhtVMTB
	V4VOhyqaDmH3zVYhml6KlQSqLIxxTd7LYoJ2fEOigzSoELjisEV7jkoGAoPJKtiy6PLEKoEclLV
	oGKfTRbFNboGSKeQ7Fx4u7LnrdIvC0+UtSRenlCHDhPYAGBIq2BTHi4T0a5k8nrU8McKVuEGTm3
	+IRf2ZseKUtms+DTOm2IzMTTC4t3xPrrAsfiONI8DRJKRec1JemZyeqxXas+2kKLPUGxDfv5p8M
	4Vk1M9YpHVm2sFdMWyLPRnCtVfabMP+L7kwlUXLYsrJ/kgqUGRBV64tDLEvIb3zt18E/LUwjE3K
	JbK2ZWRAMboPTkdV7akrRzC9cIv0pMRphPaOpR1wpHh9mFoB/cup+10ZBJzmqXPcnWvF4AGSCeU
	BIISyefDf9zvbyMXUGCrozAo1AENSvEF5Gf4mUehybg6PWVHW/gNmQ0nWkcaprQrWvD8HtVgeKB
	K+HrrbfqDE886XkYUwkeC6QrKC7Mie8wRAAVbxqQDWLA4Sx/FF2GFZvOjuDGOwHxb9rG9fI240J
	Otr80/xFjU7xCOoAWG7GIzOdk/wzdQ8zBadUWxTYNNExcVX9IpngvSw==
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr58964565e9.27.1796410397185;
        Fri, 04 Dec 2026 10:53:17 -0800 (PST)
Received: from varodek-gpd-pocket-4.tailae96b8.ts.net (mob-194-230-144-43.cgn.sunrise.net. [194.230.144.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm70336315e9.3.2026.12.04.10.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:53:16 -0800 (PST)
From: Vaibhav Gupta <vaibhavgupta40@gmail.com>
To: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <bjorn@helgaas.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Vaibhav Gupta <vaibhavgupta40@gmail.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] net/mlx5: Use generic power management
Date: Fri,  4 Dec 2026 19:52:52 +0100
Message-ID: <20261204185308.6819-1-vaibhavgupta40@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
References: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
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

Switch to the generic power management and remove the usage of legacy
(pci_driver) hooks.

Signed-off-by: Vaibhav Gupta <vaibhavgupta40@gmail.com>
---
v2: The patch itself is no different than v1. v2 because it has been
resigned and compile tested after rebasing it over linux-next-20261204
and torvalds-linux at commit 8dac6df92a2e.
---
 drivers/net/ethernet/mellanox/mlx5/core/main.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 0439fcfb9ce5..faa6f16fad9b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2209,8 +2209,9 @@ static void shutdown(struct pci_dev *pdev)
 	mlx5_pci_disable_device(dev);
 }
 
-static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
+static int mlx5_suspend(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	mlx5_unload_one(dev, true);
@@ -2218,13 +2219,16 @@ static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
 	return 0;
 }
 
-static int mlx5_resume(struct pci_dev *pdev)
+static int mlx5_resume(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	return mlx5_load_one(dev, false);
 }
 
+static DEFINE_SIMPLE_DEV_PM_OPS(mlx5_pm_ops, mlx5_suspend, mlx5_resume);
+
 static const struct pci_device_id mlx5_core_pci_table[] = {
 	{ PCI_VDEVICE(MELLANOX, PCI_DEVICE_ID_MELLANOX_CONNECTIB) },
 	{ PCI_VDEVICE(MELLANOX, 0x1012),
@@ -2286,8 +2290,7 @@ static struct pci_driver mlx5_core_driver = {
 	.id_table       = mlx5_core_pci_table,
 	.probe          = probe_one,
 	.remove         = remove_one,
-	.suspend        = mlx5_suspend,
-	.resume         = mlx5_resume,
+	.driver.pm      = pm_sleep_ptr(&mlx5_pm_ops),
 	.shutdown	= shutdown,
 	.err_handler	= &mlx5_err_handler,
 	.sriov_configure   = mlx5_core_sriov_configure,
-- 
2.56.1

