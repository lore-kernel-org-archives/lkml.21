Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298741;
	b=J4Oee2TeeerZhcoNfNs5dcB11BBCIx5+BsLA0rofiF1yA3Gie5UOsDSEkuifMaSXhE1A
	 1FH1IW6nwsxwYKQQrf8DRFLAiGYHMmXe6bhN8003mqwpScjetz4FEQ3Rbdktlx7W12bVs
	 uzD/fc5Dsxho9Y3iijnnLBbYv3aO7thq52S3fOuXArOWS5/xqrF5Tkqm1ATh5lXdmI7nN
	 ro/VLq03FIREBPJY/cmMubuNvGGgh8MUvRVm9DP0bw6YWzSLCDo45X6Nss3oYSxwrgSuZ
	 lGG6jlX6BgcZKBff6BAbV6j7OCd8g1qNkBKHVeIp9db5kE/OtLAqhJfNdbQVJaocMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
	b=LyRgWcRSqdVr2WBKzSSGNcIBLH/ywDaOALVUSTFRJ840iKYKXcf7sgvGuhOyCL2bQszr
	 f9TEiKsN6mp7a+Qd/3eXAo8wvRQ46bevzCk1v3NwzDIqtgapUCM3CH96zBysKJJOVmJBx
	 Izqabs51QTohP5+FNBz849iqtxT2aNvVa7BGypX7VUzLieIEjKHBroprgLmZzYZG5NY1e
	 rQy0dQbtcvwcqDMXyn2GpbFPLhEBJ3Rqxh+1Az9Dgkt4ZIlWe3R9Pnd0xWdAiec1L4rK7
	 vlaUMH6jghk5ok6TkSri+RBpYqFNsMXNHyN7JUborRS15Ej2o+tDTZZ4uFFRnfVKnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x43kbllY;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69A4606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x43kbllY
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7831848a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298740; x=1796903540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=x43kbllYDea4AAtHykoPX7AyysyCyVwQsmGZXXrNKpKDqRMkFgtAbYoWxu5ESck6ep
         PYatXoHj3RXsoKoTJkK6MKTXpNy3/8S6i+pE5iydCy7fVDL/ncmxP/XGKaoQ3y7D1coR
         2zlNj/M+RIkN8hjbcirpC2EHqZtSh45lopfubqt9wDgFgEljkx7tPRJxayqy2uiB+FUm
         I2q601OGux/mBEOy/NYG/BgW+BzsZtGVckrLinYoNb7JbdunuBE+JxnWrD5fPTYQBKVR
         8ygIFE7nqqbg8XgzFZgVuwJRkbXwAWNhGJnV3DIso70EIc6KSYPGGkJt3xEMB/gERbUl
         TbxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298740; x=1796903540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=joEWPpyyd+WgfXsVXDIr6vvYxr5XiouCpbJ6USuP3JSbahBeApk6FrJCxPhVC88cnF
         lHdsbPEhI5DOIzh5jfuoW1b7/LBYJOJkbiv72FTb9rRCS5Z5kgWgp+pgzF9yg8imJpy5
         jlCaadDoW4GaoyI9KN5E/8drMrcSN+oGnsNcKqRtLMYA8AJX08nf13NTFOumgSx40JYW
         jP1w6i0aq0xAzl2bUNsY0hNfjZQjTO8OUdhKyowpXrjutmrLPcCbZYxuiWMTfRM91+0n
         IQETzLWkvPOh6wL2ULB6tMO1wgHtSe6V3UDAMQiDZLIJuX3q6h69NH53Rgh9WAUKi6nk
         CJ6Q==
X-Forwarded-Encrypted: i=1; AL+hErHB6nUqWYnDTP6mcEFOn+0Sm88zgm4flN4VnyWnxk5DCqyRQNn2Bh5ZBQ6ugWe0xoAdE8/TN0RXeSGyK90=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9Bhref0Vu0WKVH2jSaEfsV+CVoryVlY+tOoyyOP9LXBhyfm28
	srvgrbDQyxcCycZt6sDjVGwekvTbmN6ad1inbPy+hu6qqPdZnHkUbtVy
X-Gm-Gg: AZFdTZey5Kq/rkeh7WmbK/ztq9ksmL0cnBT2YSru8NmhSez9/4yFvZiBwlYMkKo7fga
	7GGqj1aq0BO1iP0tcGnjBuKeG9axtIR26Qj+nuDENwA9+IIchRWL02mUyUhu5K6xHXCIwIxdUJW
	yK3wg6jGyjBohx+bGonQI8B6/PCqdsQPTbD/gjhX+47jw8vFVo8m/62gkVU3tIdkJwsQRRjuXDQ
	dA4WXfPS75LMBAZV34U8QZRaF+OQsZeSew7QJssBSPSzqeh0zUeknaZ3NiZ2tdPAMWJUKxUIWEk
	+d5pUj8GkSiRe438qBqm3f5BOv3W5R+Q+2aQb2LofdjUvR3H8FpKeiaWj5jcnfmmrWazN9lji7v
	ysaS8z9jAb5PIj5SrKblAPa3/wKk1hmmheh1Z2liyOHhjsENvE9ceHuHj3sjHSwP4vMAJKz9cCc
	LTmPICA95ec/go8YcPmvd+6AzcTPoZgkgCjeMIWhveEK0m1dbMykLKGMkxvEQP2BHzqzxRpajTt
	y2JxHTKi7gPUBQ4RmicSPDbnTyATr8bEe5tHWmE9RUuBjyWJMMlNT0gvB78tr01igm1VujAO7oI
	HEEsm8hobLspHS01Ys4OS1v1F+EBl82piDFuayo=
X-Received: by 2002:a17:90b:6ce:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5cf2c0d89mr1191397a91.28.1796298740132;
        Thu, 03 Dec 2026 03:52:20 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm4026470a91.9.2026.12.03.03.52.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:52:19 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: tytso@mit.edu,
	adilger.kernel@dilger.ca
Cc: jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	hughd@google.com,
	david@fromorbit.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] ext4: fix the fast commit range of a punched hole
Date: Thu,  3 Dec 2026 19:52:00 +0800
Message-ID: <20261203115201.48810-2-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203115201.48810-1-dingf3ng@gmail.com>
References: <20261203115201.48810-1-dingf3ng@gmail.com>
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

ext4_fc_track_range() takes an inclusive end block: __track_range()
records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
first block after the hole, so fast commit tracks one block more than
the punch removed, and it is called even when the hole covers no whole
block.

The extra block also wraps the length: with huge_file, s_maxbytes is
0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
the file's blocks. Today the hole stops at the block that holds i_size,
so only a file that large gets there; the next patch lets the hole run
to s_maxbytes on any file.

Track [start_lblk, end_lblk - 1], and only when blocks were removed.
Keep queueing the inode for every punch, which the call at the end did
for a hole within one block, by tracking the inode before the removal.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 fs/ext4/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d856..26cf00ff8 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5426,10 +5426,10 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	start_lblk = EXT4_B_TO_LBLK(inode, offset);
 	end_lblk = end >> inode->i_blkbits;
 
+	ext4_fc_track_inode(handle, inode);
 	if (end_lblk > start_lblk) {
 		ext4_lblk_t hole_len = end_lblk - start_lblk;
 
-		ext4_fc_track_inode(handle, inode);
 		ext4_check_map_extents_env(inode);
 		down_write(&EXT4_I(inode)->i_data_sem);
 		ext4_discard_preallocations(inode);
@@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
+		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.39.5

