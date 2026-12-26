Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275090;
	b=qShqQMgSyRCj5WZYLIlqcIXRK1/ZPRtFeFehYwoUfpiJmE4iM8yxr+82seozmb2RR9ml
	 pygb5RNmck/p0B3Xzv9fKclHUcipklo9ZfhTXFFyF+qQYjaO7pRJvPCK0xmBoe911MjEI
	 i9ylnG3spSc4zQ9cWyogC4RQPXrACPh6oWcww0UvtxQKrfN/fd8JfpYDMqXcDdC+SlDz5
	 1v+kw/DqkK6xy2D5vcpVpsxbzVwLz5F0+xUuMUgqSnQWpjqzIoxXN4TjotKOexhCRyaUR
	 zgQMOApXG+X7+xmynwWiACI35G2P/8SlaTR+PhyVi1davX9TgUqoWDIskdEG2P7TT6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275090;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XyNoy0QBGC+vu+KD59k3dlF0+qHbxeP8ez29utA35bI=;
	b=g2XbyXxmdjyTy6H97suqraH7YtvQkYUjpYnX8Z6dv+ZQIEABu5Mp3x1sYPGMLxJXnGt0
	 ksSqMKQ+UgLIIkE/DzMUlX8aUBMR/GEwNcoZ4dFA2e+SKJoVT8Ywb79aynB22iZTbV9GX
	 m/STDyT2Zi9YEwhaUCVnIp088+q6jSqF3DQo/+bDJnGwkjgH7fByegbbJbKeDvdijl3+W
	 /1+nDAU4v6NHVlYJGfZd5fMsdzlJwWah1/7Fv482TN03cfxS+8bhsAiAT3PLYRuBFKfgu
	 e/Ka5aGTNBkBtPDIk3KRBYkQCLyDMJ9RgIHwkih5IVTBYf5vo//FEiV519I9BoVjaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E0D606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so1553258eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:51:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275089; x=1798879889;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XyNoy0QBGC+vu+KD59k3dlF0+qHbxeP8ez29utA35bI=;
        b=g0mxTgEPTxsZG/YuQ990Rz8mNamgYnWZKYf5YsoZ2nz6/7YbocasGox3D4PA01VRjv
         Hmoz+cH+zgqMDjvQFZWAXzy/6pdAeJXlz451DVQ2iyHXTOJzYMzoN8667jLjaSOJBqdS
         owS2cRRJ7zhYMzRbJSyscp1Io1n7ywmSIrq+uIeeDJvyFwMHrsH/9cfQbwjFJ/SZpapY
         ZoNpI3sFUbOTW2QPJxbzxDeybtJXQSJ2VqvkxwJgwdiYRmjDLZYGzC1Ua4tqJIFOpU1b
         qj7TNTkhjk8K/r9fAnUKBqnhkN0F9RXUCkzMusysP8WF1v8K0sAMynos3A4exgO8tDIZ
         se4A==
X-Forwarded-Encrypted: i=1; AL+hErEw2O+NhHmNkkCWBSrqdymPZLfzgRZvF8QwVtBRN4thQRYsCJk4CgJucg4cOJ2E5jhymHJf7sH2QuR0eog=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3ONgfLvYNyEJCZua33k/qObxqQDNN9qgQv7cFL/Ef2/6cwHGL
	fXPf+M8IOOiROiT2k9Ho96aauCiwX8D+GYVtI7MRy31JG/WYfkHtrD54
X-Gm-Gg: AZFdTZfLKI9J1imoepEJ02SvwXFZXd0Iwyn2Jx82VUv7Ej+aPpVcxiVd9/3DR1bJEHq
	OZvxlxUvUXzXS2n6/IOuJVOybKPyGS8tq3lrZPCi+sa32zL+rSN1GZ0QC678hnynTlZy9q+rN8N
	cW2OLZYcXrY/DTrDTWwvrII59/FHq7h9sQwe5p6HEd13ByNvmYJNoJUQ90SjRdM8c8LzsQSH8kQ
	tusHoChfB1CSL98LzmQDpcMBQwy6y21lADxSM30z1tj+pZa7Azlj+unHbg8sA9g/wJUkkk5SKQP
	ou5Bq/V7kyeAVjwOYA8rUf5l6f1RbV3jYeRfeKwDuzmG5m3FSbV1n8Iztka4PnEZERrpsEZdI8j
	3SQxFrR+bGVhU/KJ4liA9f2gU4sOnXQoDOyEfaT1W8J2zYoMo86kIYOWVKBVwzX6psNz+N7OT/A
	9tvPyUAJEpnF9Xa4eknlzXJDNxC4FbLQPIZ/T34rtrJ0KIsQCNXWW81X8F/ENtOm8gxL2NsnFV5
	yAe0AmkQVFIziSh7GBcf0R7zoBKpW2jxq1DJYxuSQqYOqmSXgA4khDK1coFCF7vpIED6iwH6fEz
	ypBpe4lGn04HdjTKAbmLyJ2/liM8a6U3aFjH1EbjZlwD5JBRI/Q=
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr20132849eec.20.1798275089466;
        Sat, 26 Dec 2026 00:51:29 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm22794775eec.27.2026.12.26.00.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:29 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, wenqing.lz@taobao.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix use-after-free in ES shrinker info
Date: Sat, 26 Dec 2026 16:51:23 +0800
Message-ID: <20261226085123.2926933-1-yifeichu24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The world-readable es_shrinker_info proc file walks s_es_list under
s_es_lock to find the inode with the largest extent status tree.  It saves
a pointer to that inode, drops s_es_lock, and dereferences the pointer only
after printing several other statistics.

s_es_lock protects list membership, but does not keep the inode alive once
it is dropped.  Concurrent eviction can drain the inode's extent status
tree, remove it from the list, and eventually free its ext4_inode_info
while the proc reader is formatting output.  Reading i_ino and the extent
counters through the stale pointer is a slab use-after-free and can expose
freed or reused kernel memory to an unprivileged reader.

The per-inode counters are protected by i_es_lock, which also synchronizes
with ext4_clear_inode() while it drains the extent status tree.  Snapshot
the inode number and counters under i_es_lock while s_es_lock still keeps
the list entry stable, and retain only those scalar values after unlocking.
Use read_trylock() because extent updates can hold i_es_lock while they
acquire s_es_lock; blocking here would invert that lock order.  If the
trylock fails, skip that inode for the maximum calculation.  The list count
and other statistics are still reported, and the maximum section is omitted
if no inode could be sampled.  This only makes diagnostic output
occasionally incomplete; it does not affect extent tracking or reclaim.

Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay statictics")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/extents_status.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d4..bb5b1a5f1342 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1814,8 +1814,11 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 {
 	struct ext4_sb_info *sbi = EXT4_SB((struct super_block *) seq->private);
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
-	struct ext4_inode_info *ei, *max = NULL;
+	struct ext4_inode_info *ei;
+	unsigned long long max_ino = 0;
 	unsigned int inode_cnt = 0;
+	unsigned int max_all_nr = 0, max_shk_nr = 0;
+	bool max_found = false;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1824,10 +1827,15 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	spin_lock(&sbi->s_es_lock);
 	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
 		inode_cnt++;
-		if (max && max->i_es_all_nr < ei->i_es_all_nr)
-			max = ei;
-		else if (!max)
-			max = ei;
+		if (!read_trylock(&ei->i_es_lock))
+			continue;
+		if (!max_found || max_all_nr < ei->i_es_all_nr) {
+			max_ino = ei->vfs_inode.i_ino;
+			max_all_nr = ei->i_es_all_nr;
+			max_shk_nr = ei->i_es_shk_nr;
+			max_found = true;
+		}
+		read_unlock(&ei->i_es_lock);
 	}
 	spin_unlock(&sbi->s_es_lock);
 
@@ -1843,11 +1851,11 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	seq_printf(seq, "average:\n  %llu us scan time\n",
 	    div_u64(es_stats->es_stats_scan_time, 1000));
 	seq_printf(seq, "  %lu shrunk objects\n", es_stats->es_stats_shrunk);
-	if (inode_cnt)
+	if (max_found)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
-		    max->vfs_inode.i_ino, max->i_es_all_nr, max->i_es_shk_nr,
+		    max_ino, max_all_nr, max_shk_nr,
 		    div_u64(es_stats->es_stats_max_scan_time, 1000));
 
 	return 0;
-- 
2.45.2
