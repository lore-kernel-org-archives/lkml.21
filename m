Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653656;
	b=E645BJl12sTcetBv9f6Cyv+UmnZpWwafF7LkbL9Wk4Mq2JLRBL+Q9XjLY5hCed44Kpvg
	 RyzuXu2Kx350+u9Y5lNjckz/vFxYUDCcSZ1rTjQP+0WBWDVOCDB9uX3wJe9R5g9rpiznf
	 GfjYSpi788wvQza5Fm5N+lhErFaMn7BLXpWeAoxPnSWeXBZqq4oJ9DV0rERESVViNoFjA
	 yk7PGP9EHbdcau84tLDPiybEqadEj7AmMc+WvB4rGYzoixaGeF5TXmPTtOhfao35Pm/ct
	 Jm95PD3pcVHmBjZmaQnj2sB681wanZlYkIKDVJs50X1eeRo2bwQDEdeaIqEYrJaz7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=;
	b=TiZFqTwTTsOKUfwq+UROXgQdCLYC/OoLf1ZQ5QekhdQEi/i5FP+aD/Pi0BU3lDih5T+0
	 MfaXHNCBx7A5UEaFyOlwWw3Tit0vzyHxazXPcorJWBE2bRWJWbzs/YfNXh752CgpJwlGj
	 eXZi1EZ0MVihwNY2slqQyR1fgyv/AEZIwHCkJaXrE+B5yLaM7NxkxDyAGksGgMHsYuduf
	 dmpI2Dotg8zzwacZhNXrBOV60Nd+mfmEpsHLDh5ymT01rcLZM0OtasSxYZLSw36W+DyZm
	 x6xlUDlINAPaVy0MljeZXYUFqlyP1WuxxFjl7JE0TkasrKDOfIqy7DH/SaUEHoiHpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oKuM2N7z;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A836A606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A836A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oKuM2N7z
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0af48c18so2464650f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796653654; x=1797258454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=;
        b=oKuM2N7zi5/gUi8lDRKfCQDL5ABMO+Gmr+C9wqtqMfo/oBlNqFfIx74nPfL7o4lt/X
         j7URg8da7QVFiub5A6Dm5tMB74KeKrCYL2AVHQIMqDGd4vY220vjtxf6HXxhA2QZNsUQ
         1eRPK8/l2Iwn6kDoJQu8OF0pT/hzYDAgduE323pZEnGdkc/ELVJIr4QdI6m/LTKQyOJY
         zgQgZvJX5l7rTi7JaXK3DqCJpRdDAL6ju33KdMqBmre7coUjoRwZC/BJ/Qidl7G4qSf2
         Jswmw0hM3Y98Nbs39B/r46XjHx87UeyeqOXD3BAJC/ILddbcg64Qn2eWbblmeNPfdFyn
         yghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653654; x=1797258454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6bvZ51HdU8AXB+p2bfvKM7mJpUuDSwAF4//T2OUkIg=;
        b=Hrkq/MkJg4JkqYFcYaymVL+AI8MqHwicRCTyILIbOp9J5RpuKwTuoYeC2NecfkhaRG
         z55lPUS6DPyGcVJ0pCIHHiIosWMyJ1TurmUtdHKHS2vAgXlt5cmg8aXhkd1Gpxu4CQeg
         RHun2FISIHbDOn8O2ZFunIf6AZnun1aNOuFDgfxyXIunhun/r8haAA215ZuGgaxXXHSJ
         1iRNJw6vso+nXt6PjFrcIvHzzuL+u4kYP7aEWyMiyGAIGJ8qcMhX6d8D+qzFa+SkjXIn
         1qahBxUSjh8wGJgxxRoFlUHMxvsRM903WHc/dQ5ROdC7bcgc4vlCJgltCiYzYa3jUpkO
         Lokw==
X-Forwarded-Encrypted: i=1; AL+hErHcB6bHfGuVJZpHKd06qwiIZVbeNsfymUm8NFBuo0/QEcoUM93NKdNyUuv7FZh/9q4Ws5j9QG7hi5as/g0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVeUV0izU6hHuzFARHiJeaK5ICvBHsVy90IbGc0HwmauKucZ7W
	V20kBFk0KoYUKopVHBXqYCf5jb58Pkil79Bs+qpXkuk5DmftS4GVcgCDcdVnGy8wKEgBGaewmOm
	T0Ed0pKvlRPDSnjQCL4k8mDswAv6Mzg==
X-Received: from wrbfk13.prod.google.com ([2002:a05:6000:270d:b0:4ac:edb9:f05b])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr18445950f8f.57.1796653653685;
 Mon, 07 Dec 2026 06:27:33 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:22 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-5-jprusakowski@google.com>
Subject: [PATCH 4/5] f2fs: only reserve blocks when preallocating for a direct write
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

For a direct write that appends to the file, f2fs_preallocate_blocks()
allocates the blocks in advance, and makes the node blocks refer to them,
before any data is written.

The blocks of a direct write are going to be allocated when they are
mapped for the I/O, so that the node blocks can be updated when it has
completed. f2fs_iomap_begin() already does that for the blocks that were
not preallocated, e.g. for the holes inside the file, and for all blocks
in LFS mode. Let f2fs_preallocate_blocks() only reserve the blocks, like
it does for a buffered write: the space for the whole write is still
reserved before it starts. As before, the blocks past EOF that the write
doesn't reach are truncated.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 17749b6c0384..813601e25f9a 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5742,7 +5742,6 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 	const loff_t pos = iocb->ki_pos;
 	const size_t count = iov_iter_count(iter);
 	struct f2fs_map_blocks map = {};
-	int flag;
 	int ret;
 
 	/* If it will be an out-of-place direct write, don't bother. */
@@ -5796,21 +5795,22 @@ static int f2fs_preallocate_blocks(struct kiocb *iocb, struct iov_iter *iter,
 
 	if (!IS_DEVICE_ALIASING(inode))
 		map.m_may_create = true;
-	if (dio) {
-		map.m_seg_type = f2fs_rw_hint_to_seg_type(sbi,
-						inode->i_write_hint);
-		flag = F2FS_GET_BLOCK_PRE_DIO;
-	} else {
-		map.m_seg_type = NO_CHECK_TYPE;
-		flag = F2FS_GET_BLOCK_PRE_AIO;
-	}
+	map.m_seg_type = NO_CHECK_TYPE;
 
-	ret = f2fs_map_blocks(inode, &map, flag);
+	/*
+	 * The blocks are only reserved, also for a direct write: the blocks it
+	 * writes to are allocated by f2fs_iomap_begin(), and the node blocks
+	 * refer to them once they were written.
+	 */
+	ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_PRE_AIO);
 	/* -ENOSPC|-EDQUOT are fine to report the number of allocated blocks. */
 	if (ret < 0 && !((ret == -ENOSPC || ret == -EDQUOT) && map.m_len > 0))
 		return ret;
 	if (ret == 0)
 		set_inode_flag(inode, FI_PREALLOCATED_ALL);
+	/* Truncate the blocks that the direct write doesn't reach. */
+	if (dio && map.m_len > 0)
+		file_need_truncate(inode);
 	return map.m_len;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

