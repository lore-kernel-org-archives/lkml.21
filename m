Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580675;
	b=fYf6eY/E/JlNLPGQE9NVGKPi/Ah1I5ZIZ9Ev9/pTrxT+JJIm50AEOMUUGouYMxv0dt0/
	 X9AdNJvWw7a3MrQOKqi24z3sc5gi+nK7iZIygNFDlSxfsUO7ED6HAfWhX+nxrrY77dPoC
	 Tzk5IZuAe0/8+0gMOSoZK0ArubcUPyRYAxRmWsjiZJiYbnvf8SVEUzPaLZw0IZl5LIPty
	 V6kYRtWxmG86eUgA4P+igzwjQIvAZ0bB7ycs64dOtgaBcxApSFAGhI2NmhIrO9oh9Vqwx
	 y27ZpLo9G3aaSFKIq/WkyqIT4omlV5f5/VeLQDqMX3NiFs67u2MMGFYXJBZZBYCf1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=148zIKj0kqmaGyChWGDHOYL0C0PDSmE+OLgSy8KwSSk=;
	b=vbdfJgzfqTeBnoZQlMpv59yp1GJxKwxbIGLNwEzFnXvoyd0hKvxFTb09ZwUosl9e7JoU
	 G/zVo5uespnWwTO5wyVQG8PcR5IADlhGUgvmgn9gwphPvYlar1lZhXrc26skPddZr9HTC
	 cu5clNmZuC9dCF24NGMhDxVkXIysCkegPOTr1f6JmSCxyLWEXN2Ym2W0a8C2YDJvd+bIu
	 PhYTezlXelOJR7iPmh0Q/wPzjgUgbeqvvvuJe+VhAuqBspiWOQjKLZm+s74AgW6LzhCTi
	 BrsM3vyX3lyNSMJ3UA0YCWzzRHYrhCWiMc+KEaNufazJLg0M6pF5vhmEeFjkCtKWkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="A9+fo/z2";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9877B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9877B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9+fo/z2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580675; x=1829116675;
  h=date:from:to:cc:subject:message-id;
  bh=148zIKj0kqmaGyChWGDHOYL0C0PDSmE+OLgSy8KwSSk=;
  b=A9+fo/z2M3M5azsI/HNl/Ji4VI20IHEAJVY+r9ASeijJWVlGJGNjfVUT
   PfcaScSaiB6dvHTD+9qBw74ofU/ypNoGYH2DwNiaVcj6ov13MZq4Uibvm
   2TbrxZjaZzzUCAr9+scw9V4DlaVZ0J8IpXPy9LQJHQthBHasObY+L8kmq
   yY4SLOI9BIJ6yac8eftpp2UAfNTiJiDdDoehJoat4m5DTH+bEURgVLZfh
   uKeY2+Ag7dMt5dDuBE3O6Aj0iAXaBF1ShCFxO3TuRbpRfzl6CXpt2fIBn
   hTDuMBLLsBZEb3cACBn0++rw6GinvMBw0J6wZsZf24swpAC3hR/2R72Im
   g==;
X-CSE-ConnectionGUID: 0IW1y7XOT8q0rihot6bHiQ==
X-CSE-MsgGUID: Pk6i12kyT0WuhG61x1bP1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739043"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739043"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:57:55 -0800
X-CSE-ConnectionGUID: Fhco/oYSQYK2LptdN4QXdw==
X-CSE-MsgGUID: nj+vsl2oSp2WeOuQqDN8xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17944907"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 17 Dec 2026 23:57:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSqc-000000004V5-3VoC;
	Fri, 18 Dec 2026 07:57:50 +0000
Date: Fri, 18 Dec 2026 08:57:40 +0100
From: kernel test robot <lkp@intel.com>
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Namjae Jeon <linkinjeon@kernel.org>
Subject: fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used
 with bmp_vi
Message-ID: <20261218085258.jNEbDpik-lkp@intel.com>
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
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: 56cc42a7b3878ad1450d04713beabeb3e7447b14 ntfs: return errors from ntfs_attr_readall
date:   4 months ago
config: sparc64-randconfig-r2111-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218085258.jNEbDpik-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ntfs/attrib.c:5314:8-15: WARNING: ERR_CAST can be used with bmp_vi

vim +5314 fs/ntfs/attrib.c

  5282	
  5283	/*
  5284	 * ntfs_attr_readall - read the entire data from an ntfs attribute
  5285	 * @ni:		open ntfs inode in which the ntfs attribute resides
  5286	 * @type:	attribute type
  5287	 * @name:	attribute name in little endian Unicode or AT_UNNAMED or NULL
  5288	 * @name_len:	length of attribute @name in Unicode characters (if @name given)
  5289	 * @data_size:	if non-NULL then store here the data size
  5290	 *
  5291	 * This function will read the entire content of an ntfs attribute.
  5292	 * If @name is AT_UNNAMED then look specifically for an unnamed attribute.
  5293	 * If @name is NULL then the attribute could be either named or not.
  5294	 * In both those cases @name_len is not used at all.
  5295	 *
  5296	 * On success a buffer is allocated with the content of the attribute
  5297	 * and which needs to be freed when it's not needed anymore. If the
  5298	 * @data_size parameter is non-NULL then the data size is set there.
  5299	 * On error, an ERR_PTR() containing the negative error code is returned.
  5300	 */
  5301	void *ntfs_attr_readall(struct ntfs_inode *ni, const __le32 type,
  5302			__le16 *name, u32 name_len, s64 *data_size)
  5303	{
  5304		struct ntfs_inode *bmp_ni;
  5305		struct inode *bmp_vi;
  5306		void *data, *ret = NULL;
  5307		s64 size;
  5308		struct super_block *sb = ni->vol->sb;
  5309	
  5310		ntfs_debug("Entering\n");
  5311	
  5312		bmp_vi = ntfs_attr_iget(VFS_I(ni), type, name, name_len);
  5313		if (IS_ERR(bmp_vi)) {
> 5314			ret = ERR_PTR(PTR_ERR(bmp_vi));
  5315			ntfs_debug("ntfs_attr_iget failed");
  5316			goto err_exit;
  5317		}
  5318		bmp_ni = NTFS_I(bmp_vi);
  5319	
  5320		if (bmp_ni->data_size > NTFS_ATTR_READALL_MAX_SIZE &&
  5321			(bmp_ni->type != AT_BITMAP ||
  5322			bmp_ni->data_size > ((ni->vol->nr_clusters + 7) >> 3))) {
  5323			ntfs_error(sb, "Invalid attribute data size");
  5324			ret = ERR_PTR(-EIO);
  5325			goto out;
  5326		}
  5327	
  5328		data = kvmalloc(bmp_ni->data_size, GFP_NOFS);
  5329		if (!data) {
  5330			ret = ERR_PTR(-ENOMEM);
  5331			goto out;
  5332		}
  5333	
  5334		size = ntfs_inode_attr_pread(VFS_I(bmp_ni), 0, bmp_ni->data_size,
  5335				(u8 *)data);
  5336		if (size != bmp_ni->data_size) {
  5337			ntfs_error(sb, "ntfs_attr_pread failed");
  5338			ret = size < 0 ? ERR_PTR((int)size) : ERR_PTR(-EIO);
  5339			kvfree(data);
  5340			goto out;
  5341		}
  5342		ret = data;
  5343		if (data_size)
  5344			*data_size = size;
  5345	out:
  5346		iput(bmp_vi);
  5347	err_exit:
  5348		ntfs_debug("\n");
  5349		return ret;
  5350	}
  5351	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
