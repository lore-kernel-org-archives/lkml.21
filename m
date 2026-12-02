Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251817;
	b=t++/zo1MLUoYAIPWXq35jfZgqxBcrIETkT/stNqpwHkasU5WtKatacaYQdOrhldr5aF3
	 MRl47rtQElFImWhZdwMQAiFlv8ugLDepDCj4T7vEJtOOq4OpUHRJNyroEu8Yiqh4CYc0g
	 kZfG2VFiB7eODVBY6yNfd9vp+yY9OJQXYb8Fqkhcti5SHv3JbBk2ZQBKiijiEUPGNWbt0
	 gyx+mhe9gdUZjCSWfj4JFf0OQw48XoieZoT9e2tZwIGzowUf/ziHOGwOe7AeiZKZxVSZc
	 U5KiGulyQ+YH6+U3t3NW1uRfb9KEzOp0wxaJCCWaLYFlJG60JDNmkEeP0Z/y07kG1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=VX9hZ3M2nWQJmxCClmJVv95bA4qmHrrEZxbF3uLqUQvp+iyM+dlJqFi7DrimjcjW4AUV
	 z7CzDdGHeKC+8uaF0Ya3xdkdADKRRC4eiZJgONaFjo9auRVC1kuaPUIi4eHI9v8w8aj/T
	 40GhRGmgzwDF+qCXU8bMxBkqLh+LxQ50jkxOT0EppjcEzs2L9MUnaUKStaVY6uK87JB8Y
	 3T6wFw6t7VGlZcTdTk0IdyDLdmtQMCpNWnR8P7nd0SVBmU8G1YP0gD8ImIisUzvQQmype
	 Gm5S1QqC3pJO1q0I87jHOSLzRtGP1TNjx9sA04A4n6VHV55RHBGqYqdp4dkQfsZTEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrxy73Ew;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88123606A6A7
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88123606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrxy73Ew
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5786e099cso14281312c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251817; x=1796856617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=vrxy73Ew3iRCX50xBYdgLZJ4pp4sd5Z5Avk1ORo4xoKRRrBZuRO8qGB9Lle2oin82E
         v8WPEdXw2NJZX/ARcy9YHXt9kIgSdxmfxcffAockkhuXeXTfAVR6VF8OC8VnBwqoy5tg
         94Am6xNOXjkfCQCFl3a+N8oQDyCjG7u6du7cw8qiaKxpgCidZ4o0ba+vN9SEqUA6JUfR
         9VGu+MKa0PGhn2Z52qvheAA26oYaySoSsmn+4JdNAONMmyscX3U9D6//b5JZp/oewfWd
         k2X36lTT7UQjgiXa0w6w6ZhZ7TKpdxjSRJ0aQh7e3VYuEL6+9ka+uTXDJV8CH+1KRiOk
         nW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251817; x=1796856617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=XL7w6Kizcrl72HCTTQrgnQxEZBhoORb0/2it8bs/GuAVFrBN6MeBKNvM1LDu8pl8RC
         1vRC87oDwCLY8Bb2TVnOb4M/uGtUQkMvK2sXqBBfFjFjc5VGrW/NhnJGcRbzyO0kHMi6
         5YAadwr+ISqx7MvbTeuWxovRUi8yKRFpQ0X3EHdPtlsNdeR3N5DXXW090tDNtAhaUzmG
         1Jsc6obcy0+sA64hp6XiUbyefapn6TgNNdG5Mj12RKXBLwhvclOeiModO/0jE6VOb2XV
         aGNWuz+oavovYVZEnlp11GkWF6tKFwt6JLKsoz9zFOS8MpwKgnxcwy+UZvosNu3KEx2p
         t5Tg==
X-Forwarded-Encrypted: i=1; AL+hErG21maNo739Kxvl07hB42LE9fZqWJuCJCzbxBIpFEW8+xWKMq92cSKsRCT4iVDXEROGSqjWQylMin9+Jyo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YXa3vnTlf+QSMq1ik1C5j2kUkAe2wtmlRbXSgx/eDyTJXcT8l
	NGPlJea38QjW0CluxkrxHnCREBoiHr7CRJjOKrA5FveOg0SsWxYVTa3/6jE+DQ==
X-Gm-Gg: AZFdTZf+VaPhhbXHhnhFfc/ooNHid1ZKilcKcfJ/ZHlhK84n2wn9b3sBu5Xw4XFOwLw
	lcKiCwP1BgCj3lX71U5JHpAolNG2qjlXc/G2OnxRoXGI5ghoE07HnlDmOtKPjYZk1dUGvWNt2m4
	5pN2j5bv/3vy908JuyIWYVIPmy/2t27XFIPdZO8Zon7eNFRJoUNnMTG86GJmCrLVdvO4kpXkecX
	0GCVEhH0/TLD0D3j1ibQQ7A2YpBLnl3vN7h2uucAToyXhe56ozwQ01KJoGpMkEKh1OIgosGB1P8
	xKk+ygX7EY8MDEwlJ9j6VUcEJZJnBC420vEOLYN0l0CzswlXA6VEC9VIX5FSYO5zv76mCndGOwS
	CkIDl2osQZNOaaRpOQupkdJLsj9BQEfUcbf7KN7EZRGZvTI/GWrwW2L9wGxd8KHgeVcpIxUppGa
	LOT6omXhHJqddtf3Crziq2tbmPmnvybhXve/3T2xII5vL9TLZBT3lWXH7+knA2NIQl97WF0IIcX
	UlxdrQqAHooF4bnMpTf0NcBs9YCxdOfQAhMFsQRT6Frvj/eAY0f3BskKLv5CWSMukfAhwsz8n4i
	4fHNr1WCSVZGk6M0aPZCcsDsptz5
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr42423155c88.19.1796251816672;
        Wed, 02 Dec 2026 14:50:16 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:15 -0800 (PST)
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
Subject: [PATCH net v5 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Wed,  2 Dec 2026 14:49:54 -0800
Message-ID: <20261202224957.3043478-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

