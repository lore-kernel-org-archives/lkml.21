Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524005;
	b=huD9FUHEY4e9wG4nt1XUzFqGQcbNiLF+1N1b6Bjj96MP3zsQ+zYR6FiykRsLdqwDiiLy
	 XH3gESOCmggpmC3NpVUoOFIzXqJ9isEOmeEzp5GuKPDwwEZpHDvHe8UAiP8TeVX7eHxlg
	 68yCeiMGp/CJt0W1xvBoJO2yMGTuOM/eKh9S6DWZlWn1eFRAKwTSmE81ZMqjGunbSAqiz
	 RxHyRzRX5PgRibUECFwUIekXY3QLB0eMSfhiknglvPSE2KA2G3vwz27joK6foQqhC4GbA
	 ruwHuHYm0pUS58FZnUmHGF1EDpa5IIcsV3Eazmabgc540Nf80HWE1LKJQDmqyKYgLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524005;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vd/GSeM3KnBHssRYKH4fXWr1/K4AY4WPy2TACOtyVjs=;
	b=GrJ7GBrn+OgF/U4Maf6iRgN3kYfPJmcTzV0I9+lE3C3K7iEg94sRwDu4R5/8O2Iywfqi
	 Qgpi04UhkqTalX1vLuy50rw2golCp7S8K/NeWjoFdjHyk3z8kfFJVVMG09jO9pzJ/Lneq
	 N1WHOZCsYm18Bc90xuKMyLnuLB9ftnPwwLhwpxPQn+ppxOOyNtoBbC7pQGpJyrAljut8b
	 mNkdEXJVgYL6DG6KwRoDm63yMtYh+QvLWafP9VX+b3Mt3yQMyDg7uV0C3NuH3gU9zN1JO
	 K894woHKckLRMLpGeYeuwZGxW8/vKQJRJ7osZ2P4xK+/krizVt1s4VVq5qT3bsOD6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujvSAiPQ;
	arc=none smtp.remote-ip=95.215.58.41
Received: from out-41.mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8249D606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8249D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujvSAiPQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3DSMsAY8inv7REpr7meKfwVgsInlPHlktGZt74PUWKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524002; v=1; x=1799128802;
 b=ujvSAiPQHOp9cl0qeGin/gUMnjCSDByldzHeVmGTXMf5m8gUQ/XGYwdZA3QnUXMcHEzj37S2
 GXQ9ic2yg7zSxB5CtbolaWTyKrVR7VCwJ6xRnP8JunI01lQvwPgj6pjr8xUugPBL/f2m/V4dhj6
 oig1bDN1KnpbeCrRiRqJaWO4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ac33267c8d87da85;
	Tue, 29 Dec 2026 06:00:02 +0000
X-Mizu-Trace-ID: ac33267c8d87da85
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 0/2] erofs: fix compressed mapping validation for corrupted images
Date: Tue, 29 Dec 2026 13:59:42 +0800
Message-ID: <20261229055945.677287-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Tao Cui <cuitao@kylinos.cn>

Hi all,

This series fixes two missing checks when parsing compressed
mapping metadata in zmap.c.

Patch 1 rejects invalid physical addresses in 4-byte extent
records to prevent an out-of-bounds read and incorrect physical
mappings.

Patch 2 rejects fragment mappings on the packed inode to prevent
recursive folio locking when reading fragments.

Both issues were reproduced with corrupted EROFS images on
x86_64 QEMU running next-20261221.  Test results are included
in the individual patches.

The two fixes are independent and can be backported separately.

Thanks,
Tao

Tao Cui (2):
  erofs: reject invalid physical addresses in 4-byte extent records
  erofs: reject fragment mappings on the packed inode

 fs/erofs/zmap.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

