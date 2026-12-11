Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009209;
	b=UxpYvAmgRsMi2dFsV8dIEUQSsqfFnbq7fuVXfEoNg90xlAn+1CXWhaFDAsdh88Qo0O10
	 9wpvBQqXtJdh1VaxqSkSrOLntsKxSUYaOBsifF0a0YFx37yGjYoCxEve3yEEkkFOWMwOh
	 s4sLS3/gNa1usPzV7hnnBY1ug3EiVS/cc4DaAv7kmcwYg7M5bjE4TNnTRIyq4ICAq9GDw
	 z9+QKzQNpPToqReT4WIx6pQoUNcHsU1B/8vTxNaoMOC8NUgs5a9pkx/Km/Ueenq8moHud
	 lptxXzVMHeIKQSC5HbBO3kxlEJRiJ8v3MzCmZFqofZzSj8tlwTk/2XS1yQbtcKQPoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009209;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=4Xo/oWCCGUWA9vado3S1NuqmgB2CafM+zQ153fyQ9LA=;
	b=hepDyIL0KtgM8x7q7XT8UhZnrRiA8OTF13soUELqSZwD3onQwGINaxOaA/RTc0gOSb2v
	 WfZV2JusdSZktN6uu+a/WR9owTT63uJoni8KGPtJnzibbA5bfaO5IITYU+MNmPJoYoRjz
	 RW+oEFzvcuwSryvWqEn2OKelbtVLGOwJHWfqshFa77IQH4d5T0zkDLXgJTx2q8m4f9Qxm
	 9VYgf852+J5wbnONfYJJSz5nISucCCTxLBLqhuDvsLaeAgNdJPUmGK2ivITxHqhk2LMT/
	 zCkAMluX39tnibcgu46g5ikT/VKv/Oqw9fKMVb9sduZZ+39dgg4FvumOkSeoigPBsXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aaathcOK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0467606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0467606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aaathcOK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7DF5E4E41970;
	Fri, 11 Dec 2026 17:13:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5365F60223;
	Fri, 11 Dec 2026 17:13:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5190111ED0CEF;
	Fri, 11 Dec 2026 18:13:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797009201; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4Xo/oWCCGUWA9vado3S1NuqmgB2CafM+zQ153fyQ9LA=;
	b=aaathcOKo9Jw+Avla9uqGpoKtyJHatvpTIZAxMpeP4gXX/7Or4i1kDbY5mYwQXlXL2mvPa
	4Sc3Ps0wC7Q23sauRP6IRz2t6CCCd7LvqICvmN+OZ/zosIIDKALbmy4Lv124bU6s4dkPOs
	E+ZZ7e5QzYZpQO21KV/RnkgqMbx8De1annF++tSIXe706ktjZfZD6eNMMYw2wVIa/Hkf9w
	H6AUSratO8kfRkFAqrnLw5uRHZXJ0LvmvJ8OHCQ71zH5UT8KYxfdNmCCDTr8lpnvvF/9ts
	+LESvwxKNI3EAR8qKa5iIOreQ20GMCPQr2ki6XuWZag1zSr8EUswM3rIMEL57A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 11 Dec 2026 18:12:29 +0100
Subject: [PATCH net-next v10 3/7] net: macb: shuffle empty Tx rings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-macb-set-channels-v10-3-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, 
 Kevin Hao <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicolai Buchwitz <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vineeth Karumanchi <vineeth.karumanchi@amd.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The shuffle algorithm has a shortcut if the ring is 'empty'. It means
all Tx frames were transmitted and reclaimed properly.

There is one risk with this shortcut: if slot 0 is a tail buffer from a
multi-buffer frame, its TX_USED is clear (known HW quirk) but its
address points to a buffer that was already unmapped.

HW reads slot 0 of this queue on the next TSTART, which is
interface-wide: any other queue transmitting triggers it. This means we
restart the HW telling it to transmit an invalid buffer.

By dropping the shortcut, the shuffle comes into play and moves the
TX_USED end-of-queue slot found at txq->head into slot 0.

Fixes: bf9cf80cab81 ("net: macb: Fix tx/rx malfunction after phy link down and up")
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 004271523fac..e0fd1bfa532f 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -1016,12 +1016,6 @@ static void gem_shuffle_tx_one_ring(struct macb_queue *queue)
 	if (!(tail % ring_size))
 		goto unlock;
 
-	if (!count) {
-		txq->head = 0;
-		txq->tail = 0;
-		goto unlock;
-	}
-
 	shift = tail % ring_size;
 	cycles = gcd(ring_size, shift);
 

-- 
2.56.1

