Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750548;
	b=vKu0vZ+NOydiFxzWddmAMbY7S+f1kS5DVyAG7YgHmvd4hBnGko8dyzu9smmj1fyEu6tr
	 55cq2+gt9tAdqvOAr+eYhKGO37NYfxBYYYgCOWd0CFd4jnAUltdEQEW6zfaXY7H/3QYQW
	 uUloG7pKiRjX87Kxk39mp81Wf8H53nc7CI4WWmqDiSZrE34KJMzSzWreJwG1+bd40l3hb
	 p7+IB/nF6d2EHKEtNqnsBZaloUEFZSB9Lud2LhHasg5yMTMSZ8TJwlXv5xkM4QeUwvURi
	 ddLdOch6ZXaZHLJfFYE+3ILC4SEqijOOKZbzamknZ33t8DMjSGtf34odCEAQSRpX3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
	b=nSGIKMFnUECVjqTTwTWuJghk+pRH3BeICJuA5MPNUliu+zQoxeqNuTBXDyI6LaZcN1jc
	 xssGL2/G1+vtK8tn/JYScaENlVCN36+J/5yNs2AP7C+CGMGUGG834ajy5EWkfLya0wNK+
	 UUbaxXG+Tt2+My6WL2K3gCkNdpQ7LdbKbEILcRgW1RYqCxtFSL2Z9qWWeM1HksOJZa532
	 758GbKQZQt/mozY+Xk4CepKHQSAwQNOwHVIFChv4VMwxC/Iv4iVtPGgzPFUVPP/u5U0v8
	 KoVgv1DQXi37xHUSX7fiai8silyS/8baN4TPoCHckA3Cp+fMaODA4fLYzsC2dNJdbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nmNL/QV9";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE3460A381E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE3460A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmNL/QV9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so8034607eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750547; x=1799355347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=nmNL/QV9wJtC+7hi8uhBLdTqDt++Cu5M+p1BeePcIhDyqsrN0g02pp3kKGL2M6tcXY
         FljyudC37PWwf/JSyuDsVYYIE7wxAZXe7c26odhBezg2b+/xZeuukkokZa34P741xx8I
         eFUz9QLPza8Mqq29W/mAhNbSVyDzuZRfcaI4aijEn7A4EN9JwMmD6fGBju3ULesMeL9A
         LClGzHefEQkGqa0TpYNR68johVcOu3s7XIJhaYAtLTHDsOUKGZgpa9IiJY8pfURcQOJz
         mIj1Peb+bYFPYuOQsyaIH/pNgu2DhDuf0AZedr4jmlgqLjsZzbFm6NFXH87OPupT3rkV
         ntHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750547; x=1799355347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpAFEpTeuLRSQqMgMJNCajBv7S4XCzLrNdreuKjhk04=;
        b=qYLjc8wg9J5O26me3yIzcl4/hbKc8feQcUkkeOoO4ycDM4WjR+JTc7X3OnjgjmSUIB
         vr/wD74ZlkPdYVowK9NM28oMY++Se/t7P1z+W61LfSZNU/xtD9i+T3IbLj44rUqYGXhz
         JICrb/bZW9qJdDwYrnWwdjpNo6a2nJ9hEz6WAbWPKRk2CXbtjhlT/bjqDVWlhyLiH3Ct
         o8+/erkiX8LVf05LPrBW3BQqi6M6d/1myCMqLKSIGzIV827uiB1hgLFubdDL2zs/O82j
         VkIDQICpBm9QDGVY23nrGaH4bPSPWkoomxA+tEyEo0EbHx6aroirs1jlmTJP2hOwA952
         3Tyg==
X-Forwarded-Encrypted: i=1; AL+hErGQ5yuEQjRD9hsIu3JJ00ZKYEu7OqE4JYRhQFyuGhH7KeuGlGDPJ1gLxBa2lMEFStmTKXlFSMsP8q+SfC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRq5GQD1P++LdSEsDvICxG61GYKViN9ELqgY8MfUv5dgnccLpg
	cvveXuhgxLDPrPtpaQP642nZQXaBHvRYdWd84cR69LsHdGeHquQO/rfl
X-Gm-Gg: AZFdTZezfKXg1GqtQQU+vndFEuP8wHx2uSDxxidwQkHJxOlzf6AKn107r2DHBPXGLM9
	jNZlxxYHnFygcJ9YlQfxrfRLkfbLL70XUix5z+HIoznYA0lkp0YAwFXBRblZxThLjLjFbtwsM1u
	uCAGIDuyNAr0y6/53CdwSiHwY35HUAL/TlpzA2FJRnn2icZg7QJqdXY32s8R/8vcfm4e5Lv6TF2
	ISuo51wSF4j7zeeZmcNdj9+s4grPa1JvxFl9JuQXGcI2PbAUwfT/3xV1I3E8mcMBaejnegrOBN2
	KslsvdKDknigG9XyI/2i9e+fZxta/YH1iRdOCfKnimyuikPpMlkrKEmEtKOhTkwUU4YSWvxKMcD
	tmG77loOnWmAEOUG5JoZPQTf0ThqhX07TpqzKLX4Tw7itLpDGj2B0D4di1thE52n026MKk8fnFL
	cDIsHbwv6NU1fpqYs1ivDLhUnfliZ7+lO74UGMlgbDnuvXU7lmz8dMiQHgPSOHpwlOPcyek/LrH
	QeJf+ehg2z99+DXnX95zu7XyPnD4MJ151h83n+rjodCxdxawv5eUXmI9ggj84xdlxsjs6dRP022
	iiiizLbtUB3Ad9qBf1QPStWr/ZesEHgRfzT+qOVuW0XPwCgP8PY=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr23095388eec.9.1798750547398;
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:46 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 08/15] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Thu, 31 Dec 2026 12:55:12 -0800
Message-ID: <20261231205519.1376908-9-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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
index f72b4af3aaf3..3ec130d1e47f 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -727,7 +727,8 @@ static void au1000_init(struct net_device *dev, bool restart)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

