Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755886;
	b=F8vdTVY9U2LardrwPZS7tszKSvB8ysh3SxnHrRC8VgXjD02s9tnZk3Rxejwu8Y7lLmWn
	 oKhrJJhhpKVnOxrZIceQwf3BjEOX3ybH0E5d/rw/uZK1xbM3IiOlAquV+EHYSqwMbokWm
	 WhPZ8a2aWuNHxteysWp+wnZGG7UqTQTrliq4LuwmT/u5eOrIQ+ANhiYuScQFYswVQPXFe
	 jUQwXnkrdGJWWBZZSIj5rox47f25DskXxNC8yM/hAJbPT9PGjB9r7av8A1jvCSi0SlqYH
	 KuY9Ph4bnnH2nBDxAVgZTBQKj6oKNctELA10kH3nKdHQ8e57dGJ+ZBR94zqkFHKBj1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
	b=MuEXVt9kOCEHqIFZN2CKEF0PpXYBvosyzPEOmO91jbRvW8iIwl4iYSjrzfcu7YJXxFlk
	 WnX+NkRy/y1pHIsHQwDtiBvmudsrhlZLc8tuIzVoJjOqR1KhFa9actvZ3BakOgxIkl7de
	 bPU95nROlILemzrB6uPAwbDisBpZJRC33/AUp6mwItQ54tLt2MbdOEAZcKObA5n6waBE6
	 9UMiJ1ktBMOE589CRoHkV6BSaTDo78LwZmusoWyNniwBCTESUmWktfsAgV84JwdEoWPrQ
	 25wzfTHgewQOIOEBI8bqpBBgkglZqy7UnsLGPH9LjkhIKEF/egkcemkdkgTXyMS/skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=c6fA6MoP;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A99606A68A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A99606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=c6fA6MoP
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1508213b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755885; x=1798360685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=c6fA6MoPyoepGzfptD/Kp/ofO+1tykRtMuGLmA09MERV8H+wtZ1Kk9sAqGBCoK6fCI
         8Eyb/NyxwqKYuEwMZpyMJ5ouBdy10t1I8BwekwdarOxZJ5kUIjDFOdzXYA44lf1dlCQx
         1WeWIjO3k2tYw+MAeeMkW2x8LVXTr/TNbLgApI1FsEhkMGORYWcBNb5t3NKROBpyWB5i
         nwCmGU3+bP8x4Qc7saH8PMczfSRiq0fkEtEQwPI2N8VMtkySXN3j8rhCrtQxzkYaT9NE
         AD3/Ef/VbhaHmfMxywI2TTlPVe0060cyMHmBvespDk4NA5M/PS4E11CF/TdIVtKn3LU1
         HC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755885; x=1798360685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=wdIqKh+QaIeE9A4GQFhmGP56jYybhkCTmzZPt2nYO4KXw/qPHDwogiFMsdfCou0BGR
         cRgIKHr9I/y7Hk27TqCL8P/A1xc/1728ss9HGL1h3FP9f6WKJ+eD8Fkr5k2rpKkTK2N1
         4kNRZoYfwoHz5MgzymPiAfSlJsjmO7s0f2juEBA7Hx+RJYib3QN5PAdM3vOBzAsSiEry
         pGPNNgteChnekRJantlWu3AOC/7flEdiNADo5X8oTmdgaTJ9atnZoo9WGRFSQsfD1Ios
         SyyA2By6kJ8aJbtR1NigptWFFhv9CuTqehQEQ/K5BO6Gi/Cq3BQzhzeFcQmFNvHeqEpx
         9d7A==
X-Forwarded-Encrypted: i=1; AL+hErEXCUHL6z0mGn21qYDv/uvhywaJa4qKvMOm/UNTv2KuOeVv1/McUAw0WOYCA4LkqqXGosuD8wACPcAmjn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ40lNg0OKEl1ZnJXHpWCg3iw86oVNPfuQ9uUBaI/uxBJvhIDu
	DTsG752BbqLY/Dy40QBv1OOFXvFFU0UAbXtzeTyvf/BNb2cnFtv913GJCo4AOPOqg3w=
X-Gm-Gg: AZFdTZfKuq/J8pIAeR0d8c7WUNVPpACAWLChML3w68/w3YSNMA0jt05O9FJ9hQN3uce
	53OfDJb0OYZ12wJ7IyQNEjAEDlbaKno6+0tdnUa8I2MkD0ibXqUjNf4lAOQAad/sMG8FpM7hS+U
	y/2W4fmCUnwiWJUdnhXOcUcgvS3e3WGxMR0Vn9jpaZCBguDL2H9JK7020O0E4aC/pdZFW1YtCYk
	ZuRav43cGGRM684/Anjtil778hz9bmcbdZ5hNwNK+m6HuoBRj3raesG8evW0pRi8SV6ToPNLT53
	GUfAqwx0fXyxVuRcTA46gji/3apg+fuPRE3Ou2gsrBJhnVxlYGjez8cXlUJyxmDNo40je2xAjF5
	N5o/k+r7DEZF/7vM2SCENYMAnMmg2QHngiXfq7G9jRCcoi44ZZ2kvX3rUYy+vsWpu2jmVbkpJGo
	jcDb7O+hOSkqRBzM9GzQ+55qHX5gCJPz8cA+t06U6wTuLH01L12TgGRKunRvDfucfZtI0f2fu5x
	Y3ndk8ggYiQKZ3R7pl5NNsos2YyHoCOVxGQsITXZe+OTLBS//8hslZz1o1DYyTk/63luRBDweNY
	cchqQjYBldkHrjYmFojQSJB85FqfvQFJjRCYgExc0sk4nQb27VK6tYIxnjIFaMe8epW0NTZ/L9h
	U9QlQJjfX+r3YOIScCNoJVjlrgV2n5+4yf9si+2jgeZleGcWBuddLD44r
X-Received: by 2002:a17:90b:4b8d:b0:3bb:72e8:60b3 with SMTP id 98e67ed59e1d1-3bb72e86410mr825884a91.36.1797755885026;
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 03/11] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Sun, 20 Dec 2026 08:37:54 +0000
Message-ID: <20261220083800.1-4-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

ftgmac100_free_buffers() iterates TX descriptors from index 0 to
tx_q_entries - 1. When a multi-fragment scatter-gather packet wraps
around the end of the ring, its LTS descriptor at a low index is
visited before its FTS descriptor at a high index: dev_kfree_skb()
frees the skb on LTS, and visiting FTS later dereferences the freed
skb in skb_headlen(skb) (use-after-free).

In addition, ftgmac100_reset_and_config_mac() zeroed rx_pointer,
tx_clean_pointer, and tx_pointer before ftgmac100_free_buffers() ran,
so tx_clean_pointer was already lost, and an early error return from
ftgmac100_reset_and_config_mac() skipped pointer zeroing altogether.

Walk TX descriptors in ring order starting from priv->tx_clean_pointer
in ftgmac100_free_buffers(), and zero the ring pointers at the end of
ftgmac100_free_buffers() and in ftgmac100_init_rings().

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b1e850abab660..8994c06cd8d2e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -199,11 +199,6 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 		break;
 	}
 
-	/* (Re)initialize the queue pointers */
-	priv->rx_pointer = 0;
-	priv->tx_clean_pointer = 0;
-	priv->tx_pointer = 0;
-
 	/* The doc says reset twice with 10us interval */
 	if (ftgmac100_reset_mac(priv, maccr))
 		return -EIO;
@@ -935,16 +930,24 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		dev_kfree_skb_any(skb);
 	}
 
-	/* Free all TX buffers */
+	/* Free all TX buffers in ring order so multi-fragment SKBs are
+	 * unmapped from FTS before dev_kfree_skb() runs on LTS.
+	 */
 	for (i = 0; i < priv->tx_q_entries; i++) {
-		struct ftgmac100_txdes *txdes = &priv->txdes[i];
-		struct sk_buff *skb = priv->tx_skbs[i];
+		unsigned int pointer = (priv->tx_clean_pointer + i) &
+				       (priv->tx_q_entries - 1);
+		struct ftgmac100_txdes *txdes = &priv->txdes[pointer];
+		struct sk_buff *skb = priv->tx_skbs[pointer];
 
 		if (!skb)
 			continue;
-		ftgmac100_free_tx_packet(priv, i, skb, txdes,
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
 					 le32_to_cpu(txdes->txdes0));
 	}
+
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 }
 
 static void ftgmac100_free_rings(struct ftgmac100 *priv)
@@ -1033,7 +1036,10 @@ static void ftgmac100_init_rings(struct ftgmac100 *priv)
 	struct ftgmac100_txdes *txdes = NULL;
 	int i;
 
-	/* Update entries counts */
+	/* Reset queue pointers and update entry counts */
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 	priv->rx_q_entries = priv->new_rx_q_entries;
 	priv->tx_q_entries = priv->new_tx_q_entries;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

