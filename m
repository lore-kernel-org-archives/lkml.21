Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135456;
	b=x28xxDjxt4vXCtig9+PFTKGsSmKXmnlXM4BLmsRrFXB3LJ0Kzmt1j6WFqSDCAd5Ov3XD
	 o+0aEBiElsu6khrQbBffrG/Wh6t+4OhLNqRoMuqthdiKHlJ4c/NfGXl+BtXGTgkSO2IdZ
	 O9R2Ztkr6EVNabQv0uXVpSMuT2OqOaM2psl+ULAIorARfrVqL5m7pO3qhoHX1RuvjQc41
	 V1IjRccEM7RZPUbTL4Xat4BMOhlNnrdv7BuV6Kk4MmG/yNZWW6roTs0R5l4hxbJpbEnU+
	 upeIp8fpQ+TzAvJDw+fxOSV3SDT8jClJ2h/X/UrdkGKsgcAHsLJ4TNZ5lEWHAj7M+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:X-Google-Original-Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=;
	b=hApf+HzPHQCuEGb2Rqlz2s0TAokh/A6WeVkGXek+ehCPOtc9FSJvqhpZlEa22it2QGEr
	 c0sHnXXMZWK6b6SVaF9xoNV1Diz1AWSmtLAFQ/HFKduymYHzeYALUnYlxBqLG9uWi2GCg
	 UX4zAauY6452VVeTARdnsLo8vdiO3h/skm2Hi0fMTamWprhylViHb0kr+74rYghKE0nRs
	 T1UzBqgavHMxCKD34q2dqi/LPGzkYxISbFgtQt+IilMonNCOISGR+R0t5YBTalqWWlrFq
	 2I+SCxvpCpWnaVjVUoCc8IUCyBgLBi2DANvidSp7OSVl68ZY7t6TLcnHX9U3ckF3U9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgyZ3xz2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95724606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95724606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgyZ3xz2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so4688217eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135455; x=1798740255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:subject:cc:to
         :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=;
        b=GgyZ3xz2fVgBWAaR72Nfc6ffKqa61mRW/I1a3K3gNMmBxIoBL9wqnjABrt8jbPpOZe
         QVYigIpV7eWzqxyBSqzBusrYlwHaQ3dCq1l/hikIGjavTPX5Hs/yF6XpfIoOuku0yAJH
         8YgX7vn8vIi/hlfeCBMCcZskFvP6RfV84MhbJ4wH6NalkU1hxXCeuWjZ4/ZXBohtowJn
         XlKIhrBhpGlvk4RI+zPp9/ySEl4cbLZJLikZhbCs9ESjLou6veC5n+ZxO4BdyTpNpHQf
         aIzQE2h/hvGMJgs7AYYR0ptIuvKaCKPnlKvECACSlT2mjYB9v11LiinDJ+JKP4U0vYMf
         SRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135455; x=1798740255;
        h=content-transfer-encoding:mime-version:message-id:subject:cc:to
         :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=;
        b=vfPs6TDTRD1pZLWJ/ipyoxfzsxzh964TqRQb8ZOiorKHR5+c8MonNbkgGB9CqnTKVQ
         K9nka7bypjzB3V8aYrf+17UQzAKfopfzM16oUH8AaqJiHYERb1WEvQo3NNP6z5v2VMAS
         RQz7J1QBXL+GF8FuqsGsxJ9iMkPmxRS05AVwLese4G8CzVlZpmSbv/M4EsB6AEN0HChb
         U7pEMv3cACN5rBwdS7pS9GoDpgWMtAT5RJ8ZY7n0xCWNVV+3TUC1RAKYRGJfBVSvHlA6
         0w+IoR2w+yJA70xu1SbY3xwfY2BOrJJ39GxupDsW/IsMnYGCIuijPr9EmyN1iHtPd0Xv
         TSww==
X-Forwarded-Encrypted: i=1; AL+hErFOyw/6LkCnegEdNUQ9htiRgw6xHax5Wb5MEjZMz5YMF88klwhU55ZUR8piEYpFTprgNIqYNTfF/ho9dzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+GTo+5KUvDxak+HAQ91fov+s/x5qCvx/UKC7Mp8vecP6SXQ8
	ubhf8IsYThXa5bDC3+SmMh1UVhuSNzo9BnzE0taLAaeusk/Ll4uo2mnH
X-Gm-Gg: AZFdTZeIxLBdWU6PsiAcCGIVsKrjRciScAr6xgTNQjAhNT4LiHk/YWZLkCvgU5f0A+K
	nXXiP3iV1YImb/YpScoie4SZvQq1A6l2dwf5VviyPoWzMvhSpZWK9DxXNcwe3NCFRjdYIZvzPKt
	lEh2w+vWAvYwbvWXDbNsfR6GesUhVxXEwfHz3ofgQAs4t/l4lOy8ZnWaYdv1zYvFu0Qjkdfc8LL
	e9bgG/zPBFf81LJHACCqYgXTv5B6or45NfeQ/gBi8QbnNjeR19Er+JtV7ilQbzJKDNtGvv6rBKG
	FSHAjs01glaG/CHlWCnpCPgTHiRKWVylpJK6b2TFedDZkR2qp8WqCVg1YV9dBap8rT7TioMGcSk
	7tnTN1y0dDfj5REXu++Wxwx6vz3frrb0x0mkP9qVs+5pER2+ZM0HQohlbDjzPx7nPvceXmKYli4
	vojOVN46DmUX7XvHAYxaOXfiQwKG4ldzexxrft17GniKu+H+Aa3tTO8oruatgx0LbqrarDOPkjc
	i1ftmpsYC57v5pNdqZ/SxI7IleYuEmQTJj46IGkXkla1cZRYoZQbXuFLHoslzZFI6TsTSAFTy1R
	qN3n8WI28Ed9xvbxM/smMJVd+zPFU/tRJKj9t3wH7xkpkqgBQdUOrpSeTw==
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr11823441eec.0.1798135454431;
        Thu, 24 Dec 2026 10:04:14 -0800 (PST)
Received: from dev-F15.. ([103.249.233.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm52040840eec.21.2026.12.24.10.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:04:13 -0800 (PST)
Date: Thu, 24 Dec 2026 10:04:13 -0800 (PST)
X-Google-Original-Date: Sun, 24 Jan 2027 23:33:41 +0530
From: Vasudev Kesharwani <kesharwanivasudev@gmail.com>
To: Andrea della Porta <andrea.porta@suse.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vasudev Kesharwani <kesharwanivasudev@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Phil Elwell <phil@raspberrypi.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] misc: rp1: Add irq_set_affinity support
Message-Id: <20270124180341.20193-1-kesharwanivasudev@gmail.com>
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

rp1_irq_chip does not implement .irq_set_affinity, so the affinity of
any RP1 interrupt (Ethernet, USB, GPIO, ...) cannot be changed. Writing
to /proc/irq/N/smp_affinity fails with -EPERM and irqbalance cannot
spread the interrupts, leaving them all on the CPU they started on.

Each RP1 interrupt is backed by its own PCIe MSI-X vector, whose parent
interrupt controller already supports changing affinity. Forward the
request to that vector, the same way rp1_mask_irq() and
rp1_unmask_irq() forward mask and unmask, and copy the parent's
effective affinity so that it reflects the CPU actually chosen rather
than the requested mask.

Tested with a mainline v7.4-rc7 kernel on a Raspberry Pi 5 (BCM2712
D0), using the Ethernet interrupt (RP1 hwirq 6). Without this patch,
writing to /proc/irq/<eth0>/smp_affinity fails and
effective_affinity_list is empty. With it, the write succeeds,
effective_affinity_list reports the CPU actually targeted, and under
traffic the interrupt count increases only on the selected CPU for
each of CPU0-CPU3.

The Raspberry Pi downstream kernel already supports this.

Signed-off-by: Vasudev Kesharwani <kesharwanivasudev@gmail.com>
---
 drivers/misc/rp1/rp1_pci.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/misc/rp1/rp1_pci.c b/drivers/misc/rp1/rp1_pci.c
index 196393730038..6a0bfa2e4e47 100644
--- a/drivers/misc/rp1/rp1_pci.c
+++ b/drivers/misc/rp1/rp1_pci.c
@@ -90,11 +90,30 @@ static int rp1_irq_set_type(struct irq_data *irqd, unsigned int type)
 	return 0;
 }
 
+static int rp1_irq_set_affinity(struct irq_data *irqd,
+				const struct cpumask *dest, bool force)
+{
+	struct rp1_dev *rp1 = irqd->domain->host_data;
+	struct irq_data *pcie_irqd = rp1->pcie_irqds[irqd->hwirq];
+	int ret;
+
+	if (!pcie_irqd || !pcie_irqd->chip->irq_set_affinity)
+		return -EINVAL;
+
+	ret = pcie_irqd->chip->irq_set_affinity(pcie_irqd, dest, force);
+	if (ret < 0)
+		return ret;
+
+	irq_data_update_effective_affinity(irqd, irq_data_get_effective_affinity_mask(pcie_irqd));
+	return IRQ_SET_MASK_OK_DONE;
+}
+
 static struct irq_chip rp1_irq_chip = {
 	.name		= "rp1_irq_chip",
 	.irq_mask	= rp1_mask_irq,
 	.irq_unmask	= rp1_unmask_irq,
 	.irq_set_type	= rp1_irq_set_type,
+	.irq_set_affinity	= rp1_irq_set_affinity,
 };
 
 static void rp1_chained_handle_irq(struct irq_desc *desc)
-- 
2.34.1

