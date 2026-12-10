Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862553;
	b=XZYbmJr0xvVGdU+ZEBgVl+Wn2iHg9kbjpCQJ6S/78ENHnbbkpreV+Qi/NKGufBOQe2xT
	 o3JQ2F2OcVUYx61gT3CQjmQVpF3EM42hngU8c4rnzObk8yPd95RYcXte6fcFCLy1N3TOx
	 C+oh+KX19H/29w8XwJb1bG9a9SSatqxffkW8WIzsoeVHKOtas1LCnST1kK/M+Nt9gZVxl
	 cWgg0zC+pwKNQMZTZ3sjmJ/OOQxRwIw5jZhgwf1nnmyuLemXetPuRx/5yKZM7tkT24HNo
	 GIkI4v/Gqr9lGyIcfOQsz5omRYtH1RPDsbD3LNqKYZb49xJj5w73hlXAAmKmKjHxUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
	b=UMAuwSM1/EQMClBXjlL3TqZ3v+uEX+dPnnAlL2mx4EcsMtUhQ+yZgm163kzluewGFEJe
	 TxcYif/2Cl6UIaF8LYaS1Q0itLXFuKDMIk5fOGubcziIXcS1icSfMXrlQzswOLfGnuR0K
	 RVlG20Cep0focdvC6n36wrUN8Q1VDYVqNdBQA1/mjp0+oMwG69BFxlHMrwn/ueLcAf/g1
	 Uw2cUrhXhMQGu62JLaA6AwxA9ub/7qQ8K3x1bOj98gj1mHNLSZHEmd52W9gHmH8BlcjfL
	 9d87f+Srlozd2BRLTifGHb6BSkJiKxxetuOyH5BvR/OfWbHCSJkzYjToe2mErCZevag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fG/oOMkq";
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F36D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F36D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fG/oOMkq
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b3a39d0dso840539a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862551; x=1797467351; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=fG/oOMkqTZ4i3XuZsoixoKYvPF1Oiu3QqmNJZGZgXnDdq1QPghLUkkeRVy4qJOTSAR
         0kMLvgbVSQK5VsNdQL0WH1+e6aQ+5nCWt1VLH1GnnwKXvrP9HpmJ/eIyYeLFcgnR4RQ3
         iG0TmjKmsuahT3kDKryltWrmFVVrjihVspxLBKuvw6n/4J74gEkSe3cgcN+sJVjjVU3A
         ipEQT3UDoHPI/XAYxHyPfbcHbQ/HwVU1UGq6P/zTlRm24UlSrjv2Xz6/aGfm/5M2jW/7
         2q4zl3o/xROikhx3zbxI16E6ZUBUusAa/CeHQg612D7heSQMklkW3uQREU9QaLHxhd40
         2JtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862551; x=1797467351;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=HGov0vbADusVOxl9szniuf1Yl6Gt0XBFdAPAnqSi3b9i8TSaA7wMGJMI3NGwal3KZQ
         gCPuelUMuZDc1nDifABcKQpsglml4ktEnj2zvuQA5w9ZOaafuBsDjT7wC6xzbTBhmSJ2
         AL98MpTfLI/wibHrn7GOhVaChvzA3gtCRzg4SN8PTLEObCg+ebaKsrWLWlN05LcXRPLp
         eE2eBy/7DEQe1r67ciGPHI4iKAEByM3AL7aC4A5MKdjrRfMx33KkjeLSlA/BThaB4SUq
         +Lqji7Wss7GIohWZxa5nPndbOgWVmVDN1VxSYmEYqNBkg7JNyfyn0QcwBanLgTWJskqV
         VUfw==
X-Forwarded-Encrypted: i=1; AL+hErEsmNng4zUv1K0+Gm8aL/1ARpvr18HiWbFLrJHr7PShco51x2ijEiO1gF0EPgIuXU+skDGfp99VgsJtS6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwzwW6dRxXHEQVwbY6MKWrGTaOGGSvVj8UU2PuJI4gLAB8Bctt
	LIooYY1YocJmqqZa9YPLjm26+CG/hiudQszW7G5KEWP3n0cTbaAvjoYK
X-Gm-Gg: AZFdTZfp05H/PkZDIVcyxn5Z7Ugs3vMe+rX30ZzMfHoFGzPrDr55mWIFeNmZeqVF2bn
	vfYcIRYccqzmoTrCsHyTdJhOvLZpU4/25QFVDEhu52m3rdLtuVJGOg2cj15t8I24qFXeRlMiHCP
	HoaWrUxus/5egase4+IMBZe2ansctCQNHgw6m6EHbdnF8h21teji8KTjNk/6Kjk/fXrge3IabG+
	mt/UA8RW7k76zPEd28ebpByjtrvlkLHVD57MCEUVkZ3qgi/KhajCpmLB/0oIYk0En7UhEO1RBdB
	7kknPBp23JiKjyumo05fXTArnof3CFXTLk0FrnWDXnloiNmAlmmkroTw+J9GR3HLifLgT9HFWZi
	9XVVCR/caxWy9O8weyiKbEOf/2thLqWCLFyLJuh4tXPInKUwvmKdirKY1tOGRIEmpzuplxIt6uq
	B9qKmai0+0V1obeY/NI6fHmSvzbeJbhUzBzhGIvcRRR020H5xYtU1ctZLKPSQQbglKo050A5/uV
	bwJJFSHddVgy7sBHDgzzTsUK7DOS/H3i6hkNMSc/Q28XpzkNjH6q5XHSOjCdmWxTBIAoVri3caM
	QbS3vdTgr11pjqESue3gzoKKV94CEqmLaPpJ1LSyAV1GpBhif3CsWeGeYJexkqetgbPeJIzHDsT
	Qgr+vwPBvWffC9m9xjX7ynfNlKDCHGy/3t2Biq5O+kSpm6H2y8saofklG6lzAD8SJ36chWYb2F/
	o0qlCfEMHfRZz0zNdusYZ/dIm4Ag/Pze18wsOZKSN0DYmgpCUMUWJ7H8Q=
X-Received: by 2002:a05:6808:4fe9:b0:57e:581f:f2df with SMTP id 5614622812f47-57f93b48fb7mr4479894b6e.3.1796862551199;
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 17:29:03 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPwW7DIAwG4FepOI8NMCHOTnuPaQcgJGFrSAVp1
 KnKuw+6w6Jc2klwMLY+/1xJctG7RF4PVxLd4pOfQi7qpwOxgw69o77NNRFMKM6ZoulsRj/TcW5
 zP9KTziN2OIcvH3q6cKoUKlCGGWdbkpVTdJ2/3Da8f/zWmfh0di5smTA6OWqiDnYoT1l+KTe4y
 1zag0/zFL9vCRdemMfD5MOoaGrQDCrgxr71o/bHZzuNpIRZxNbD+57IHgLaDhuQRqu9B3+eYPK
 +ByVfB6qpUCuH7d6TW++B/8rsVUaArSXWLeDeq7Zec9+rsmcs6yqJQrCa7z31T09ljyM2nQJjN
 JNbb13XH8GLXdqPAgAA
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
chunks. This series fixes the places where the spare bytes can end up
on the wrong pages, be returned twice or be rejected, in mtdchar and in
concatenated devices.

Patches 1-2 make a concatenated device pass each member only the spare
bytes of its own pages when a request continues on the next member, and
keep the ECC statistics of every member it reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Limit a concat member's spare bytes only when the request continues
  on the next member. The member where the data ends, and one with no
  spare area left, again receive all remaining spare bytes and reject
  those they cannot hold, as before. Compute the member's spare
  capacity in 64 bits, and limit the data and spare bytes passed to a
  member in one helper. Following Sashiko's review of v6 patch 1.
- Link to v6: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com

Changes in v6:
- Add two concat fixes: pass each member only the spare bytes of its
  own pages, and keep the ECC statistics of every member read.
- Add patch 3 to check the spare bytes of the whole request before
  transferring anything, following Sashiko's review of v5.
- Drop the zero-spare-byte guard from patch 5; patch 3 rejects such
  requests before the loop.
- Change the cover subject prefix from "mtdchar:" to "mtd:".
- Link to v5: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com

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
James Hilliard (5):
      mtd: concat: pass each member only the spare bytes of its own pages
      mtd: concat: keep the ECC statistics of every member read
      mtdchar: reject OOB requests that run past the end of the device
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c   | 57 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/mtd/mtdconcat.c | 47 ++++++++++++++++++++++++++++++++++------
 2 files changed, 91 insertions(+), 13 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

