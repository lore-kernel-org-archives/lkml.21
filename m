Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584223;
	b=FedZFe/BVQ/59aOGKAIVINsKD50nom9OyESLSThrN4DUn5dkzhRpQg3eke8XS/NbKAXi
	 cdtLv1gja+9eLbwdqXgsbZi2wrcsbGDNGIi1WI+ifGmBPmTQUUIdmDUTrqXi2cDbKZwrt
	 fXmmNnZFAA1w62t065c5YT/DmPY+yTMpsopD7Z7iq6XN2mBKB0Wvhd89zUlFCN2DQCnIO
	 zqz5Z0qcvGn8aLq3Kih1a/KbU3UcWjCC8kipYH4w3uv4+IfK4LsuZ0hSx8zgiXtWXtJ/l
	 KXTI40FiIBzszKEBzqNJVdFRfhtshqmcLlfr/1CoQ+ehwe+Is9t45PdHw2y2umiP3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
	b=p6Q8A2UTI3jwjM8ivu6Ro0hkaK+KmGT+2CTr5zylGP5lOstYEiU+o1/INYBo5nmjelVH
	 UPTNU8fUyI/tbfbNTZt47shmYlkFwgOirwHW+qdX2Igba7jnXA4cG6Y/3jBsi96wd6fzK
	 LnTSEHiMV5tQM4Otq4qdLASTBT/7djynHK+ZXOOksjg88DuQU+4qQCrXmGOaOpxh/oO3n
	 hilLasp8SwF2bz+SDqwx+ukJPkmMBLESr2QofQiWxUL23gk0rfOYZnCiz2Tzi56fd67hb
	 2JDYGrG5iNR9HsOrNPqf3WWDSX0ZRV4mqVgoR5BNt6XihUHWQIqfwb2tXWKeI7RvS1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=4V+aSrqs;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1C660A2606
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1C660A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=4V+aSrqs
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1027392a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=4V+aSrqsw5I5eSvZQPxpfbuTno9AMjHVZhephqo44ZV9u9v+e6DBqeuWp+eNCbhdfu
         XfJ6oxF9WTWsXN9RYKkzgIkoMvO5au3xkY629oVxXgsqlMk7UVYWuNpVCqhkbzOJ2orf
         LUNRfVdLdl5P9EsveN7F6UJVHQoqTER8T+Sd/jn4OJFNiIJdISGYxHJdYrx7KtoA/567
         WWInQUtKqeQwLz2UwQqqJL0RP9uU66iGRuKKTrt1a3RLrtA+Rv3nvA2NGGYQh4bunN6v
         Rqf2yGrWM8ovcKLTu5NgKbIUkyA/MExiGtwQMwAEEk8Oz9Xj8hzzu6BuOM3oSohT8yrq
         N2sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=arfi0QE0+9IFoTk8v/FP6KplPRyEqtHRE8NWh/GnTIPEvj7Mp96O3GLSEKUAwWvy7i
         fcg78P+VZtD4g4xCMDP8d98pTSpeZBjImVFh8ETD15pifd4XXgprKfyUrwY2Kh0g+AOs
         1iDklNJyQhCKJqoQs4a14oWziUL2bU31aoCAWpVzkwKlsA9y++TYE1zgY6nXYksfzzQu
         6d5YeTzeZbfqychPHL6QaAHSAvn1fUp3ufDhGh3Y+IboUScfpzN4b8dmeT3574NIRoRK
         HzS0K4W0tA5Y0ZrcrIyXF/zqq5mH1U6ChDgNgXgqvf+FD79dmvLRH+yU2upp7WJi0xnC
         50xQ==
X-Forwarded-Encrypted: i=1; AL+hErGzKZAioJkGZeKbS6ZdGtTcocrNIOHcUu0iIToSWj8989YxnbZ7Spaq0X6V6uLum2ANOxwUYuSSAsgMuQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKgfno2YXRitAlkPSL6K9TyHJV7dLT8LY1hLTEAmJ8ORbYSpVw
	QjzdWTH7PssVnUEjaZ5sDtfQy4Hzk1g7monhR5M8Hnu2IFnKCVEXjpj88eLVMzz04+I=
X-Gm-Gg: AZFdTZfx4J3a9nvu3ImbwAEu+e8VYUP2dP5kz8SUxsYrmTam1lJEHN015W5exk1D38O
	8ntbmMyC6bl7FP+14X3fBUMNaaydKNA+tErGNEkbyJj3HnFQ4jbVC73yqdZty2nQESlBh9CpHCf
	BLPHzKKlGsgNCp4dW0G4yUw4AmDwKyi5e6jzSvNCH+SGurCtop0eMGPGOjvl32TkxwaiG6PNtez
	Fg2j/53A6TNm0K1xDynz7lPs9Xm5PXGrSmIxXIhv/aePmq3jO/JFRoHBsDhMFMfzHXp6Krp0B/w
	WKvpNhhA23moORM9cG7/pzgzQ6Vq2Jhk5UevC2SJo4lbRH+pcgDVt8KjoG3E7OjGcMF2ABAz1an
	tXNpxyi6lihD90DzACXSqpfyL4D2RdM5qGGhgdTj780Q8MNdcDtVKNgjsZe0iouDpWeM50YGkP9
	TAK8tAF1PsrAZTYPPtGvTqeO1qSj17dfyvHNbf/5xc3jNxpSFmbRdUw+UkCjdNufak0yIdTzDWg
	hrBNqu72MnYjpRFyC2rKpQm6/jUJmgujobpYmO287HZ8AdO6eWgrRxVDoeWCLmRFQOLN0uz+nEA
	zBU8TWVE7vFSbYGf/gsqJM2/LH05PYcCbQ/SiK27HC/gbOtIt253tkQaVZhDrkSO5hnZROSjzUf
	rSiMAwghFTS50aMePtDWlGo7QVpWSI84oftI=
X-Received: by 2002:a05:6a20:10e2:b0:423:693e:eeae with SMTP id adf61e73a8af0-42b459dd14amr1651434637.40.1797584222234;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Fri, 18 Dec 2026 08:56:49 +0000
Message-ID: <20261218085656.3904602-7-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

