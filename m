Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041381;
	b=s/+/XbZOsjge8PFUXKtLOEd6vq6312xKNnVxXDPKe9LHmM6YpK2ZeKCFA/96r9stGVxu
	 1cPOVN/mvkqwz8AmDTuZsjmLYkYgF/A36WXCK4MQ2zdMVtPvSeKgSKKD//QMyfzkfRO9R
	 qAreLdofFVwcahXcS9D7n6sY1DMxDxEiQ34Z0Z7/FnrCwPk6B2kNCReu+dcpg1Nk6Akpy
	 xSfTaeRPqoeoxku8oWjsQj53BbikixhzxIN+wHyWEttpmmgLhOs+4fOLzfZvgwmdaSOWi
	 GiYuUoEZB27b2iFMmot/zDwWF87quifJocfYQqZKv2+FPX8crG30dATKKuxOU21MoLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041381;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ofnomc1yOyK0AjKyfKrq1mn4n/Td9IxCKhgjMLEXRHI=;
	b=5tqrXnQidGP4rdVTxrjBSOg+MTZ8xN4GICmOSqMtOVYQ9ApCeI8MhZUUMoyVe/oQ+3xK
	 VFn24vEh883CrTBNM4msNWEUdeBlZC7Cy+SpYCxCBUw4lRfsLLtEKfvD73aO/Mc76GCys
	 LZAukfM2FPKTGaHqIk0cFRhxJdKjrmi9+PKNjx0cjdkUe4bjoOn7u+XGUDYTFLkKSB6+1
	 Lnq/KUboclyEJpKyHhn65a7914GbF/MYCDfeqmAwip0n4XO2Y/3ZUFfIzmZjISoJyJwKS
	 I1hp+jipqYXcR6jIvukRIGt3jQ3cogJaagGCFVWto3Y6IvXpsz0Sr0qEZFvPykkg7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=vrS++Hjl;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=Boo0dsP0;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5394606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=vrS++Hjl;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=Boo0dsP0
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=Ofnomc1yOyK0AjKyfKrq1mn
	4n/Td9IxCKhgjMLEXRHI=; b=vrS++Hjl7BPMBrDbJLnv3bMF7weis0ICTNOnx+SJwwvX3ta/PB
	f8mBVAirRnq4bJnjFzl5ucj27itl+d8BcUCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=Ofnomc1yOyK0AjKyfKrq1mn
	4n/Td9IxCKhgjMLEXRHI=; b=Boo0dsP02CrfbMfOwpGbTzfHKrUyejiutQ35g/7TNjQRqd1KYG
	wKLkxKLTG81EZ30sY7VYedbxjYZ3wUvXGvv9Q+Qsu9tx9Z1GSfjNtOizudfqWqAUHci4eHR1eTQ
	cbKxBq7oFDMRDaUKUXZs981VCk6ZvPRRI0t73T3t6jaJ68vbwPjC56sKoW+UP94Vz9GOfOwBACX
	KMEQpugsUYCxc9sSZBb0xdQVNSR1TAVTi5Ejal7sDcnzZ6AJS/D6KkTe2qVI1ulYiG+M/Fike4S
	tPrEUjo5bmhTSeQ46lmmTwx1Lvu0ArWh+OIYbVcrwaMsnVdeWO93Ba655p5DEg7EMRA==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH v2 3/3] w1: ds2482: don't select the channel again for every byte
Date: Wed, 23 Dec 2026 16:56:17 +0100
Message-ID: <20261223155619.577569-4-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223155619.577569-1-manio@skyboo.net>
References: <20261223155619.577569-1-manio@skyboo.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the 8-channel DS2482-800 each byte, bit and triplet is preceded by the
selection of the channel and by reading it back, even if it is selected
already. That's 5 bytes on the I2C bus, ~0.5 ms at 100 kHz, while a byte
on the 1-wire bus takes ~0.6 ms, and the 1-wire bus is idle meanwhile.

Select the channel only if another one is selected. The reset of the
1-wire bus, which starts every transaction, still does it always, so a
wrong channel can't persist if the chip loses it. Forget the channel if
the selection fails or the chip turns out to have been reset.

Measured on a Raspberry Pi Model B (5.10.88, I2C at 100 kHz) with 54
slaves on the 8 channels of a DS2482-800, reading the state of all 31
DS2413 one after another, with the search disabled and no other users of
the bus:

  time cat /sys/bus/w1/devices/3a-*/state > /dev/null

              run 1     run 2     run 3     average   per DS2413
  before      0.757 s   0.792 s   0.755 s   0.768 s   24.8 ms
  after       0.564 s   0.577 s   0.567 s   0.569 s   18.4 ms

That's 26% less time. Each of these reads is a reset, 10 bytes written
and 1 byte read.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Mariusz Białończyk <manio@skyboo.net>
---
 drivers/w1/masters/ds2482.c | 42 +++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/drivers/w1/masters/ds2482.c b/drivers/w1/masters/ds2482.c
index 700c11aecbad..9153d709a910 100644
--- a/drivers/w1/masters/ds2482.c
+++ b/drivers/w1/masters/ds2482.c
@@ -238,12 +238,14 @@ static int ds2482_wait_1wire_idle(struct ds2482_data *pdev)
  */
 static int ds2482_set_channel(struct ds2482_data *pdev, u8 channel)
 {
+	/* unknown until the chip confirms it */
+	pdev->channel = -1;
+
 	if (i2c_smbus_write_byte_data(pdev->client, DS2482_CMD_CHANNEL_SELECT,
 				      ds2482_chan_wr[channel]) < 0)
 		return -1;
 
 	pdev->read_prt = DS2482_PTR_CODE_CHANNEL;
-	pdev->channel = -1;
 	if (i2c_smbus_read_byte(pdev->client) == ds2482_chan_rd[channel]) {
 		pdev->channel = channel;
 		return 0;
@@ -251,6 +253,22 @@ static int ds2482_set_channel(struct ds2482_data *pdev, u8 channel)
 	return -1;
 }
 
+/**
+ * ds2482_select_channel - Selects a w1 channel, unless it is selected already.
+ * The selection costs about as much time on a 100 kHz I2C bus as the
+ * transfer of a byte on the 1-wire bus.
+ * The 1-wire interface must be idle before calling this function.
+ *
+ * @pchan:	The ds2482 channel pointer
+ */
+static void ds2482_select_channel(struct ds2482_w1_chan *pchan)
+{
+	struct ds2482_data *pdev = pchan->pdev;
+
+	if (pdev->w1_count > 1 && pdev->channel != pchan->channel)
+		ds2482_set_channel(pdev, pchan->channel);
+}
+
 
 /**
  * ds2482_w1_touch_bit - Performs the touch-bit function, which writes a 0 or 1 and reads the level.
@@ -269,8 +287,7 @@ static u8 ds2482_w1_touch_bit(void *data, u8 bit)
 
 	/* Select the channel */
 	ds2482_wait_1wire_idle(pdev);
-	if (pdev->w1_count > 1)
-		ds2482_set_channel(pdev, pchan->channel);
+	ds2482_select_channel(pchan);
 
 	/* Send the touch command, wait until 1WB == 0, return the status */
 	if (!ds2482_send_cmd_data(pdev, DS2482_CMD_1WIRE_SINGLE_BIT,
@@ -301,8 +318,7 @@ static u8 ds2482_w1_triplet(void *data, u8 dbit)
 
 	/* Select the channel */
 	ds2482_wait_1wire_idle(pdev);
-	if (pdev->w1_count > 1)
-		ds2482_set_channel(pdev, pchan->channel);
+	ds2482_select_channel(pchan);
 
 	/* Send the triplet command, wait until 1WB == 0, return the status */
 	if (!ds2482_send_cmd_data(pdev, DS2482_CMD_1WIRE_TRIPLET,
@@ -334,8 +350,7 @@ static void ds2482_w1_write_byte(void *data, u8 byte)
 
 	/* Select the channel */
 	ds2482_wait_1wire_idle(pdev);
-	if (pdev->w1_count > 1)
-		ds2482_set_channel(pdev, pchan->channel);
+	ds2482_select_channel(pchan);
 
 	if (pchan->spu) {
 		pchan->spu = false;
@@ -372,8 +387,7 @@ static u8 ds2482_w1_read_byte(void *data)
 
 	/* Select the channel */
 	ds2482_wait_1wire_idle(pdev);
-	if (pdev->w1_count > 1)
-		ds2482_set_channel(pdev, pchan->channel);
+	ds2482_select_channel(pchan);
 
 	/* Send the read byte command */
 	ds2482_send_cmd(pdev, DS2482_CMD_1WIRE_READ_BYTE);
@@ -408,7 +422,10 @@ static u8 ds2482_w1_reset_bus(void *data)
 
 	mutex_lock(&pdev->access_lock);
 
-	/* Select the channel */
+	/*
+	 * Always select the channel here: every transaction starts with a
+	 * reset, so a chip which lost its channel does not stay on a wrong one.
+	 */
 	ds2482_wait_1wire_idle(pdev);
 	if (pdev->w1_count > 1)
 		ds2482_set_channel(pdev, pchan->channel);
@@ -421,9 +438,12 @@ static u8 ds2482_w1_reset_bus(void *data)
 		retval = !(err & DS2482_REG_STS_PPD);
 
 		/* If the chip did reset since detect, re-config it */
-		if (err & DS2482_REG_STS_RST)
+		if (err & DS2482_REG_STS_RST) {
 			ds2482_send_cmd_data(pdev, DS2482_CMD_WRITE_CONFIG,
 					     ds2482_calculate_config(0x00));
+			/* it may be back on channel 0 */
+			pdev->channel = -1;
+		}
 	}
 
 	mutex_unlock(&pdev->access_lock);
-- 
2.47.3

