Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800093;
	b=fPYO4XOhE6fOiEo/KbNtIJJn5HJL+vdDeQ87RY89qztSb1eUpXwvAzJ763Ndd4UuYqIm
	 a08xcnQhI//g1/vrK4X/jcs4JwiGAfbaYFYFOZHgiZyuJX0cOt3Q8Inl13+m8aXS81B1d
	 o6vCIbOFv9gDN6PJbEtCigVJE3NZN4WR4urbS2K2L9e5w00Nf9vhEyZn3aoIoClRvzhmF
	 bY7m1pnq+uFG/0ZT8WRf+wQUKTO6kw6KDWIEVXEtWizk8jUW+JUI9AzZrI3RKtKVSNiZ/
	 9b6lr2gqPAj7c6p725mH98zT2TOvi+EH4v2QQOU3w5accrrnK+0uuQebVBc5HBcOlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
	b=YkFi4T01liBdoFkbHBdMXXiepYZNdQklZMFFOLJi/lTfVVACYQv6hMeghjY5/l9LJdVo
	 1iLG1/taC1Jj+dx/VRFxbugVNzXDANUAj2VhjjS0G4vQm2TRrRK6IRUEYanRKaM/KLAG7
	 52avCTQL6l0kvmVVhWCof6dbNed9syOeyKavyiej74ZubPqUm14Agq1gXmjaYy9F/3QTS
	 Kt2vzrC784ycHXckIMsm9GKdA38seVqTRXvo+eWeXXIbSGEW5ZDgCU8XwDqLyqe/ra1EH
	 kYw1WIkZr+NLu2QuB7fKxx/4AuKlKZ17WGg/WbfVK9/tiYWIdG6t248mPHAL7kRnIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSQkEmv;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307AC606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSQkEmv
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71af0656bedso388496eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800092; x=1797404892; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=mMSQkEmvaTjL8fl1SQl+Dwtrn8f+RJR2Jl9EbsM5yYWyqiF49Zu3h0JHxCS8OFIaBB
         cc/9yT4oKABBWSeuSL+wk8EEmYRhZMRbO24B4wbN/eQfGG6b4IF6Ou78i+Vp8Pc0BtBp
         keTrWK7ETl57MTHSjz9DOfkcn/JWbuAFWKfx6ozzVZ2e0MvXB9gMoLwj4unXSicUpcEv
         bVwcVDqvO1RNRnTGkgtucZaq0F0ElIVGSfwp8vWyqVfHPQRZFPOEdRsHNTSwQnkV8jq6
         sr2xgjlkaw22e+nfyAnUC5YpeeaPxypxDPYMdEi3YvIiRfex5q6Wdsl8Z/CYYWfbXstK
         S7ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800092; x=1797404892;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=UaLXGdYj8XO7AtTgSR2iO2uCCde0SQcIifksaFsRutWS41RAJ4pgfFEO24CjKNfhQ/
         PnRRkCmWAdp1KTm2MGWontYr6JK6qcNgPREjOaR/bp1w5bB6F30Lh+ZAOhrD6THsyhcW
         OZIIajTwh0IJtYYV9HWODoOnfU0o6tCpZWAtcVKy7JQZm+U18IsEplOKHswprX02aA+o
         J+p3b2/n+J+mtNTP+TLpSfhF4zuFl77LvFM/UBka4bbWtsM2Vps8z5XKfE+6Ao4F9f3u
         3GKyGAj16Ms+O6WXAREBg8eRa36JlYxNU/J4EBPnOjf0x1MRGICNt/1Gc7pLWnavEN+h
         QupA==
X-Forwarded-Encrypted: i=1; AL+hErHmDtgyZS89exNgF5s6B54c+9VSl7zlMjuMAMab/NOWdhJfXuXoDLFRfEbF08UfD0/7P6bBFiPMjRVxTCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QsFQXvmuX3IxgLnEL75O6hCx/3KJalqoY/EE07+3aNlW0i3P8
	i1YaYDwhYXtMI/D75i2CDrKosybJWmQgvL5YWPn/iZUmLpQuEcyicqdB
X-Gm-Gg: AZFdTZe7dBxbQ5ujmh3xJrUJ6vkEtz/Rytyzig04eTw0vu5nAvRm4+/VmBgPYgvjRBD
	C32jd0ckSeDbCJVMLNUQwjpYspH/l4WRoeim01uQjmgs29Jod8eUyZc7SSYCmceS25Kb+Vsskof
	NQqPHbBgR/4lFDYRYxdOFe+6OnP5wQJUkvifzLQIZtbEb42BGYXlB1pjU8USs01WBxSthhuIGey
	b883bdeB5elYkg/pzkDQpTUWtePBYNdg0z50ywgALbihnI0Bgu9xZ3eaKjpZ9fuBzawHuPOf5ca
	++bkT8bOxsNErxOtHM4AJlvFWaOGg4GZ6UHGmlJ0Luyw4MWVSH92+l7+7z9a9f/XX2Pvy29husa
	Z6xY3I5SYN8O60kTsg1n62FN2o/lD7uomWfdAkACe2s6p2GzlA3k6MvkZ1jCc54c1IwszfArfVd
	3kXBGgIO2ha3aBQ20FMOfi2GrxtdtCvrV+Hz0MWS59RRMUimfG5xzYXqWAilsWyUhOgAWrHP4+T
	b0JwJzBgCEC/LFDEa7jRFhA1S5yEdq34Zf+xJz9hFWzP07SM8JRjtsbwbLAOWchhNODp9nLhZ9Z
	tT49ThZBqFEfLnqCrj9/nTgCd+q4CPLEGO687l2fNbs+2KskAOa9rE4+p2BjrDxq2/RpChZG3qI
	mKVRvTp9Z8tn79tt1sPRIIGkIJre6g7VycFDMpMr4Yh74FQUm8/z+5jvPt0xlpdxEGzBFxikxwX
	1L2Ma65KaYfAp+ZTXR3FyiHX8Bbdyyb1F6/dgLRNKttPyEfYB2/1SWydY=
X-Received: by 2002:a05:6820:2910:b0:716:bbb5:fec with SMTP id 006d021491bc7-71c29c03f22mr1308815eaf.83.1796800092051;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Wed, 09 Dec 2026 00:08:02 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwW7DIAwG4FepOI8NMCFkp73HtAMQJ2FbSAU06
 lTl3QfdYVEvrQQHY+vzz4UkjB4TeT1cSMTVJ7+EUjRPB+ImE0akvi81EUwozpmi6WRnn+mc+9K
 P9GjKiJtO4cuHka6cKqUVKMssup4U5Rhx8OfrhvePv7oQn+hyZeuENQmpjSa4qT4V+aXegOdc2
 5NPeYk/14Qrr8zjYcphVHQtGAYNcOvextn472e3zKSGWcXe0/c9UTwN2g26A2mNuvXg3xNM3ve
 g5htAdY02CnV/68m998B/ZfEaK8C1Urc96L23bdsv+fH8Ye8BAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE split a request into chunks of at most erasesize
bytes of data and of OOB, and advance the flash offset by the data bytes
each chunk transfers. Two cases leave the spare bytes out of step with
the pages they belong to.

On SPI-NAND, an intermediate MEMREAD chunk whose spare bytes cover more
pages than its data also reads spare areas past its last data page, and
the next chunk reads them again. Patch 1 stops the spare bytes of each
intermediate read chunk at its last data page, as adjust_oob_length()
already does for MEMWRITE.

An OOB-only request transfers no data, so every chunk of a request
larger than erasesize bytes starts at the same page. Patch 2 advances
such requests by the pages whose spare areas each chunk transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Limit the series to the two failures reachable with in-tree drivers.
  Patch 1 is the v1 change that stops the spare bytes of intermediate
  MEMREAD chunks at their last data page. Patch 2 advances OOB-only
  requests by the pages they transferred.
- Drop all other patches and the DiskOnChip G3 and OneNAND
  prerequisites.
- Link to v4: https://patch.msgid.link/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com

Changes in v4:
- Check the whole data and OOB range, including each concat member,
  before splitting a request. Use the backing page column for unaligned
  partitions.
- Use the DiskOnChip G3 write validator before programming any prefix;
  keep the native DiskOnChip and OneNAND OOB fixes in separate series.
- Keep the OOB buffer on later data chunks of a combined MEMWRITE so
  DiskOnChip G3 cannot use a spare area staged by an earlier request.
- Check each member's writability, NAND subpage alignment and known raw
  write restrictions on OneNAND, raw NAND and SPI-NAND. Limit OOB-only
  writes to one page on devices that require it.
- Use each backing member's geometry even on data-only continuations.
- Keep MEMREAD's returned start tied to main data. After a short read,
  resume the remaining stream at its own offset. If both streams remain,
  require a common restart address.
- Return a concat member's short write to the caller before advancing.
  Stop a mixed write if a retry would program the same page again.
- Preserve ECC errors across clean MEMREAD chunks.
- Link to v3: https://patch.msgid.link/20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com

Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (2):
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

