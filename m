Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813725;
	b=I+/jotPdaXWsOxlcsoDBzUNtNLNeErb+N+P/8jMrXAp/Bt+BvWxXiwm7KIcadlLRAWGX
	 Ksf6to6s8hdEibMrMDhIPO4+FyfCw+d4P/3VccX6wLorMhDXfCl+n85EMSZwuMZ0k/S++
	 q5FURO7dXcl64rf+8H7l/R7MFpi0DYu2sACrFCav/G1sIfA3epOQw02vFOo7PbKfk9jRz
	 4b0wS7LXkUwD9mzkpo+noWfsX+1x+rgo5fmo/XYRPr3XO7A34U3tPNKsENbxb7hNbfQkr
	 rS1lbYafHaC+bOHzA0KWgG3qV+Ve6BxuRSmidcLSLdaBZyBAWAt0p1sv61zqPIVoV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
	b=bUuZR4IcIx/IVPpSFMqnnQNEs8KpcvCdzwcWGzJT2yJJ48/SeIpC8WGSoEsVVT/Uv5UY
	 +c/NWdwEAfCZmU2w4gVQjWt57oW50wrWs9PfkjcraOlvrCL2vVfhM50zff+1UPAY4abil
	 9cF1wfGVHZuRqnULLayU/m8b98I8GGn6Wp66NETqpAJE4BD0S5TsHpdk4Q1pd2OJut/lM
	 6f/xSNf8LVRo1xwYiobQAdM/52lGywHectA2goS7jd9MEtzXWhp3wZVV4lDBJHmnq47D1
	 JJ2A7/K+wW+ImkqmTqOP6S3q4cgnqNe2PFijMozNGEdhKvhCr1jGucBrHpPczIO2EgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COH93uc3;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623E9606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623E9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COH93uc3
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f738ca2b60so46497875ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813724; x=1799418524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=COH93uc3W6NXlynn2gs0bmb2htgfCUxkWMlQZC4wieys+qVsYNkA/UyE7CpXGyOsNF
         J0xnOrhNc6tavPdTB4tBptIma0VRgWsVHZ+RpF0lSAERID/E7loN7qzSvgYqbpW1ikHD
         tbgMK9xU/BR2L6O1fTpYLeLOvmCwEz52o6bYXDrtap7XmTh+L5NN34btv/k/1BEpUtQm
         Lt6O/xw8mEoAgDYmao11StSbM/6V6yUJa5BFdglpNtqjNtguG/nZhDLL6jG1YYe69rNo
         OFb8ES0wCvPfNPKCQRK4mrKnZKYKHAIUxU85lWNt0qLAwyV9UmAJzMNHbzBrFAD0sQis
         1g6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813724; x=1799418524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=a064HpXS4dDSiFGCAhUaHnJU1w2tHFU42CP3Gd8E1KIkzfoykuuOkQaAkirpLh5uln
         u0dsKAZKU5Yhm7Z7B8tI8YGkXOrzGDa7Vvo/hbM3FGtb7HZngsOuSi1xYQhgl2DJIcWE
         vjcia39r671EKJY0R8goIO2FuxYJdN0Bxv0hyjUjWXWV+OEj3uW/Uwc7QDKnJgfU1PUu
         81Rum90JpDGxjy+s8cXjKTP121tyfdI9YmiNfXM/Smxj04fdhJwVwpninGFfqXP+vnDA
         Ykj7io5ePsnYkLxgGfoxoMeE2ie2sGjbA2mwnOyp3R5X+dTf8NZCA9FD0U0CGMB63E0i
         HfdA==
X-Forwarded-Encrypted: i=1; AL+hErFJJR/LdrxkAnqmAgGKEKU3b3Oy+nqN0sq8jmONDxhP60wn6Cnz0jhXpT1DjYyJ+ZG5yOtAUB4fZXDI7V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyq0AfpG9y6GGmx+bDud4b2xloxQOGtbEVgd9lQI/EpCLUmNsP
	fPkHXItJJsP5+e2P18XIC2IsAAHYPka/UEyeiKSCKtiLx3wy2yJYlnK/
X-Gm-Gg: AZFdTZfB4rJuKHeVx8idBL3KEGSZ+7JIlORur2C05k8yJ0YTTmvTM/Talt4/nrMXRyD
	XaAbrQjlS9Ka3CYqKTzga8P/2OH5+VvAYYxpnynOoxErvw8tcY7FIQW6XPYjRz70ADNtl7O5WGN
	g3H8WdVUAA4eVAlpIMOatvSZ0zoPFFMCh54GGa+2177yDRsQ86wPrqebETYOX8t0nQ2BIzQGS9u
	n2mxGryJ0kLPT+fuOkkzjEqFQF+r6atC24a9AezwcpeTa77e8Hq53+/7f/Dd5EZIPWIZDzhnlxR
	VLrzyEpiI1xcfwfE/OpP3oEm2LQr3I1FzNze92d/F7qQQGA5ndVSSo1kitmwI0nvQE7ISWQqGyB
	6wk6icVCGvdevoC/6q73lU4UWNdSM7h8MZ8l9ZzSuVr9QRoaWxEFrUEGFBbf29CoQP/7jf08Ito
	YvtjvHZns7tXq9YoHe/5k3JVsv7bnKoc5ULygxW1uI9UMlCItqLqe1P+AsWSBW4sEZq5ojy6Jsc
	P7y9EHkb+rjMJjsy61DM/bvikzMZck4U53omvjCz0rkakTdN+cQgpS5KjHFA24l0sZ6t/hRhzhZ
	NZ/6yZsmWahcmnlVJRx61GmXPGYwcW+E2N02EZLW1IqZeFh6+OmZT0J1F46+47COuOE=
X-Received: by 2002:a17:903:37ce:b0:2f8:8b37:5191 with SMTP id d9443c01a7336-2f88b375212mr52646515ad.42.1798813723571;
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm191307705ad.47.2027.01.01.06.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH] fs/ntfs3: refuse to read compression frames smaller than a page
Date: Fri,  1 Jan 2027 22:28:38 +0800
Message-ID: <20270101142838.3534143-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

ni_read_folio_cmpr() and ni_decompress_file() allocate frame_size >>
PAGE_SHIFT page pointers, which is none when a compression frame is
smaller than a page, e.g. LZNT1 with 512-byte clusters on 16K pages.
kzalloc() then returns ZERO_SIZE_PTR, and reading such a file oopses
when the folio is stored in the array:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000010

ntfs_compress_write() already refuses these files with -EOPNOTSUPP; do
the same for reads and for decompressing a WOF file.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested in QEMU on arm64 with 16K pages, on the Paragon tree at
6ad211033e3e.  Compressed files written by ntfs3 on 4K pages:

  clusters  before           after
  512       oops on read     -EOPNOTSUPP, warning
  2K, 4K    contents match   contents match

The WOF path (ni_decompress_file(), and XPRESS/LZX frames smaller than
a page in ni_read_folio_cmpr()) follows from the same computation but
is not tested.

 fs/ntfs3/frecord.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d20..07c85b365ab0 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1957,6 +1957,13 @@ int ni_read_folio_cmpr(struct ntfs_inode *ni, struct folio *folio)
 		frame_bits = NTFS_LZNT_CUNIT + sbi->cluster_bits;
 	}
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* As in ntfs_compress_write(): a frame must cover whole pages. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		err = -EOPNOTSUPP;
+		goto out;
+	}
 	frame = vbo >> frame_bits;
 	frame_vbo = (u64)frame << frame_bits;
 	idx = (vbo - frame_vbo) >> PAGE_SHIFT;
@@ -2045,6 +2052,12 @@ int ni_decompress_file(struct ntfs_inode *ni)
 
 	frame_bits = ni_ext_compress_bits(ni);
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* Not via out: that would mark the inode bad. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		return -EOPNOTSUPP;
+	}
 	pages_per_frame = frame_size >> PAGE_SHIFT;
 	pages = kzalloc_objs(struct page *, pages_per_frame, GFP_NOFS);
 	if (!pages) {

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.43.0

