Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561045;
	b=jHBMhB8fg1uF5xk1OqxDruIjjCup0xQN1COF0LOh3OBQvYrnfwWwtuXRu+NQFQ24z0KJ
	 I2o4K8sVQ6tlovuZKTaRNQ9OjpcLE/sL4vNfZ5QIJzpUoLA3qptmo8boWsSRE+EcJ+ZRr
	 X3Noj6zXWdLE1HpijdTmjJVmudUEyUBHJ0JFKoepnZj473aDR59Fo/k0cCbBhbJm91jRb
	 zckw7oUU11DChIM99q+Wem9SHZSWiHE7YE3k5xloRmwRiES6zu1A4TlW7DaO+qlBFR79X
	 bF00bOpYvZA60wk/5287PycHlNRfbc5+bbsijkkhsvaMbog8Lo4KoM3BUucGU6JbwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
	b=ohR1MfCKK2T2GAi3AGjdlqEe5rObYxifrlUCS5LZvFzudm9Xir5BdqQtQ3hBwPobDlGt
	 hgkok+OHrP301jV/IzcN9Djt5UQKHT1iDGPICTvLVvx5eSn4SP0ZuYuLRFS453+ZG4GVp
	 ++8klI0LNBnRHxOitoi+Vpkr5Hcv9DAeu1gzL28bwK71dCiqcfB9d0BfMd654NTNLLFg5
	 +o2/8HRG7gLE6WNugrNPc1D+BDjpS8pWqSD3/YqHZv67FBDShsTGWyBJOSpMSVGUz0ig9
	 QnJB7A1cyzA+8NQSPeBQqNBwrh2S9zsNGxE2YnewkP9fw2jiroZhGt6hQ8KDrDfAzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZkRHq3T7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078C7606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZkRHq3T7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so3958236eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561044; x=1797165844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
        b=ZkRHq3T7SxVV7RNfkvT2/gythhI8pfGUhherywm/n0/ydz62ZFQajFtUso4yhcTK5D
         TTslyw9NFAHwJVKuvcm4ykTrBb/keL2gJXeC7miQdWxw+6oSLh+uYd2T8bDIy9qRhvNu
         BgP5p2wfAVnY6yTKlCx7smV58uov0cPTBNipg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561044; x=1797165844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
        b=OUcZnrLVhAhObWfDNv3odMTzn+dZmL5b1y6oO60XwtmTjZ/j531YD9AsMffmi/fN2m
         RV/bsFMgAHzOGrPMkw/4e2xUWvhu+zkH5jCdGfXLiBeRA3LI83zPfO40iLD5gyPAYS0b
         QrpY+DiizNu8eOh2mjC97PXU7eDQr07ucqglETB72R4+ChxsvbsK5+L2PTwFBEPZ/00W
         GxXIAKvXP6NLTK1bbyhDQwTUCpif2gzQ3wTwt0cIST3FTLuvAO6qDnfdx0il9OJqcMd/
         wK/1hNHzUO0lrGmPAaiqv50m9bz66d2xESXopkW2wgqPu+65WWLTCk01mskkz+O0QAGp
         PeNg==
X-Forwarded-Encrypted: i=1; AL+hErHz2W1y72FuhKofjA5rX7WjkYKT+xn2jMeDHQRlDx9Rq9zP9JcoyIzYrfoZfNmN32cBH7Pts+0LKxefCWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lwqHvjYH8fljZofdcGjoJiTUNI7GelN4Ei/obllvzs3T05fIK
	GiGJHXssWQNWWb4wq8krXmEIvSlAb9AwdHmAYAcwdiszrzwNE/D4bGeqloMXWoskpic=
X-Gm-Gg: AZFdTZcj0pcXtFgCdWte9g6ti+v71mCfb2m5wD13wmWG8grBSYL/dPiYbeSyY4Z10Wv
	Is3pQGGqQJvr3uPniFpqXbZkh7OIDFjzAqMbfdIGxcvLQBwwuPe+kHhpUgn5oG2RhOEfN/j5Jvh
	JCE352qbkcYvCDP4Stz8ze7alJ4nC3p3y2SQabM57aNOHFVRH0BfXQaR3sgorryvqlL3lgF2iZf
	LkdYSj/XM9clwksd9zy5C1+0UbMhyeoxEKgwARNSds4/ZH+WNfFNzXPZeFnDqerhNRDHtgrCRAq
	tUziwUceWfJ/OLuOZT7XmAz28+1Oe8VNSulcMUIard+BRBegXvJDKGekM0tzcr1FPLPtJ/N+KB4
	gN8VuzQdIi/38YHhXhQvosrTLBANXJEFhuVJoqkxJ0QqRqm9FkopIjliDEihuMVQqkZ1mIudgPa
	iEbu7zWR/P/4QPWn+XoDRGeqnsxGiDajMOejVv2oU4et3lGQ7QjbKucvVuFqasi5O9RVif4ul3v
	NRNYzJU3sVRHXb/VfK/LjnpC0gWb2GaaS+U93e1k/6C/w+MtFZCQXCBSYDI6bn2E/+j6fM+IeVN
	PxG+znXguPrH6U6AeyN+0Ue7m7qTg6YXyalO/M7I6to3aL703eWP9OlRrtynh99nOqQT8IDg7AP
	2Bk5V+7+YkFYQi66bIJiFnOvqEd3y/5CiVXric9p5a1D/mMuOHtcm56GItrDNY3fCFA==
X-Received: by 2002:a05:693c:881b:10b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3875211c1a9mr7866320eec.24.1796561043966;
        Sun, 06 Dec 2026 04:44:03 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm47377844eec.10.2026.12.06.04.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:44:03 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Long Li <leo.lilong@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the dquot log item regions and offset in recovery
Date: Sun,  6 Dec 2026 18:13:58 +0530
Message-Id: <20261206124358.1311023-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-dquot-boffset.20261206@iiitd.ac.in>
References: <xfs-log-dquot-boffset.20261206@iiitd.ac.in>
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

xlog_recover_dquot_commit_pass2() finds the dquot at qlf_boffset in
the buffer read for it, and the offset is not checked against the
buffer.  dd_lsn is read there, and unless it is newer than the
transaction, the logged dquot is memcpy()ed over it, as many bytes as
the logged region has: the region's length is bounded only from below.
qlf_boffset 1024 on a 1 KiB dquot buffer:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_dquot_commit_pass2+0x2f8/0x5e0
  Read of size 8 at addr ffff88802770b470 by task poc/9461
   xlog_recover_dquot_commit_pass2 (fs/xfs/xfs_dquot_item_recover.c:143)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
  The buggy address is located 112 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the dquot buffer)

It and xlog_recover_dquot_ra_pass2() also take the dquot from ri_buf[1]
of an item sized for one region (qlf_size 1), one entry past the array;
the NULL check there catches a region that is missing, not an array
entry that is.

Check that the item has the dquot region and that the region is the
size of the struct xfs_disk_dquot it is logged as, and that the dquot
block at qlf_boffset lies inside the buffer.  The error returns through
out_release, which commit e2b4a856085e ("xfs: don't swallow dquot
recovery verification errors") made return it.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-dquot-boffset.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image
before and after.  A dirty log with one field changed and the record
CRC recomputed:

  before   qlf_boffset 1024 on a 1 KiB dquot buffer, -o uquota: KASAN
           at :143 in 4 of 4 runs, and with kasan_multi_shot the
           104-byte copy at :150; qlf_size 1: at :37 in 1 of 1
  after    no report, alone and with our other log recovery fixes; the
           mount fails with EUCLEAN and the messages added

Stable trees without e2b4a856085e ("xfs: don't swallow dquot recovery
verification errors") return 0 from out_release: the access is still
prevented there, but the corrupt item is skipped instead of failing
recovery.

 fs/xfs/xfs_dquot_item_recover.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_dquot_item_recover.c b/fs/xfs/xfs_dquot_item_recover.c
index b8854316ac75..bfdfdd9b2b5b 100644
--- a/fs/xfs/xfs_dquot_item_recover.c
+++ b/fs/xfs/xfs_dquot_item_recover.c
@@ -34,9 +34,9 @@ xlog_recover_dquot_ra_pass2(
 	if (mp->m_qflags == 0)
 		return;
 
-	recddq = item->ri_buf[1].iov_base;
-	if (recddq == NULL)
+	if (item->ri_cnt < 2)
 		return;
+	recddq = item->ri_buf[1].iov_base;
 	if (item->ri_buf[1].iov_len < sizeof(struct xfs_disk_dquot))
 		return;
 
@@ -79,14 +79,19 @@ xlog_recover_dquot_commit_pass2(
 	if (mp->m_qflags == 0)
 		return 0;
 
-	recddq = item->ri_buf[1].iov_base;
-	if (recddq == NULL) {
+	/*
+	 * qlf_size sized the item's regions and the dquot is the second one;
+	 * the item may have fewer.  The whole region is copied over the dquot
+	 * in the buffer below, so it has to be the size it is logged with.
+	 */
+	if (item->ri_cnt < 2) {
 		xfs_alert(log->l_mp, "NULL dquot in %s.", __func__);
 		return -EFSCORRUPTED;
 	}
-	if (item->ri_buf[1].iov_len < sizeof(struct xfs_disk_dquot)) {
-		xfs_alert(log->l_mp, "dquot too small (%zd) in %s.",
-			item->ri_buf[1].iov_len, __func__);
+	recddq = item->ri_buf[1].iov_base;
+	if (item->ri_buf[1].iov_len != sizeof(struct xfs_disk_dquot)) {
+		xfs_alert(log->l_mp, "bad dquot size (%zd) in %s.",
+			  item->ri_buf[1].iov_len, __func__);
 		return -EFSCORRUPTED;
 	}
 
@@ -132,6 +137,16 @@ xlog_recover_dquot_commit_pass2(
 		return error;
 
 	ASSERT(bp);
+
+	/* qlf_boffset comes from the log: the dquot has to be in the buffer. */
+	if (XFS_IS_CORRUPT(mp, (u64)dq_f->qlf_boffset +
+			   sizeof(struct xfs_dqblk) > BBTOB(bp->b_length))) {
+		xfs_alert(mp,
+			  "dquot ID 0x%x log item offset %u in %u-byte buffer.",
+			  dq_f->qlf_id, dq_f->qlf_boffset, BBTOB(bp->b_length));
+		error = -EFSCORRUPTED;
+		goto out_release;
+	}
 	dqb = xfs_buf_offset(bp, dq_f->qlf_boffset);
 	ddq = &dqb->dd_diskdq;
 
-- 
2.34.1

