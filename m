Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890625;
	b=ByHMb1JOC09jDiPsGdZdasXSX0+A4hWjZf15NwujTqJWXx8evqexoEqxWv1kMH/Jm0se
	 fZEfVgZrIMA67CrusGi/4UsYMosgH/IY3KjrTJcG+YxCW/r3MxM3MDsa/lLYalZhDhcjv
	 cHgNFLT2McuJqqBviQ1KGF7iO5Qwd4zkAFvyFYfwotzvSz4CvgZ7xSzxA1z4J0colFj+8
	 SFWEgszVa0YUNemlAIJMDujvFnEs0a4hp+EPGe3qMU9MjSMbyA9mRSox9pzQEdlw/Ortv
	 fo+yr/LYA1JWZB6wrcDg0fS26qPy1bYgeFWLJu0MPemd3yxVgL4RJntj0sxyeAkcyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
	b=ZIaFssjWiCwggf9JOBYAUzPwBEmCHp2obvVnkh88JcM3PVInwGyB8d20BVzAYv5IHS/3
	 m0mhuQW4gclZfLlaFtRAgo8VC598O76nat2LUf5pQYKwlOtITywP9dUHfC6dg4mCR08tA
	 PQZgqGpXuKBRmdnbGL6WU81yI092cnJuOqf1gdtZVaOEgyzFrmYu8XU6+/pxSbcHor03e
	 bbreD/AKwWBApkk4N6WyHnmgEn2nCJ+erEjtpyOIKXNQhgK+TYnVL7cChhl5cFMjR5B2g
	 3wAY/p/yiUb0Vepu/eL1grKJA4XX1lyXLxmUUCNdEv7gPIdMValUFsalsfyhgqa+lmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLdlgSj7;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F61606A688
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F61606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLdlgSj7
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608e3fb864so111080431cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890624; x=1799495424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
        b=PLdlgSj78brvxPV8uESfCFDqoBZODDuVvR+NdJGF8cE7JN4+Wja2+U3vt3Kp+SFxip
         FPCEke/tXNb3FLNCn+Vfej1FrmQeDVVpm/WoDI1RD7S2FRpoMU3eHpH7CiPIZCmtX8an
         WsNLDK1GFZhubwSF9YvtGTSHBDEb15zs7SijdPLB33kaA2BJWT2IyLCNhImW9JQ4ZJVc
         ElLKv/5QhH6nkA4ItjD1CUm8AEZF6oGGmnHzBJPidc9ocBBcfEaSwT0jvQEsjHmxbhoo
         lkYBNQxRlpXAcL7zVbIy1NQFYCSMeWVQkRIJCmj/qvlf+RSDu6QKXeVXHCGMCidD1upV
         bFjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890624; x=1799495424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=90DAoufa/Hsm/kbfnzL95Ezi2Hp+7g8cNEAIe/8hloc=;
        b=RAGHQYBxcPAQ+vdHejKhxHouLm1BJiFEew3vm7r5KIFjf+X/DmnxUQBcFIv3F+o5Us
         DNuo/bkPoDfh5Am0AZcl/yf9s7HXME1GPgF4n1ElaIrCXYmJ65W4QKsFdN4ifI5R+edc
         c3Oj0ejKRTfoCDu5PZl9LhnizmuydJjUdQd6zh6mrpRsSNjhG+h3xB5LM+klcmJLsonA
         wm+c4GJBHUqjjfLR4bKKuoFtTzV5tn8MegdvON0ooibC9yydEf1TXuaGhKSHzaTMMAC0
         2M0ZLNCZMJZeB1Gk1OrvWZge220VjWzLrVVBhfrlhXohIFYZKMcX2Ph9FcKaYHPO/GIV
         kt1w==
X-Forwarded-Encrypted: i=1; AL+hErFZmYLYZSNYCROuL2vseLeJwqDK45K6qD8Imnk4GP4+4wREtk+MCV4twU+jRyq9jpeDa0A2g+T8ETNWZqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA+Ii+JzzQs8n6Wt72+qFn4k2tWvccTpV+LHQQejEDqGqK/Xnh
	hY+sB+iUwrAJhxR+T1udLPZ1a4ow33Jp88j3zW7NHiq//oLmDlBh4gkt
X-Gm-Gg: AZFdTZeQwnZie8i9aUfAWeNBKtZYr+MnuHCDbiqzVhv+thgBnxGQlSgW6Dcx3bJL/RJ
	gt7aRspX+8cl6uySmT/nbLqabKUcaJjBOUf3/SdMWEid8NVLn+AqDh2RjyLWnj/uP/StfDRZnli
	GtSfsseIx+eS1iNWZ/nr0m+OX96UG0UgphzjUf6yiczlcl3P+KxCSmlEEbXsCT38dtUxDFihIpc
	ikmhqvFLZ5pV76RFO1m/KORpGn510XGSS9z5azv3ZEwePKbbB5Jn9evp2O3lgjpUlqi8S/GkQz+
	MBlNbws68Pk1zXZgMvpqyeCcCRcPVwEgEvsWEJe8K7EnBDvfuEb5HS9dPlf3Y1tP8mnQZq5Ls0G
	4CwZOzvslBnCqnittLAe/qKNysdUo0xYFvHUdmen70aaT56RQIM4sQV/WRb8NWZFq5NuxdaubZE
	mbvLNdFDl6dUk9maCOTwFZY7hEPn1HWhzh0LSXgLYtRk1Ecb04VtDRKJgBCVUjxGWzuzBTnEdm4
	lStyNz2lg1rcEBFNs9cNJwsBZWLqz5wnL92W3PxORvNNssii8g875VdcqwPWf1SiEPGV+ntxB8z
	SmvCIEAo50GT+rQiBj5+sYN4ffwAq5HgfB3kV1MbZGRvkzVmU7YMt7ddWina/f801XBlXagpgYq
	2DYzaA0p7HNC7HKqM+z8v4rXWP6L2eijqAYz9qfYZyHywpJAXbPGTlPB24F93vYkYFbIoB0CPcD
	U8EMigPI8zFLJ7Q5G/avoDhLUE4P8=
X-Received: by 2002:a05:622a:1a9b:b0:55e:ce09:a95b with SMTP id d75a77b69052e-5608f462196mr557180461cf.26.1798890623853;
        Sat, 02 Jan 2027 03:50:23 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:23 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] ntfs: write a new index block before anything leads to it
Date: Sat,  2 Jan 2027 06:50:17 -0500
Message-ID: <20270102115019.3681656-2-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102115019.3681656-1-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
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

If the power fails while a folder gets new files, some files that were in
it long before, and were safely on disk, may be impossible to open
afterwards.

When an index block is split, half of its entries move to a new block,
which is only marked dirty. The way to it begins in the mft record of the
folder, which is written with another inode, in no fixed order. If the
record is written first, it leads to a block that is not on disk yet. The
same can happen when the index root moves to a block.

Write a new block at the end of the index at once and wait for it. If
that fails, the create, link, rename or delete that needed the block now
fails, too. The index is then made shorter again, if that works, so that
the next try also writes the block at once. The mft record of a refused
new file can stay behind without a name.

Two such failures lose something else (by reading the code). A delete that
empties an index block can move the name of another file to another block.
If that needs a new block and the disk refuses it, both names are gone
from the index. A rename over a file deletes the old file first. If the
new name then needs a refused block, the old file is gone. Without the
patches the refused block is lost later, with all names in it, and the
call that needed it returns success.

This costs one synchronous write, with the mrec_lock of the folder held,
each time a new block makes the index longer. Creating 20,000 files in a
new folder does 868 such writes. At 5 ms per write (simulated) the creates
took 4.7 to 4.8 s, without the patches 0.2 to 0.3 s. With the writing at
the end it was 106 to 107 s, without the patches 102 s.

On a busy slow disk this write can wait for seconds. While the index of a
large folder went to a disk of 5 MB/s, the longest create in another
folder took 3.1 to 4.0 s, without the patches 0.1 s. Under another load it
was 2.5 s, without the patches 1.4 s. All waits that are new were for a
new index block.

Not covered:

 - A free block inside the index is only marked dirty, as before, because
   the index on disk may still need its old entries. Old files can still
   be lost if what leads to it is written first, also if the block was
   freed long ago.
 - If a later step of the split fails or the parent must be split first,
   the index stays longer. The next try then takes that block for one that
   was in use before, and only marks it dirty.
 - The old block can still be written too early after it is cut. The next
   patch is about that.
 - No flush is sent after the write. A drive with a volatile cache can
   still put the mft record on disk before the block.

The patches of this series were tested together, on ntfs-next in virtual
machines (QEMU). In one test the index grew, and the disk was checked when
the mft record of the folder was written and the index was not. Without
the patches none of the 300 old files could be found, with them all. This
patch alone does not stop the loss in the report linked below: 147 of 300
old files were missing in 2 of 25 copies of the disk, as without it.

An AI assistant (Claude) found this, and wrote the patch, the tests and
this text.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Link: https://lore.kernel.org/all/20270101230052.206241-1-rich.varone271@gmail.com/
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
 fs/ntfs/index.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index a294fb3491b7..5d4f449cdb44 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -149,6 +149,33 @@ static int ntfs_ib_write(struct ntfs_index_context *icx, struct index_block *ib)
 	return 0;
 }
 
+/*
+ * Write a new block at the end of the index at once: what leads to it can go to
+ * disk at any time after this.  A block that was in use before has to wait for
+ * the next writeback, as the index on disk can still need its old entries.
+ */
+static int ntfs_ib_write_new(struct ntfs_index_context *icx,
+			     struct index_block *ib)
+{
+	s64 pos = ntfs_ib_vcn_to_pos(icx, le64_to_cpu(ib->index_block_vcn));
+	int err;
+
+	err = ntfs_icx_ia_ensure(icx);
+	if (err)
+		return err;
+
+	icx->sync_write = pos >= i_size_read(VFS_I(icx->ia_ni));
+	err = ntfs_ib_write(icx, ib);
+	/*
+	 * Take the block off the index, or the next try treats it as one in
+	 * use.
+	 */
+	if (err && icx->sync_write && pos < i_size_read(VFS_I(icx->ia_ni)))
+		ntfs_attr_truncate(icx->ia_ni, pos);
+	icx->sync_write = false;
+	return err;
+}
+
 static int ntfs_icx_ib_write(struct ntfs_index_context *icx)
 {
 	int err;
@@ -1362,7 +1389,7 @@ static int ntfs_ib_copy_tail(struct ntfs_index_context *icx, struct index_block
 
 	dst->index.index_length = cpu_to_le32(tail_size +
 			le32_to_cpu(dst->index.entries_offset));
-	ret = ntfs_ib_write(icx, dst);
+	ret = ntfs_ib_write_new(icx, dst);
 
 	kvfree(dst);
 	return ret;
@@ -1469,7 +1496,7 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
 		goto clear_bmp;
 	}
 
-	ret = ntfs_ib_write(icx, ib);
+	ret = ntfs_ib_write_new(icx, ib);
 	if (ret)
 		goto clear_bmp;
 
-- 
2.56.1

