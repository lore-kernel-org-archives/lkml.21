Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263824;
	b=ncnzSFGqrK8WpD8qMDEktkfNzR5FjPp4PsNAhtORmsNzO9D1XeE/FN74rFBrENQmI3dc
	 07jUyiL+W9wtNYzV2NDafrIDz02CxxFOTb63Xeys0w9hfaz+TXdux6NlnlK/4YQJ1Fw+a
	 JzNVWaQ/0tSSgZJh6JuyaPw6kTTHnTTIoZ2jvYsjLSq8w50caCqoLEAYkYWeodXTeSWCL
	 isnG+OtgYnwJOwd5XQRwX+uXYB9qGzQYFxW0gz0Cm1t2FXurWF+crnHP8HBHguT18d35A
	 surXcGoDDyEBNiFvI8zHXwJYsoTKx1O+MRtGVT3sYFy0Ckrc//Vjn0p7nRe3o1fdwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
	b=ry2U8rVw6/uII+6xipe9TGG1+w/QSpRQyIuATG1Te+TwcZO1pdnYJT/a80n8uc4DiVrX
	 jel4UATikLlTZfEUBsL2RYE6AjD557Ue60g9SJXGNQekch/N6XWrAot83D6PddLgQDNYj
	 KZ/7bc3uWbeq4Gopji/rtQad8sHGiFuZGzkNf7iP6hLdIcnCdNqQXL2IiofiK2CEJbqnF
	 CqkD4CMzwwLPbxU3okGUyCKewODV0UrwsObABMqz5qvqPjhYXsv1ugzTdbChSQ9Y0hzzg
	 SUpmqE6AxJ7Y7k0N0IYHVzqQxBQhw/RCL6oS/p0lZtoGDDmqR/s+78bQhgkhJ5QHgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwgg9Bml;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD07606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwgg9Bml
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9545d18b1bdso425289185a.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263822; x=1798868622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
        b=vwgg9Bmlo60rtQeiAoRO2MbwPqESnnbJ8Wa9tehzT4qV7MqFplc4N0djJYGtw5v2UT
         pR8JRPjEnzHBC7ow7zuPvQsAxUqylcDa2FylviiFyHPdcyhTb9TmQlxyQyNOLjW+tzDC
         of374Jg2i416w70VEZSlCO5LYlUYrFblL6IV81yi9ZDv67QJ1lwJ6CGl7w4f4I8uZmn0
         u0X6Vf72KqeWjB0jKfe0QpkubjbuEs8vZVxl7M1VvBBoE5ir9pxJrQWvMyRPBL+RO/S/
         wASxbKlL7OZk4p2LyWLDEBb7RG1dEWSwU9PGPi1V7QKFhBcZimj12CeRxbaap/Up2KEQ
         Tm2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263822; x=1798868622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
        b=gGsq5YQdt7afo3BnQRNyzLEXW9kouCDTnI5zh8Z2A8ZMd2JjiPEzQtk4ItKrGEL666
         9UPHK6RF832OgFujTegKnzeu/T3reSx+g3Xl8KyjoAymbuH1fbVIxPF8RO4PRcw7fr6y
         s3QGMD94PWsiPwB/hubYa3ZBoeNq+EDXpjwTlEnr9RWJYxFUB3EI4KLDSMgMQ36gDAMD
         J/se0pz/1fCYdJhfPSihnvwNB7j6XR1bHrweYd5ucd9l8L+2R6M1hVT8gar4lxP8Q572
         p44XahURPFLMd6TMUr50DNVLLQOAdD8bB8MZbHhZwjSgTvkZNkb4Aa+NI3FZ63a9d8id
         pSCA==
X-Forwarded-Encrypted: i=1; AL+hErFlaKCJR5SDndOzYybh5sj0WD837AtQNSJdtijAOLteP7e+28aHWNyu34GmHibKsnDrJYf5nxVVNDzT+IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1seR+5mjY53BtJAUSTxl2kE0MLJ2ZLTfkBur/CybGJCNugzFq
	0KLXMLnqIYMKtXJmJF8CEJNb6UvkuAm6R918HcsmoLZYdTmSRE02jHsS
X-Gm-Gg: AZFdTZcNeaSXtzEkUq/G6kEw5/nktE7xQY0SvgNjNZtcQj9NTqtY7hpgA9VTA3Onf7s
	rrzvf2nP9PwtAyUyioa77gVVeb/I/en/w+WjkE0th6uQX99ma++Ylz+QuS6JPq1cLu2HhNSzq0G
	V0J9EOQjKXoPxnwO1I1XpYcguNukxNC6dQYlzHGhl0HtZLj1Z9xFoKNW8aKCHUxVDAXYUQV9E6K
	anK2FFP0hdM/lrYreUjE2y7JBybhg6tj6ipvfQgNJCcW0jTsl0YG1lIfLNeAGAm/NVh3v/JgSzi
	R0Q0mP9F/Cin5tHzGeyyFfX5bFfwZ4HlNRheGj91sygHapY5kSZkIR8qHeRiMmFINCh8XOwAFjT
	STG1qummNk0iUby9FEo9aa8jc/DWilQ7ZhI4Zu+31YLeCYu9t1D9l93zXU1255hbl0ai+e31wGb
	q1MiPzySDqsBRTxB0ANEumsX6bLoGaOf3kGf5ix+hq+3oXXeXvLxTtmjL1BFM143Ed5Q9YUr+Ie
	TBTNenEXLgHgZXlw3PloEST72BXxgMEne5mrtsNDjH0cYcM3JGPbXD3Vcpx38tuSHVtNzR1r5C/
	X/Rj+6skHuNE6yDO9OLqySA2MJU6qhh8aaBKE+eTTh/1LMpbzmMmdy/eHwvKDlgkSRcjA18MtrE
	HhP+mEH+qurgWyHU/l9SY1H16xu5+vcsTo5dMxQoFRT0iGkYm
X-Received: by 2002:a05:620a:410b:b0:95c:5f1f:88b2 with SMTP id af79cd13be357-95c5f1f8988mr774175085a.27.1798263822385;
        Fri, 25 Dec 2026 21:43:42 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm1573126185a.33.2026.12.25.21.43.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 21:43:41 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: sync pending zeroed EOF block before WRITE_ZEROES extent conversion
Date: Sat, 26 Dec 2026 13:43:28 +0800
Message-Id: <20261226054328.55281-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

In the iomap buffered I/O path, zeroing an unaligned EOF partial block
(e.g., via ext4_block_zero_eof() during truncate, fallocate, or zero
range) can set EXT4_STATE_DISKSIZE_GROW_PENDING so that
ext4_update_inode_size() defers advancing i_disksize until the zeroed
EOF block is written back.  Operations that place written extents beyond
i_disksize must therefore sync the pending zeroed EOF block first via
ext4_iomap_sync_zeroed_eof().

ext4_alloc_file_blocks() misses this synchronization when called with
EXT4_GET_BLOCKS_CREATE_ZERO (FALLOC_FL_WRITE_ZEROES) and a non-zero
new_size.  In that path, ext4_alloc_file_blocks() zeroes newly allocated
(or existing unwritten) blocks beyond i_disksize via
ext4_issue_zeroout(), adds the inode to the orphan list, converts those
blocks to written extents, calls ext4_update_inode_size(), and then
removes a linked inode from the orphan list.  If
EXT4_STATE_DISKSIZE_GROW_PENDING is set (either by ext4_block_zero_eof()
in the same call, by a prior extending truncate/fallocate, or by the
unaligned preallocation pass in ext4_zero_range()),
ext4_update_inode_size() leaves i_disksize unchanged (whether or not
i_size already covers the range), and ext4_orphan_del() still drops the
orphan entry.

If the journal commits before the pending EOF folio writes back and the
system crashes, recovery leaves written extents beyond on-disk i_size
with no orphan entry, causing e2fsck to report an i_size mismatch.

Sync any pending zeroed EOF block via ext4_iomap_sync_zeroed_eof() in
ext4_alloc_file_blocks() when alloc_zero && new_size before entering
the allocation and extent-conversion loop.  At that point inode_lock()
is held and no journal handle is active.  Writeback-failure recovery of
the pending EOF block is outside the scope of this fix.

Discovered and verified with a KVM NVMe Write Zeroes power-cut harness
on mainline (e2fsck -fn exit 4 -> exit 0 across 3 trials
after kernel journal replay) and GCC/Clang W=1 (=y and =m) builds.

Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/ext4/extents.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261e..ccc92fa71 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4685,6 +4685,19 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 			return ret;
 	}
 
+	/*
+	 * When zeroing and converting blocks to written extents beyond
+	 * i_disksize, ext4_update_inode_size() must be able to advance
+	 * i_disksize before removing the inode from the orphan list.
+	 * Sync any pending zeroed EOF block first so that
+	 * EXT4_STATE_DISKSIZE_GROW_PENDING does not defer the update.
+	 */
+	if (alloc_zero && new_size) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 retry:
 	while (len_lblk) {
 		/*
-- 
2.53.0

