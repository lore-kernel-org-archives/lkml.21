Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099384;
	b=kOoCKiwzkCJMs/NbKHtNo0fyefHG4It5/SAEhc4dLi1ZqaZonYVMbq2YLnZAjKybaGQU
	 mRxPuEMrzOTqIOYdYPRcx9LX+5t8iob6HmmpM/gO9HFK5OFRbAIAXWGOTF2eJ69Z+HlJi
	 g5WQ4EkhgkCGegvS5tPd4Zr0rT0SAm0KOgZWzN83nhK9PDsjjzsHQE2VgYlA1syC+RxCN
	 OlffOl21G6EmlcwBu9e0C5DhWE5VpQ4EAsjxXg9WFlPNe97H14OEFLsZ4mHODVPAgtVB8
	 h3QRRMTNgfLcimq3ET0RhGmuczJ3dnPa8jjApAtcwg76VlL23VfnjGqTUDgqOBryEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099384;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vDYwOaYI0N/Sa2tUHNh9wbMLkMgDA8xLrniAkKeY7Qg=;
	b=a2Owva0EnUZBFoqrxbqAkmLkMxx5jlLQ86Hnde6kRNpP6qDAhaC81lbQFU9AijIqel5u
	 jjRzVGqvFb6SkChOKrpdpr4FNdNPSLSWeHUH6Pa+Qs2IpCE/OUKq30Fo9OGiamuMOXKC8
	 g68ku2Ybxydcsq/m4SYPJfT7j5fLs3Cb2p1hCKBqJ2r4UrAAtQoJRb5dO+2VtbovRahnA
	 utJx8jcf1wIaQAp6d/uEBq0pr9alMT9Ojh0/QwfSAwl3n5taemVjOi4DqGloOO8EEUyS/
	 bQUqWlBOSTPqxpQ4NQpHz8XDDDPmPFhkGluDnb+MVVXsTkccEaXMXypIAq7BQipL/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pViLbwOn;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E996E606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E996E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pViLbwOn
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=vDYwOaYI0N/Sa2tUHNh9wbMLkMgDA8xLrniAkKeY7Qg=;
	b=pViLbwOndV6CY4riFjZE+ouCr9LoicrHOw+Iyh4nJPji10H70rs+YMrdV4B7hf0seZ8lWIAED
	kY6wP1ZOO8RyU3rE1pkeXCoZNVkWJi398HDqrCE1YB9O79Pil5WMQKLApFsuu7YgK+YyVTI/KCP
	n7sfa3NdGx5c1krq/bVnJ5A=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jw1XK3cNVz1T4KV;
	Thu, 24 Dec 2026 16:01:21 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B4DA84056D;
	Thu, 24 Dec 2026 16:02:52 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:51 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 3/3] MAINTAINERS: add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU
Date: Thu, 24 Dec 2026 16:03:08 +0800
Message-ID: <20261224080308.2694585-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080308.2694585-1-ruanjinjie@huawei.com>
References: <20261224080308.2694585-1-ruanjinjie@huawei.com>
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

Now that the multi-gen LRU implementation lives in its own file, add
mm/lru_gen.c to the MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU) entry so
that patches touching it reach the MGLRU maintainers and reviewers.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..ebb0db095ada 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18009,6 +18009,7 @@ F:	Documentation/admin-guide/mm/multigen_lru.rst
 F:	Documentation/mm/multigen_lru.rst
 F:	include/linux/mm_inline.h
 F:	include/linux/mmzone.h
+F:	mm/lru_gen.c
 F:	mm/trace_vmscan.h
 F:	mm/vmscan.c
 F:	mm/vmscan.h
-- 
2.34.1

