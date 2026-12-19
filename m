Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663710;
	b=sK31IfOZIr/8oy4E045ygFE1JbELLFBWkvrIHz6SWO1NkMsdNLbSR7jnWDgy8CSMbhSb
	 EX5Mylgrlh2xe6tAis5/pJtSYWX7YKWIxtTmQP5xTdbA4tyaJarcXv5naB7i/mHMWBw3H
	 SZeZwV0IQyG6vUBFMByt56MY/IMW/I6om2Iv3bQqV3r25P+6fNeGFqtG+8fM49ixaHpci
	 r/jxMuAEKToP8hbd+pSTK0go5D5q3nnsa6F7otZxpzLoButsxBzfa3VgMEUcvRuZ4qaPJ
	 R+UlcSU6edkFm6EUBTO61x2QDVrsyZu6Chr1WtfxtA03P8ziZho0j5DjSBN4HbkfAaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
	b=FZJ+JNCsfAosZZa7H62BTAmlnEcnfKPLO5iJfQxCx/VH9tgD6CNtrAxDjA/mMZvBOJPi
	 VPz/DWKWPS8YBaWkwmHCOfs1LIu0KO3tzCBWsBQd5P5eeKAZw3L7sH47ibZisNp6hMh1j
	 BJOThvPR2c4O/nGwpCciOuukQYxfhUWg4genVsDQvmsQeON2kx/gKNXmkY85r6YAPe6hq
	 lKR1sYj0yl4IFUw3DcJZBvvEymUABGP2SqrTEy0B5LDx1lSi6rKs3lTe70xkhWmmhE6yw
	 oj8Glaiuu482bd0jXwdHSriv3nJR2v9P9VTRDNCRPApjijDX2bfoXuAl2jLkHKuEEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FsuVDfOG;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2985606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2985606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FsuVDfOG
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1677883b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=FsuVDfOGgvrwMvkjgt/DIcb6bi9QyMr6UNZn1Py9tXxynHekpEgCRv3Mfz2TX+Kls1
         0NBcTTNjvTxPtejcGOwsq0a0TziAyZW6gVT0D/tzPh/E2iW2bTCk3V73ff7sUbszwLHT
         44LAyPKRossf95S0LPqCYUq77wv5ik6pdaaVgAAw5f64AanKs3hsHKfFgr/I7owrHxWw
         AnPkyL+6TNQVmn7CycyScvogz55B9GcYP/cNxlDDyRmjhdF2tMvZrXA5lGPWuiBr58K1
         NO+ND0Pn3Gey2wiBaVTpmIUWRiA5zHhPvdCWibEB5DQN6Zpsju/Lg3wV9soZjlq87KMg
         5J1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=dWFngC0R6kQbZrX7wrGs9zKjAkFC33oU/ioNlPJrA+c2LcULJElVemse3WZTY9EXL4
         cw0BwsfXQtRbsHg2P5N7jMPFH/CeAb9wX+jQZRt1Pjs/YUN3al20tHqsrjZyKmrBIOjI
         ifhOQOxNbWZuWivM93E3BwHWxNNZU6xsdG7B+yNz9O14KQNY0NAWoDzqDJ3tZO6UzIVy
         ZZuRWBPOb5QImhtdiExvUeVvHkXX03yR1jZP+XcUBDzpwddgOpfZO7g6QDS2lnjoNgFE
         JtCZJ24tPnkteFhqq1rop7MzjiPElMg2dYL1zvcw0H5ACpcQ0mXtsWKa65wFWTDFMC28
         JS2g==
X-Forwarded-Encrypted: i=1; AL+hErGokApKBir+3DUprg35n6wZG5JGYjgL+Mt9lQZNaJafzQigE+/GCm1oPVIucrh191y5qKSl7SYZAbt4MqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdlJBo0UQ5zDn77bq5NIMf/lKAtGUf+MOQ6fr9qckAfMLqDKKi
	kkqmB78K1locnR69vwc4zt0KOehxf1gB/Ots7dS2vLUmGU23jjqgww2booIJsUvFvTI=
X-Gm-Gg: AZFdTZfMQwNrK5TGMiK8/XNlk5/VkgleG4fECvlrTOO5kIRjdpllCj9ll7K94JCP4e4
	ZeCmgmxsr2aABTtmu4wsEgfO7lnP1vrPoJMJ3jUDO53XNDMCPvk1NyO2SQd8zwyn19znNrM0K6F
	ZsJCpYqCMsAs67UGB5dbEQ1fFB2hWGUNg2PVAOLlN4oLjCWJxLjxs74Mk7JQn24FIDzYmv+ko8m
	lwHYumUhyQ4Ls2nwHgFzStNooNzZ71X3pC7ZaNkBzaQk5u62TjIw/u6CxWyjh8pbIFzKwHLc8Ps
	3/lceUyJgBiWHMNkwzolU/STKll3dVbnzLuvt7FkgFIk/+NvwTeG/cgidRAv3ONUm/5O4A/zxMs
	SGSl71QegEqtdIa2Kduli6zae7SJs9U0BawNx4rQaIv/2WwVsE8dDsQlvKcmX1YQKL7mCPPFAAl
	ZRCRCKmcbh4dF5gOtvptqufdksSKnzOKsbGoGuuplwyM1qdi+gor1K9floSrvYx9DA24d3YaC70
	acFKFUP3Gxf4ZRFSnXdkBXkF8QKFIt2EawhEDzMkJsCj5gHfSakQMuP7CuhnUHCU/CdRzDEPk9W
	X0ukxCcKF3REc94v+qy/WnY2HKhNUDKn7VKNTUpjnCgk1DYsuedOe2HahNvWOFuIpPJtxSZ+7Iv
	MEDPaK+nmC3jZ2Ojhw7P+nfnQnTMWTTSjvFk=
X-Received: by 2002:a17:903:1a85:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f58cca1e35mr8289645ad.11.1797663709085;
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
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
Subject: [PATCH net v2 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sat, 19 Dec 2026 07:01:35 +0000
Message-ID: <20261219070147.2228631-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every SCU or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog

