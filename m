Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584221;
	b=bmnhGYqH59eLhUtagBxnyASPKZy0iKsQ44WDarBx4myhgLFX1oszvNwioM3m0mU2SPkj
	 l0VzvGrr4kiXc/zxe/qQzxn1yesG0pznW/1l8GBTFLQhRp1K+fC0deIkF8HffNRg7ERdh
	 MkfuZ5yVFDDe5bkM+ESoKcmnB6Hgnr1moqfLZTmJG2bR/c1XUjY4SDQGKW9VajuBzXpsY
	 10Q2bV1WjH3w8y32iWVnZqA67yGBhx8nmY6nWRDT7HKaDXXquCbfmjvvEb+a1QP5/pqgJ
	 DyU9Wi5qdXgjvK7sLe5l0EQyB5KCINqTSfduFYYoPjaqSeqXZB+ZjUZyG+V6iOtP0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
	b=Pj+iWiKhx4nw8uLXB4C1+oLrIKCgDvrJitYRwr/rLLqtGU0GjtLjEjoxlivEMWT7rfQU
	 IeeNkebEP247vDhDsjZ65d64eDcu5abkAFt7P3iIGzYP/8tioFPt2ZUqFbEOt/9amCLgU
	 6hfaME5qbiotFdxf2KiQZDHzzu4cdcJ0zOIqYdX6jsrU87oBMbNNFMhteYB0F6ZUyK/rG
	 o4+Tjyjl5ftjoeY3cPCb3GIWrCWfQxYwIRQrdrORv48d9/gX3GOgBP1BarKscLIPV2N7S
	 1790EOqbnZQKcITjANj+bfKsEVoaT2RCuvdqaMNAPx+yLr1KDmsdl7dukY5/4BR/FZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ims32KKQ;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E903606A692
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E903606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ims32KKQ
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1014064a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=ims32KKQAtP1SBU1M/3VbWYzXFKzQoidFApXJQGfEf1RAbPHoHAj5WAEnfPFWIF8PR
         WhECV2R2dulwvs/jt1Rng+GCSwotDBDHcjV7Z/hRW6EnZb6KIXbeG4WWX3m/BbTnnWl2
         HQF2qO93Z0LNXQjzn0R8Gj2b0Cggp9C9jV2lboqWOk1/YATpd1Fi72mbPxHR+SwuRgbT
         laESpdx9UK22I0A1cJxk08w+eE85SaOxd2bGMqCsErvazCW31VQEGfxAHc7mSIe777/l
         Cx9J3zFQZE+IA17sfrPB5KlgEoxIOpsthHPoU8L2JxHZwWXfgQxNuugy+EtaG/9TAwdo
         iejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=YREBGBFdmnuc8Ns64REiQctSfe1eBj69RyJwgpk8yZRhwny3Famdv1BY/V5xgAR3Zp
         j+O53/XT6w9UrkxypbGRHjqdfQ0O3DDJiCUxpaJCeEonUUwHrVT33Sj4wNlR710q3+xo
         GYQzCVW0lwfCPT72LtNkCQ/8m80Wxm31R413pv1dqEpZ5HMiu0G0mITTY1Yio1Hy4WWE
         RGSMCkQZoNTFUHErAmYqAZCV0n2KjQYs2zZhhsy5JBkIXdcKoRsX8vAUkj28MwafjUJx
         NrKPFsYhHjUXRKvdZPPUCT34x6/LT8TYbwpLTvbjUSA7YGdFN72uOTUGtMZn4DrVNW2R
         sXJA==
X-Forwarded-Encrypted: i=1; AL+hErHDIqazsd3i4XHaxGaowKNFkT3wQHRL3Qm9xVWbTF/+UA6mGHcM9pljq/Bkp/zYv/itDsF8Nq8H1ZjKOkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjfADWJ9NTcJ/OsfAAWiUn11m747KSRebFrZBSriWWI7ruqSCB
	QU2m7dGMmg69WD/8JlOrSI7FWUbSSvZqfJ6pFjIll6P1zIUNa9n1IUfLtQPG4FqfZ8A=
X-Gm-Gg: AZFdTZePLTuP7Epo0pMC8ai6xDZ7bdKqH4XgWyQgHQ8v5UU9a89kLef1yp6tByJkBkB
	vqXeOga4pCCOXqFSqvLRXIhHz+PFKDxz28P5Z35yKwHzotyvvE306PZ4sVTqwYx4rqP17uVMUKx
	7mEJcOm+mcl4PURtBlBSHOw/I/xrKYCqla11i4fDkLg2Z3G8k1SigbdFt2LlzHkXp7Yr+rKE9dW
	l07BBBIDYUBylLpHptlyXQZBQno8VPiy82QsCCAPbACCP2OUDxv1xRZCmwSfVUDQYe7SMa2cAp2
	E+FHXvcuqMImxdcc6tO38UqWc9fURZpZGi+fEsjWUIBp6/AlVDOwf/SGll3v4IOLMGoKOYHA/NO
	uMPIY901p3AixpUNtdBM8x3UsOfc3+ekS5QltRomRSvbv35H5LTrjN2wPGb/YRmuT/fWojmoKvC
	On8YxV2oUxXV0CNQ26nBq0tuDg+khCLyUzqu4NQCGdf9Q0T43BvJnLf0o25mkr5kTcHIGHy8jKy
	+FblyNehl9ojyiBDo6yEFUHVfAxRrYqUziM4LHWFcSvxJ47sJgsc+U/c3HfhEUcZzpZTHuS9Kqe
	orG2RovJh797sQAHrbmzuz6yyMHBjbFpwfi5qx6JoQnFdhzpjfBMAmoJO7BUgeXVvu4hZAithVA
	QJMVhzTMKYTx48fbBQ0R0UkXlFp+QTIH7axA=
X-Received: by 2002:a05:6a21:6116:b0:3f8:d7eb:1ac5 with SMTP id adf61e73a8af0-429ea5937a5mr4908627637.55.1797584220542;
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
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
Subject: [PATCH net 03/13] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Fri, 18 Dec 2026 08:56:46 +0000
Message-ID: <20261218085656.3904602-4-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

