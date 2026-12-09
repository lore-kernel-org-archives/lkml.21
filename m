Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800278;
	b=SA48mEAqG5x4K8kXXAqKgzey5ogauETcZT3+4NAZ2yTEdpO4L0NKwulBgbofi5cGRA6X
	 yQswT5gpPtaFaOINNDPnZATbTVDhbFkvWFb733ne46H3IxmSGCryXcZJgawz+D5wM9YpU
	 Ri6xuS6mBYR/eaYHkvL8zQa6WBy+ulddO3/TNWc3cJuLITzPoViQwvw7ojudNJIEbBij6
	 sr0ngNhGSlT+oUL2cX4xMDSnc+21Gt9hiuOKgQwQXcX2MyGyJO92+KlJ7mjUpX70VN36O
	 /n/eEIoo+lD8+ZIz8O3JbpryQ50+URU9S6RSIJn4avW12eVSL9UlujJqwUlJCDiXzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800278;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2P5TxlRufHFaDb92XH9puCHLdYml6WRHZwIR1j6rowM=;
	b=msC5QJMju9aMnniFBRIO8leqT8AojOXnsTbhAeXy+JavE/BNEa1UTSZciUSyPW+oGLLG
	 +qf0VCtWQdudY6thmGuQT5EcQsqMlpLYl0lkXEaXsSbOxobB/vN3cK486EnPWFkQcvp/r
	 oBmEXlLOiwxbpH7M6ftaC7TeDwzsamanPZLejIelIapRpgK6+T5BNANjbOyOgLXGtS0I7
	 mkG/qpDVRwEgEiNzRL4ypQGg5kp3ik5RovoP7AKR8AaAFw337iFvL+dcbl/hRrXBeFWZl
	 4DN3HfsJgjdxnfPSNe9VjLtDiwRhW8wIJ0uCeoXZPw3fFcMCRTAE7DnuKodnm56hVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jkO+RbM2;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D035606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D035606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jkO+RbM2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800265; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2P5TxlRufHFaDb92XH9puCHLdYml6WRHZwIR1j6rowM=;
	b=jkO+RbM2yU521byVc7OJEEp6rqcmAYKGb9ySjVKobeZZNIa7tEFjx+iZXQsx8IrOvZFKOHdYT+RD619OYaI0WUGF7TRRX6fCtAjUcKL66dQuwpxbsgR7LJyjE2q1zHiFCu5eS6/bzf9SgmFWJT5Qc+ZfQO6ZhrCnw3deGBvGK50=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgJw_1796800262;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgJw_1796800262 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:04 +0800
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
Subject: [PATCH v2 0/4] various fixes for shmem
Date: Wed,  9 Dec 2026 15:10:46 +0800
Message-ID: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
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

Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
Please re-review this patch. Thanks.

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

