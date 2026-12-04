Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380930;
	b=gV1THgDvuES8f3HO1tjtIR9U+iBvYQOfr9qJxEe1jf9Lfm2FFUuJWje6Np3dDa/1qtpe
	 q3jHkx8p2Jb4r1m+Fw1CkM69Bx5iqehk5uGUEDkChiBwSFnfeA+m0gqTNohOYjGsQ8g5G
	 ndsCUTaU379aQgz4gkLW+PLTM7vSiK4AXKRK2ImzXxweskVofLYojPkFANkM9EDzI4Cyk
	 FfF6ti/ErWAlNM1TWE65mBx1+nztqT8B96nbNHub2+LfseCcEvo/QWZEHKf6LgRx5yQ4I
	 DuxLp0mw/8gONNh07+1frSKrgG4YfexvHESFtvVeJ/hyKKExYjOMj7MOo5SKzDgeLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=uD8nPuoZRALzPp0w28Mk4tSOJ74d9TejsdPHDoxhmwk=;
	b=xxbWu8YyUSmc+ig13GNsLKZEryu/sxPikg9ahAy/Wvw6UiSwa74Vhzi1cdaHQ6NYtVYi
	 k+6oKvd5XKbQPDAek+GiIyMrly83IBab6xmzQWO3VOwEUIXU88W4DnAGV9bNTHPROrnwp
	 31R/WPX7tdiHUPy9Ngp3rwTcZ4jX0IjTcmUqcQJ3fu8Zp+LC67o4Htud1LStqWs029QKq
	 Ac3rkdZSWvjldwObADK3jtGSVoPk7C4QChnymPlprE/4PfOxjrAtrej2stU1EMAT0ccw5
	 SpCFJjX8SzYF9U5gacvb5uH/18ySRXhZQheLEaJz8GXZB/D4X6afXLYvKcGNAAUL5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806F2606A32C;
	Fri,  4 Dec 2026 10:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.lan (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 571f7237a;
	Fri, 4 Dec 2026 18:41:57 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Frank.Sae@motor-comm.com,
	amadeus@jmu.edu.cn,
	andrew@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	hkallweit1@gmail.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net-next v3 2/2] net: phy: motorcomm: add missing trigger link
Date: Fri,  4 Dec 2026 18:40:40 +0800
Message-Id: <20261204104040.1337202-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179612269042.3146.16320045925624198098@kernel.org>
References: <179612269042.3146.16320045925624198098@kernel.org>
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
X-HM-Tid: 0aa240a57f0b03a2kunm16ea373d3daad
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHxgeVk0fThoYT0hKTkNOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG

Hi,

> Fixes: 355b82c54c12 ("net: phy: motorcomm: Add support for PHY LEDs on YT8521")
>
> Should that tag be added?

> Adding a Fixes: tag would also mark the LINK plus LINK_xxx issue below
> for stable backport. It may be worth resolving that issue first.

No, its absence will not cause an error. So there's no need for a backport.

> The code just above still sets TRIGGER_NETDEV_LINK_10, LINK_100 and
> LINK_1000 for each enabled speed bit. When all three bits are set, the
> returned rules become LINK | LINK_10 | LINK_100 | LINK_1000.
>
> Does ledtrig-netdev accept that combination?

This cannot happen. 'link' and 'link_xx' cannot both be set.

> A bootloader or hardware default with all three bits set would read
> back the same way.

Write to the register to simulate this state:
# mdio xxx phy 1 raw 0x1e 0xa00d
# mdio xxx phy 1 raw 0x1f 0x70

> Once the netdev trigger is active on such an LED, wouldn't these writes
> all fail with -EINVAL?
>
>   echo 1 > tx
>   echo 0 > rx
>   echo 0 > full_duplex
>   echo 0 > link_100
>   echo 1 > link

These commands all succeeded.
# mdio xxx phy 1 raw 0x1f
0x2470

> Only "echo 0 > link" would succeed. Sysfs would also show link=1 together
> with link_10, link_100 and link_1000 set to 1. The store path itself
> never allows that state.

So this problem will not occur.
