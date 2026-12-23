Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016069;
	b=ZuQlhSvY0wbqug5BXE/VIomIPHDzs4kgDK0EPr51fXr7kay6/jNxnnkkx/NxbWIqe5Ea
	 Ribg+m1WJqz4CmViIH3OVzJ5+kehBCP/dL2t5/hQ/fGEpgZ4m4A3fcFhhyf2SzkSW3Py9
	 +/ghorihoCkX2rs7DtIIeYyYGaACWxAbQNJfKN2m1Kv2s96PWlD6GMrP3a9JBZG6hiB6C
	 1/t4It/3APxeEI+MmQE3QwmcmwiYGSkoJT6uVX/utqeuJUq1eHFRvnBBw8NTC//Yee/tW
	 xMwmnti0tKhexzGBVeObSYVrgCd8I2bfGYaK/d6lVTJabujcw3kxDgaR1zZPxVllwcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016069;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Ra1M8JqvVc93yK4iygZWUjJDbk2Pq8omkPF0Y6OtjWU=;
	b=JBl4rO5fq9V0nm9ZDDeuXBq0h+QTlF+2ZvfW4FRWXk+gE2+M4JkT1TlTKDkW0PNflDMW
	 CyiOMdqqIyDHqZj3VvpgMkr6cpyVzmvmcsv+xenvwfTTWaylGczDYW7wV1sH3dix6oht/
	 /tl/AgFgdInjKrOC7h9iz8Cw3nZ3De+hAeDgeqvp+/Len4/ioiQAsdFhib2nFflS+eb84
	 AP0u0gvqcIeYdw+miq77oDQYLiSymIgml1nfrW1ripV3D7nGXl5U5C9GsuOQ2ccG8G/Hx
	 x+GwoKaIm0U3PY/Jt1QfBvJLY0TJKcoGsezeLtAFxP2lNkRZ8sMzw6xFaHEIFxWoQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DXLBgDGp;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0625606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0625606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DXLBgDGp
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ra1M8JqvVc93yK4iygZWUjJDbk2Pq8omkPF0Y6OtjWU=;
	b=DXLBgDGpDHH6esTKtREjZj0ZTI6t+ifwsEZGEMkIgnkpmWfpUJm+bZJdyyon7AOiAEHmQdr5X
	0cNKeD9d8fRUU8L86lCPLB6+W09UcPDkiwDvDvWKyJgiuAoiKCMKp8UUPI/ZZFdhka0WKqoB+MF
	whAga+VbAY9jos8t5EYuNkI=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvQk80ggVz1K97L;
	Wed, 23 Dec 2026 16:52:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B831740572;
	Wed, 23 Dec 2026 16:54:24 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 16:54:24 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <hannes@cmpxchg.org>, <mhocko@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <kasong@tencent.com>,
	<baohua@kernel.org>, <axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next 0/2] mm: move multi-gen LRU implementation to mm/lru_gen.c
Date: Wed, 23 Dec 2026 16:54:40 +0800
Message-ID: <20261223085442.2106710-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
lines being the entire multi-gen LRU (MGLRU) implementation wrapped
in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
active/inactive LRU reclaim path harder to read and forces anyone
changing MGLRU to navigate a very large file.

Move the MGLRU implementation, along with the referenced-count
feedback helpers, into its own mm/lru_gen.c, built when
CONFIG_LRU_GEN is enabled.

Jinjie Ruan (2):
  mm: expose vmscan reclaim helpers for multi-gen LRU
  mm: move multi-gen LRU implementation to mm/lru_gen.c

 mm/Makefile  |    1 +
 mm/lru_gen.c | 3818 +++++++++++++++++++++++++++++++++++++++++++++++++
 mm/vmscan.c  | 3864 +-------------------------------------------------
 mm/vmscan.h  |  100 ++
 4 files changed, 3941 insertions(+), 3842 deletions(-)
 create mode 100644 mm/lru_gen.c

-- 
2.34.1

