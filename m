Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584220;
	b=0s/IEiSqB30ydlBYtRm40XdwRw/yHWpNv59VkL0/XNFQvwhrUiUmhBCtY5oYhw2KdqhQ
	 SH8wP5g9gJR7YhcxebhQrO5FK37r4MA6LVpD70ecXRrKKraJuwcDszZEc7a2KisRgFcLH
	 /z9otbqJSgvG8ot4wSgt2EkCatQsIBr6WC8cIQiF/oNze1plxhP3L68a+IhjUEoKNnFUB
	 IbdTuR+q9qvewb5B4mYN2Tw+bxyYx2WBDPJB/BLJBg80eVA+c84Uzoiruk1bvsX7Owark
	 mm5S7+FLLzrhHJ+OeKLDy1HcAEoevDhDQJ4U1a+xMbsiZwrKrFM6oGyPMkFFY1l8usw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
	b=b6auwRz3wkVmu8ssz2Lq+YOv5rkFNyLvdNlU5m4V5jxPvEsNJH9TXcMuPRI3rjhD8lM1
	 CgWA8pNNynwp0rzCMZdaJ0glvYsYLkXUhnY2UBSGpsF7qKC8WtvCOyL6+OS4XhPEaFfR/
	 IkphaastRR+g7SM/d8/h6TyxDWjwjZeIqt6G0xJBy64e0EWuRcaftlYlmmCrwiXtlHDF/
	 jQ3yHAHH5fPho1SpFrkQBHNtLWI1OyJRWGhmSIAoO7i2btoXj1OeoDs7zYdA2gqsKQ4T1
	 399E4rwQL7VNUgQNcxey38OtGyqDF/C0Z/TbiWpyw1Wcqskm5ivhWIOejv4aJGhN4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=j2V8Fbit;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E377D606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E377D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=j2V8Fbit
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso774691a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584219; x=1798189019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=j2V8Fbiti1mAcI5wNyw0A4kBOyAZz/83wRUDtgHt6Fi95aKalfJWnb4I14NVYBHSpa
         8TCenz2DePSsX3TnAv2yyCB7JE29696CoOcHf1YLJy+kKn4SMrCFWuLHmxtwVaAs0QX7
         uf79VGx9UrN2J96YEVZ2C6rXULQ9shl9jq2FBq9k7RhzA1WBgLxdBhLzK0MuX+aEO66b
         mcmUQqNLRJ4x2xqn+Xolrza3NtnbAZXShnusjhQhKV74ajFsxPwgIKb898INODomFK4Q
         Hlr+KI9dLpiah0q1vvEeaSpjrJ+Q9NdXLSldwiKSw7mi3qEl7UcMjoSEMlj210NLBVMR
         B32A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584219; x=1798189019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=tQcu7zVoAZgkelywL3Fzj8fUVHwQscpm/kg5PxHzBHRt3U6R/1X2Hv/kWLgDt//5uj
         PNuE41FCRXKKf6Ak5uEHJPOspDeW/DJMMfvlDv8OynQyvzgqkUBTR7mGrsD19neqzxTS
         C8eaVaTlPTvwHmM4RzHEJF6svANBCzWrQ94KeRvk39uDSqjTIEZ0lBUT+1UV4POJkX3C
         9j6n1oX7loUaVVIdIYH/B94WPGnOQT8G2iUTOtCGfx71NjLT3KYEGvvl9E7pZaW01M1q
         T1La23dPj4T6pgrpuW+qXGXL56q96I9id3igukcsUbxI6Vj4mBT7XiFJ7UtjYwSvVa7W
         iUMQ==
X-Forwarded-Encrypted: i=1; AL+hErEuaxAogu8UaCYXAVKbTtnxQSTd20DoqVXeG1zqTzphN2GQnTFl2AJitDuK4wSvHfIt7tvc65+4XxZAmlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjlEwYGaghGfM3ObYeDJOe+I7QUkbxQmh9McBWzCVFfRsDXj23
	trU37Z3dFQdtWg9b5yEozSgFehXfoO/b5KNyHGZvu/IK7XNtrgngXk+DigcoQSC6TBY=
X-Gm-Gg: AZFdTZeKJChoxjj1XzA7okWdFvpAFIpwCpFtppTpniQdRqayvehqfpDmRcMlCDxvB4G
	0YJskGOnUx+YVPibstmAnfXK2VeQ3zclB6KXy2FQ9htT1f+3NkEdd3at4TJ12VxTff2sBvprzj+
	8fUMqbv5EVAtT7d5ViUOkaxf9NAXg9VhEg+f4+Zt5xRHUMxGBvA7SRHFyx3IohXjhcq0pil+WJB
	eYpdrltB3+G4PRws03oIpxtBqimFhU8hn71efzty1tWzXaTvuN7yIv9amaNK97gAsunvMI6VPcD
	isbkzbC8XzDPlwaDEDCQkNuZ4TC9bwQm7YRKh20AOuaE/7uQVdxK5Lw/kkQjndmIgyaJMFfMkHw
	P1+mkd/Fd27Oe0x79Gs6k0l7/uhDXVzcpMJrFAb+rlqvV2w28r186TbcBjg250zzPbPb6Ik/sdP
	x6P5MRRQZ+FbO791Y1tfPb5zV2KiTLk2JIaZzKiMCGfa18cOM+UDReKkr+ZjnQB+ggYjyHJUDBE
	RSYicVcC1+CC9xjy14l+xXHuhZBoMN/BXv13kmWWHuid//Lwevwjk028yPGETtg4MtlPg5GNcGm
	DyX0GqcttL8XgIYbIUoqhYRsGwYZ689IidAkYz12Zq7UWEWQ57TtF49fVpi0r3Qmzyf5KoJLvQO
	tqEKtjaowZ7U1rTH9QaGtUa2hfz29EvPsJgG+HIMRzTT7sn83hOpjMa9B
X-Received: by 2002:a05:6a20:430e:b0:428:72fd:63e4 with SMTP id adf61e73a8af0-429e58fa86emr4910278637.12.1797584219262;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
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
Subject: [PATCH net 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Fri, 18 Dec 2026 08:56:44 +0000
Message-ID: <20261218085656.3904602-2-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

