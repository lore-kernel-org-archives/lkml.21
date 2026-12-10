Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866613;
	b=2iM0to6VACY34EzQJqsqxRHc6jzdouxToC2DVp+qtKQrirCJoEOoV2hhMmpqPOhOXayH
	 Eo3IJcl7hAwEO7thpIA8mEq/6eAtiR8ua2O4PepM/g/wmF206lw8WmFdF7ux7kXpIzPGJ
	 homa6EnBvKAQZKVUdm1JKH0mUROD5oN5+JzQDcdjEki9wxEiSqCmCqlLlFDFO1jJieHaw
	 VkHXQXpQ5tDOtiGYSAXoeDXaQ9QiDASTGN/2njU8O++3rtRFtkpYa4KH39b1nxTXaGCKw
	 ubq4hc2Xd8XRB9A8+7BcjKALbDN2TeHKoVVdrg9ifrHYxTr44vTrlhGiQcFZPxZQbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866613;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6UrkCmv8gl6D/EKrsWXlTAKnpyPn6VKcKHpOeMkbvks=;
	b=iC5T2GeQJb3lwHvwqfkUN8ypbtIw1RcPIidWTd/fJuKQrWXSvgtXT67JKWHstBPjni2G
	 gDJVw+BPdFdNQuy3nWdz5J2eYKT2zQ24tW7q2MDh8Jhfe3WcH7yDapvbk9N6YzfNprZjt
	 M1oSVwinBV8/k+3Kw/i85WK5qvyzsq8Tei3uqKiJ9CY4XSK+Q3T6M4SXQXdBhQUyiYO8N
	 qq01u8/+dWcO7coInx5EJ2FC/VdKY1ZL86YpfRnqVlfNysfnp+Q2PFtJyr+RqeRD3RbjZ
	 7rEIOo9gufcqp1h9EMBm5rv5eTrPzpe7wSRCmhXm+G19rIhPLLIx2ZWUg2DwjjJ60kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HzhcDmqB;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202AC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HzhcDmqB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866609; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=6UrkCmv8gl6D/EKrsWXlTAKnpyPn6VKcKHpOeMkbvks=;
	b=HzhcDmqBaJEtH1QuZq3UZaisdlC4ZzH6uvZGhimcF/brshV6Jlp/DtDtQqQyXS1VHaLh5oKFPB2dyTmFlcxAtOITSEyp0f/A74tvMqLZHrxSdPM5mxTRCpaDrJGK/GTYbH2F9LFystCNFGLd+714EJs2mL9vUk0IVpUW6hWUFhs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxumq_1796866607;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxumq_1796866607 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:49 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] various fixes for shmem
Date: Thu, 10 Dec 2026 09:36:33 +0800
Message-ID: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

These are various fixes for shmem reported by sashiko, and most are hard
to hit in practice, so there is no urgency. Please see the details in
each patch. Thanks.

Did various shmem testing: swapin, swapout, swapin-error injection, and
the mm selftests. No issues found.

Changes from v2:
 - Collect reviewed tag from David. Thanks.
 - Rebase on the core.git/shmem-7.5.misc branch.

Changes from v1:
 - Collect reviewed tags from Nhat and Jose. Thanks.
 - Propagate errors from shmem_set_folio_swapin_error(), reported by
   sashiko.
 - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.

Baolin Wang (4):
  mm: shmem: exclude swapin-error markers from swap usage
  mm: shmem: poison the full folio range on swapin error
  mm: shmem: retry swapin when the swap slot disappears
  mm: shmem: avoid NULL pointer arithmetic for casefold flag

 mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 18 deletions(-)

-- 
2.47.3

