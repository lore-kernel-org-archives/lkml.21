Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756138;
	b=H7YSqGYrdKP7nmvjPyAMUU6cva7yA9aVxUOXdBm+qAAkqD558bi2YwOeI81FYTmsMlI6
	 XlgjOTkq9cssjp3ax9M/6zyHFQ1A8NLXSJoHFxV6h3odJDhjBsX6nDICUJjSF0zWN9HjY
	 KiR8r1pCtVfeiAAfYyzD2YVVNXtJu5VG/eyxkm03Nyh/0x8cYlb6hnRXN8QEHGZEzYgms
	 OkNoTd/NZzGewsI1z7uhXW2eVTWpVtQAmvV1P/zH8k1rTmRUR1SCEfNalhpAKMPg/L6f1
	 sGCeu9HfeU/0aCSEXrsaxTVkYtjolXvE4EhVneOAr3I1GnBgfTNolHxsiAPAu1KrSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756138;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=Dk8yCONKiXvqTgsloE9Ad12RanKq6QGDc9YwNRUcRlw=;
	b=rJy3SlqRj1RKBMlmxsU8lHfZmWrRkfWX3Ui7rC7rR2xLHGx0mKEL+b7Js6w6YFWxGW7L
	 hdomrlEW9yPJaJFH+s+bj0hCSQz8I7TqvpVrn4G12wijrDMQI8zzyFuFcibDVyKDfCYJH
	 +oCww6We7aQV5fx1ANEfAzbjbIfGlMBjdwb18T6dLyQsQIhEVrTBngH90VCGhdpU95FKu
	 lQ1O3HfMiCKHlftnFKZtbR2D1ITKk6mCDFEJ1whjGfRx6eZqroVOw6qUDBsbEYShZ3hy+
	 BlLXvnySL9ocUc36OiWjiRgYT4ETL/c9wTrB3f3GtZbregf5Zc6MVfQmYMfFntLUCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="tn/CgiGV";
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A42606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=tn/CgiGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Dk8yCONKiXvqTgsloE9Ad12RanKq6QGDc9YwNRUcRlw=;
  b=tn/CgiGVd9Bi+Ve1EpY5DxInTlyGQfGGJ/1GEGjH1TQyZYUkYCoObtLj
   DQ+6X9g37xcdt/WQ61iDTc4Yg4IqnsJikOvRowzmPWKGPX/CR+sDY41Qs
   08kW+nLv6A5otLqzaNCdxpDlIMsO14dpSNfw8A6tvHvENkCf6QcKzXRIA
   A=;
X-CSE-ConnectionGUID: DRo2ZM0bRjOG67kINZmglg==
X-CSE-MsgGUID: T9XPMCqlSsaQqGbIEGvZ8g==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,139,1794870000"; 
   d="scan'208";a="312387033"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:28:55 +0100
Date: Thu, 31 Dec 2026 23:28:54 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Filipe Manana <fdmanana@suse.com>
cc: Qu Wenruo <wqu@suse.com>, Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
    David Sterba <dsterba@suse.com>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: fs/btrfs/block-group.c:4758:1-20: btrfs_use_block_group_size_class()
 asserts &bg->lock is held but lacks __must_hold(&bg->lock) or
 __must_hold_shared(&bg->lock); check prototype (fwd)
Message-ID: <23fbda78-c966-6b84-7f4c-3d6019593391@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Thu, 31 Dec 2026 23:15:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/btrfs/block-group.c:4758:1-20: btrfs_use_block_group_size_class()
    asserts &bg->lock is held but lacks __must_hold(&bg->lock) or
    __must_hold_shared(&bg->lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Filipe Manana <fdmanana@suse.com>
CC: David Sterba <dsterba@suse.com>
CC: Johannes Thumshirn <johannes.thumshirn@wdc.com>
CC: Qu Wenruo <wqu@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 954f3217f60277ea035d747275df0ec5c68ad65c btrfs: assert block group is locked in btrfs_use_block_group_size_class()
date:   11 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 11 months ago
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231230548.3iNzFrGQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 954f3217f602 ("btrfs: assert block group is locked in btrfs_use_block_group_size_class()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231230548.3iNzFrGQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/btrfs/block-group.c:4758:1-20: btrfs_use_block_group_size_class() asserts &bg->lock is held but lacks __must_hold(&bg->lock) or __must_hold_shared(&bg->lock); check prototype
   fs/btrfs/block-group.c:695:1-20: load_block_group_size_class() asserts &caching_ctl->mutex is held but lacks __must_hold(&caching_ctl->mutex) or __must_hold_shared(&caching_ctl->mutex)

vim +4758 fs/btrfs/block-group.c

52bb7a2166af490 Boris Burkov  2022-12-15  4734
52bb7a2166af490 Boris Burkov  2022-12-15  4735  /*
52bb7a2166af490 Boris Burkov  2022-12-15  4736   * Handle a block group allocating an extent in a size class
52bb7a2166af490 Boris Burkov  2022-12-15  4737   *
52bb7a2166af490 Boris Burkov  2022-12-15  4738   * @bg:				The block group we allocated in.
52bb7a2166af490 Boris Burkov  2022-12-15  4739   * @size_class:			The size class of the allocation.
52bb7a2166af490 Boris Burkov  2022-12-15  4740   * @force_wrong_size_class:	Whether we are desperate enough to allow
52bb7a2166af490 Boris Burkov  2022-12-15  4741   *				mismatched size classes.
52bb7a2166af490 Boris Burkov  2022-12-15  4742   *
52bb7a2166af490 Boris Burkov  2022-12-15  4743   * Returns: 0 if the size class was valid for this block_group, -EAGAIN in the
52bb7a2166af490 Boris Burkov  2022-12-15  4744   * case of a race that leads to the wrong size class without
52bb7a2166af490 Boris Burkov  2022-12-15  4745   * force_wrong_size_class set.
52bb7a2166af490 Boris Burkov  2022-12-15  4746   *
52bb7a2166af490 Boris Burkov  2022-12-15  4747   * find_free_extent will skip block groups with a mismatched size class until
52bb7a2166af490 Boris Burkov  2022-12-15  4748   * it really needs to avoid ENOSPC. In that case it will set
52bb7a2166af490 Boris Burkov  2022-12-15  4749   * force_wrong_size_class. However, if a block group is newly allocated and
52bb7a2166af490 Boris Burkov  2022-12-15  4750   * doesn't yet have a size class, then it is possible for two allocations of
52bb7a2166af490 Boris Burkov  2022-12-15  4751   * different sizes to race and both try to use it. The loser is caught here and
52bb7a2166af490 Boris Burkov  2022-12-15  4752   * has to retry.
52bb7a2166af490 Boris Burkov  2022-12-15  4753   */
52bb7a2166af490 Boris Burkov  2022-12-15  4754  int btrfs_use_block_group_size_class(struct btrfs_block_group *bg,
52bb7a2166af490 Boris Burkov  2022-12-15  4755  				     enum btrfs_block_group_size_class size_class,
52bb7a2166af490 Boris Burkov  2022-12-15  4756  				     bool force_wrong_size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4757  {
954f3217f60277e Filipe Manana 2026-01-20 @4758  	lockdep_assert_held(&bg->lock);
52bb7a2166af490 Boris Burkov  2022-12-15  4759  	ASSERT(size_class != BTRFS_BG_SZ_NONE);
52bb7a2166af490 Boris Burkov  2022-12-15  4760
52bb7a2166af490 Boris Burkov  2022-12-15  4761  	/* The new allocation is in the right size class, do nothing */
52bb7a2166af490 Boris Burkov  2022-12-15  4762  	if (bg->size_class == size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4763  		return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4764  	/*
52bb7a2166af490 Boris Burkov  2022-12-15  4765  	 * The new allocation is in a mismatched size class.
52bb7a2166af490 Boris Burkov  2022-12-15  4766  	 * This means one of two things:
52bb7a2166af490 Boris Burkov  2022-12-15  4767  	 *
52bb7a2166af490 Boris Burkov  2022-12-15  4768  	 * 1. Two tasks in find_free_extent for different size_classes raced
52bb7a2166af490 Boris Burkov  2022-12-15  4769  	 *    and hit the same empty block_group. Make the loser try again.
52bb7a2166af490 Boris Burkov  2022-12-15  4770  	 * 2. A call to find_free_extent got desperate enough to set
52bb7a2166af490 Boris Burkov  2022-12-15  4771  	 *    'force_wrong_slab'. Don't change the size_class, but allow the
52bb7a2166af490 Boris Burkov  2022-12-15  4772  	 *    allocation.
52bb7a2166af490 Boris Burkov  2022-12-15  4773  	 */
52bb7a2166af490 Boris Burkov  2022-12-15  4774  	if (bg->size_class != BTRFS_BG_SZ_NONE) {
52bb7a2166af490 Boris Burkov  2022-12-15  4775  		if (force_wrong_size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4776  			return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4777  		return -EAGAIN;
52bb7a2166af490 Boris Burkov  2022-12-15  4778  	}
52bb7a2166af490 Boris Burkov  2022-12-15  4779  	/*
52bb7a2166af490 Boris Burkov  2022-12-15  4780  	 * The happy new block group case: the new allocation is the first
52bb7a2166af490 Boris Burkov  2022-12-15  4781  	 * one in the block_group so we set size_class.
52bb7a2166af490 Boris Burkov  2022-12-15  4782  	 */
52bb7a2166af490 Boris Burkov  2022-12-15  4783  	bg->size_class = size_class;
52bb7a2166af490 Boris Burkov  2022-12-15  4784
52bb7a2166af490 Boris Burkov  2022-12-15  4785  	return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4786  }
cb0922f264643f0 Boris Burkov  2022-12-15  4787

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
