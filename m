Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267312;
	b=rkD8OoPip0qOnZpP63159abmjonF3hGPhiIIQOeAZ0CyMaWV0+YWyxdsxzbs26jwoPhT
	 vjfmjR+Su5Vy0cxyDgxhmUsgeOmlx1QzhIpty0/ZMTwZqU6hLt/j7v2I4eNWcv4NU3Oic
	 +Di1GMYhQb3UNa3hAf8SjKBFWYV+4f+MCiVL2IrJdyS/5LpB/F/kCmdSpLg/11yzPngCG
	 XYe2c/VcFtVafQ3fs9Re7rnUR3ZSFISJAVPU7ngPus290I6qshfKOLSWFz/w3Gx749dSc
	 dIsbEd9q79sGRsRm47YjGYekg926YBsnd8tr6oGS27KYtfdfYEMbw507GRIUawk4OLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267312;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kOsKEHOZ5/HVxgPL95BCeLUItLQr/t+pYgD10cZ/E2g=;
	b=EvHDWvoFLPvmghOktMhys5wYQt1Qp8qTHUAgaYTUA/63rvcwmTeA5HnwTBXjPPxs3ebW
	 njhtg3CFDXsITu6OadKJ20FnO0u9JTwBUTquQYTPKLm02NxqOollZoXmvDAOyfqeUegYL
	 +D9AA1YSVa/46q6kzpXyp1WR0B9jG1ZmMFYzw8QzBV9xU1/9J82GJPJPafV2dD1ZZL8+1
	 8Du1pysaryap9lNRfChAEFmQ4r+PylqU0p6r3IZII+hptefHYrVEkPMhk1S1G9MLwReK4
	 JUoTJOw2McQirmdF9TscW8bjP9Ilae4XO/dlZ0sjBwJjpPfLL7kEMPg5cgJ8SQSq81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7B060A260F;
	Thu,  3 Dec 2026 03:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7B060A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 11:08:25 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 3 Dec 2026 11:08:25 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Thu, 3 Dec 2026 11:07:31 +0800
Subject: [PATCH v3 06/10] i3c: mipi-i3c-hci: Split the core IRQ handling
 into its own function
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
Message-ID: <20261203-b4-i3c-hci-ast2700-v3-6-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	<joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Philipp Zabel
	<p.zabel@pengutronix.de>, Miquel Raynal <miquel.raynal@bootlin.com>, "Ryan
 Chen" <ryan_chen@aspeedtech.com>
CC: <tbevis@amazon.com>, <linux-i3c@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>, Billy Tsai
	<billy_tsai@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796267304; l=2691;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=ImhOFz3or6fcO3DnK8jsU3afy4i3/lEnTnkly0zua2k=;
 b=iGefMDedmCNyyi1RbRZIqG2BbNifruwEAgT0J3wKd8mZpaMMMSaZpvUjwSZmJwsqvZMGKZf1y
 FJv1XVgGAZnD7fdE7aABc8RvjRoookICChwexIqIWQr5rDrUyTX8hLN
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=

i3c_hci_irq_handler() takes the per-device lock, checks irq_inactive to
rule out a shared IRQ meant for a different device, then services
INTR_STATUS. A controller whose interrupts route through a
vendor-specific summary register instead needs that same INTR_STATUS
handling from its own handler, which has already taken the lock and
identified the interrupt as its own through the summary register, not
through irq_inactive or IRQ sharing.

Split the INTR_STATUS handling into i3c_hci_core_irq(), callable with
the lock already held, and have i3c_hci_irq_handler() do the locking,
the irq_inactive check, and the per-I/O-mode dispatch around a call to
it exactly as before.

Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
 drivers/i3c/master/mipi-i3c-hci/core.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index da77384e985c..3aa1c445cbf2 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -826,22 +826,12 @@ static const struct i3c_master_controller_ops i3c_hci_ops = {
 	.set_dev_nack_retry	= i3c_hci_set_dev_nack_retry,
 };
 
-static irqreturn_t i3c_hci_irq_handler(int irq, void *dev_id)
+static irqreturn_t i3c_hci_core_irq(struct i3c_hci *hci)
+__must_hold(&hci->lock)
 {
-	struct i3c_hci *hci = dev_id;
 	irqreturn_t result = IRQ_NONE;
 	u32 val;
 
-	guard(spinlock)(&hci->lock);
-
-	/*
-	 * The IRQ can be shared, so the handler may be called when the IRQ is
-	 * due to a different device. That could happen when runtime suspended,
-	 * so exit immediately if IRQs are not expected for this device.
-	 */
-	if (hci->irq_inactive)
-		return IRQ_NONE;
-
 	val = reg_read(INTR_STATUS);
 	reg_write(INTR_STATUS, val);
 	dev_dbg(&hci->master.dev, "INTR_STATUS %#x", val);
@@ -864,6 +854,26 @@ static irqreturn_t i3c_hci_irq_handler(int irq, void *dev_id)
 		dev_warn_once(&hci->master.dev,
 			      "unexpected INTR_STATUS %#x\n", val);
 
+	return result;
+}
+
+static irqreturn_t i3c_hci_irq_handler(int irq, void *dev_id)
+{
+	irqreturn_t result = IRQ_NONE;
+	struct i3c_hci *hci = dev_id;
+
+	guard(spinlock)(&hci->lock);
+
+	/*
+	 * The IRQ can be shared, so the handler may be called when the IRQ is
+	 * due to a different device. That could happen when runtime suspended,
+	 * so exit immediately if IRQs are not expected for this device.
+	 */
+	if (hci->irq_inactive)
+		return IRQ_NONE;
+
+	result = i3c_hci_core_irq(hci);
+
 	if (hci->io->irq_handler(hci))
 		result = IRQ_HANDLED;
 

-- 
2.34.1

