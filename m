Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796557105;
	b=hfeKswWwPGEKs07GUhMAs79uUnyVpMhoqf1ufrFZsb20K1beja7/BF6AlUkYlillmE94
	 R2u0g6BqBaFinHhTNXzZ43GfRWsTlyMSJwI7Pp537J5FtdwDqKXEF3i+lPXSluD3opNem
	 mKjJeQJ+0fVGxurstrkKOqwzFaCNn83D13VL1RHuKBENB2yg5vcFq5l8wR0N/jtMGglY2
	 y9Qz5MB5iVzrXIgkF/RqTiG89EI3qMS10cPvEAugvwmpwIFMsAqsQMQukfmgMLJnjPDE6
	 vGqLbv31NrOFZQhQHZy0DyJnBHOUt6G1U1klJJZQSsG6nfT9uRsgxV5t5ZEbV/jAmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557105;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9XXp6IxB5gY6bpbM1QdqbO0N7rq78SoC0jVdLE1kO0E=;
	b=CrtWd4s1INQPshcsJ6aHyEs3nMU8owikYF9TlnferDn2IfdBL12dDbs3JkXIfaQI644S
	 /mGhCiWwQ0CpiZhVpUM9IaO7I7ZjZEdRDvx99Es45Krsjf9FfvINDEPGseKKR6MBfG+hM
	 M+ePTC3QJkUlzbeqnGKXT1ayApHGeNfw8i1y55b74F0tzNbQH+1G7nyFK3v2X+BYfuQh1
	 uv59x3vYDR2Rr4P4TtuuHIaZ8etrizqBla0EuqH8gr8PadRlJ3cZ5xCfzLVCB5E0K0Xz3
	 27j3TRxzdZi7EtpE+k3RXH3AzSgmIiXg9yrh7qstTIyIiHz2JlqS/paoSsjT3XhrXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SZxtjN1v;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A66606A692
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A66606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SZxtjN1v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557100; bh=9XXp6IxB5gY6bpbM1QdqbO0N7rq78SoC0jVdLE1kO0E=;
	h=From:To:Cc:Subject:Date;
	b=SZxtjN1vPB2m+RD+bdAp4ywqZVyU2xtDSqsx7+FgIT2E2t3iLIIkDa6IfQFwJWwAM
	 VfA5gm5wGUEPcep7MZxxOYKzphSISTjJ2pZ+H3lOhtcBMCBOqqs5/dT3UIU3HCK05c
	 KlLLeKzAG5iBkTOGDx4RiUo8z5Z2XPm55MNc7P7E=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557095tzlvc0g4j
Message-ID: <tencent_7DAE54F40875C253A281B7A09D9EB8BFEA0A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5tU7izyEjsvKNRVsGB5c6w/KnMw/WrQKgu0hC7KKJjy7eghVobh
	 /TgqHTDONc5nO2nqYL4B8TYBinQB6CxArxsEaOCG29LcL5zPktsxz+JEQIIkZWEFeCWnHQVQet/I
	 4unhG/2jFbFmgXsaIdzBaz1ZYercvbxHYSZnZS92QFYsEsjmXv154j1edwMxcMiY05jv7naUTZt9
	 5Gnd85XL8/uwQ9WKnhlVXyqqn9oroXyTGMj9jzqdVgbGv/4se1XTSNaYb7jjgqCi8caHI7pHNhlc
	 XjUU28wsgiRSOe4adMSNaWiTHmCsX5WG/AVULqWdynBSfisfoKFZoVBeFl/pe/Xy8WYxOrX4RiqX
	 XQUxQYgyq3chS4VBa9g6s47w1NICZVyf3NyiDDuRgA98Ngjl2scP1lzlQ6fwd7ZZRJPQZOfIHA9T
	 /xuAzRpWHMbcrn0NskZb//HvbmGaDHbvXLxS3MKzCd85gGEWk+S6I7ee9i6i/W7ySyyVwXqngzF5
	 kxOkYtyezHnpuSHVdMIJxbkW5+uWeIwCdP8rLBKtsY609Qx9XcTBoUrdbGtkwyu6650rERkQ3sP6
	 pHzaSEs78tVxKDEESmWOiDikQNRkrVZGNbGK30uMaA8Og78R9996faeBoJ4ZoapIMAE6uy0JiI41
	 7k8fqzt0pEFhkoFJDjaQ7HfVuBF1RdU0Otzz2XqlXCgnYuiywXFe1hbyuyVvBHDbNb/zlXWa4pHs
	 edQE3rwypBqDvRCDXy4NnwUCA8Ut0goJtPiy0oAeqBKcrIRuFBFyE1lVZoIaSU/LkDUUJbACHuz9
	 V3VrO2yxk+VKntS0Q2lu9xOArwa1hxQNCJM7AGIvsB4zOz2enHQiVHJcMXBNrgWCgI2Yy7QMnm5U
	 4KnbJgMFS8zQB3G6/i5hcW9vKLzpCv1f4UHgCqL4R3USCNeK9NTJXZc0Cm228WzwWY4esksLtA6p
	 f6alqq4zMj5VJPzcNpghRY6i0AE/Nd49mte6Y/CdQU0BTvNGfPYTqrx+hAXqvLZczCbkgXtmcKjB
	 pe3HqIXm73wjpbSSsJo7hn5x7Jc6x9+hfZ3+mMPAcN7ZcadprfEpZHA6bPdqxbKjX4fqR9Xw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Cc: op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH 0/2] tee: avoid phys_addr_t truncation in protected memory pools
Date: Sun,  6 Dec 2026 19:38:11 +0800
X-OQ-MSGID: <20261206113813.9768-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

Both the static protected memory pool in drivers/tee/tee_heap.c and the
dynamic protected memory pool in drivers/tee/optee/protmem.c pass 64-bit
phys_addr_t values directly to gen_pool_add(), gen_pool_alloc(), and
gen_pool_free(). Because gen_pool tracks addresses as unsigned long and
treats 0 as an allocation failure, physical addresses at or above 4 GiB
on 32-bit LPAE kernels silently lose their upper 32 bits, leading to
false -ENOMEM errors, wrong struct page mappings, and offset underflows.

Switch both pools to use gen_pool_add_virt() with PAGE_SIZE as a non-zero
synthetic virtual base and gen_pool_virt_to_phys() on allocation
(matching drivers/tee/tee_shm_pool.c), and validate that the pool size
is non-zero and does not overflow the synthetic range.

Jingyi Sun (2):
  tee: avoid phys_addr_t truncation in static protected memory pool
  optee: avoid phys_addr_t truncation in dynamic protected memory pool

 drivers/tee/optee/protmem.c | 21 +++++++++++++++------
 drivers/tee/tee_heap.c      | 19 ++++++++++++-------
 2 files changed, 27 insertions(+), 13 deletions(-)


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

