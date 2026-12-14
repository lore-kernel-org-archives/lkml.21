Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229908;
	b=eMEsIYL7sEM3Lp8m0VJV3HfFCqA/Mny3FsYlhVf3c+grMgZzttloqjrPiWsic4yUSZ/S
	 +5fiJhPtTl0hLLmLpHUfAvEFbeDCqRqXOhzvr2Zv7B5OHohwzH2fwC7lZNLmZ6ffd5sga
	 KBPQvb2UjoF7CqFLlYhO1FtnlvQonnr4Lo8ibZ8myIOzfmX7BCTiIq9Dn3RRgWRzoefy+
	 3RXcyG21FvfYMbKtI87j+zuojaEW8l6I62vDDBwAFZ2p9NLPlOBivZc7z9JG8kL5BJixK
	 0Nt7xpxOlkoOUwCqwXIYVM4v070cPtXC7wFdbDW+LHbB0Kh66Atu1O6+x7P5FZkPfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229908;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=wmTA0wf8dIAX/Gh9C3GGyPW7sPBL/qbLUouE581obHI=;
	b=h3qYmUFZJp+IBjb3IQvbgHXaIoEcqMQ/1f0Is5xSB2RfSGcHElToDNpFYAKIEvy4CdxY
	 C6kTW7BiW48GYOnRIn/uVvyHcbuk6S8wkfwRhqFhP7kRjr4Q+5B5vuf/26NnbaWaw6CJh
	 RnWEdaAteJ6U6iear+7TugKyz6COuBoT1etcnPwhwVbrr4oi9iDU20ESF58SS4N6isutK
	 JGLKZUJNGmW1U9tGa2VAB+dKbDX6c1UpVNLESjHcRxkjACVkIMicaF3K0JonU6dOGbkoG
	 sAsv/kvzsxWdryud3K9BT0SlZccflh59PEScxnqaaRJxfkd6LRlSCuQTqF8k7P1iNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E75606A334;
	Mon, 14 Dec 2026 06:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E75606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S10;
	Mon, 14 Dec 2026 14:31:27 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:20 +0800
Subject: [PATCH 08/12] mailbox: th1520: add support for client-side ACK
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-8-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S10
X-Coremail-Antispam: 1UD129KBjvJXoWxXw1fur13trW5ZF4DuryDKFg_yoW5ZrW3pa
	y3AFySqFW5J3ZrWrs8Zw13trs5C3s3tay2q3ZIkrWfXwnxGr98uFy7Aa1v9r18GryavFW2
	gws8XF47GF4DtFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUma14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr1j6r
	xdM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0D
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2
	IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY
	6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsG
	vfC2KfnxnUUI43ZEXa7sRiHUDtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Some upper-level protocols contain their own ACK and don't send back ACK
interrupts.

Add support for client-side ACK handling using the LOCAL_POLL_ACK flag
bit.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 drivers/mailbox/mailbox-th1520.c | 41 ++++++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-th1520.c
index 7df1b78252b54..78b9ff81c4a8d 100644
--- a/drivers/mailbox/mailbox-th1520.c
+++ b/drivers/mailbox/mailbox-th1520.c
@@ -222,6 +222,8 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 	u32 sta, dat[TH_1520_MBOX_DATA_INFO_NUM];
 	u32 ack_magic = TH_1520_MBOX_ACK_MAGIC;
 	u32 info0_data, info7_data;
+	bool incoming = true;
+	bool handled = false;
 
 	sta = th1520_mbox_read(priv, TH_1520_MBOX_STA);
 	if (!(sta & BIT(mapbit)))
@@ -230,9 +232,13 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 	/* clear chan irq bit in STA register */
 	th1520_mbox_rmw(priv, TH_1520_MBOX_CLR, BIT(mapbit), 0);
 
-	/* info0 is the protocol word, should not be zero! */
-	info0_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO0, false);
-	if (info0_data) {
+	if (chan->txdone_method == MBOX_TXDONE_BY_IRQ) {
+		/* info0 is the protocol word, should not be zero! */
+		info0_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO0, false);
+		incoming = info0_data != 0;
+	}
+
+	if (incoming) {
 		/* read info0~info6 data */
 		th1520_mbox_chan_rd_data(cp, dat, false);
 
@@ -248,22 +254,25 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
 
 		/* transfer the data to client */
 		mbox_chan_received_data(chan, (void *)dat);
+
+		handled = true;
 	}
 
-	/* info7 magic value mean the real ack signal, not generate bit7 */
-	info7_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO7, false);
-	if (info7_data == TH_1520_MBOX_ACK_MAGIC) {
-		/* clear local info7 */
-		th1520_mbox_chan_write(cp, 0x0, TH_1520_MBOX_INFO7, false);
+	if (chan->txdone_method == MBOX_TXDONE_BY_IRQ) {
+		/* info7 magic value mean the real ack signal, not generate bit7 */
+		info7_data = th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO7, false);
+		if (info7_data == TH_1520_MBOX_ACK_MAGIC) {
+			/* clear local info7 */
+			th1520_mbox_chan_write(cp, 0x0, TH_1520_MBOX_INFO7, false);
 
-		/* notify framework the last TX has completed */
-		mbox_chan_txdone(chan, 0);
-	}
+			/* notify framework the last TX has completed */
+			mbox_chan_txdone(chan, 0);
 
-	if (!info0_data && !info7_data)
-		return IRQ_NONE;
+			handled = true;
+		}
+	}
 
-	return IRQ_HANDLED;
+	return handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
 static int th1520_mbox_send_data(struct mbox_chan *chan, void *data)
@@ -388,6 +397,10 @@ static struct mbox_chan *th1520_mbox_xlate(struct mbox_controller *mbox,
 		flags = sp->args[1];
 
 		con_priv->remote_polls_ack = !!(flags & TH1520_MBOX_REMOTE_POLL_ACK);
+
+		/* TODO: implement poll for non-knows_txdone clients */
+		if (flags & TH1520_MBOX_LOCAL_POLL_ACK)
+			chan->txdone_method = MBOX_TXDONE_BY_ACK;
 	} else {
 		/* Handle legacy device trees for TH1520 */
 		switch (chan_id) {

-- 
2.56.1

