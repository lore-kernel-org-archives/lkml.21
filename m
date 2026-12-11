Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961722;
	b=cDZrw0Kco/de9sTOY58qnkqhNn83tkL//BRz4WcjMJ6HnxqB6G5dAjAb9trHM4vUnwdi
	 e3rFjcQWUJ3PRynGo5QWZ3hECZQ2py977qx7Z8ajrNVhWhxardPa3MEgul//KuNbJc6xg
	 0DaVXpvkYd3jEW3xtAxRU1kzYM47sNaY6n6T/aSPP1JwOBlLoEJ5LQ/eEcgm/cvcE2ggh
	 +6xSfy+JoYtSGIQ9wrF1AeFTekCTor2CgUVkTycv1bynBCdlce6ZmelzjDpMluhJT99J7
	 IQJxRUKl4vRj99tlzaRzFCnly9RMJ6jiDAI4afft26xEd112jrTOJwLJs5kRQiG8I5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961722;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lJW9yOcVSrUjsNu27TEBU2k027h5Nk9uulhx4jYly7o=;
	b=wnwLC5wfGFsG0CNncvfaabJHNj7ZsxjiM8FfsB9AHqfhXqJaRBv7gM9Ht88kkIrvR/XU
	 Aut5gdQZhjovKLJB3Wm1vDgQ/pWfpVg2GntPtuLd/WyLrqvbvMDRiqnFl6O4Mw6KpVbiM
	 IQrVbT6deaGF48lA7Pk9aqTIDJmpJvH1yxfVQgw8Ak9e1ED73UL0IZKogzHJm88AxHq6s
	 eY9YNFfVpJ8D345Minn/Aq+tpGhC3gmMKiunBaRtI7AKE7EjoSvVAKqCyP+Gbu4LFOG+K
	 LRUL+INKWXM5Cep8LPQ/qwBeZ2GsrrLfakhQBmPMHrs4X5U2FATEZY2wlIf0RVxnB8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kjt3T+Kn;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FA1606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FA1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kjt3T+Kn
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lJW9yOcVSrUjsNu27TEBU2k027h5Nk9uulhx4jYly7o=;
	b=kjt3T+KnUPuPPUinYEjxDx2PmcKvaoS66U5BoNcE8I2BHiIXRtGHjpHU5jeZTGnJvbSKGMQsL
	KYmrqdadAq3BaFRtow7zS0yUhLHw/SHB5eKFyAVCcLvi8ttOrxaN6I4/NVnEsP/cqT15077VT20
	SBFiEiWzy2epQbrQSgRRt7s=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jlwpH3Bhlz1K9Bp;
	Fri, 11 Dec 2026 12:00:23 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id 899454055B;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:48 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 1/2] irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
Date: Fri, 11 Dec 2026 12:01:40 +0800
Message-ID: <20261211040141.213-2-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
In-Reply-To: <20261211040141.213-1-yuzenghui@huawei.com>
References: <20261211040141.213-1-yuzenghui@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq500014.china.huawei.com (7.152.184.187)

Move GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE() from KVM to arm-gic-v5.h
so that they can be shared by both the host and KVM code.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 arch/arm64/kvm/vgic/vgic-v5-tables.c | 4 ----
 include/linux/irqchip/arm-gic-v5.h   | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-v5-tables.c
index 8f72704209b0..e82ee8d7f556 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
 
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks of
  * the VMTE (0-based). We call this a section here in an attempt to simplify the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 34e22e7d4a4c..734a106c23ab 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,10 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
 
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
-- 
2.33.0

