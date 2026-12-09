Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844949;
	b=JYH4zTzCdRwAegbvBE9dIdvFNUWMwXah76fXDsWPQQUhTkMj7VMOHTBItgF3GixlLn4i
	 /4eV1St0P7AY2w1/rN5H2NflChQ3tp5p23YI4njz3nu1tgHgliDbiHF7rGUdHnCG5IeiJ
	 vWYkyLBfaDbtmFPdG3fpiz9luzL4uRcRfNdVt87AdqPyN0ToUbJELaWWY9DwQenCROVDe
	 mW6yhqaKWoG4TDEuer4fTBeL1VQJOfMQ8hvuw61BC+yLFZwvlVP4KFb68yZgoufjMluri
	 5anekkLWzCmTQuqb6QmJ7QKEmoRy6fW/fzZCJDJD66i9w0GZlI+rVUt2dq84RchkkVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
	b=dK25QnM8bFWVaHC3FLKNN5gDNyBA/t2c+1ym8wKuFWI3LfN/LS4hul2WXlYWSK+8IG/t
	 5O5B5u9aBM7qlT5GjzuIfaqnzR09aw8pPJCCtyssouw4jPX2KsCKeY8ifCETSowtvwidJ
	 2Lri94CbIij6TTEzu1p4w76xJhD6IvwlBU+5AKXsq69O0uf2nIYryy70GLAmTR1mU7X0W
	 hErNmqCAIQB0k5wHvUVIcaOh+wkayRxo9GUHCiuItEgQvi4NWzIOonj6a0oAGoc3/m/0y
	 V+aYViR0sxBLD2Str2FmHK+2M9QGbhWXpRiuoux3kQIsNfs/TMejUVbaNJOUeD2ljgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwTCv2GZ;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F824606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F824606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwTCv2GZ
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-85a5455bd3cso704030a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844947; x=1797449747; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=pwTCv2GZyRmmSWkolINRAfTruqc6cR9DS/N9N3/TAyr7rFKjFElejHx1i4XqX0hx+r
         fo1Zy8wqtRJwSFUa5hfLW0KGjcMImm/m90rzCs5+w7UCMOBZcWcul7aS+4Xep6/sSHfq
         cTh/y38eml3cFr9K+Wxk8j0WeJpGPgrUEe7ttoypmxCzrBj/MyeHaYRCgKbCN/Oumteu
         7yBbTF3csbr9BKFe9hcpbSp7J70MpatAhv00zPuORUcfpo1fsqfUs2gOpuM020VkS+bv
         Dr1r7wHIfQLXqpTXxZIsbV7V1pODNIjn6NHXPjQXBxomD3YhdfoiC/XXD+PiBzchLqoP
         PntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844947; x=1797449747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=u3OcaAr/jdU7xvmMqnQu4uT7TFDnVxXSPlFK8nq3rW0bmFOrktl/XNMUir/vyeqFIp
         aVjyVmYy9wUT37TiB1hfy0wyrKf+UCNXSCuwQk6G/Rb/B5ROJ+nDV2SFIetYZ588bX6g
         rEz9BehpqAf7PpQnIVg/GDJ509OjXB9gD/uq5KNp+tN7H1DEjRComeVLOrl8prsyCsKy
         0bk4wwNgYjZnhAKXH2GjywwcTA4j5xf3AOfszMw0A6wke+YqjJjzOHlYN9EMcs/0f4bZ
         aegDKHCLCAWhZkPBKwIhRtH9a10hHnRBbOHjItyU4OofLur/wuyMkAhmOxRWgrfgxQDI
         Uw5A==
X-Forwarded-Encrypted: i=1; AL+hErEyo2QXJ8vhLclWaRByrEVYZEVe6iGVoMwk7HkjDykJnKIyHnKe5wneFGXRxI2pyvFZe3fGCyLyYX0xKP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ozxAutiBcs0e5sl51p8FylftVskMDRyx05WM0HFTINyxLwzXy
	T5IChHDW+0l7yHJHpJWQvUwx9oyp84DXOE41BYFzEgeUEQ7GO0mb7l4t
X-Gm-Gg: AZFdTZeyBhflBm5qi1QeASiqxZMjWI+yZOHBQQmjaCaOQ8JiQhGO3K8AmNbezKBW5KS
	SG0MyRogxruSPtZj+UdVfRtYehmL923KuZK/GAkeBi06l8zn1jl33uj0aCzPLeEkdqY9vsaFHMn
	RKzhW0jkCkif3j/l05VRFfwu+JIYJNU9ES2qW709eqYAOtAED0Oj2s1riL3CCZFcjSWYxLX22XQ
	gSb77ycsu6OSrx2521FLwGMGyyP7CU13xzgaM8AloyW4G+fYRwjHpIe67WXfvVB2esGeaYlWtix
	afyI8IpDJai6kRE8Lu+LcJFlosK8OehrXZ0sW5AWbU0jAiuZG1pIIoRppJ0rWXb4AQxa+WWeZdf
	MXJ+OOE7m5o4wwy+7mkMwjjmXqW02iZFlJc57SkW0dqUpxUFQpTk8vpZsyjZAilWHpbfZruwNes
	8twLDstxFv2kUTSnIupZyKIfKvoOs43SKUa+C85qLLpCnL4fdEymdlmmmEWp8bOJIeOEXag9xZc
	qAEZyvHkLmHYfmFtzfY0IW9sNi50vfgW8SENvxkuvL4FC6eqguivEmfWOiMTEenPt0hm48G9oZO
	jQr2hdwFbZxAyiIiL5rdQVqxhy9J0BBTo1iA6pwCsL+jU1xal649GykogExQqqwCN+vacfcvrOd
	WMxYzBZDR/YEHMQ3h9SjbfyWjI8rKILO3aI60/EgjoSRAGFC6iIX9CVsSMo3UWPxRAhigGbvAff
	JfixerxJESRe1X3FtzF9001bmY1pdXBNbNquLpXPcJt6XrHaTrWL2nfvajvmGfc/TO9yozET4lA
	Q8=
X-Received: by 2002:a05:6830:44a0:b0:862:af57:790 with SMTP id 46e09a7af769-8643c40ab5emr2917982a34.16.1796844946966;
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 12:35:36 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwU7EIBAG4FfZcBYFBij15HsYD0Bpi1q6AbZZs
 +m7C+vBppduAodhJt/83FBy0buEXk83FN3ik59DKeTTCdlRh8Fh35UaMcIkpUTidDGTz3jKXel
 HfNZlxI6X8OXDgBeKpVQSpCHG2Q4V5Rxd76/3De8ff3UhPp3Nla0TRieHTdTBjvWpyC/1BnfNt
 T36lOf4c0+40Mo8HqYcglnbgCYggBr7Nkzafz/beUI1zMK2njr2WPEUKNurFrjRcu/Bv8cIP/a
 g5utBtkJp6VS39/jWe+C/vHjCMLANV00Hau+Jrdcee6J4xpJecMUYaejWW9f1F4tE0Jg/AgAA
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
bytes of its own pages, and keep the ECC statistics of every member it
reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
 drivers/mtd/mtdconcat.c | 34 ++++++++++++++++++++++++++++-
 2 files changed, 84 insertions(+), 7 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

