Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267313;
	b=cDD2thQi3j8BDHhDFPsGGoOn0S+GO8cMUcwB7bZTeIkgYTBOqYeWXnHfi+ifP2z4K5q1
	 K+kOYwcHH4PkhdykeZ4fdPDQmfXoKjwTDI4G/FlghzpF2Z1uHWC3SEj2zbwML7v2OrakV
	 k14w11vojO9SpkG8O0FehWgcaghbBkhr6K9KpWqalfsnR5xhxfy1EBxgXfieVIytNIMMV
	 9poHwvTD/o/c1x+1pIjZMgFYOb+I6tbhwN2KAwMoeY/Rsm3qZQKz0YEtSkls837bxUohV
	 m8mjaOQ10lrGqoCQCRQTj90QpXXVV68otywHV9nA2ZWMGKs27MrPN0martzZHG1XyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267313;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gGE776pdSVgZL9xFNmqiSU8hsdKsO+Ie5YrUzDjeLXI=;
	b=BErGdS9Wfpru/H7a3K3GG+8IdlvBAJZIRG7mpRvdyQHe0eHTvT7FFCjURe3+j5O/CHda
	 3qc2HWm/bwaprsL8o1Fism0vROW6safQ0OlcTynWrelKCIUzvjLEf+71z1IoZ6KYTpuCw
	 C3s5e+IWIDhykU2Lj0bAx02DHy1HfHBgtIjm0x/1dH69AImygwB63273meWqLcNAZXnZw
	 yVLIlRhZh+kgIxs6tigqWjgRm8BYfDwy0dyoAIhtUWRUZ5e/6gKrieuFhzg5DhvJ9RanW
	 zuWXGerQeThO0piK5oZ3euVUNS+w3av5bhJfEJE76Dmi/4EBgTesPw3Hi6lbrYvyIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B41C606A6BD;
	Thu,  3 Dec 2026 03:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B41C606A6BD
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
Date: Thu, 3 Dec 2026 11:07:33 +0800
Subject: [PATCH v3 08/10] i3c: mipi-i3c-hci: Program AST2700 IBI
 termination threshold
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
Message-ID: <20261203-b4-i3c-hci-ast2700-v3-8-e8b9553560ed@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796267304; l=6301;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=Fm3Z3kW35p0pw+ZcFsvDhBe4u3/vXhTe0ChnH/iLIGM=;
 b=DzhwxNns0YEneuBPw7XetaTSEchxmsQbW00gd6U5SHmvLs7ah7qaHbdym7kxfHj6qarSFz6EC
 CB498REu2PHCbuxQr/eWKRer4tZUTv8LjcFlh7nDZ5s3aS9LKzzkjz8
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=

For an IBI with payload, it's normally the device that decides when to
stop sending payload bytes. A misbehaving device that never terminates
can leave the controller stuck waiting on the transfer. AST2700 has an
in-house IBI payload length threshold that, once enabled, forces
termination once the received payload reaches it.

When payload IBIs are requested, grow the AST2700 termination threshold
to at least the requested payload length and enable termination on that
value. The register is controller-wide while IBI requests for different
devices can run in parallel, so the update is serialized under the
controller lock. A controller reset clears the register, so keep the
grown length in the vendor data and reprogram it whenever the controller
is reset and restored, such as after DMA error recovery. Gate this
behind HCI_QUIRK_IBI_PAYLOAD_THLD; controllers without the quirk keep
the existing behavior.

Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
 drivers/i3c/master/mipi-i3c-hci/aspeed.c | 39 ++++++++++++++++++++++++++++++++
 drivers/i3c/master/mipi-i3c-hci/aspeed.h |  6 +++++
 drivers/i3c/master/mipi-i3c-hci/core.c   | 20 ++++++++++++----
 3 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/aspeed.c b/drivers/i3c/master/mipi-i3c-hci/aspeed.c
index c7abce4f2f99..dd7a4ba7fe5e 100644
--- a/drivers/i3c/master/mipi-i3c-hci/aspeed.c
+++ b/drivers/i3c/master/mipi-i3c-hci/aspeed.c
@@ -30,6 +30,8 @@ struct aspeed_i3c_vendor_data {
 	void __iomem *inhouse_regs;
 	void __iomem *phy_regs;
 	struct clk *clk;
+	/* Largest IBI payload length requested so far, protected by hci->lock */
+	unsigned int ibi_terminate_len;
 };
 
 int hci_extcap_vendor_ASPEED(struct i3c_hci *hci, void __iomem *base)
@@ -143,6 +145,43 @@ void aspeed_i3c_write(struct i3c_hci *hci, u32 reg, u32 val)
 	writel(val, to_aspeed_vendor_data(hci)->inhouse_regs + reg);
 }
 
+static void aspeed_i3c_ibi_write_threshold(struct i3c_hci *hci)
+__must_hold(&hci->lock)
+{
+	struct aspeed_i3c_vendor_data *vd = to_aspeed_vendor_data(hci);
+
+	aspeed_i3c_write(hci, ASPEED_I3C_MST_MRL,
+			 ASPEED_I3C_IBI_TERMINATE_EN |
+			 FIELD_PREP(ASPEED_I3C_IBI_TERMINATE_LEN,
+				    vd->ibi_terminate_len));
+}
+
+void aspeed_i3c_ibi_grow_threshold(struct i3c_hci *hci, unsigned int ibi_max_len)
+{
+	struct aspeed_i3c_vendor_data *vd = to_aspeed_vendor_data(hci);
+
+	/*
+	 * The termination threshold is controller-wide while IBI requests
+	 * for different devices can run in parallel, so serialize updates
+	 * of the cached length and the register.
+	 */
+	guard(spinlock_irqsave)(&hci->lock);
+
+	vd->ibi_terminate_len = max(vd->ibi_terminate_len, ibi_max_len);
+	aspeed_i3c_ibi_write_threshold(hci);
+}
+
+/* A controller reset clears ASPEED_I3C_MST_MRL; reprogram it afterwards. */
+void aspeed_i3c_ibi_restore_threshold(struct i3c_hci *hci)
+{
+	struct aspeed_i3c_vendor_data *vd = to_aspeed_vendor_data(hci);
+
+	guard(spinlock_irqsave)(&hci->lock);
+
+	if (vd->ibi_terminate_len)
+		aspeed_i3c_ibi_write_threshold(hci);
+}
+
 static void aspeed_i3c_phy_write(struct i3c_hci *hci, u32 reg, u32 val)
 {
 	writel(val, to_aspeed_vendor_data(hci)->phy_regs + reg);
diff --git a/drivers/i3c/master/mipi-i3c-hci/aspeed.h b/drivers/i3c/master/mipi-i3c-hci/aspeed.h
index 7ff1f66b67cd..42ac03176519 100644
--- a/drivers/i3c/master/mipi-i3c-hci/aspeed.h
+++ b/drivers/i3c/master/mipi-i3c-hci/aspeed.h
@@ -37,6 +37,8 @@ void aspeed_i3c_set_daa_index(struct i3c_hci *hci, unsigned int dat_idx);
 u32 aspeed_i3c_read(struct i3c_hci *hci, u32 reg);
 void aspeed_i3c_write(struct i3c_hci *hci, u32 reg, u32 val);
 int aspeed_i3c_phy_init(struct i3c_hci *hci);
+void aspeed_i3c_ibi_grow_threshold(struct i3c_hci *hci, unsigned int ibi_max_len);
+void aspeed_i3c_ibi_restore_threshold(struct i3c_hci *hci);
 
 #define ASPEED_I3C_CTRL				0x00
 #define ASPEED_I3C_CTRL_CLOCK_STALL_EN		BIT(14)
@@ -44,6 +46,10 @@ int aspeed_i3c_phy_init(struct i3c_hci *hci);
 #define ASPEED_I3C_CTRL_INIT_MODE		GENMASK(1, 0)
 #define   ASPEED_I3C_INIT_MST_MODE		0
 
+#define ASPEED_I3C_MST_MRL			0x08
+#define ASPEED_I3C_IBI_TERMINATE_EN		BIT(16)
+#define ASPEED_I3C_IBI_TERMINATE_LEN		GENMASK(15, 0)
+
 #define ASPEED_I3C_DAA_INDEX0			0x10
 #define ASPEED_I3C_DAA_INDEX1			0x14
 #define ASPEED_I3C_DAA_INDEX2			0x18
diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index 4637e46446a2..3dfdaacb9ea6 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -722,15 +722,21 @@ static void i3c_hci_detach_i2c_dev(struct i2c_dev_desc *dev)
 static int i3c_hci_request_ibi(struct i3c_dev_desc *dev,
 			       const struct i3c_ibi_setup *req)
 {
-	struct i3c_master_controller *m = i3c_dev_get_master(dev);
-	struct i3c_hci *hci = to_i3c_hci(m);
 	struct i3c_hci_dev_data *dev_data = i3c_dev_get_master_data(dev);
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
+	unsigned int ibi_max_len = req->max_payload_len;
 	unsigned int dat_idx = dev_data->dat_idx;
+	struct i3c_hci *hci = to_i3c_hci(m);
 
-	if (req->max_payload_len != 0)
+	if (req->max_payload_len != 0) {
 		mipi_i3c_hci_dat_v1.set_flags(hci, dat_idx, DAT_0_IBI_PAYLOAD, 0);
-	else
+
+		if (hci->quirks & HCI_QUIRK_IBI_PAYLOAD_THLD)
+			aspeed_i3c_ibi_grow_threshold(hci, ibi_max_len);
+	} else {
 		mipi_i3c_hci_dat_v1.clear_flags(hci, dat_idx, DAT_0_IBI_PAYLOAD, 0);
+	}
+
 	return hci->io->request_ibi(hci, dev, req);
 }
 
@@ -1095,6 +1101,9 @@ static int i3c_hci_do_reset_and_restore(struct i3c_hci *hci)
 
 	i3c_hci_set_master_dyn_addr(hci);
 
+	if (hci->quirks & HCI_QUIRK_IBI_PAYLOAD_THLD)
+		aspeed_i3c_ibi_restore_threshold(hci);
+
 	mipi_i3c_hci_dat_v1.restore(hci);
 
 	hci->io->resume(hci);
@@ -1408,7 +1417,8 @@ static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
 				  HCI_QUIRK_BOARD_PHY_TIMINGS |
 				  HCI_QUIRK_VENDOR_INTR_SUMMARY |
 				  HCI_QUIRK_VENDOR_RESOURCES |
-				  HCI_QUIRK_VENDOR_DAA_INDEX) },
+				  HCI_QUIRK_VENDOR_DAA_INDEX |
+				  HCI_QUIRK_IBI_PAYLOAD_THLD) },
 	{},
 };
 MODULE_DEVICE_TABLE(of, i3c_hci_of_match);

-- 
2.34.1

