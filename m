Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961555;
	b=H3VxG8fuYexrZD0f/rxw6rKtJmSBltcJTc7B1rjzcOCFldftyNlox5jga/b9K4kbSOxA
	 cz3OuMVA0oQFALlqwsGdqOUxrnCUt/ArIg+0vJzav3L3KGKLXt2MRFsAUAO6xX3rOFLpM
	 vLmEARWppntIBky4NAU6U8qfQq04q/Q9RCkdatIGbvx3m4b158K1CaoEJIXWf9mQrw2H7
	 zSjQsHQVuW+DWmXtFZOX39JC/1LjXiaIi+thqh81ksxPbHsGm6Peho/4muyKGZRrKsgjw
	 lc+rQyjjVuUBQeVep/1q+BoVAN3IQiWmgc537r4/Q4Is65qOK7NNPejfZG8Ay+hKMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=xOYYFVlJcJ8sNdWTDviPqstgXR5elG/mD5epDfUX20YQ93qVgIqxR/iHpm3kpU06yPwx
	 oDkzg8yYiJQN8yocIn5vvHdPX1nY9tqpQCOFpqHZrZTfCn84veqjv3N4+tqtW7QlAXbHf
	 400Ju7sYxLxFM4z0C8vbjTvWsZ/riV4sPLfY3vKa2Prcg14v+HHGLHOeZHNFH6DSpz445
	 4IlvNuoktv+L1giqQTwLStrG7f3hIjb+KxJmNE7zKRgiCLzS8H3eknOSyR9oY+yC1jUuq
	 1qDapV70gj6GYrZxpYMiiEr59hvluFAZ22G6ggZBROBNsm7UJYP7xy5tanW0XsZ22wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSayQHGa;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6540606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6540606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSayQHGa
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2016503eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961554; x=1798566354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=PSayQHGauRZm51g4CFkOSlvWxqIgFjBtDAKb1zzLTJET8mKXh+h6yWZv5R2JzLSEmj
         mrBV8USCBkuqbDE6Z0Baapyox9cENKijRwbMpVFHLXt39shW2W/x6jYWuQDgulvK6QKT
         TqWPxcfrZe66NxVLz7ThrhKVqU0wTudw3IYY/aPSYOyUtDv4zHcTQ+T3brcq5krxBxrl
         Rd/l+9VBNforkUBjLm/iv8CPqSls1noimzVxA3zTcMJxLNA/3aXB1j5siW0BLurRyS8c
         QWbz0DwV62mIuAksStKeVpThZdzrentwJp/9vsryLOHQ1ZzlU/Y43o9eP8Df3/CQMg2J
         BFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961554; x=1798566354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=gVWV9QYKSHCznM4ZPRvzqK9FpoXxxRLjE6uJ5L49YAC0YOXAm6lL+BE26fXvTPWsev
         s/G5Gx6o3xxUbE0wrs5F+eOQMCZ/u8C1bEG6OK1xoGztYEDkTSNRWQq8lakJKPGUMaCY
         P4Z+tc2ZwyD4LOUsHLkt1d/1SE7G4XIJNp3OsPHf+3GcROuzRIqpKiwWXBTDPPQ16S0I
         glmUxH2fMVWUSzON/4KxwOMkzghzctocHHx59ZuEcqrj7M+mPPvj5KUj6YPMfVv/TSew
         gr/9lMtobO4/CtcAn7pj7eSlsvLoAZv09/ue/wtenUkoQwBWjU0dqJPsVoh7x4pFK2Zv
         YJoA==
X-Forwarded-Encrypted: i=1; AL+hErG9SkahLZoCexk24IKjNKjvDJMeuRLpUgUcClupeecukiyyV2czL+bUlg3xGviy2gnbtvtC4GPbfQiidgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM6ok1bYYLhxrUysXqXV15WLWOurNELhNDKnf+7ncTD62LbKPO
	qvGB2QC71oHF3OFw4xYoiU/BAZlxNZNM5elp4XMZG0/Gn6jvwpNYX3TX
X-Gm-Gg: AZFdTZc55RnTaoiaMvM1yzAAQfxoxjTJr59v0MvQ8J8ajdeUD8yHJylDTT6FkVilh7C
	WAutjOKUsWXXZi2Z1PBayKexNLcEv9eImg2ylHS52yhxpDqEHzNnR9YihBsVPhLLUuQDSLTttml
	fudie/Ows9ePzruQvJ8QZdDRY/VInH6/gnlbLycTedC/pKieV2krSzCTlRi3d97ew6nNnEoSAoB
	HVD1uScKdj3VYapfpq3AkeeAjqi+WVCkS7q77PBctTK3PiO/P62wTcWMK5LBSJQ9mRVf/X9qcO8
	LZc17qFbtiJ1d3ctWgxluoN+wQelXkNMIP34kwPC4XBxnpOL1SM8CB6RvKZX00FHJ8epE376GIZ
	YPNtCZ2JDQEF9K/H4/leIB3JsdFlPllQfEIDgeb1jSrM9TxEKMD/UicByCUcE8lOrFk5wPLzRaZ
	j9xQIB1O8hjH3JlVx7EB8k7+qdclsOQf8vy2VyumbhsfVF5bcjhLvY08kc8ZhLLlNY6ZxG0ANg/
	TK9Y+Qxt39P/fI1g99I0eaJ8pV2M+Lx68K82TXBfYhHkcM8aPR8MZcHp/uD5Xtz4JqV2t33FGZT
	wnHh3a7ZNsGjEC1wcSzaBapXMlqtqQ==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr3927212eec.15.1797961553727;
        Tue, 22 Dec 2026 09:45:53 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:52 -0800 (PST)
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
Subject: [PATCH net v8 07/12] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Tue, 22 Dec 2026 09:41:28 -0800
Message-ID: <20261222174133.2885567-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

