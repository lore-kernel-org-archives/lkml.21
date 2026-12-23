Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025944;
	b=HKtbX+y+gY+sJl9TFLB+VQF3vse7Xxan9DAv3FUGiusCYMEqHrO6hEbq6XZq3bo/Oq0u
	 HcpguF/Mi1CpUYURFa2wgZN4NMxPfE4wGHcu7HagV+mFfTUhGL88KjLYN108f4BcTUg46
	 MtxTqaiPnPCL94HaRFbKvcbc5b744ghg5UTS4so3jlmksQ1J+DlkS4QilE27fHo/rbkqG
	 BfziHXKuxmUtbAUJbrHl5KdYeN7uf6uQ0iDbTouMCr5PdtNhk0E3RVxsPC9Oo3Pxqtz1c
	 2O6vD0FXNjbGOk6S3u66HASksy6W08w/O7rktCgwoweSZ2hnq7RHZQyvH+1z27u1xzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ofnomc1yOyK0AjKyfKrq1mn4n/Td9IxCKhgjMLEXRHI=;
	b=28OoOSgPIrY9rv+c/L7h1UE0UtYWmvWGe57MrcOW7ygzTO546Ep2kkLeXKnMYCKy61jw
	 e6NL9kjdvhXXpL2A2xGBl1jqiYlNbpDhxyFjfSlTroCGFLnjkk0+WvA7iG2Jn+K4WqFqJ
	 HbxdhBUrqaX75PbJrHAJJkoZH4pagZZsiNwd27LLZcZbh6cVR22fUO3wHWsqvTaL1ydJY
	 cyKtUNMUStZqWSukQ0RW36P7E6ADoxMRQayiJSMkW/ucMzZKOydFe9bEpsIeiJkmDQCHH
	 BdeC5tYDWUKF5z6vaaOT7EtzKQHyZostof8iPajv3cLXaE2lLUSjXu+m5MXfdUTYbCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=ZKIJ4tFr;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=iW0mMGaP;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B07C606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B07C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=ZKIJ4tFr;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=iW0mMGaP
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025929; bh=Ofnomc1yOyK0AjKyfKrq1mn
	4n/Td9IxCKhgjMLEXRHI=; b=ZKIJ4tFrOSd9uULM8tsF/XofLghnD/WvvZbh/hQ2lWHgXBb542
	WGNe9z9nBb+t1lcKOZuqbLftn/I8MJXTFwDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025929; bh=Ofnomc1yOyK0AjKyfKrq1mn
	4n/Td9IxCKhgjMLEXRHI=; b=iW0mMGaPAKq4q7D9I6KNnvt4+LZIle0/Ze38RrOBAJy5Pvb2c6
	q52J6N6Zr+YwhdOTzCkNbBT8t2k7c3F6Dyf9qx/qYZROLaSqBMPY9A584kuJ2y2D9gDZW34bXCo
	FNYt+KA23DAbS1FDngTki0XbCVAWh5AZ2CBdk9iZfuHkaxQPzd31FY3IGnXQuJXPRoVWHxi0GU8
	hMN6SsREAmnbSLlLtB2czkyT+VII79tYzCXDWPe+lilukiPAzWxzZrg+VjKL7Mk2DfLAItobLFG
	EAAdsM/zrXbBQ8BLtiFR0U+7DsVaHtDUd4DAm0eYWUzh2/WGaDGaltvV85Cju3DTxkQ==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH 3/3] w1: ds2482: don't select the channel again for every byte
Date: Wed, 23 Dec 2026 12:38:47 +0100
Message-ID: <20261223113848.371527-4-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223113848.371527-1-manio@skyboo.net>
References: <20261223113848.371527-1-manio@skyboo.net>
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

