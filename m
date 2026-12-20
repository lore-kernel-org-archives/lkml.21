Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762494;
	b=0kExcdgegj47zyU8nts4eQXvthphl/0ND/w9/FLFSHf4EFXN0GUZaIoUdUuueobrtXAQ
	 GAwU8RXTm+Xca2v3JWe5s588ccKSHJ30qa0ZsoD31Pj+rEP5wZXCucl9sZUOGya9r4qnP
	 dSeCT6PDndEb4HUsD1wHmYuX73qWMl2tg0XPVFWOox/imu9ssgfePfbtzjRGvFTBVdqvA
	 rNo2/19Kt45oKtfYmP1HtdmlW4hMaObVhraYW3oxfr2bBCRE/IE4GAoKs9E2PcwPlhGNi
	 ZgwkBnfeAdu92hH56DMeRY7FYEt5rDbb3tjoys0kaugHUh77sLTLIwPRba9kKHxo59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762494;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=0gPNXfjgI0dwuisy6367zrN8jVKPiPnYyT2cn12tTxA=;
	b=1+Iq2i/DhK/wursnQv8JVmQJAtqHWrZHlXDYsKYPS0MqMSP9PlicXR7HpZZAriCAEyKh
	 //ai3IkHO6tQU014oAeEQNBdSeEj+1IdknFb10ixLEifXa1SP7LlCXsiWIheDKF2wqPnl
	 MqZAHtbjYffyYUnph0KNYlFOyHDTO71YoQYgjun8DMSG4X0a8sbpUwPLN0wuxGCUJ/nlA
	 OQp9nT13T3PR0C+9PqDHiZSdPlQSZiCLfOA1sHCn0zay6raCuk+PG28QiFCF/CuJVL5Oh
	 rAHPJjXClTdzmq1HMxdGVcg8mQQp+YH2yquEFZnYq/Q8/aH0c/mi9KxVZ4egJwqTtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=AXpJHzJ0;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87451606A31A;
	Sun, 20 Dec 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87451606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=AXpJHzJ0
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190eaf04;
	Sun, 20 Dec 2026 18:28:10 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sridhar Samudrala <sridhar.samudrala@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: [PATCH net 0/2] net_failover: Fix stats_lock init and RTNL RCU dereferences
Date: Sun, 20 Dec 2026 19:28:07 +0900
Message-Id: <20261220102809.4083760-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292fe9f9c03a1kunm6a724016abc7e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkkeVhhIGExDSh8fGUpLT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=AXpJHzJ0FFD9U87GK0QDw0t62Nl5SOerYnFpj1sinaTE0lwzK6OiHKq2OC8H+IyxmC1k6agqEvZ6vzOG9v0i5buirk6tAqciJB0i/c2l2kRCJrZ64PeFM2fEzRMPdiDMk7iavuUvhCzIuqw0dK9MppDx963IOLYbbEQ4leb3jkc=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=0gPNXfjgI0dwuisy6367zrN8jVKPiPnYyT2cn12tTxA=;
	h=date:mime-version:subject:message-id:from;

This 2-patch series fixes two locking/RCU bugs in drivers/net/net_failover.c:

1. net_failover_create() never initializes nfo_info->stats_lock before
   register_netdev() invokes net_failover_get_stats(), causing lockdep to
   emit "INFO: trying to register non-static key" and disable itself at
   boot when a virtio-net failover device probes.
2. Four RTNL-protected control paths dereference RCU-annotated pointers
   with plain rcu_dereference() without rcu_read_lock(), triggering
   "WARNING: suspicious RCU usage" under CONFIG_PROVE_RCU once lockdep
   stays enabled.

Both issues were verified live in QEMU on x86_64 7.4.0-rc6 with
CONFIG_PROVE_LOCKING=y, CONFIG_PROVE_RCU=y, and
-device virtio-net-pci,failover=on (boot, VLAN add/del, and PCI unbind),
as well as x86_64 allyesconfig and allmodconfig W=1 builds (GCC 15.2.0,
CONFIG_WERROR disabled; zero warnings).

Runyu Xiao (2):
  net_failover: Initialize stats_lock in net_failover_create()
  net_failover: Use rtnl_dereference() in RTNL-protected paths

 drivers/net/net_failover.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

-- 
2.34.1

