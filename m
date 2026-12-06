Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556600;
	b=2BXcA6S7sQ/kv0Q+GJX63UMMkXBdXfdGnJYs+zKLDI32PVOl7rQdBqdroKbZzq9q85oI
	 zZsFsyS4gvz9ErzqK9C5vxeUHNK6iSGfKeOUx7aGgOcP8n7Qz/2+lrTl2p5zJV1CohWNb
	 htPR+vqpLTLE7xoe+ovHp5fWNtBlrqGeSASKFXDmbRL5tXT0R/4wQZjkfsHDedZWmUG7c
	 ya3H4nVxhMQuleylAZud8taxYvYaYlzT4/EAxEiw46u3VMa/DNguWgzaoJWyOFwXF8MLQ
	 soemHAlZtXKStr+Kjypb7OE/uCPsNLKIJmFLrlGocyCqek49SA4ts/AQy+0Wn2hEk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BmF079D3SRR+dVmfD2x0h0qywkfkjci2AUCTZUEcIsM=;
	b=vSUyCsTSKfSfBxU3uv8kJdWkw6DHzzyvCrVPDPu16Jo8cL5mAmFle0tVNhQ81/TqMuD3
	 vQbwx0nUnPqbvBchkuh1m3BBop3O/7hn0he+RqvDVNvJZtemyV8OV6uMhNxYLjCdbQeUw
	 C8MCh66jFwaIEklHQ0fPxxUNkiWqspxcDlZFviWy5f5HWwRY3y2RKgaZaBNBJQPlD41mE
	 CbOT+5oZ/skqHJWxh4uykdfKjc5iOoSFOtMCboqA0eG4HppCtOF9G8TVL/27IjbhaPrrm
	 Sag6lMfLeX+XcuUfsduA0rsJjzkSnhiDAaQau3fgDkO/w6R3YgMmbEldcveKUidLmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ba8vzy+l;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643BE606A33C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643BE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ba8vzy+l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id;
  bh=BmF079D3SRR+dVmfD2x0h0qywkfkjci2AUCTZUEcIsM=;
  b=Ba8vzy+lutfdypgHyua9vxOlwANG7l58i56pagtjvb7o27E+TA5zaiPR
   g+un+RoLqJO3Iq0d/UONB4bAnees9qlQOlBQ+79zF+ZRiS8DHPXTXitDT
   mNFXnIRwno/dE8lR5V2lv/Vb9EKb8+xhkZdn01S8b6AfhFr0GfnxNudXA
   9ZoznQIORnKTdv6rN019KEx7LOH38UxP8UFrfZnIHck5Neg7c8U577Ora
   kdGS6iWswgOpNCHsFzqiLwDgYXaF/ikk4DO+oXSGUS2GQy9x0LfMWVy4/
   U9cX0aaktfQx9eGELci59X4WzPathxoooQyvTw8ftDTkD/rGxBiWZ1fYA
   w==;
X-CSE-ConnectionGUID: tdDPamVdSq2LUhFTy3fX8w==
X-CSE-MsgGUID: od4ilx84RkObMy0RN1c+4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393372"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393372"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:59 -0800
X-CSE-ConnectionGUID: fCM8jeD2TwiuOzJwqUsikQ==
X-CSE-MsgGUID: Z+N7purNS1GdGrSLHYLEsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266619"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-00000000501-28vg;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:01 +0100
From: kernel test robot <lkp@intel.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits
 from constant value (ffff7fff becomes 7fff)
Message-ID: <20261205142120.HZZ7Krp9-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: 48996054b7069c4107956d685810535ce90486b4 ntfs: add named stream ioctls support
date:   7 weeks ago
config: hexagon-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205142120.HZZ7Krp9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205142120.HZZ7Krp9-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/ntfs/ea.c:683:31: sparse: sparse: cast truncates bits from constant value (ffff7fff becomes 7fff)

vim +683 fs/ntfs/ea.c

fc053f05ca282a Namjae Jeon   2026-02-13  650  
fc053f05ca282a Namjae Jeon   2026-02-13  651  static int ntfs_new_attr_flags(struct ntfs_inode *ni, __le32 fattr)
fc053f05ca282a Namjae Jeon   2026-02-13  652  {
fc053f05ca282a Namjae Jeon   2026-02-13  653  	struct ntfs_attr_search_ctx *ctx;
fc053f05ca282a Namjae Jeon   2026-02-13  654  	struct mft_record *m;
fc053f05ca282a Namjae Jeon   2026-02-13  655  	struct attr_record *a;
fc053f05ca282a Namjae Jeon   2026-02-13  656  	__le16 new_aflags;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  657  	u16 old_name_ofs, old_mp_ofs;
0ab6dc1ac4601c Namjae Jeon   2026-07-21  658  	int mp_size, mp_ofs, name_ofs, old_arec_size, arec_size, err;
fc053f05ca282a Namjae Jeon   2026-02-13  659  
fc053f05ca282a Namjae Jeon   2026-02-13  660  	m = map_mft_record(ni);
fc053f05ca282a Namjae Jeon   2026-02-13  661  	if (IS_ERR(m))
fc053f05ca282a Namjae Jeon   2026-02-13  662  		return PTR_ERR(m);
fc053f05ca282a Namjae Jeon   2026-02-13  663  
fc053f05ca282a Namjae Jeon   2026-02-13  664  	ctx = ntfs_attr_get_search_ctx(ni, m);
fc053f05ca282a Namjae Jeon   2026-02-13  665  	if (!ctx) {
fc053f05ca282a Namjae Jeon   2026-02-13  666  		err = -ENOMEM;
fc053f05ca282a Namjae Jeon   2026-02-13  667  		goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  668  	}
fc053f05ca282a Namjae Jeon   2026-02-13  669  
fc053f05ca282a Namjae Jeon   2026-02-13  670  	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
fc053f05ca282a Namjae Jeon   2026-02-13  671  			CASE_SENSITIVE, 0, NULL, 0, ctx);
fc053f05ca282a Namjae Jeon   2026-02-13  672  	if (err) {
fc053f05ca282a Namjae Jeon   2026-02-13  673  		err = -EINVAL;
fc053f05ca282a Namjae Jeon   2026-02-13  674  		goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  675  	}
fc053f05ca282a Namjae Jeon   2026-02-13  676  
fc053f05ca282a Namjae Jeon   2026-02-13  677  	a = ctx->attr;
fc053f05ca282a Namjae Jeon   2026-02-13  678  	new_aflags = ctx->attr->flags;
fc053f05ca282a Namjae Jeon   2026-02-13  679  
fc053f05ca282a Namjae Jeon   2026-02-13  680  	if (fattr & FILE_ATTR_SPARSE_FILE)
fc053f05ca282a Namjae Jeon   2026-02-13  681  		new_aflags |= ATTR_IS_SPARSE;
fc053f05ca282a Namjae Jeon   2026-02-13  682  	else
fc053f05ca282a Namjae Jeon   2026-02-13 @683  		new_aflags &= ~ATTR_IS_SPARSE;
fc053f05ca282a Namjae Jeon   2026-02-13  684  
fc053f05ca282a Namjae Jeon   2026-02-13  685  	if (fattr & FILE_ATTR_COMPRESSED)
fc053f05ca282a Namjae Jeon   2026-02-13  686  		new_aflags |= ATTR_IS_COMPRESSED;
fc053f05ca282a Namjae Jeon   2026-02-13  687  	else
fc053f05ca282a Namjae Jeon   2026-02-13  688  		new_aflags &= ~ATTR_IS_COMPRESSED;
fc053f05ca282a Namjae Jeon   2026-02-13  689  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  690  	if (new_aflags == a->flags) {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  691  		err = 0;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  692  		goto err_out;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  693  	}
fc053f05ca282a Namjae Jeon   2026-02-13  694  
fc053f05ca282a Namjae Jeon   2026-02-13  695  	if ((new_aflags & (ATTR_IS_SPARSE | ATTR_IS_COMPRESSED)) ==
fc053f05ca282a Namjae Jeon   2026-02-13  696  			  (ATTR_IS_SPARSE | ATTR_IS_COMPRESSED)) {
fc053f05ca282a Namjae Jeon   2026-02-13  697  		pr_err("file can't be sparsed and compressed\n");
fc053f05ca282a Namjae Jeon   2026-02-13  698  		err = -EOPNOTSUPP;
fc053f05ca282a Namjae Jeon   2026-02-13  699  		goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  700  	}
fc053f05ca282a Namjae Jeon   2026-02-13  701  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  702  	if (!a->non_resident) {
9969d58a9b0417 Hongling Zeng 2026-08-20  703  		if (!(new_aflags & (ATTR_IS_SPARSE | ATTR_IS_COMPRESSED))) {
9969d58a9b0417 Hongling Zeng 2026-08-20  704  			err = 0;
9969d58a9b0417 Hongling Zeng 2026-08-20  705  			goto err_out;
9969d58a9b0417 Hongling Zeng 2026-08-20  706  		}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  707  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  708  		if (le32_to_cpu(a->data.resident.value_length)) {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  709  			pr_err("Can't change sparse/compressed for non-empty file");
7ed0028126b5a1 Hyunchul Lee  2026-07-21  710  			err = -EOPNOTSUPP;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  711  			goto err_out;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  712  		}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  713  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  714  		err = ntfs_attr_make_non_resident(ni, 0);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  715  		if (err)
7ed0028126b5a1 Hyunchul Lee  2026-07-21  716  			goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  717  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  718  		ntfs_attr_reinit_search_ctx(ctx);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  719  		err = ntfs_attr_lookup(ni->type, ni->name,
7ed0028126b5a1 Hyunchul Lee  2026-07-21  720  				ni->name_len, CASE_SENSITIVE,
7ed0028126b5a1 Hyunchul Lee  2026-07-21  721  				0, NULL, 0, ctx);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  722  		if (err) {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  723  			err = -EINVAL;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  724  			goto err_out;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  725  		}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  726  		a = ctx->attr;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  727  	} else {
fc053f05ca282a Namjae Jeon   2026-02-13  728  		if (a->data.non_resident.data_size) {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  729  			pr_err("Can't change sparsed/compressed for non-empty file");
fc053f05ca282a Namjae Jeon   2026-02-13  730  			err = -EOPNOTSUPP;
fc053f05ca282a Namjae Jeon   2026-02-13  731  			goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  732  		}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  733  	}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  734  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  735  	old_name_ofs = le16_to_cpu(a->name_offset);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  736  	old_mp_ofs = le16_to_cpu(a->data.non_resident.mapping_pairs_offset);
fc053f05ca282a Namjae Jeon   2026-02-13  737  
fc053f05ca282a Namjae Jeon   2026-02-13  738  	if (new_aflags & (ATTR_IS_SPARSE | ATTR_IS_COMPRESSED))
fc053f05ca282a Namjae Jeon   2026-02-13  739  		name_ofs = (offsetof(struct attr_record,
fc053f05ca282a Namjae Jeon   2026-02-13  740  				     data.non_resident.compressed_size) +
fc053f05ca282a Namjae Jeon   2026-02-13  741  					sizeof(a->data.non_resident.compressed_size) + 7) & ~7;
fc053f05ca282a Namjae Jeon   2026-02-13  742  	else
fc053f05ca282a Namjae Jeon   2026-02-13  743  		name_ofs = (offsetof(struct attr_record,
fc053f05ca282a Namjae Jeon   2026-02-13  744  				     data.non_resident.compressed_size) + 7) & ~7;
fc053f05ca282a Namjae Jeon   2026-02-13  745  
fc053f05ca282a Namjae Jeon   2026-02-13  746  	mp_size = ntfs_get_size_for_mapping_pairs(ni->vol, ni->runlist.rl, 0, -1, -1);
fc053f05ca282a Namjae Jeon   2026-02-13  747  	if (unlikely(mp_size < 0)) {
fc053f05ca282a Namjae Jeon   2026-02-13  748  		err = mp_size;
fc053f05ca282a Namjae Jeon   2026-02-13  749  		ntfs_debug("Failed to get size for mapping pairs array, error code %i.\n", err);
fc053f05ca282a Namjae Jeon   2026-02-13  750  		goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  751  	}
fc053f05ca282a Namjae Jeon   2026-02-13  752  
fc053f05ca282a Namjae Jeon   2026-02-13  753  	mp_ofs = (name_ofs + a->name_length * sizeof(__le16) + 7) & ~7;
fc053f05ca282a Namjae Jeon   2026-02-13  754  	arec_size = (mp_ofs + mp_size + 7) & ~7;
0ab6dc1ac4601c Namjae Jeon   2026-07-21  755  	old_arec_size = le32_to_cpu(a->length);
0ab6dc1ac4601c Namjae Jeon   2026-07-21  756  
0ab6dc1ac4601c Namjae Jeon   2026-07-21  757  	/*
0ab6dc1ac4601c Namjae Jeon   2026-07-21  758  	 * Move payloads before shrinking the record. Otherwise resizing moves
0ab6dc1ac4601c Namjae Jeon   2026-07-21  759  	 * the following attribute over the old payload before it can be copied.
acb1095fd2db88 Hongling Zeng 2026-08-24  760  	 *
acb1095fd2db88 Hongling Zeng 2026-08-24  761  	 * When offsets increase, move mapping_pairs first to avoid name
acb1095fd2db88 Hongling Zeng 2026-08-24  762  	 * overwriting the start of mapping_pairs.
0ab6dc1ac4601c Namjae Jeon   2026-07-21  763  	 */
0ab6dc1ac4601c Namjae Jeon   2026-07-21  764  	if (arec_size < old_arec_size) {
acb1095fd2db88 Hongling Zeng 2026-08-24  765  		if (name_ofs > old_name_ofs) {
acb1095fd2db88 Hongling Zeng 2026-08-24  766  			/* Payload offsets increased: move mapping pairs first. */
acb1095fd2db88 Hongling Zeng 2026-08-24  767  			if (mp_ofs != old_mp_ofs)
acb1095fd2db88 Hongling Zeng 2026-08-24  768  				memmove((u8 *)a + mp_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  769  						(u8 *)a + old_mp_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  770  						mp_size);
0ab6dc1ac4601c Namjae Jeon   2026-07-21  771  			if (a->name_length && name_ofs != old_name_ofs)
acb1095fd2db88 Hongling Zeng 2026-08-24  772  				memmove((u8 *)a + name_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  773  						(u8 *)a + old_name_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  774  						a->name_length *
acb1095fd2db88 Hongling Zeng 2026-08-24  775  							sizeof(__le16));
acb1095fd2db88 Hongling Zeng 2026-08-24  776  		} else {
acb1095fd2db88 Hongling Zeng 2026-08-24  777  			/* Payload offsets decreased or unchanged: move name first. */
acb1095fd2db88 Hongling Zeng 2026-08-24  778  			if (a->name_length && name_ofs != old_name_ofs)
acb1095fd2db88 Hongling Zeng 2026-08-24  779  				memmove((u8 *)a + name_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  780  						(u8 *)a + old_name_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  781  						a->name_length *
acb1095fd2db88 Hongling Zeng 2026-08-24  782  							sizeof(__le16));
0ab6dc1ac4601c Namjae Jeon   2026-07-21  783  			if (mp_ofs != old_mp_ofs)
acb1095fd2db88 Hongling Zeng 2026-08-24  784  				memmove((u8 *)a + mp_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  785  						(u8 *)a + old_mp_ofs,
acb1095fd2db88 Hongling Zeng 2026-08-24  786  						mp_size);
acb1095fd2db88 Hongling Zeng 2026-08-24  787  		}
0ab6dc1ac4601c Namjae Jeon   2026-07-21  788  	}
fc053f05ca282a Namjae Jeon   2026-02-13  789  
8d139e3635c86e Hongling Zeng 2026-08-24  790  	err = ntfs_attr_record_resize(ctx->mrec, a, arec_size);
fc053f05ca282a Namjae Jeon   2026-02-13  791  	if (unlikely(err))
fc053f05ca282a Namjae Jeon   2026-02-13  792  		goto err_out;
fc053f05ca282a Namjae Jeon   2026-02-13  793  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  794  	/*
7ed0028126b5a1 Hyunchul Lee  2026-07-21  795  	 * When compressed/sparse state changes, the non-resident header grows or
7ed0028126b5a1 Hyunchul Lee  2026-07-21  796  	 * shrinks by the compressed_size field. Update the in-record payload layout
7ed0028126b5a1 Hyunchul Lee  2026-07-21  797  	 * to match the new offsets before exposing the new mapping_pairs_offset.
7ed0028126b5a1 Hyunchul Lee  2026-07-21  798  	 */
0ab6dc1ac4601c Namjae Jeon   2026-07-21  799  	if (arec_size > old_arec_size) {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  800  		if (mp_ofs != old_mp_ofs)
7ed0028126b5a1 Hyunchul Lee  2026-07-21  801  			memmove((u8 *)a + mp_ofs, (u8 *)a + old_mp_ofs, mp_size);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  802  		if (a->name_length)
7ed0028126b5a1 Hyunchul Lee  2026-07-21  803  			memmove((u8 *)a + name_ofs, (u8 *)a + old_name_ofs,
7ed0028126b5a1 Hyunchul Lee  2026-07-21  804  				a->name_length * sizeof(__le16));
7ed0028126b5a1 Hyunchul Lee  2026-07-21  805  	}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  806  
fc053f05ca282a Namjae Jeon   2026-02-13  807  	if (new_aflags & (ATTR_IS_SPARSE | ATTR_IS_COMPRESSED)) {
fc053f05ca282a Namjae Jeon   2026-02-13  808  		a->data.non_resident.compression_unit = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  809  		if (new_aflags & ATTR_IS_COMPRESSED || ni->vol->major_ver < 3)
fc053f05ca282a Namjae Jeon   2026-02-13  810  			a->data.non_resident.compression_unit = 4;
fc053f05ca282a Namjae Jeon   2026-02-13  811  		a->data.non_resident.compressed_size = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  812  		ni->itype.compressed.size = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  813  		if (a->data.non_resident.compression_unit) {
fc053f05ca282a Namjae Jeon   2026-02-13  814  			ni->itype.compressed.block_size = 1U <<
fc053f05ca282a Namjae Jeon   2026-02-13  815  				(a->data.non_resident.compression_unit +
fc053f05ca282a Namjae Jeon   2026-02-13  816  				 ni->vol->cluster_size_bits);
fc053f05ca282a Namjae Jeon   2026-02-13  817  			ni->itype.compressed.block_size_bits =
fc053f05ca282a Namjae Jeon   2026-02-13  818  					ffs(ni->itype.compressed.block_size) -
fc053f05ca282a Namjae Jeon   2026-02-13  819  					1;
fc053f05ca282a Namjae Jeon   2026-02-13  820  			ni->itype.compressed.block_clusters = 1U <<
fc053f05ca282a Namjae Jeon   2026-02-13  821  					a->data.non_resident.compression_unit;
fc053f05ca282a Namjae Jeon   2026-02-13  822  		} else {
fc053f05ca282a Namjae Jeon   2026-02-13  823  			ni->itype.compressed.block_size = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  824  			ni->itype.compressed.block_size_bits = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  825  			ni->itype.compressed.block_clusters = 0;
fc053f05ca282a Namjae Jeon   2026-02-13  826  		}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  827  	} else {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  828  		a->data.non_resident.compression_unit = 0;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  829  	}
7ed0028126b5a1 Hyunchul Lee  2026-07-21  830  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  831  	a->name_offset = cpu_to_le16(name_ofs);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  832  	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(mp_ofs);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  833  
7ed0028126b5a1 Hyunchul Lee  2026-07-21  834  	a->flags = new_aflags;
fc053f05ca282a Namjae Jeon   2026-02-13  835  
fc053f05ca282a Namjae Jeon   2026-02-13  836  	if (new_aflags & ATTR_IS_SPARSE) {
fc053f05ca282a Namjae Jeon   2026-02-13  837  		NInoSetSparse(ni);
fc053f05ca282a Namjae Jeon   2026-02-13  838  		ni->flags |= FILE_ATTR_SPARSE_FILE;
7ed0028126b5a1 Hyunchul Lee  2026-07-21  839  	} else {
7ed0028126b5a1 Hyunchul Lee  2026-07-21  840  		NInoClearSparse(ni);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  841  		ni->flags &= ~FILE_ATTR_SPARSE_FILE;
fc053f05ca282a Namjae Jeon   2026-02-13  842  	}
fc053f05ca282a Namjae Jeon   2026-02-13  843  
fc053f05ca282a Namjae Jeon   2026-02-13  844  	if (new_aflags & ATTR_IS_COMPRESSED) {
fc053f05ca282a Namjae Jeon   2026-02-13  845  		NInoSetCompressed(ni);
fc053f05ca282a Namjae Jeon   2026-02-13  846  		ni->flags |= FILE_ATTR_COMPRESSED;
fc053f05ca282a Namjae Jeon   2026-02-13  847  	} else {
fc053f05ca282a Namjae Jeon   2026-02-13  848  		NInoClearCompressed(ni);
7ed0028126b5a1 Hyunchul Lee  2026-07-21  849  		ni->flags &= ~FILE_ATTR_COMPRESSED;
fc053f05ca282a Namjae Jeon   2026-02-13  850  	}
fc053f05ca282a Namjae Jeon   2026-02-13  851  
fc053f05ca282a Namjae Jeon   2026-02-13  852  	mark_mft_record_dirty(ctx->ntfs_ino);
fc053f05ca282a Namjae Jeon   2026-02-13  853  err_out:
40c31f0563ec10 Ethan Tidmore 2026-02-25  854  	if (ctx)
fc053f05ca282a Namjae Jeon   2026-02-13  855  		ntfs_attr_put_search_ctx(ctx);
fc053f05ca282a Namjae Jeon   2026-02-13  856  	unmap_mft_record(ni);
fc053f05ca282a Namjae Jeon   2026-02-13  857  	return err;
fc053f05ca282a Namjae Jeon   2026-02-13  858  }
fc053f05ca282a Namjae Jeon   2026-02-13  859  

:::::: The code at line 683 was first introduced by commit
:::::: fc053f05ca282a5e760b41f6560ac835c4e28037 ntfs: add reparse and ea operations

:::::: TO: Namjae Jeon <linkinjeon@kernel.org>
:::::: CC: Namjae Jeon <linkinjeon@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
