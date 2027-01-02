Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884780;
	b=ei3TyyMnTZdNiDco9PHwjmob/FRw0sO4vIwWO+jKSLW79tyQnC23ZtTpGRfXE0KI3VNw
	 lOgpW7jgidgntTUc+iIYwRvqUTwjA+PGx0QH0zFQhpKd4syHteu0sRBVzMwgTI4ZrWMmh
	 x/e1btYoYkPEHIdOl48K9M70O/8FahL9WbL4fBfNo1o0BFagnqBITr1NcIiSd+7t+RN3l
	 6M4m+Bkj7zL9HZ33l8LXu1fLoejrW7rvm+iv+r77842wYOioY3h1L7ShZt6zAXF7ODG3I
	 vJ0pYk0X5CXosYd9KmzaHEAlGG2ERSn7f+ydlWSVLhBAlvAmvEfhzrL0z4fN0sRWKaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tPhnZrmkqfIW0/Clicct0P3HiYOiuHnzPxx4klp8llA=;
	b=oke/9Q9P4Kbal7V+ZWEaH1WrFaqmdD8v1/6AC2f9evdm5J33hecyJHPLcrsRnsNN/7rf
	 5Ow2oihZlv8h2XiqF5MJpbscXwgQjSw3GP5xsthiiWGqnCkPL+JdM9OfmPRs36oIkpQk7
	 lhqiO1tnyZypfy34gaC7FFv7wP9Mx/pQgbJKIQCtTtbfzLFuzhLxIDxSVajll6db+gd57
	 PKehFWyJzLvd9Fz5pXrSGFCKwzaC3CG730uVXiUV5m6+gW8LGPiREez+V1qwpXSQ04ZGi
	 wi3ANvtCHpYMXQF/wCO0xUNz/0PyhdA4ZkoA64xyYtncRwwQnpXE8+/nIMFzgm7gjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g76origR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D276A606A699
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D276A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g76origR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so76251565e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884778; x=1799489578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPhnZrmkqfIW0/Clicct0P3HiYOiuHnzPxx4klp8llA=;
        b=g76origRqWfb5vVjIoNw2Wnfq8VJDmnSKYO/wl8K7RkOaiyT0FbnM2MSN0AA7LRyjN
         T/Ant23BbmjISc69rpC2B60yaOoqNMhsEDHWXD5BZctDoAxbYINio1ocgg2rBBCt+9iv
         jx0mEDAoDsw4WwgGuk80FKH9H0AMUwdBGnWkCTwN82oTKsp3ag6ISCrLXo+bDO5MFrtk
         xI3v/2ngf60vLt0hQEv8rBn7zgC7NbA+WL0ikHEDEsG0xoHnbV2HLy2Bzmfvvg/i2phH
         82iW2FNzsvjhlQRKhHMzUjUYlZbc8StNXD+lujfJyxW4KlhsVfwUiYuwV7fMCpXDJmii
         2Akw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884778; x=1799489578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPhnZrmkqfIW0/Clicct0P3HiYOiuHnzPxx4klp8llA=;
        b=Uaqlk23rMKqRjVRncXIbrNeFckGWlrca/mK4JN8XtaWaR3aim/lorrk3/j7rtYIY77
         r3muvTOjT6SKN0ch5ULKpcCIpoqDYkbB0PPuXgB88E9StLSm6R5HrnoLqqFF7quezrZM
         wjCm+hzAjJPRmiJHVfJvX6v938qiBh2bTSaXqyFW1pT/ou81mijS+WtFWWTouFudvpxe
         w7Ea0lq3WolWIAj9KGwMnTxuXJuOiUOYXy1TrNgIRshl9clnBBK9Dn/pZYkWG9JJCrhg
         TgjEWBH4G1pqcMdyMSiue9/s/KdFz1qh/MhRKsc4C/W1jXT4bHXCem3Ec6TVhsZwgcIu
         0oRA==
X-Forwarded-Encrypted: i=1; AL+hErEH0rk7zchmusxImT/QxRHy1ayUv8PdpMXY+LyEIj9HscMAydtCGlzAfY9gBn8RqXR/vba6qHAbfn52p8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDGRW6a8oE5xNsNHFFqHLJmwgEeWi94o7Xza5XlioY8gsFExRY
	czqrC8uXB5xT59Ttz7Ggnd9Uk3tA7Gvb+pF0Q5RXb+Kv4E7BsdhS1PavbNYCfthddAg=
X-Gm-Gg: AZFdTZe1pPG1VQ402S0HELEsEb4Ym+5QjDvkbWOBoU6RU6M9T2tFqbsVF2hSu/i83oX
	vLU1K4ytBkxseSUw7LqlIqk1vAf3/Q7UkXD+UnPXcVjyGYLZEgtPB+HqdqYvBE6dYG8FQ0ZRKMu
	WSVJEmy0YCscXElDpM50ZtYQzH+nzE/3/5/EUjm8cAMqtRgJViKt8vPh2zDjODlbwGODI7ZqNpC
	SW/Y7nvIYpW6o8g7Rg6nJEX1Ym2lgsi9XQcTyPkh3jRd+kIOPHjFHet6TpmW/exQf47ZaOfluUW
	CYj6wPrToMSoll27oyKAZTf5DDFNzwM7j+vtLzR6+K3DCLZK2PHL9mqBl5YXwNCIX3Bjfc0OUj2
	iq06Jxxt6neDAwMt2TUUG7B8LGjRTu7vGFIu+2LsAo2utpsIV8tuOZuvXuT8FX8JYQ5ogxKezKa
	BNzJdeMKVjUuCCWMXmzzqkZqQTWIIlzMR6hIun088IJAD9r95YVY4cu+JKuEU9LsXPF8EAmM7ZY
	7JCn7/VmmQlfN98hH1Btnl632OZ5KZ3JKUyFq9LfnheHuQUM1TkDefCocCShCwNTKRJSIviA+ju
	pQwlNkS+Poh/CeI7tBM7DGRCqNDce4nhSUcss9UnYOHWb3O+24evB10=
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr557016655e9.23.1798884778203;
        Sat, 02 Jan 2027 02:12:58 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.20.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm931021385e9.6.2027.01.02.02.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:12:57 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] ext4: zero stale pagecache data over a hole when zeroing the EOF block
Date: Sat,  2 Jan 2027 12:12:50 +0200
Message-ID: <20270102101250.534007-3-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102101250.534007-1-karimjobeily@gmail.com>
References: <20270102101250.534007-1-karimjobeily@gmail.com>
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

When a file grows, ext4_block_zero_eof() zeroes the part of the old EOF
block that lies beyond EOF. If that block is a hole or a clean
unwritten block, ext4_load_tail_bh() returns NULL and nothing is done,
as there is nothing to zero on disk.

With blocksize < PAGE_SIZE the folio can still hold data in that range:
a store through a shared mapping beyond EOF can land in any block of
the folio that straddles EOF, and a later truncate can move EOF into
such a block without allocating it. pagecache_isize_extended() only
zeroes up to the new EOF, so the rest of that block keeps the stale
data. The next size extension makes it file content, and it reaches
the disk once the block is allocated:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	memset(p + 1000, 0xee, 3096);
	munmap(p, 4096);
	ftruncate(fd, 3500);
	ftruncate(fd, 8192);
	pread(fd, buf, 4096, 0);

Bytes 3500..4095 read back as 0xee instead of zeroes. The same happens
when the second extension is a write or fallocate() beyond EOF.

Zero the range in the folio in that case. Nothing has to be written,
so the buffer is left alone and did_zero is not set.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
v2: no change.

No Fixes tag: I could not pin this on one commit.

"[PATCH -v2 27/32] ext4: zero dirty EOF folio tail before raising i_size
in ext4_setattr()" (20261119191719.1943298-28-tytso@mit.edu) zeroes the
folio from the old to the new EOF in ext4_truncate_up(). That is the
same folio, but not this case: here the stale data lies beyond the new
EOF of the first extension, in a block that is a hole, and it is the
next extension that exposes it. The two do not conflict as far as I can
see; I have not tested them together.

Not covered: inodes on the iomap buffered path (buffered_iomap).
ext4_block_iomap_zero_range() ends in iomap_zero_range(), which skips
holes in the same way, and the sequence above still fails there. The
other place to do this would be pagecache_isize_extended(), whose
zeroing sits behind the early return for a block that ends at a page
boundary; that would cover both paths. Tell me which you prefer and I
will send it.

 fs/ext4/inode.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001..69c2d8872 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4740,9 +4740,11 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_set_aops);
  *
  * Return the loaded bh if it actually needs zeroing - in written, dirty
  * unwritten, or delalloc state. Return NULL if it's clean (i.e., a hole or
- * a clean unwritten block).
+ * a clean unwritten block). In that case the range is zeroed here in the
+ * folio, if it is uptodate, and nothing needs to be written.
  */
-static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
+static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from,
+					     loff_t length)
 {
 	unsigned int offset, blocksize, pos;
 	ext4_lblk_t iblock;
@@ -4783,13 +4785,18 @@ static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
 		if (err < 0)
 			goto unlock;
 		/*
-		 * It's a hole or a clean unwritten block - nothing to do.
-		 * Note that a lookup-only get_block (without
+		 * It's a hole or a clean unwritten block - nothing to do on
+		 * disk. Note that a lookup-only get_block (without
 		 * EXT4_GET_BLOCKS_CREATE) never sets BH_Mapped for clean
 		 * unwritten extents.
+		 *
+		 * The folio can still hold data in this range that was
+		 * stored through mmap beyond EOF, so zero it in memory.
 		 */
 		if (!buffer_mapped(bh)) {
 			BUFFER_TRACE(bh, "still unmapped");
+			if (folio_test_uptodate(folio))
+				folio_zero_range(folio, offset, length);
 			goto unlock;
 		}
 	}
@@ -4818,7 +4825,7 @@ static int ext4_block_do_zero_range(struct inode *inode, loff_t from,
 	struct buffer_head *bh;
 	struct folio *folio;
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh))
 		return PTR_ERR_OR_ZERO(bh);
 
@@ -4849,7 +4856,7 @@ static int ext4_block_journalled_zero_range(struct inode *inode, loff_t from,
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh)) {
 		err = PTR_ERR_OR_ZERO(bh);
 		goto out_handle;
-- 
2.43.0

