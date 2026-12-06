Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561970;
	b=gtuKnnJAu75OZ/CeiWOD82lMpH0QekFhjvYgYvESJtVK8qbq3zyJRj2zmKpZkwNZjNMt
	 HqwsXI5fbDhKa6wuF4Q5hzBEL1oKQsdO238KHd+BpJj8sLZ6a0BUJUqX3iG0aPqbb6sJ7
	 lyWFXzB9rG4QiHvwpPh8QB2BIL3BchNaLS3F4NzsjJ/4GKZJFlinF4Qy6HGdoaUkE4K/N
	 Ury8TqJ9LRpzGK89ow2QvGSG8hHp5urd2Y4qoMTb6fuvr4WhVLI5TeFmbvuDPr67f59VU
	 N3gRT9+J29HugGnGtkt6uuk332lCWOlv3yaFzzBOaOCXbmLkyiYE+qUsIjKMKNCQ+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
	b=bay5hyYPMNMiPbPA1VqRf9tQE1ZJMZcKQZCrNS6zMXB/IRJK7E3QPttGZO0TalwNE5kt
	 uyIDVRKsh13xrYMOcuzT7JKBItvx3kQkmiPlNPUNScbnDMNGD0YjoArplVgLvKjsY86Hk
	 W5E5Qc/oebO1J6CbLE+/j+RVRjjPn/LKhyPt8KsyuqJHK562ecXTJdApKV3NMEXJ/nubm
	 8QJtlv846cL+sRbQmk9yWpKOnTQDMgGQjOhpM8g9zg6PHRae3dH6pXwZJ47u+7P292px+
	 WlquQo+TmRonhBEXP0GotHamyR5/gCel5R4djNj4nARUYtQpvYfxKTju5SWcl1jVBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=VAKG2wpF;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A014606A689
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A014606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=VAKG2wpF
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4132187c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561968; x=1797166768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
        b=VAKG2wpFeRkv9vzg6LCbjvGxpmYTbUkh+GHcIWL9pfI428KPfZC3m6iu/Zi+ujQQRr
         0RiKP7K98E4hOqIXPe+Q/arYKJG/kQj1wnLAecJOhnyPg4y/s070tJEgx+7Bfz+5Engz
         DZCvJ4c3Bzt89IPsuUqxdBEJaAOCQ0YqXef24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561968; x=1797166768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
        b=Uih7hBJn9IlHlI2nD6e2Z/GFM7WQzcnCJDIcvmL8tv8bovjr1xoAuaY3wMb1eWZNgr
         NzNB/JVHigA5Ar/bl+/VVQLdMMaRENpBRM0ZhRnVdV14FOA5CH3t2v+jbVYSDFF4Q+IK
         HZgx3hi4aCHLUUeF5WU8j6HKl2KZAmk/5osJVKigDydoBhU6bxPBNp1hqAQnlZQhiOm/
         1D5doxy04qdovG0UG4Ye7KFp6rzbWQu5WUMDAriYDxX4xHkXamR347tYdVWGggE5fKXH
         xQ2Ie9AWcRNf9TRuTb+sPVprfVdwoYV0StnxB5PNOzq1BAsADDNMzqikCnfRc7RLrgKw
         Lp0Q==
X-Forwarded-Encrypted: i=1; AL+hErHMhHEjCgtMlJ3VbhMmKVVH28EJQyk4EjoIq6m/yACQSvIDGvM0xhzxEexxLnMgOHE9kM2tqWohYGC2qTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KvcA0o+ouLyPYqCBR4eM6ZEFqDVJT/6m1jsRh7cB67xM5v7EG
	6mE9aGj/T86Mhk85ydEI6jXvnDff8zxmM7KVxxOlHxnM3Wdlq5+Q4LZSMYJFXFVAYj0=
X-Gm-Gg: AZFdTZf5g0F1uu7opL7o0C4vguV3L27DjapAPZmLD8T4PVVtvyxpXCOmNkV0lyPIH6u
	WBphmxUsS3Elp6873Ad98j/0HgInp9L8G01aaQBsxpRWdi/ptqiGT09hfz2GVhjlfymKCNntWEg
	TIN3Q4a8HU142qzo+gP1JUemYkEj5sfo70vY2yEE67JlAkA3/pxqmK7YWZq25GZuIbmpOZkFy2j
	Nqt2Rtx317eunzWlvYVcBejY00HVlIl3EZRsMBWBBkS2U55nzTu7bOUpMIsZzGsKn4kzJXToCfy
	ROK/maCj3CzR4DwF8MvmjqSa87Ee+QXFgPzwvF1GAxgDfnVS2wJZEAfs2BJhYor7Zy3GeCd/B0M
	fZG+SpsfzzAdUb6ZoV+VKeTGpTZbOBBCaqC9pV+IlTTBct7M5kRnL2z1/4zAzS2JFRFsOhScHar
	CQZRC79oTeb1+KRItmRvG7c7mw3LrjwB23fBTp4shC4OLePJBLOV7LT3iJxvf07dufK36RC51ub
	uGr9HdMnyoY50CClgJhDxYyrUZJppXFeuFGEN+ZyMI9spfjnVtK77//nREfCr8wnMf8NMBtWgGA
	f/NnF5Yo2oyGniDOaoZrMK/cAct+WMGemZhR4/mmB4XP/NqkQ4zlJtOtrwsPvjCRIMMchNmVO4e
	+0MByXC4am1qkFidlkXpCqM5p779mmGxZoMvnXjOCf9WiRob7TNX6EWsgZjNK5eYB
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b5e09740d4mr3945879c88.29.1796561968115;
        Sun, 06 Dec 2026 04:59:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm26369578c88.4.2026.12.06.04.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:59:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: bound dot and dotdot of dx_root by the dirent tail
Date: Sun,  6 Dec 2026 18:29:21 +0530
Message-Id: <20261206125921.1326009-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ext4-dx-root-dotdot.20261206@iiitd.ac.in>
References: <ext4-dx-root-dotdot.20261206@iiitd.ac.in>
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

make_indexed_dir() moves out of block 0 everything between the end of
the '..' entry, which it takes at its fixed offset, and the start of
the dirent tail:

	fde = &root->dotdot;
	de = (struct ext4_dir_entry_2 *)((char *)fde +
		ext4_rec_len_from_disk(fde->rec_len, blocksize));
	len = ((char *) root) + (blocksize - csum_size) - (char *) de;
	...
	memcpy(data2, de, len);
	memset(de, 0, len); /* wipe old data */

ext4_check_dx_root() only rejects a '..' that reaches the end of the
block.  With metadata_csum the entries end csum_size (12) bytes
earlier, so a '..' that ends inside the tail passes, and len, an
unsigned int, wraps: '..'.rec_len 1004 in a 1 KiB block gives
0xfffffffc.  The walk that runs just before, ext4_find_dest_de() from
add_dirent_to_buf(), checks each entry against the tail, but it steps
from '.' by '.'.rec_len, which ext4_check_dx_root() also bounds only by
the block end, and a '.' of rec_len 24 steps over '..'.  A crafted
image with such a block 0, and a create whose name does not fit:

  BUG: KASAN: slab-out-of-bounds in make_indexed_dir (fs/ext4/namei.c:2114)
  Read of size 4294967292 at addr ffff888045ea03f8 by task syz-executor/9604
   __asan_memcpy (mm/kasan/shadow.c:105)
   make_indexed_dir (fs/ext4/namei.c:2114)
   __ext4_add_entry (fs/ext4/namei.c:2283)
   ext4_add_nondir (fs/ext4/namei.c:2320 fs/ext4/namei.c:2643)
   ext4_create (fs/ext4/namei.c:2689)

KASAN skips the copy it reports, but reports only once, and the
memset() is then carried out: it zeroes memory from the directory
block onwards until the kernel crashes.  Without KASAN the memcpy()
runs first, for the same length, into the new block's buffer.

The bound came with the "invalid rec_len for '..'" check in
make_indexed_dir(), before there was a dirent tail.  The commit named
below made len stop at the tail and left the check at the block end;
commit 50ea741def58 ("ext4: check dot and dotdot of dx_root before
making dir indexed") moved the check into ext4_check_dx_root() as it
was.

Bound '.' and '..' by the start of the tail when the filesystem has
metadata_csum, as the walk does; len is then at least 1.  This also
rejects a '..' that ends exactly at the tail (len 0), which otherwise
ends in the WARN_ON_ONCE(split == 0) in do_split().  A directory the
kernel wrote does not get to make_indexed_dir() with either: its '.' is
12 bytes long, so the walk checks '..', and a '..' reaching the tail
would have had room for the new name.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: b0336e8d2108 ("ext4: calculate and verify checksums of directory leaf blocks")
Closes: https://lore.kernel.org/r/ext4-dx-root-dotdot.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
KASAN, the same config before and after.  A 1 KiB-block filesystem
with metadata_csum, made fresh for every run, a one-block directory
with '.'.rec_len 24 and the '..'.rec_len below in its block 0, then a
create that does not fit:

  before   '..' 1004: KASAN read of 4294967292 bytes in
           make_indexed_dir() (:2114) in 6 of 6 boots (the fuzzer's
           program once); with KASAN's single report the memset()
           then ran and the kernel panicked (4 of 4); '..' 1000:
           WARNING in do_split() (1 of 1)
  after    no report and no warning in 3 boots, each running the
           fuzzer's program, ours twice and '..' 1000: the create
           fails with EUCLEAN and "Corrupt dir, invalid rec_len for
           '..'"
  control  both rec_lens as written: both kernels index the
           directory and create the file

Before v6.11 the check is in make_indexed_dir() itself (50ea741def58
moved it into ext4_check_dx_root()); stable trees without that commit
need the same bound there.

 fs/ext4/namei.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..5f96e87f49a2 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -2017,6 +2017,13 @@ static bool ext4_check_dx_root(struct inode *dir, struct dx_root *root)
 	unsigned int blocksize = dir->i_sb->s_blocksize;
 	char *blockend = (char *)root + dir->i_sb->s_blocksize;
 
+	/*
+	 * make_indexed_dir() moves out what follows '..' up to the dirent
+	 * tail, so '.' and '..' have to end before the tail starts.
+	 */
+	if (ext4_has_feature_metadata_csum(dir->i_sb))
+		blockend -= sizeof(struct ext4_dir_entry_tail);
+
 	fde = &root->dot;
 	if (unlikely(fde->name_len != 1)) {
 		error_msg = "invalid name_len for '.'";
-- 
2.34.1

