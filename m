Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040249;
	b=AnHMyuNHU4H8JuqG6qL87ISuZ+u1E4reU4AFUlq2bSIJo4sbhpeQLvwEpe8O3jF4qRU9
	 YL4Djs+Iw0gYzj6UG7JjNZE5FEOxH45M+PJ9fZoiO/trLNSwVgNbhTupEHC/CJiZZDNeu
	 zAsQIbpDGGGQAPdjRTz+9kHvZsmUcssu/72tm6vU9eefcd5VvBnflM2e4ENX3F3q9+j6/
	 Sfp044LFnexfEaU+OOAUxfcboyeW3FORHPZD3m2Um1NEbSvk4WkGhic7dn1nw//IGpy+L
	 cbXcpdRUZY/nrmImHpb0kdsTqBjz7WkFIOA/v4cSB1qDwrtKFDTBLk2WBrn83z1uIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040249;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=3DEnIWvU5nQTmKDELKaZYFQZHsODwY4GHr5jH29OnEo=;
	b=hWOu5qs81bOAC90HAaZS/fQQu/qziKaVJLnYIwJZYthj11w/8QUC52p/mm5A9RapZl+q
	 l5ioOsXeCP2FGLmJQtuHxtATJIw/p5AjQDj6Pi4Xuin3Ao3RqecIjCcn1NOtUfPKyO6xG
	 UkP3sCOOuCDL8sd/D9h/89QbFClX0UitV/DtQw5Bgwqa9H6Vk7aoGsuLXaoD9ghl9spOY
	 L3hgowSrkeyW3aKz1gNegZZ8fIbPbgXcKh/DYA7MrIqHImzA+VE0PwZvkOnMY5qnCLWTh
	 8HkwJf/8BPoNRskDVN8KJAKtRo6FjrzIlIuNkom3vKiEgqIo2Ly6KFPK4uyIp5EqY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nf5sOpLt;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAC3606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nf5sOpLt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7B697C0D60B;
	Wed, 23 Dec 2026 15:37:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F29A6088F;
	Wed, 23 Dec 2026 15:37:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28AE8103C1210;
	Wed, 23 Dec 2026 16:37:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798040245; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=3DEnIWvU5nQTmKDELKaZYFQZHsODwY4GHr5jH29OnEo=;
	b=Nf5sOpLt4Twk/890JprOzubVSgIvopgzn5k+CMfWAl1Oewmrfe17rNv/uDOaiq4tfhI6/q
	8Lf8cGRUXVTDVe/TxV4cYSI2jFNGfqmfYlk5AeF19Ph2T2rT77h0GV7QGHK0uZivOdmNGX
	pQ5E4Bxkz93i1ZOK02TT5U/liwgo1NwHqrjHTh6abcxSoYXoGo2dUB6ExdRDncGB14oDLX
	kwHoCzZIoiJ0L7SYwGVCXIxJGgmWM6cDMXw9+di3AhTNM83vZ1beQZLSXj6D8+rOnCEbk7
	HgALfvgvmokODKzfjPqUzawGUpXOMrI9ZC+sxhCMCUi7jmi2I8Kyc2wJC95/dg==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	thomas.petazzoni@bootlin.com,
	=?UTF-8?q?Alexis=20Lothor=C3=A9?= <alexis.lothore@bootlin.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: stmmac: dwmac4: don't try to dump extended descriptors
Date: Wed, 23 Dec 2026 16:37:11 +0100
Message-ID: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

When enabling the log messages with ethtool -s eth1 msglvl 0x7fff on
imx8mp, we get a crash upon setting the interface admin up:

[ 1461.081953]  TX Queue 1 rings
[ 1461.081958] TX descriptor ring:
[ 1461.081961] 000 [0x00000000fe210000]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
[ 1461.081971] 001 [0x00000000fe210020]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0

...

[ 1461.087837] 508 [0x00000000fe213f80]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
[ 1461.087850] 509 [0x00000000fe213fa0]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
[ 1461.087862] 510 [0x00000000fe213fc0]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
[ 1461.087888] Unable to handle kernel paging request at virtual address ffff8000832a5008
[ 1461.087894] Mem abort info:
[ 1461.087895]   ESR = 0x0000000096000007
[ 1461.087901]   EC = 0x25: DABT (current EL), IL = 32 bits
[ 1461.087906]   SET = 0, FnV = 0
[ 1461.087911]   EA = 0, S1PTW = 0
[ 1461.087914]   FSC = 0x07: level 3 translation fault
[ 1461.087918] Data abort info:
[ 1461.087920]   ISV = 0, ISS = 0x00000007, ISS2 = 0x00000000
[ 1461.087924]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[ 1461.087928]   GCS = 0, Overlay = 0, DirtyBit = 0
[ 1461.087934] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000052a85000
[ 1461.087940] [ffff8000832a5008] pgd=0000000000000000, p4d=100000005303a003, pud=100000005303b003, pmd=1000000100bc0403, pte=0000000000000000
[ 1461.087963] Internal error: Oops: 0000000096000007 [#1]  SMP
[ 1473.059687] Modules linked in:
[ 1473.062756] CPU: 1 UID: 0 PID: 192 Comm: ip Not tainted 7.4.0-07909-g52ea7895c537 #1252 PREEMPT(full)
[ 1473.072072] Hardware name: i.MX8MPlus board (DT)
[ 1473.076692] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[ 1473.083660] pc : dwmac4_display_ring+0xdc/0x158
[ 1473.088204] lr : dwmac4_display_ring+0x108/0x158
[ 1473.092833] sp : ffff800083b8b370
[ 1473.096147] x29: ffff800083b8b3a0 x28: 0000000000000000 x27: 0000000000000000
[ 1473.103299] x26: ffff8000818e4840 x25: ffff800081dee440 x24: 00000000fe210000
[ 1473.110446] x23: 0000000000000200 x22: 0000000000000020 x21: ffff800081def158
[ 1473.117596] x20: 00000000000001ff x19: ffff8000832a4ff0 x18: 0000000000000010
[ 1473.124741] x17: ffff80017c6d7000 x16: ffff800080008000 x15: 0000000000000020
[ 1473.131888] x14: 0000000000000000 x13: 3078302030783020 x12: 3078302030783020
[ 1473.139037] x11: 0000000000023570 x10: 0000000000023528 x9 : ffff80008029f1cc
[ 1473.146182] x8 : 3fffffffffffefff x7 : 0000000000001291 x6 : 0000000000001291
[ 1473.153327] x5 : 0000000000000000 x4 : ffff80017c6d7000 x3 : 0000000000000000
[ 1473.160477] x2 : ffff800083b8b390 x1 : ffff0000c91510c0 x0 : 00000000fe213fe0
[ 1473.167627] Call trace:
[ 1473.170079]  dwmac4_display_ring+0xdc/0x158 (P)
[ 1473.174619]  init_dma_desc_rings.constprop.0+0x240/0x3a8
[ 1473.179944]  stmmac_setup_dma_desc+0x10c/0x1d8
[ 1473.184400]  stmmac_open+0x6c/0x3a8

The dwmac4_display_ring() helper dumps the descriptors based on their
size, which are either 16 bytes for normal descriptors, or 32 for
Enhanced descriptors, used for TBS on dwmac4.

The function also tries to handle dumping extended descriptors, which
don't exist on dwmac4 at all.

Since the blamed commit, we pass a pointer to the .basic field in the
first enhanced descriptor of the ring when dumping them, but as the
descriptor is mistakenly considered to be an extended one, we don't
call dma_desc_to_edesc() when we actually should have.

While the terminology is headache inducing, fortunately the fix is simple:
get rid of the code to dump Extended descriptors on dwmac4 as there's no
such thing on this version of the IP.

This was found when doing basic debugging with the logs enabled.

Fixes: c493261de1c4 ("net: stmmac: add helper to get hardware transmit descriptor")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
This was tested on imx8mp, it was likely not found before because few
people use the ethtool toggle for msglvl I guess.

Now, time to start eating an unhealthy amount of chocolate.

 drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c
index c6a8f8d73501..51a4bebb2bd6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c
@@ -415,19 +415,6 @@ static void dwmac4_display_ring(void *head, unsigned int size, bool rx,
 				le32_to_cpu(p->des2), le32_to_cpu(p->des3));
 			p++;
 		}
-	} else if (desc_size == sizeof(struct dma_extended_desc)) {
-		struct dma_extended_desc *extp = (struct dma_extended_desc *)head;
-
-		for (i = 0; i < size; i++) {
-			dma_addr = dma_rx_phy + i * sizeof(*extp);
-			pr_info("%03d [%pad]: 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x\n",
-				i, &dma_addr,
-				le32_to_cpu(extp->basic.des0), le32_to_cpu(extp->basic.des1),
-				le32_to_cpu(extp->basic.des2), le32_to_cpu(extp->basic.des3),
-				le32_to_cpu(extp->des4), le32_to_cpu(extp->des5),
-				le32_to_cpu(extp->des6), le32_to_cpu(extp->des7));
-			extp++;
-		}
 	} else if (desc_size == sizeof(struct dma_edesc)) {
 		struct dma_edesc *ep = dma_desc_to_edesc(head);
 
-- 
2.56.1

