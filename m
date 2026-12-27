Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383566;
	b=Cwv6+7qYJvyXLUJmKN4lqed3zqo3gQvXAvXrZEbTKd8CQc+wre2xk/pJCJzMCAlwhO3d
	 cDmkZDFchDFMstenKnD8TPb26gmIsZ6Y/D21Z1osp0aJSsik24kDECaW67BTszwOLZcAf
	 VttKMYYtOPI4NMmG6WZeGs3IKiXml/cF/uhJ1lfCOB8r4yNvBwtao1RV/mL81xTxcDyRo
	 ZPEHIhsdL1/eVTW1B9YIgr1jdvtKfdm68qr0JKKEClqtcl8I4Dlt7cvT2N8Ayitt4Sgxf
	 fuMUTViJWrFa7Es31jeCfzf6mbGlvQSyYmbqnEmQETsRaBAr0GbT8VEpL6nn9GBZ+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
	b=RXuRV5b/RMmBRiCjVv1AuYzQB1jOrMU5t3QiUFbDIhKlpjxAlcGc/lR7ETKBqnjrl7YK
	 iD6eosiBwe0zviwB5Iq3yv57y7K+TtXMCA97s1PijNgtN0NsXK0YYaBWf261VRHCQFGSK
	 dt4wcGVKjeRHxmeFfrJE3liOKo6KCKxBLK/MvQypRoZ68H4lAW3xgcwrhC6mkCuSgdrDT
	 D/B2Crb6JoxhFlmWuHXvwnqaN6vR1TqyIW6c6gCWEgCY/R/P875X+DDvTfG3dx/3GhREA
	 bGKUVti37WsiKBAXy2DgyFfkTNn+XJsz6CNdre8828Ru/bNXQU3cfnWdIcXCdV24tPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C088C606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C088C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so42526815ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383565; x=1798988365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=dd24bka7q1ctkT2dZL8lgcr7L4T8e4SL1A1bXJcvktTJr1EQNeFliApnnn+/EcEJlw
         1LFgO1IkjqBEwnnewc+GpesQVzqPtVMHn3W3IqpZinJiYHVJeCe6HD9QkxvqWuh1kZC1
         HmzzzDanW1LEWwQ0DliiD8ssEbSIz71RCWaCqgPIkbqG2JHf9GKT3H3hUDnlcKmgDjH4
         r+K2T/qgFXWjeXORcoJDoKiQFFjwqaz3BRBa2aKA4JmJU7oRGnwyduwCqxY0v3HAejWG
         /+hUzu46285EQLwEThLYzpaxbYKzJWGpF2l4x0oAwQJmIlS0TriX05Pfd0RoLmwm5vOp
         um/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383565; x=1798988365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=HM40yjCt62ywXKQGVTvP16MmJHHeb2pWH4GY4ZbtyAkfn95wKCF9NTOuv6CpERQPl4
         gfLyNbVgqxMNWQI9LouftP+cR6Waqs4dAA5qJ38cNBA468qh0jq5ytL97Z5r8wA6njR8
         FP9sukhVk0R5dku9/lFgYWBcst34S8Vf8Yu2+p5QYue3EhdklxmpsUf7obeBR5+GR8gt
         0mU3DhdSLCKLqjA+NAV3rxzbpDR4AGTfCYNhQ4gl8G1szrQivyM9fheXkV4WgvJfHL2T
         vHeZ0A1dDzf/xrJTn18D5GeyghKyArEPpZty5TzAh/JgdceCrNTa0DxwfYAm5IgI1YRA
         OBag==
X-Forwarded-Encrypted: i=1; AL+hErFLtjvfPTGOflbi2ffBN/eeOlXZQ0m+Qf0/u3DbZUwD/GHnwVFUD8IKr9ahEuWqv3KTek9MOifNKfjc0cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeSoxHHrWcv7FSTEMDmiTq0PX4LXusJZUONYfjhMI7NBS3tb7A
	hw0aR1a+2aQaiUe8kPdqANE6bl/NG3oOKV+Kc/S1wOx/D2Y1+7y9h9P/SFXM1ibTlnY=
X-Gm-Gg: AZFdTZcZV7Gd/h41e3598z0CMlizgoJp/4O7EB5x6CCcWs2GcpICGCrHoU6Lk5QIdEF
	IS8t/jaxjATRT5itmD2CPZs76zvC7Px/BWEFBb9rgpv8vhHG/GHgO0QM2RF5MmVm9lL66ioEGDT
	7pc/QWSmphwS4enEhfnG/X/EOhZj+NBiZBh3B+hhgRCoJMLHjib/a5ntQX8YQNNOwk6gpKeDTpD
	v28jieu7PEHk2QYWY41TvwC3urWf/mqLzhgFcIF6MjXl9Z/IQM2EfyhDhqxDifaWmw+CRahsk/V
	o5NRuPGHsp6y8KJs8VjDht/ybc8BuRTPLGZIw5T12Mt6eTxp+G11ZDdnoHFK17SRFNpAp6WXTeL
	N7PUSZnHQHqHogbsby5nRgs57flR1D7W3OO09bF0siqnk+eDSXU79CNfmvjgdiwEDD3OJ74C0Co
	yPP7j3n72HvxHqUShvxspOMrDf3DwF/BZ0p4UjBV3vHuobR5cXlBqo5qFdJ7+DfKVZ1vqlTzOSW
	KKTM9/9yFlaQn0AxK7VhXGOLIo4uhzOLFBbOSimEZnvhI+x8Hb5c74ood4PLv0v0zUgFuYOgmid
	N3i0WKhF2dLIk2uIKecw3kNrXxFP2tqs4Lj/4S3Dkga+7r4IsY4rJJdaK/Si2y4T1PLLYozb4gQ
	om8T2H8JNVxCA1CzcsAcNgvAs9DDCuKf2JSXKmxBTGKUcQx0PrR57UZvDZZSnqU4aPT/scgVmqe
	6qnQWMsyL9uGdBozYvwI0EgNschBWf
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr10632777a91.54.1798383564978;
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 2/2] bonding: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:11 +0800
Message-ID: <20261227145811.1464203-3-manbing3@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227145811.1464203-1-manbing3@gmail.com>
References: <20261227145811.1464203-1-manbing3@gmail.com>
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

netif_is_bond_master() and netif_is_bond_slave() can be called without
RTNL. For example, the RoCE GID code calls them from a workqueue under
rcu_read_lock() only. The bonding driver updates dev->flags under RTNL
with plain read-modify-writes, which can race with these readers.

bond_master_upper_dev_link() is a likely case:
netdev_master_upper_dev_link() emits NETDEV_CHANGEUPPER, which queues
the RoCE work, and IFF_SLAVE is set right after that.

Use WRITE_ONCE() for these updates. In bond_setup_by_slave(), merge the
two updates into a single store.

bond_setup() is left alone, because it runs before the device is
registered.

This does not change bond_ether_setup() calling ether_setup(), which
resets dev->flags before IFF_MASTER is restored. A lockless reader can
still see that intermediate value.

Found by code review, not by a KCSAN report.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Compile-tested only.
    
      v4:
       - new patch

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b3..0004df1965e3 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1576,8 +1576,9 @@ static void bond_setup_by_slave(struct net_device *bond_dev,
 		slave_dev->addr_len);
 
 	if (slave_dev->flags & IFF_POINTOPOINT) {
-		bond_dev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
-		bond_dev->flags |= (IFF_POINTOPOINT | IFF_NOARP);
+		WRITE_ONCE(bond_dev->flags,
+			   (bond_dev->flags & ~(IFF_BROADCAST | IFF_MULTICAST)) |
+			   IFF_POINTOPOINT | IFF_NOARP);
 	}
 	if (was_up)
 		dev_open(bond_dev, NULL);
@@ -1719,14 +1720,14 @@ static int bond_master_upper_dev_link(struct bonding *bond, struct slave *slave,
 	if (err)
 		return err;
 
-	slave->dev->flags |= IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags | IFF_SLAVE);
 	return 0;
 }
 
 static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 {
 	netdev_upper_dev_unlink(slave->dev, bond->dev);
-	slave->dev->flags &= ~IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags & ~IFF_SLAVE);
 }
 
 static void slave_kobj_release(struct kobject *kobj)
@@ -1862,7 +1863,7 @@ static void bond_ether_setup(struct net_device *bond_dev)
 	unsigned int flags = bond_dev->flags & (IFF_SLAVE | IFF_UP);
 
 	ether_setup(bond_dev);
-	bond_dev->flags |= IFF_MASTER | flags;
+	WRITE_ONCE(bond_dev->flags, bond_dev->flags | IFF_MASTER | flags);
 	bond_dev->priv_flags &= ~IFF_TX_SKB_SHARING;
 }
 
-- 
2.43.0

