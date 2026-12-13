Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198989;
	b=PtDVl2UvUge4LlGO1oBGXq9Qp8cU+wTgNzEftytXyrUjSpYey3yzM+BS9c3X0lNZGwwh
	 E6mbhihvaRboe74qcSnLp8G2z9BKj+vA41DGcHxg1HgcVW816C1YA3k1V+OdMz1oP49bW
	 SPmQyV2gZujuzBpztz9Fw2U35/DgUSFyqVmtmeJUYRBgkE2ILzjZSr0kFXaEnkXfUg5v+
	 Zj0Aa5ydkKUDHdizMQGH/t5sVeI+pMa/NaUWeDyBR34bShfY2LGBsf5pA+6Cub+f3AbMo
	 EwwMBCwQk9t3bWhPzb74US1381k9tJYwgU0hLIlhekqaTJjV6px7uSlsyp+cp788U2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
	b=rG42g0cqDyn8MDkcsZzsd86mmTFZbgx99KM/4vcN8lbjF+vKZ0A58/ZKoDC/8sc8t0tK
	 jhPbDEVaSR8B4xv9+wth+4oCPO2emyFQh+Q1/rJ/PuHy9uPaNeCzmVLE0DTBuF2sRgy9t
	 YnPJyX7/pWpwr3BvxmKSH6RHliPYfni4qeNnht1VHuLjesmvPvvxaQo8BvDGFKHDyvoX6
	 W0OzfivzTOd6o+QRy4JVNrNBvk1/NvSyjtPR+RYgwkDiwcM0vPiCTtNLtvx1CGevlbyxK
	 HFqbmo6wU5rvKYanSperh0DQCwlA7FEORy2RtAIVvBQRxtns/XAP0e8NTUtl/RqLpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlxXRo2;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5DE606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlxXRo2
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so1578603f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198988; x=1797803788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
        b=vmlxXRo2Hf45r+SSgl9cSccofb3uwOuHAGa/2GGxoY1sBALE6am43nB7nLwD3cpHPr
         2QRkLLMgxNl683qaga0GQh76Vq7xkxohHWqQ4K65IBlb6vTlkyWmDO87uUSdTay20PNB
         X/Dyzi6rUUDQ2epiO5ten+ykkM8heoFeOntGN78YvDFz0xUl09wkMxr6sef/RB/1WGbw
         ACMbzLzSBxH+n8h3wHAPgkEfSJhVeVwGh9kbQTVxn9dXrPfdTt4aDI7s43w3v/IDnDHE
         iNBpCeZk0EEPJVSe6W7rY+Lc1bHpLRRhBh5VZtxgBhSYOPu5jVVyF6yUuoiUo3Hz0rpi
         F6Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198988; x=1797803788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptwMK85uXiz7K9vtZBfBV7XWanh8ne3SGdI4Xc619Cw=;
        b=GI1tTE2y/0bVwyh4gXa1xpqNxWYTE+LiBFYSahxUcKyL77BogtMhvH/BHPaRLi5tIT
         Xd92FAOBmYGwXgJToahpYMgGaWW+8QnVPg3Tlr0DfmlKyOkYkG1UFugiKfmu8KVNMwYx
         cjVkgfkG79BMdOP3k1b9eJaXKAENNPFvjmAA9pnETj8MtE6x0BddeuVRF0QLtnMxVnlw
         adgR42X6uQSarRa49n3J3UkrNfZ8nTIJfvIDmPZ0OkWBXB4KnPXtMlR7K/SB0/TC/YCF
         g8gFOezBWJbJyk9uoe2rDXbugUukxrLqQ0ApNch9/sDcdveH5QrWm+8zFgYON1qGG5n5
         QiaQ==
X-Gm-Message-State: APuU4Z/g3uWSPNGe9ePG87LpPqq0yR6PhTifXxnnVnn2ZfMZYaQpS/F/
	bx0nAWTobjFYcLX6H0QJwB08xwRkiZRq+/hoRZqFqFVC6P7axB60acR9
X-Gm-Gg: AZFdTZdUOMtTit5PP6GUpFF/HMVbiBvZoj6C/36K+XY3+brx2CskKmI5fskPs/pstFy
	xyD0q1g91nJu2ndueUJ+RYWuSq4vZ6jP/FpZBm67DkhTOZNx3qjvsGZqbJOYWDB7vS2Zhm32aSD
	9YbjFV/IXeAJNS0Ct7enkxdjvB1//4PU8Fis8cO3VWUxms3kFvq8tdZl5pP16g0yZqCBfWa3LL2
	zbEMQ0+cEsvKBF2OqxjZOLKH3hQ+oit1XlIXMHCw0mg1FzoKnCRFgwGuPRd5ctWLdeqWlNwb2JK
	NfWsNpFtyaZX/VoNeJ+r/qjadKLvwaGIjcvjAOL92PdxifrkXhELJKg+hqEQ8cSQjyvwLriW2zY
	NYDL9KzUpt6sLt/vEDBIfPt46ezYytGRdXqO1Nnh0EjpdLgrSuX/0mfhNc7exUwzDpbJddEqdRu
	BqgiZuTE7KNDnRJP7gSLB0IVfYYyakp6mwf+soMur4gdT+Hp2i7nO2sgE1pE/dcZy6FliIaTEon
	9Zh6a3QqqakobA82zMe8qhSDubwcwgh1w0ajD+n7eQRLfchOXQ0FFodJOIvSipL+jyqYWnRF/io
	aeKCSrRKngJG8bcRZrHs+AVTQFqlCy731U4XEH/XbepARURo4LdmznOcMneJx42FDy0dSNe8m6D
	kf7zZY6+qKy5UIqL+2OSSGWe/IGZHnXrcSsKLTCo=
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr45621535e9.7.1797198987642;
        Sun, 13 Dec 2026 13:56:27 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:7c67:245b:c05a:2df7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm58497415e9.2.2026.12.13.13.56.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:56:27 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
Subject: [PATCH] fs/ntfs3: validate MFT record geometry on load in mi_read()
Date: Mon, 14 Dec 2026 00:55:55 +0300
Message-ID: <20261213215555.91837-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mi_read() checks only rec->total, not rec->used or rec->attr_off, but
later code relies on those fields. mi_insert_attr() bounds an insert
with "used + asize > record_size" and, when appending, derives the
write offset from used (Add2Ptr(rec, used - 8)). A record with an
out-of-range used makes that u32 comparison wrap, so the bound passes
and the append writes outside the record buffer.

Such a record can reach mi_insert_attr() as an extension record
referenced from a file's $AttrList, which ni_load_all_mi() loads
without validating its geometry.

Validate the geometry in mi_read(), the single point where every record
is loaded, mirroring the header checks check_file_record() already
applies: attr_off must lie past the fixup array and inside the record,
and attr_off <= used <= record_size. With used bounded at load, the
mi_insert_attr() comparison can no longer wrap.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 fs/ntfs3/record.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8e09..f40776f0b57c 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -118,6 +118,7 @@ int mi_read(struct mft_inode *mi, bool is_mft)
 	struct MFT_REC *rec = mi->mrec;
 	struct ntfs_sb_info *sbi = mi->sbi;
 	u32 bpr = sbi->record_size;
+	u32 used, ao;
 	u64 vbo = (u64)mi->rno << sbi->record_bits;
 	struct ntfs_inode *mft_ni = sbi->mft.ni;
 	struct runs_tree *run = mft_ni ? &mft_ni->file.run : NULL;
@@ -171,8 +172,11 @@ int mi_read(struct mft_inode *mi, bool is_mft)
 		goto out;
 
 ok:
-	/* Check field 'total' only here. */
-	if (le32_to_cpu(rec->total) != bpr) {
+	/* Validate record geometry; callers trust used and attr_off. */
+	used = le32_to_cpu(rec->used);
+	ao = le16_to_cpu(rec->attr_off);
+	if (le32_to_cpu(rec->total) != bpr || used > bpr || used < ao ||
+	    ao < MFTRECORD_FIXUP_OFFSET_1 || ao > bpr - SIZEOF_RESIDENT) {
 		err = -EINVAL;
 		goto out;
 	}
-- 
2.43.0
