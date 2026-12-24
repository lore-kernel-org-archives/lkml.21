Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099381;
	b=BfIhvtXga6pcMXbsk71sOzIVCeTeJ/d0yw03z6jgFeOYz4z54707LZi6Bl+1BzyKY+66
	 MhPj5jNzvdHIm1zeOHTpJUL/m0WQSkNNAvtYGKp+PwILLivH93MWBllNIwGKxHu+9TCbn
	 93kVrvfa9EBIpBH0XJYgbUKsdeRvk4/oK6Y3+6inHhGqdIMIO9CbeAYGP+kDbCazFM63n
	 tbwx9sACDP3EqQtOhwtPyWR0Q//Hsq8iefDWzZ8v0nw/WwNgG/PJFtL8xtLpvFsjw+zsI
	 VapsuY3vyLHoLVpCK8lD6B1U1dqovw01iAN4MYcycnMkeU2O6B9V/f+I7dTGqX7hyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099381;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3y7jDbJTsHBlt6hcT+qPyGJhJPOV9s8STElHg9X80yE=;
	b=s159VGjiEfOK0k/5teg+eEe1/UUj9t+2F0SQIV70rBCcLAEmF8rqzlPpnAvnkkqigsUt
	 5FCONGVSRwOcXbgfMJurx2tR2eMN1mXVrdDgNEee30zGiKxTbBuR09Dq0gYwmr2j5zYFc
	 XFoDHjEpmuIvCQuaaNZzHELFfSMJkQcie5/6bVLk3tWVkJdwHeGfY1G8Qnu4xW9rnaPVO
	 LWk71UCgYz+0OHZUWUN7ufiSgE5U7pGCJrnLtRCJg1RJ2Cfv/IZq/ipys9nE83oncORAi
	 Ru28hPLCB0/GY1TxU2K5lFvEOxtEbQZ2b5mTgqI6jV9yvNcsz42ChB4yv2IxYe7b2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="GB/0noTm";
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6E6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA6E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GB/0noTm
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3y7jDbJTsHBlt6hcT+qPyGJhJPOV9s8STElHg9X80yE=;
	b=GB/0noTm95Lun79oms8Y42ixLVKKJUeQFUTiCwbJ+BsIr9vpueaHh91i/UAGQoNhYrhqBZbDs
	DJvWZSpvxc1MWkcg8iuBxw6Bv+CI8mZbN1SdvlXM/GsFZfQYsaU9pFmxt5M+mpI0/YY47dVjgS4
	2KXAP/1SVL87d443l/9KMss=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jw1Wl4rldzcZy1;
	Thu, 24 Dec 2026 16:00:51 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8DA2A40561;
	Thu, 24 Dec 2026 16:02:50 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:49 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 0/3] mm: move multi-gen LRU implementation to mm/lru_gen.c
Date: Thu, 24 Dec 2026 16:03:05 +0800
Message-ID: <20261224080308.2694585-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)

mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
lines being the entire multi-gen LRU (MGLRU) implementation wrapped
in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
active/inactive LRU reclaim path harder to read and forces anyone
changing MGLRU to navigate a very large file.

Move the MGLRU implementation, along with the referenced-count
feedback helpers, into its own mm/lru_gen.c, built when
CONFIG_LRU_GEN is enabled.

Changes in v2:
- Add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU (Qi Zheng)
- Cleanup the unused headers (Barry Song)

Jinjie Ruan (3):
  mm: expose vmscan reclaim helpers for multi-gen LRU
  mm: move multi-gen LRU implementation to mm/lru_gen.c
  MAINTAINERS: add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU

 MAINTAINERS  |    1 +
 mm/Makefile  |    1 +
 mm/lru_gen.c | 3767 ++++++++++++++++++++++++++++++++++++++++++++++++
 mm/vmscan.c  | 3914 +-------------------------------------------------
 mm/vmscan.h  |  100 ++
 5 files changed, 3895 insertions(+), 3888 deletions(-)
 create mode 100644 mm/lru_gen.c

-- 
2.34.1

