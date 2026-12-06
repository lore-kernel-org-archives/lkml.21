Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561092;
	b=i7baIsGjiEQvXgOZ0tfpfXT1xskNvGduOrGQ1O8oV74+jZotqUMlsnmdQDw0qKS+7xhT
	 q/AqkkBLjRWMbW4oNocLta/9oFABVWD1X6718xh/OFcR4Ite8rNCWOOg0upJZU+Vlehaa
	 RLXfGgYVNA3xYCO7CvW4hhbNFa/GD4vJX8P0LgxStPz83aVmiIV647BfpIphj8hvTywlp
	 0ImKAZMKcdxf9ZCkank8ZJIRhpL9nFNi6v88scUEkQcg8F21ar4n7mVv197WoJdE1AGtu
	 uRDfwDTO3ieSESc+nCGl7ZZwTZK+tBIfiPmscZu/x7jInDQnsoyo20D34H0ff4bOn8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gesZplDevD09Qvye8x7yqZpRa895MkH/DPHXBtvnBhQ=;
	b=SrqmjLokhC42Eho5QVYli7sA79vsf09x5C3hmqLYa9Gs/88tYhq34R/bnbC9IWerbyR2
	 7YBSLcI0H26wNCcL51BRS2/lu+rqIHPOKyRiUJ7zHCnTuF63UKkiAVIRRMB8L07Hp7gXs
	 nkGlA/X8Z39xnj3rKLz4BFCiLT4iqV4wHLlY981aoiJlyBy1lGDLypScL9O3cicgaUI1D
	 etrQHt2vqpJExI7Hz66tuAnfp+E6YJCWBCtwpW/ebqv7YHJpQe7N6Lin9Jk8093OfyQQ2
	 BjTj6DWqvs4ZzqfacPWK9zvvMYuEvrjmelhYZQialEDljb3J3SumgvNlpFE7X2lEm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BFScnPhg;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7AE606A681
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7AE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BFScnPhg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2781814c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561088; x=1797165888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gesZplDevD09Qvye8x7yqZpRa895MkH/DPHXBtvnBhQ=;
        b=BFScnPhgAIxoH6ELIbXgiW5hA5Lj8Yo/C/GQezZL0YK/DvbQ+VusrQBigYfW4+MTav
         kOnRLwtQvySpT2AbC7z1VphD5ZuZUcZ3y7RiItf13OIdf2fXx8WcL9GheCcHA90NFqhh
         ivm7IZVj+msXhop/D3kzkikdEfEn6tiYqohiU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561088; x=1797165888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gesZplDevD09Qvye8x7yqZpRa895MkH/DPHXBtvnBhQ=;
        b=XgywKIIo+nsyfvh6XEeFJ4a/WncK5YdduhqIzovPBZtBdHjCO3erVgVsynsOdkv893
         1pM07NEWxu+v9oBYp8VbT+cDyJERchaVRdtjisWPV98aHstmIMs7YeWf8S52y3y7z/7t
         5+NM+kJe2n7sf05y6YF3YdocTplPVOxS6KghdUgaWlu0DYq0dZQ4GGFRhHMZ+EjeZQ6K
         zk4I4mJDqEgXp9bJeExxG3g0ORR2yqO8GSKhFppVfbatIaUnm4SW/dfv5O1ve+jYkRbW
         COeE1+4lxEDZEMkm/otq8M3Y+CVnpGUL8f71rMLX4ig/9Ag+zfw83Z2mCUtlsD9gPtuF
         rQrQ==
X-Forwarded-Encrypted: i=1; AL+hErFQvN6AoosycA+EgiI/Fp0TdD7NgTgaQf0d1UzXimqhq033dS+N0ahyod1+7ca/SyiR1RV0H/BOt7LDApY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cZamRvN0iruA0BXS3jLNOYiXfNMF1HRhmlzQyiDatuEceMrUu
	3/dmu5DUO/8bEiHLv1lB/zr6qrS+yAiwkaFbLVWJTQL+74k+QWN4hzU5tHO6rZpX+Ls=
X-Gm-Gg: AZFdTZdJ6xUuEh69vFxo84pSUkIZ9c3lHQzvCB9KOiH5uQrIQCmONGVgVb6XPL2EV4Y
	OeU15UhkUaBX1Rgz7uzPGQWKiodhwXzZotQQQT5EEb54Ja3HGa9/9EiowCaiFi5+9xwP82Bf73n
	AH3WzETo/nze2pz5Kmiq9qkbzpEAtv8nxE4V4kT57LTyUkSbZZYMlv97/BfGLRwNUrJ/nZ3/wDl
	wfFV9cep5G4Zdk4LEGJ2KVd8WlJypr8K4iLNKPCIQsC2pWn1duOR7AwCPhlIkG8xzS9imQr2/3a
	1XnTS+CgEiucC6DO43UueIrI4vrz577HyBFjv8+eccctN5JeW4EWWJQZhL97srGmLJBcSYa85cK
	R1E2Glr0zX0+7A+JiHzwNtLYNQqjMx+ZNvAN3bMvvXveCJBWZ3qL6LOSDF8jxBD0fgvZQ1XdERV
	puAd0TmNwCbBHBauTyZAMSp7ctD7GzfdyTG2jzen/u3GbgmmiSi/ap8MHuM5dNmVy8z3ebGliOC
	xNZIa3Z2GuF2k85v1lS/Z203WLRaSd1W+PX2nNVT+/NiwXvJdJpZnNZCZqgkGyRun3UshunXPa/
	aNTqoCrAWQxWjwIsPUDFdjCFZ7LDHRC0FyZ6jyJ9Vj9OudW8UP8rROozVpSEYCbi88c7//EXTB6
	VhLDgeZFnvwYsOqB2Jswjn9gv6S6rpDvyHOKOD5xVoltX+0Zx4FUpfUCs6suqhsw/
X-Received: by 2002:a05:701b:2052:10b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5d712839fmr6990646c88.33.1796561088051;
        Sun, 06 Dec 2026 04:44:48 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm23802762c88.10.2026.12.06.04.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:44:47 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: count the inodes an inode buffer holds in its verifier
Date: Sun,  6 Dec 2026 18:14:42 +0530
Message-Id: <20261206124442.1312055-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-inode-buf-verify-count.20261206@iiitd.ac.in>
References: <xfs-inode-buf-verify-count.20261206@iiitd.ac.in>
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

xfs_inode_buf_verify() checks the magic, version and di_next_unlinked
of every inode in an inode buffer, and counts them by rounding the
buffer's length up to whole filesystem blocks:

	ni = XFS_BB_TO_FSB(mp, bp->b_length) * mp->m_sb.sb_inopblock;

An inode buffer read through the inode geometry is whole blocks, but
log recovery reads one at the length a log item gives: an inode item's
ilf_len, in xlog_recover_inode_ra_pass2() and
xlog_recover_inode_commit_pass2(), and a buffer item's blf_len when
xlog_recover_validate_buf_type() gives an inode buffer its ops.  An
inode item with ilf_len 1 on a filesystem with 1 KiB blocks has the
readahead verifier read the second inode of a 512-byte buffer when a
crafted image is mounted:

  BUG: KASAN: slab-out-of-bounds in xfs_inode_buf_verify+0x13c/0x2f0
  Read of size 4 at addr ffff888050551660 by task kworker/1:0/26
  Workqueue: xfs-buf/loop0 xfs_buf_ioend_work
   xfs_inode_buf_verify (fs/xfs/libxfs/xfs_inode_buf.c:59)
   xfs_buf_ioend (fs/xfs/xfs_buf.c:1141)
   process_one_work (kernel/workqueue.c:3497)
  The buggy address is located 96 bytes to the right of
   allocated 512-byte region (kmalloc-rcl-512, xfs_buf_alloc() for
   xlog_recover_inode_ra_pass2())

Count the inodes in the buffer's own length, as the check this
verifier replaced did (BBTOB(imap->im_len) >> sb_inodelog in
xfs_imap_to_bp()).

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: af133e8606d3 ("xfs: verify inode buffers as they are read from disk")
Closes: https://lore.kernel.org/r/xfs-inode-buf-verify-count.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image
before and after.  A dirty log with one field changed and the record
CRC recomputed:

  before   an inode item with ilf_len 1 on a 1 KiB-block filesystem:
           KASAN at xfs_inode_buf.c:59 in 2 of 2 runs
  after    no report, alone and with our other log recovery fixes; the
           verifier checks only the inode the buffer holds, which in
           our image failed it, and the mount fails with EUCLEAN

 fs/xfs/libxfs/xfs_inode_buf.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_inode_buf.c b/fs/xfs/libxfs/xfs_inode_buf.c
index 8c9d296ebfe9..e0540022824d 100644
--- a/fs/xfs/libxfs/xfs_inode_buf.c
+++ b/fs/xfs/libxfs/xfs_inode_buf.c
@@ -47,9 +47,11 @@ xfs_inode_buf_verify(
 	int		ni;
 
 	/*
-	 * Validate the magic number and version of every inode in the buffer
+	 * Validate the magic number and version of every inode in the buffer.
+	 * Count the inodes the buffer holds: log recovery reads inode buffers
+	 * at whatever length a log item gives, not always whole blocks.
 	 */
-	ni = XFS_BB_TO_FSB(mp, bp->b_length) * mp->m_sb.sb_inopblock;
+	ni = BBTOB(bp->b_length) >> mp->m_sb.sb_inodelog;
 	for (i = 0; i < ni; i++) {
 		struct xfs_dinode	*dip;
 		xfs_agino_t		unlinked_ino;
-- 
2.34.1

