Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307513;
	b=WrE5x1aHjCcXD+U+Eq2dwupBpJO3svejvvtvetNlr3IJXO5ulbuHi8/oeiYImRCRGcaj
	 rmvdQilaBXfraqUx3qhQsgBAsZ4I2O1bHbNBXX9MFIKqKd5LDf6j5SfONMgZ3bA4qJYAN
	 qsvifpa63SFS8GHe+F+orQRr+k31wYMGLSFfRRSuvpwh00DD0AB4jBFR+yxGITHaQOogg
	 kpBxTC+wtsGE3AwuYqzlN0LZvFX4dsyy2WwUW1gxWeeKKxOcuCqMUJoxNXsBrnmeYertD
	 3cfCESqQmMCMdnlfo+3MiGemp/ffMIQnPpuxB+8C4xIAl0/O6oPeWB9aaxYwJMy3vaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=MKGeQUBYeHq43TAV5N/x9cJpmV7BKOAxU6lk9ppzlIhbP8wkkp7U1mlXJuqDGlfvIueL
	 QZ9MgD6pU8nJhnhlcNPpLoDmzAngyqr3s2xTRSaxVCdx4EzpvlEtT3ENfvcyHPcQ0CWO0
	 gap1MflPC5fI9e/a159nNLwQf3mXSfnTOtOfm17HNTfS8ld0rvn+OZK5wDpxEPEI7TYTX
	 4Nn8zPDo6n4nWthSg4SGG0ZZd3opt0fEBXspe0dF1DvhDckWCWMKkU7rbS5dqNEu9cOY8
	 fKMHJ20YkmN1G2FGkeHs4vEmoMjVrdGeZyS/QnYGy/qT6Fo6qfIQonYP4re0e+d4fWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+BLNwX3;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6673D60A2623
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6673D60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+BLNwX3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so372274eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307512; x=1797912312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=x+BLNwX3KEFKW37DefTY59fJdjxUGv43yFirCoaN9mIU8PZmvUbflacbrmGr0Wx3Rg
         TX4LNTn65aWlsc2AxYIBXTMLbcqoGLkilIS2jikoTmpfa8reAG6LrGwIJH0lJcWJpPtj
         gi5SpbkFunfyx78GgiXZYbr5pU2aTJs8ep8F/pZNs1qIgOmM6iGhebQMqPEKnKeBDsKx
         vWMe4g8KElfb/ZWEz2dD1ub45G4u80Ot7+VJQnk0/aprfH0HW1poN1D8IHRDyMQ82xYB
         lLlLSYRGYNCOSWmPHEUkJDJ21YGYEt99ApfLS9MXML1us4kM05mEJTZ1VZk3rm0bJhID
         ydiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307512; x=1797912312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=yLk6LeGUg1Nas8RQn1Q58Mr7vyRXfzpngcqqcp167eur0x1XbNCp/75K8FYGpwlFk9
         l56KJuSFT32v3aLWOfUk4tu07MltkcRLaQQfLXBtScm/V5D/y/YSaoD5TRDbfq5RwZqX
         tqGjgKU9x5B0UjrydzQfqTgnAyBRB9nTejbGQ8MqKSqkqXFOVjs9u2MtVCEVZKoqjkwq
         VLf29wK7vx3J8FomkhUOLFAZ+Q/mSifLrnogG4/sVjKIdZZQA8l/E9TlgYI4CQQOmGAy
         QTWUmMOcAGAqYqpD6/hhZ3WfTQ8sr1rhIwwIpbp1diVSMc5LrSO4I5LtNA+yd7+KI7eG
         cgJQ==
X-Forwarded-Encrypted: i=1; AL+hErHJb1FZyorkxfUPCoNDd7TV5oDvO5RK0ALlOW9MKk63KObrs/XPC/amqaTe8PaAn2k3zL8QRpRSN1+CJok=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzu/Oqo3y3GrOgvA6uEbSc6P1Fr+jBu5WMWLloJi/kCJjN21+d
	RDpa3bNqU1WPNVfGUfMbwuZAceR2iuZPsSkVTJo0cUETPBYkypXslY66
X-Gm-Gg: AZFdTZfZ3PlTD9JnUt4KcXtUHD2YdWixnNr102djWJZEBfXziB5vGarQWxoVOJTxlg+
	0wJl6ugknYj62HxC1fkApPRzxsYbPiRUQHXcXwT15DFrnQGGyq5J2VKbLRV5cn9quycThfJHv3g
	rkueFxeAyrTKePk/c6O1igdTckeusknazRX3ndZbNGIGUvQNuxYbICKzZaFVLlSD0O/wzYf20Pz
	ikU2Uc5DxSQ/bZa71Ok6/YxirgtwLCxMBJjhQxs9X5n5TAEcAMOwS+cZTeNXyGd+LEPTTEpxFvm
	J0SIKyqpljh6RK/cyV5k9VUkDShCcCAwKLfiHXbmMRUoTJH9kO0dOujBb6FozB9R/1WLy5EIN8f
	1W4SWIrtABkzDCOkrDnVyxP98A19PGs503CZh/vTvFwSp/dld0BhTMuC9kVGEpsFG3GLx07lCJV
	vmXWfGUvoqlx4J5pZh1fp4xan+7fsbEGtDBUC3gxBiRV2AxGA9/nMF8GncCdfoEmOW0nuVFXv5m
	V33CKR9VdYEYd3ZSZ7E2Q3KnMrcQE/mgRsasGtxUmwdX/UrowMNVqX700Rju1dfwxhHpD9860WL
	lpfERWaB
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr10791348eec.31.1797307512351;
        Mon, 14 Dec 2026 20:05:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:11 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v7 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Mon, 14 Dec 2026 20:04:52 -0800
Message-ID: <20261215040455.33732-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

The MAC DMA engine updates each receive descriptor's address as it
transfers data. Clearing the descriptor control bits during reset does
not restore the buffer's starting address.

au1000_init() only set RX_DMA_ENABLE on the address left in the
descriptor. After closing and reopening the interface, a receive could
therefore start partway through its buffer and overwrite memory beyond
the allocation.

Reload each RX descriptor from rx_db_inuse before enabling it, as the
receive completion path already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ea2766343d51..ec28ed33bf69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

