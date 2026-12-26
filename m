Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275110;
	b=1XU/BSb+GBOP5H7yQZD4DA0gZNbvqE/j4VdQ6HrmDtgbt4vVPrk0i2jTPTuwTkm3x53b
	 QniP63hrv2MUNJm2AzKQmvtp7NFJN/ILn3ZBWj6N4TtLg3WdmL6xofmewhTPlKna8JmUq
	 8HegmkwIUBer2Vp1vyY9lV192iGb6H9lLZaX2yQofDoYXq3xHLwuShgWF2CrH2PC4+U9I
	 fFK+IosCvmtSIeMrRYxhSkmBk4KcM4hZz/lJF9ne5Gt7JU/LJgwRqbevkD8cgcoTETb8m
	 z8KWAvlvnaKyiXHn5+3n8kEsDdeWUOUoCYWyeZHys1+wchBePLh/ZD/sI8goBvrvPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275110;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tpfbsFx5WuR/+BvYGciNET7/Rc02SLN6kZbdE60wpR0=;
	b=iYq5CnnfqPq+gJp0Y82TiUB/v+Pize6eXVC4NheMp3BLfGjlYZ1QXR5d1DRyNO3U1Y2S
	 qhr/kGlJokj+5Rr0l5RyeV2bJObAlHggc4Ef+Lacro8yxhpFVX6Dp1OX6+ZNONAY857K9
	 pyy29r9CYXO1q/o6+Wgzsru769e0zuxN31uiideS9Vr//3LCY4GEPBRiCwZHb3PbNX7B+
	 m3gsrvO8KLTpehhCVQ0ceCokV6HpXAH7awR4nfdAq5UREmrykd/28FqDsQdSPczqVECtS
	 4um/og3vCWUl5JQkN32RMdblrGzbyk8DDuAAe7SQPsHYkFCZn/RziAwL2teZKCOzfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B56606A6A7
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B56606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a757dabf8so1496958eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:51:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275106; x=1798879906;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpfbsFx5WuR/+BvYGciNET7/Rc02SLN6kZbdE60wpR0=;
        b=rftdLIDM9yWS/A/xt3z52qE/OshyRQHFjBulGPDfU+Gi/EFTvmc6PCPTVHbFsnpnFl
         S9GEMgOz1iAtvqfqxwWB4B74OVZnIhK7SDHLjy9hH51k9Ns4vUTh40YRuns7KBb7/EOi
         gKrXO4+AUNRkkUnOnBNHuLmItHIXlosrdUWrXgkhl2GreQlNNhuqI938qnRHdyEU6Tvw
         2D8EyrVOyTv557NEiv9ThCvbAJKX0XGvLw9sDwSFgMYULCix7SW4QE7ob/9/SWUuGtTv
         +aRDVmIaZIJ7/XrvrhPKAkGBaMQnKpytlqEXIRElRocTmm88fixdb9BXSSeTMZY1/4SJ
         dP+Q==
X-Forwarded-Encrypted: i=1; AL+hErF3SVLLVbKVTcEiTonXrpYy+F11bhKA805kDEIqnwnOMRofhkAoQF7f9vZ9XllaralL5hHchiygJ2ZcqgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3PtItT3scpBxPFlLoudxkP6euooqaTpHspCXYakPFHKV7tCmP
	zf0YC2b5Ov6o0xsOLKF9nKVQbOW+mq139/d04Xk4OW4ClsEdlRBM43Pz
X-Gm-Gg: AZFdTZcXRk2j+YoHyQHzSXbYQ3PiYfll85dXX77fpnN+kjauJfP6HupsmUrXvIVHmkJ
	nA0MZR8J00a6IoB4F2BJxNjCUApPPokJYPNFEkoD59O8CoQ/gMoLY3vgR8Hf8yVoGZYvIPoBmpc
	JlKdvx+WZO70iT3gA0xvL7y4BaYQTHpCrY0o7a4qTpT9NaJh/+8tI57+oMwGJ9Ce1/uNmrNhzIA
	0/+NkkW6cdJxSsQNm2d2dBxt4aeQ2qRAlGrZggV+WYdSLlWmj0yD2UyQxhZ/jSFFQ9VxFtn6I6E
	aJxHgyg5aDNZOpVuGF5tNk6Yqi2aCXsTcGiswZxtXt37v/suRfaJTSWkz6ZsugW2duYeczXq+M/
	G+dryj8EsBqx1V0Wdf76qHSFgG30hRpepyTSjoi8z30/y8wlfUWOktShRkFSaqXu2sK7lF1FCa8
	wHHQ5ZJjp5+7CvwdThK7VcgSqtvggZ3lTLAttJR0gcES++v1Tx/DGCy5tqYdCiCkdRVOxajQ7ox
	IaHrWyj2F1iECXOzj/wt676Z0NbjCVRDRcojZt2BXG2e+Wvv1PHagWmPrPW8rf2CXPEgxcRZzTl
	X33dfI7xxePAT2Wr/jBqxfe7FRMA5kToffedJJ72a3r0vSpCmjI=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr20332540eec.1.1798275105781;
        Sat, 26 Dec 2026 00:51:45 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm27653237eec.12.2026.12.26.00.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:45 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, harshadshirwadkar@gmail.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix fast-commit range tracking for hole punches
Date: Sat, 26 Dec 2026 16:51:40 +0800
Message-ID: <20261226085140.2926933-1-yifeichu24@gmail.com>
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

ext4_fc_track_range() records an inclusive logical-block range.  In
ext4_punch_hole(), end_lblk is the exclusive end of the full-block range
removed from the extent tree.  Passing that boundary directly to the
fast-commit tracker makes it track one block beyond the punched byte range.

For a punch from byte zero through s_maxbytes, end_lblk is
EXT_MAX_BLOCKS.  The tracker calculates the range length as
end - start + 1 using ext4_lblk_t, so this inclusive range wraps its
32-bit length to zero.  Fast-commit snapshotting treats a zero length as
an empty range and emits no DEL_RANGE record.  After a crash and replay,
the original inode can retain references to punched blocks that have
since been allocated to another file, causing cross-file block aliasing
and data corruption.

Track the logical block containing the final byte of the punch instead.
Using end - 1 converts the byte-exclusive endpoint to an inclusive block
endpoint and also covers a partially zeroed last block.  The exclusive
end_lblk used for extent removal remains unchanged, so this only corrects
fast-commit range bookkeeping.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3115d83610122f7ae8af61949708c..f2b7e2e15c95 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5451,7 +5451,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
+	ext4_fc_track_range(handle, inode, start_lblk,
+			    (end - 1) >> inode->i_blkbits);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.43.0
