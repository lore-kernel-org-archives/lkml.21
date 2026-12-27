Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366537;
	b=hm58/f4VTpQAf34B2Y0Y27EdBZe/dfp3qidCOjW7njtIyEAfKELjFC2ToIWKRezs4K5K
	 2Bu2fNMDKW+eWYi4GPcy2ske8LC023cVDZa1g5xttg01fDi7vHdF//44GufIowqZMgwau
	 ZhVd6Y5ks8HJ2f3RoJocmlK8vcCwfkwqkGsZOpX6yOC86jlQWeJauJ82WC4hhRlXTAEQX
	 h+1NbUyyPXUVROxYsJZJUiJerZqV6Lb0Oy+b+u1ZZwt79LT+PeXOj+PjWOpPSFCrYeQ+R
	 akMSZnAwaMuOP2rG0t6SzADRhoGI+ypi1IrcFug9WNkpcuBrvOmr0ZLvIuPURtSDXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=;
	b=b7aek+IZZFniI3cO9NjHN9EqGUz78qpAc9cxDr3GKl4tFxkzQqK5s5J+4MtkGescdy0i
	 z1sctCjh9SOTQZ+GJpix77DY6hglCtlGLrXx4kl2cMjKIZgE5WxQKVaWWwcG2HYBLoIBi
	 v7qOr/p1cPFmHGvBX/QtgWsRSuuW9UBkxf/81cs6saOYU79YvRgf/8YakvTT4N3K0XgDw
	 wVAGsDKX8j+pDcgVjP0vsh2axIIoqK8k4GP+0iVO2mG107Me4C1mr74IFhYzCcVw+Jvi+
	 wSGPpOYHT8ZkNdHCcPhyPDKUQioHs2se3jeiF5JiHHVkZVndI7lzbGI+Wksl6aHyXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yemej6Gz;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1761606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1761606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yemej6Gz
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so25642915ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366536; x=1798971336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=;
        b=yemej6GzmpEa7vqbXJLLh/g7b7CSq3CMFePgNSLRbbsQrkeTtsXnlIulVGELYAM3sI
         IQLYXRqA51vHSuizwHdZLJobExBLcESBDZzR3uIhUoSfUvEki9jHXoqE2fKumAYLWBAF
         7a8TDgDf0ellAM4jHeGeqxYZ1ZB6dn6LZ7J+aVuHpsRLgMFKTWlWQsf37SnMGz/TfiLf
         tiqeCFX0BjGc4DLwSnsb7W+UwiW9XFXS8N95LQnBZsncJaMVnZoYraB43flI1Ctp4VXE
         h/trebXX8nb+s4TfJYAdqHpyKrmliZeSq5kDR2pPHzT1+s8OOsS1NUmpr798mLzg4tpx
         NgNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366536; x=1798971336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gyki0oaCX0OQ++Hkt1FzYfZjfS+KlYz/cvHLMrBrzyo=;
        b=valtUPKi50fk2cel+67sH8kntdWIE+ZcyCN/uDydoVMsFFHJ97WU98LplFDVIeivZn
         3TfXlqSuBRv7D1XJIRhYnU+GGtakAZjEoeU2senO3Bi+Gho58As6jZo8QimRwLIf4Xd4
         ute80rzI4hbzQnu9mpvFmBeuyYq1CTKIYtQYs2IzQEsxvjpBUTAHpaDiV7O35CIzKtmr
         al4/TJXE43+y18BvvFqZiv7pKGbKq7wQiFbcZmSV+p+671FJHmX89qinRcrLazwaODsU
         JgUvmW3GSsZ8TYHoEsHJQ5BM45db9JaJy7WDxt8VhFleS2aFAQDnuFQYzy5n5nlo1rqI
         gm1g==
X-Forwarded-Encrypted: i=1; AL+hErElBHy6QQaLAN65VFHitoRenNJ1MIFKIVyGn2xhZ8IO2Z0izyNzXDjb04n52BErUzdwYC1vWy7I58+Moj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtyynjyrWMmfA1O5G828IXssuy4jVcvEjVHYBavyscQpQSrQs2
	7tosxj4TjDAb4ln/XOXzW8Q2VzYQ0zdyEEIHmQ9jPi66g8vM6WCOGSGe
X-Gm-Gg: AZFdTZdeVnKe/pJeom/oDXASIS+RQ8dZLjeN8RvB938rQIvnchYIHRI6TB7lLQZPsAp
	tmSub64dTx+ySbFBgijhYUzq+QXgSX+BU8dKyWXNq/6U5lx8aDm55NctWjFsdlXVIvWYfqdWvRS
	Mn1WFnQr+as35ZzyMIc2ixrrN0hQBg0dqmKdNoAWCXg53RR+1SyUZ81ozECzjBkE0VrlwHLYcvO
	3eAoJxh9rBeLY3P2IFPnzRchCeBz7e4gg9PXgkJ+dfaitYLRzWQoXHx+CR3JD4v+pT3D5ugCylI
	ApvSdh3TnpXGEacrwsoemABi2NJ8yQlzNxIydbH/B5AhvxxEZFIIpGOgD7C/97eThgyPmnZnRof
	WNNFfG0SP3VKHb9WWpzk4LQTLeZRkOeV/6Eq4mO9ihLHcVJJ0rarOf7uUavVOGw9TWvEg3Dblfw
	rQoM6pUIsbFy/WBi7RP8OW16EPxqxCjEh23PeRrJGYj2k6/fNV0A95EPeB7L9bcOyj55ZOKKyT0
	aVn3Q1t/VY4iPyfc2DbSZbQODBfwiI+3iUx8lqh+KBRaIto9Mqa5JfP34SMy/arB+VOnvOnoeol
	7Gd/Yw2wBzjmR1TglcnCBtb4CaoKdzUqnExZYFWAil1MbtdS8fS3ViDIVQpV7k/2P3KK98o9BcS
	SIubSC1s47VRomt5mt8yVd2EMttkrSpHIWg==
X-Received: by 2002:a05:6a00:ae1b:b0:8f2:2769:31ba with SMTP id d2e1a72fcca58-8f274dd6145mr13828253b3a.28.1798366536021;
        Sun, 27 Dec 2026 02:15:36 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm18243146b3a.38.2026.12.27.02.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:15:35 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Kyungjae Lee <holyting07@gmail.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] f2fs: update blocks in place while direct I/O is using them
Date: Sun, 27 Dec 2026 18:15:28 +0800
Message-ID: <20261227101532.349085-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225121931.2460982-2-holyting07@gmail.com>
References: <20261225121931.2460982-1-holyting07@gmail.com> <20261225121931.2460982-2-holyting07@gmail.com>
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

I've found the following race condition between writeback and O_DIRECT read
which was not covered by patch 2:

Let B_old be the old physical block address returned by f2fs_map_blocks_cached()
for the folio being written back, and B_new the block allocated by the
out-of-place write.  Assume B_old is the last valid block of its segment, so
after the out-of-place write marks it invalid the segment becomes prefree.

Thread A: buffered writeback                 Thread B: O_DIRECT read
------------------------------------------   -------------------------------------------
f2fs_write_cache_pages()
  folio_clear_dirty_for_io(folio)
  /* folio is no longer dirty */
  f2fs_write_single_data_page()
    f2fs_do_write_data_page()
      need_inplace_update(fio)
        -> i_dio_inplace == 0, choose OPU
      /* window: folio is neither dirty
         nor PG_writeback */
      f2fs_trylock_op()
      f2fs_get_node_info()
                                             f2fs_dio_read_iter()
                                               atomic_inc(&i_dio_inplace)
                                               smp_mb__after_atomic()
                                               __iomap_dio_rw()
                                                 kiocb_write_and_wait()
                                                   /* no dirty, no writeback tag */
                                                   -> returns without waiting
                                                 f2fs_map_blocks_cached()
                                                   -> returns B_old from extent cache
                                                 iomap_dio_submit_bio(B_old)
      __folio_start_writeback(folio)
      f2fs_outplace_write_data()
        f2fs_remove_read_extent_cache()
        do_write_block()
          /* allocate B_new, invalidate B_old */
          update_sit_entry(B_old, -1)
        f2fs_update_data_blkaddr(B_new)
      /* release cp_rwsem read lock */

Thread D: checkpoint
  /* f2fs_lock_all() waits only for A's cp_rwsem read lock,
     not for B's in-flight direct read */
  flush node/SIT -> clear B_old in ckpt_valid_map
  set_prefree_as_free_segments() -> segment is free

Thread C: O_DIRECT write to another file
  /* takes only its own inode/allocation locks, not A's
     i_gc_rwsem[READ] or A's i_dio_count */
  allocates B_old from the freed segment
  writes file C's data to B_old
                                             [B's read bio to B_old]
                                               -> returns file C's data

The root cause is that f2fs_do_write_data_page() calls need_inplace_update()
before __folio_start_writeback(), while f2fs_write_cache_pages() has already
cleared the dirty bit; in between, the folio is neither dirty nor under
writeback, so the O_DIRECT read's range wait returns without waiting and
f2fs_map_blocks_cached() still gets B_old from the extent cache before
f2fs_outplace_write_data() removes it.  The in-flight direct read only holds
the target inode's i_gc_rwsem[READ] read lock and i_dio_count, so checkpoint
and another file's block allocation can complete while the direct read is
still in progress.  Once B_old is freed and reused by another file, the
direct read returns that file's data instead of the data of the file being
read.

A minimal fix maybe:

--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4043,27 +4043,31 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 	/*
 	 * If current allocation needs SSR,
 	 * it had better in-place writes for updated data.
 	 */
+	__folio_start_writeback(folio, folio_test_dirty(folio));
+	smp_mb();	/* pairs with smp_mb__after_atomic() in DIO */
 	if (ipu_force ||
 		(__is_valid_data_blkaddr(fio->old_blkaddr) &&
 					need_inplace_update(fio))) {
-		__folio_start_writeback(folio, folio_test_dirty(folio));
 		f2fs_put_dnode(&dn);
 		if (fio->need_lock == LOCK_REQ)
 			f2fs_unlock_op(fio->sbi, &lc);
 		err = f2fs_inplace_write_data(fio);
 		if (err)
 			folio_end_writeback(folio);
 		else
 			set_inode_flag(inode, FI_UPDATE_WRITE);
 		trace_f2fs_do_write_data_page(folio, IPU);
 		return err;
 	}
 
 	if (fio->need_lock == LOCK_RETRY) {
 		if (!f2fs_trylock_op(fio->sbi, &lc)) {
 			err = -EAGAIN;
+			folio_end_writeback(folio);
 			goto out_writepage;
 		}
 		fio->need_lock = LOCK_REQ;
 	}
 
 	err = f2fs_get_node_info(fio->sbi, dn.nid, &ni, false);
-	if (err)
+	if (err) {
+		folio_end_writeback(folio);
 		goto out_writepage;
+	}
 
 	fio->version = ni.version;
 
-	__folio_start_writeback(folio, folio_test_dirty(folio));
 	if (f2fs_folio_has_ffs(folio)) {
 		ffs = (struct f2fs_folio_state *)folio->private;
 		atomic_inc(&ffs->write_blocks_pending);

Not sure whether moving __folio_start_writeback() earlier is the best way to
fix this; open to other suggestions.
