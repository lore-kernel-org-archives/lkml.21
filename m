Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707802;
	b=GLRSrk7J1iwyFYex0nA6KMDBY3zt6pemk6Q2kAb+tg9XMHgNYWaPr6Gir7SRfGLKc+fe
	 L5r69jgPTMqZ1ZyeIejSjspMD7PlNyU1khau38UJi9Zm+6meJ1KLzQ7bZgOcDZLwnrdBh
	 J87emL0qAZ+jTNd0/ncPKErIaR219xC0wPxzzLRvweOVq3dGqsVdfOcPKtVf8pqgAhwBB
	 gEOttFDzOMV22Bld/JzEVZAQiyBgjGT6H+kxAW+9zZAjk1769sSZ5lNsQqFm9mqF+P8Tb
	 26unIWK6F6CEUOsbsy5L44OwXiPno9Xkcclp4Ss1C8cb4mtyLxkpIfHFiXk6bz0PjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707802;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xNpDOj66TFQtO3ioUJPLdr8I//rHoVb/1REXiuRRla8=;
	b=ez5oD9YmvLRU0Te/RrCyeOR/ytijNC8Cyt9CiS/ZqL4thjrEZny47Yunru0ZPmqGxN69
	 A5v3fvMB7fOvjxhiHwU0cTZSrnKLpCfALD2wyoK2XWAdgM6Ygc2NfRBix3lwZRoRN1BYM
	 QGpWFjJomz8tsZh+Du9WB0u5EVAR3Hl/0Pyph7uWn5Vt0yp4vqU1w479WRm5zGDrhOLIw
	 7rst84DwaxV/yZ3ZSqHFBuL3R8CGlCO1tVDl6bO1GN8S/I8K8QxMS7JxrQH1UEydCxjWR
	 5l+QKAUD7SDKAfzS0W8KjFIEthjM3a3xPtz5yTMVy+1SuUbBepMrHpuP4aRdMyF2msA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bDjSJMOD;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF56606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF56606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bDjSJMOD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707798; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xNpDOj66TFQtO3ioUJPLdr8I//rHoVb/1REXiuRRla8=;
	b=bDjSJMOD9NuDa55j1x/h59Xu5Zh1TkJKOpCk1LJP8ZJ6XYUxL8YvtrPKCfP9GvPOiqAVd7EE6L+0VezmkVl/HPeDpDE0TmbuphxDEWW+R3KQFherU0bHiBx/oeT/PlxNMRzd3TY7W6tiWDxWNWWKwfG2qAfgPu77YbPZdbKNuao=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixNR_1796707795;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixNR_1796707795 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:29:57 +0800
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
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] various fixes for shmem
Date: Tue,  8 Dec 2026 13:29:40 +0800
Message-ID: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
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

Baolin Wang (4):
  mm: shmem: exclude swapin-error markers from swap usage
  mm: shmem: poison the full folio range on swapin error
  mm: shmem: retry swapin when the swap slot disappears
  mm: shmem: avoid NULL pointer arithmetic for casefold flag

 mm/shmem.c | 47 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 13 deletions(-)

-- 
2.47.3

