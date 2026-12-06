Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=RyEbvTLydw+PurlP3VttEnnTPrNgpDsAHipz+Fll1kuHlEVg+IlK0woUjLx33wbXspHo
	 F68VbSy9+ydaO6xzojwn9sNvNO7W4xdSRX25ASZuK1ERWyMvDx6ESKb4MUCWOkJOgj+Th
	 r6NiMTbISYbaPujZp4FY8pysPbsIHT2CsxlwaLfuC1eHOfoM/5dFhISq8hLqGKyVW8EI/
	 Lnjeug31hWSDMYDfw4zh2BksVl9BnnSckGbs+tOZ4uqSq8qvIA7w4B80Oyr2GKhZ/TCv3
	 ha9m4njPd819iRThgK25x0EGbXWHHEDlKKDKyXOOrb36O6D381Utw/Tmm0efXLRyEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bjjFoYtMFKfkzknIoNaHQxCXyZ6Pfkl7GQOsv7YsxUo=;
	b=KG2ra13I1o7o3ED8CYaHaXgZomRwBJcxVsOHrr5pUlC6dY/GYNVJWj5lDJTHbGG/RtE3
	 OCRriMrIaEPYldiUEFvH8xhxLhVQ0zSH/40secJzJyioi5aWOMlwFgn6i4t1Mkw96p7Is
	 46aLF2cjJCRM5RK6Rf30zx5nDwyeTqIlAZY+UjRRcEyQdlJiVH0aGqczbF6CyX8qZq82c
	 k8Qvs8I/pQ+T7vH1Ct3b7FQN3xF+6c5MqbpGFKaC6JIpx2XWGnFdUc2SvSjqHxTR/CY1Z
	 15cpWHGvqJOqX3DKa8dlngfGh6R0GVNVgkCKppkMYwuJ21DCJ1ZuG7CYeiFsIVZUnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kLnm3j4/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BB4606A69B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BB4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLnm3j4/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=bjjFoYtMFKfkzknIoNaHQxCXyZ6Pfkl7GQOsv7YsxUo=;
  b=kLnm3j4/VA2iTPtspW8i9IntzHDaOksaVrIt5eqMbBgH7K7ocIjsNboj
   JEYKpUiGMLB/QqPS3msRlTiwmICg8XT0U3yGibrgkYCG7jQFuAEbGudwf
   IKafYyo8qFxv3FXl1Dgduud83jGTuD40KfoqmIasPgHqiJBXReYXZZD96
   ijPCS8TkZqFye0sugiYFSpUSFO+NLX4CbuBPVjyZshSl16d/E8N4KoTt+
   8PvKN/v8bVIcgIuyZI1Wy39WUSwfSeda7m+zLfEuDRDBhQ+cD4VThMoKk
   jJypsaNI+QJOOwzzRKDHu3tlIhxk8yh4MEKI8qxKg8ICQelPxc+VVOwvw
   A==;
X-CSE-ConnectionGUID: vssYi76rTSe6Ul1HPMVUBQ==
X-CSE-MsgGUID: En2QFacUQKKD1lK756WEpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393333"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393333"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:58 -0800
X-CSE-ConnectionGUID: qiMot9QoSlK/NTgxXC8TfQ==
X-CSE-MsgGUID: TXs3Ue9BQRyzUz31Ei4gKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930835"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004x1-1xGe;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:04 +0100
From: kernel test robot <lkp@intel.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Amir Goldstein <amir73il@gmail.com>, Christoph Hellwig <hch@lst.de>
Subject: fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates
 bits from constant value (ffff00ff becomes ff)
Message-ID: <20261204200749.M5KLEwCb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Namjae,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1
commit: 47503f989736d6c4c9f8bfca1c28d267473ccd4b ntfs: add Kconfig and Makefile
date:   10 months ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204200749.M5KLEwCb-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204200749.M5KLEwCb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 47503f989736 ("ntfs: add Kconfig and Makefile")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204200749.M5KLEwCb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/ntfs/attrib.c:2875:29: sparse: sparse: cast truncates bits from constant value (ffff00ff becomes ff)

vim +2875 fs/ntfs/attrib.c

1e9ea7e04472d4 Namjae Jeon 2025-12-30  2786  
495e90fa334828 Namjae Jeon 2026-02-13  2787  /*
495e90fa334828 Namjae Jeon 2026-02-13  2788   * ntfs_attr_open - open an ntfs attribute for access
495e90fa334828 Namjae Jeon 2026-02-13  2789   * @ni:		open ntfs inode in which the ntfs attribute resides
495e90fa334828 Namjae Jeon 2026-02-13  2790   * @type:	attribute type
495e90fa334828 Namjae Jeon 2026-02-13  2791   * @name:	attribute name in little endian Unicode or AT_UNNAMED or NULL
495e90fa334828 Namjae Jeon 2026-02-13  2792   * @name_len:	length of attribute @name in Unicode characters (if @name given)
495e90fa334828 Namjae Jeon 2026-02-13  2793   */
495e90fa334828 Namjae Jeon 2026-02-13  2794  int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
495e90fa334828 Namjae Jeon 2026-02-13  2795  		__le16 *name, u32 name_len)
495e90fa334828 Namjae Jeon 2026-02-13  2796  {
495e90fa334828 Namjae Jeon 2026-02-13  2797  	struct ntfs_attr_search_ctx *ctx;
495e90fa334828 Namjae Jeon 2026-02-13  2798  	__le16 *newname = NULL;
495e90fa334828 Namjae Jeon 2026-02-13  2799  	struct attr_record *a;
495e90fa334828 Namjae Jeon 2026-02-13  2800  	bool cs;
495e90fa334828 Namjae Jeon 2026-02-13  2801  	struct ntfs_inode *base_ni;
495e90fa334828 Namjae Jeon 2026-02-13  2802  	int err;
495e90fa334828 Namjae Jeon 2026-02-13  2803  
495e90fa334828 Namjae Jeon 2026-02-13  2804  	ntfs_debug("Entering for inode %lld, attr 0x%x.\n",
495e90fa334828 Namjae Jeon 2026-02-13  2805  			(unsigned long long)ni->mft_no, type);
495e90fa334828 Namjae Jeon 2026-02-13  2806  
495e90fa334828 Namjae Jeon 2026-02-13  2807  	if (!ni || !ni->vol)
495e90fa334828 Namjae Jeon 2026-02-13  2808  		return -EINVAL;
495e90fa334828 Namjae Jeon 2026-02-13  2809  
495e90fa334828 Namjae Jeon 2026-02-13  2810  	if (NInoAttr(ni))
495e90fa334828 Namjae Jeon 2026-02-13  2811  		base_ni = ni->ext.base_ntfs_ino;
495e90fa334828 Namjae Jeon 2026-02-13  2812  	else
495e90fa334828 Namjae Jeon 2026-02-13  2813  		base_ni = ni;
495e90fa334828 Namjae Jeon 2026-02-13  2814  
495e90fa334828 Namjae Jeon 2026-02-13  2815  	if (name && name != AT_UNNAMED && name != I30) {
495e90fa334828 Namjae Jeon 2026-02-13  2816  		name = ntfs_ucsndup(name, name_len);
495e90fa334828 Namjae Jeon 2026-02-13  2817  		if (!name) {
495e90fa334828 Namjae Jeon 2026-02-13  2818  			err = -ENOMEM;
495e90fa334828 Namjae Jeon 2026-02-13  2819  			goto err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2820  		}
495e90fa334828 Namjae Jeon 2026-02-13  2821  		newname = name;
495e90fa334828 Namjae Jeon 2026-02-13  2822  	}
495e90fa334828 Namjae Jeon 2026-02-13  2823  
495e90fa334828 Namjae Jeon 2026-02-13  2824  	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
495e90fa334828 Namjae Jeon 2026-02-13  2825  	if (!ctx) {
495e90fa334828 Namjae Jeon 2026-02-13  2826  		err = -ENOMEM;
495e90fa334828 Namjae Jeon 2026-02-13  2827  		pr_err("%s: Failed to get search context", __func__);
495e90fa334828 Namjae Jeon 2026-02-13  2828  		goto err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2829  	}
495e90fa334828 Namjae Jeon 2026-02-13  2830  
495e90fa334828 Namjae Jeon 2026-02-13  2831  	err = ntfs_attr_lookup(type, name, name_len, 0, 0, NULL, 0, ctx);
495e90fa334828 Namjae Jeon 2026-02-13  2832  	if (err)
495e90fa334828 Namjae Jeon 2026-02-13  2833  		goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2834  
495e90fa334828 Namjae Jeon 2026-02-13  2835  	a = ctx->attr;
495e90fa334828 Namjae Jeon 2026-02-13  2836  
495e90fa334828 Namjae Jeon 2026-02-13  2837  	if (!name) {
495e90fa334828 Namjae Jeon 2026-02-13  2838  		if (a->name_length) {
495e90fa334828 Namjae Jeon 2026-02-13  2839  			name = ntfs_ucsndup((__le16 *)((u8 *)a + le16_to_cpu(a->name_offset)),
495e90fa334828 Namjae Jeon 2026-02-13  2840  					    a->name_length);
495e90fa334828 Namjae Jeon 2026-02-13  2841  			if (!name)
495e90fa334828 Namjae Jeon 2026-02-13  2842  				goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2843  			newname = name;
495e90fa334828 Namjae Jeon 2026-02-13  2844  			name_len = a->name_length;
495e90fa334828 Namjae Jeon 2026-02-13  2845  		} else {
495e90fa334828 Namjae Jeon 2026-02-13  2846  			name = AT_UNNAMED;
495e90fa334828 Namjae Jeon 2026-02-13  2847  			name_len = 0;
495e90fa334828 Namjae Jeon 2026-02-13  2848  		}
495e90fa334828 Namjae Jeon 2026-02-13  2849  	}
495e90fa334828 Namjae Jeon 2026-02-13  2850  
495e90fa334828 Namjae Jeon 2026-02-13  2851  	__ntfs_attr_init(ni, type, name, name_len);
495e90fa334828 Namjae Jeon 2026-02-13  2852  
495e90fa334828 Namjae Jeon 2026-02-13  2853  	/*
495e90fa334828 Namjae Jeon 2026-02-13  2854  	 * Wipe the flags in case they are not zero for an attribute list
495e90fa334828 Namjae Jeon 2026-02-13  2855  	 * attribute.  Windows does not complain about invalid flags and chkdsk
495e90fa334828 Namjae Jeon 2026-02-13  2856  	 * does not detect or fix them so we need to cope with it, too.
495e90fa334828 Namjae Jeon 2026-02-13  2857  	 */
495e90fa334828 Namjae Jeon 2026-02-13  2858  	if (type == AT_ATTRIBUTE_LIST)
495e90fa334828 Namjae Jeon 2026-02-13  2859  		a->flags = 0;
495e90fa334828 Namjae Jeon 2026-02-13  2860  
495e90fa334828 Namjae Jeon 2026-02-13  2861  	if ((type == AT_DATA) &&
495e90fa334828 Namjae Jeon 2026-02-13  2862  	    (a->non_resident ? !a->data.non_resident.initialized_size :
495e90fa334828 Namjae Jeon 2026-02-13  2863  	     !a->data.resident.value_length)) {
495e90fa334828 Namjae Jeon 2026-02-13  2864  		/*
495e90fa334828 Namjae Jeon 2026-02-13  2865  		 * Define/redefine the compression state if stream is
495e90fa334828 Namjae Jeon 2026-02-13  2866  		 * empty, based on the compression mark on parent
495e90fa334828 Namjae Jeon 2026-02-13  2867  		 * directory (for unnamed data streams) or on current
495e90fa334828 Namjae Jeon 2026-02-13  2868  		 * inode (for named data streams). The compression mark
495e90fa334828 Namjae Jeon 2026-02-13  2869  		 * may change any time, the compression state can only
495e90fa334828 Namjae Jeon 2026-02-13  2870  		 * change when stream is wiped out.
495e90fa334828 Namjae Jeon 2026-02-13  2871  		 *
495e90fa334828 Namjae Jeon 2026-02-13  2872  		 * Also prevent compression on NTFS version < 3.0
495e90fa334828 Namjae Jeon 2026-02-13  2873  		 * or cluster size > 4K or compression is disabled
495e90fa334828 Namjae Jeon 2026-02-13  2874  		 */
495e90fa334828 Namjae Jeon 2026-02-13 @2875  		a->flags &= ~ATTR_COMPRESSION_MASK;
495e90fa334828 Namjae Jeon 2026-02-13  2876  		if (NInoCompressed(ni)
495e90fa334828 Namjae Jeon 2026-02-13  2877  				&& (ni->vol->major_ver >= 3)
495e90fa334828 Namjae Jeon 2026-02-13  2878  				&& NVolCompression(ni->vol)
495e90fa334828 Namjae Jeon 2026-02-13  2879  				&& (ni->vol->cluster_size <= MAX_COMPRESSION_CLUSTER_SIZE))
495e90fa334828 Namjae Jeon 2026-02-13  2880  			a->flags |= ATTR_IS_COMPRESSED;
495e90fa334828 Namjae Jeon 2026-02-13  2881  	}
495e90fa334828 Namjae Jeon 2026-02-13  2882  
495e90fa334828 Namjae Jeon 2026-02-13  2883  	cs = a->flags & (ATTR_IS_COMPRESSED | ATTR_IS_SPARSE);
495e90fa334828 Namjae Jeon 2026-02-13  2884  
495e90fa334828 Namjae Jeon 2026-02-13  2885  	if (ni->type == AT_DATA && ni->name == AT_UNNAMED &&
495e90fa334828 Namjae Jeon 2026-02-13  2886  	    ((!(a->flags & ATTR_IS_COMPRESSED) != !NInoCompressed(ni)) ||
495e90fa334828 Namjae Jeon 2026-02-13  2887  	     (!(a->flags & ATTR_IS_SPARSE)     != !NInoSparse(ni)) ||
495e90fa334828 Namjae Jeon 2026-02-13  2888  	     (!(a->flags & ATTR_IS_ENCRYPTED)  != !NInoEncrypted(ni)))) {
495e90fa334828 Namjae Jeon 2026-02-13  2889  		err = -EIO;
495e90fa334828 Namjae Jeon 2026-02-13  2890  		pr_err("Inode %lld has corrupt attribute flags (0x%x <> 0x%x)\n",
495e90fa334828 Namjae Jeon 2026-02-13  2891  				(unsigned long long)ni->mft_no,
495e90fa334828 Namjae Jeon 2026-02-13  2892  				a->flags, ni->flags);
495e90fa334828 Namjae Jeon 2026-02-13  2893  		goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2894  	}
495e90fa334828 Namjae Jeon 2026-02-13  2895  
495e90fa334828 Namjae Jeon 2026-02-13  2896  	if (a->non_resident) {
495e90fa334828 Namjae Jeon 2026-02-13  2897  		if (((a->flags & ATTR_COMPRESSION_MASK) || a->data.non_resident.compression_unit) &&
495e90fa334828 Namjae Jeon 2026-02-13  2898  				(ni->vol->major_ver < 3)) {
495e90fa334828 Namjae Jeon 2026-02-13  2899  			err = -EIO;
495e90fa334828 Namjae Jeon 2026-02-13  2900  			pr_err("Compressed inode %lld not allowed  on NTFS %d.%d\n",
495e90fa334828 Namjae Jeon 2026-02-13  2901  					(unsigned long long)ni->mft_no,
495e90fa334828 Namjae Jeon 2026-02-13  2902  					ni->vol->major_ver,
495e90fa334828 Namjae Jeon 2026-02-13  2903  					ni->vol->major_ver);
495e90fa334828 Namjae Jeon 2026-02-13  2904  			goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2905  		}
495e90fa334828 Namjae Jeon 2026-02-13  2906  
495e90fa334828 Namjae Jeon 2026-02-13  2907  		if ((a->flags & ATTR_IS_COMPRESSED) && !a->data.non_resident.compression_unit) {
495e90fa334828 Namjae Jeon 2026-02-13  2908  			err = -EIO;
495e90fa334828 Namjae Jeon 2026-02-13  2909  			pr_err("Compressed inode %lld attr 0x%x has no compression unit\n",
495e90fa334828 Namjae Jeon 2026-02-13  2910  					(unsigned long long)ni->mft_no, type);
495e90fa334828 Namjae Jeon 2026-02-13  2911  			goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2912  		}
495e90fa334828 Namjae Jeon 2026-02-13  2913  		if ((a->flags & ATTR_COMPRESSION_MASK) &&
495e90fa334828 Namjae Jeon 2026-02-13  2914  		    (a->data.non_resident.compression_unit != STANDARD_COMPRESSION_UNIT)) {
495e90fa334828 Namjae Jeon 2026-02-13  2915  			err = -EIO;
495e90fa334828 Namjae Jeon 2026-02-13  2916  			pr_err("Compressed inode %lld attr 0x%lx has an unsupported compression unit %d\n",
495e90fa334828 Namjae Jeon 2026-02-13  2917  					(unsigned long long)ni->mft_no,
495e90fa334828 Namjae Jeon 2026-02-13  2918  					(long)le32_to_cpu(type),
495e90fa334828 Namjae Jeon 2026-02-13  2919  					(int)a->data.non_resident.compression_unit);
495e90fa334828 Namjae Jeon 2026-02-13  2920  			goto put_err_out;
495e90fa334828 Namjae Jeon 2026-02-13  2921  		}
495e90fa334828 Namjae Jeon 2026-02-13  2922  		ntfs_attr_init(ni, true, a->flags & ATTR_IS_COMPRESSED,
495e90fa334828 Namjae Jeon 2026-02-13  2923  				a->flags & ATTR_IS_ENCRYPTED,
495e90fa334828 Namjae Jeon 2026-02-13  2924  				a->flags & ATTR_IS_SPARSE,
495e90fa334828 Namjae Jeon 2026-02-13  2925  				le64_to_cpu(a->data.non_resident.allocated_size),
495e90fa334828 Namjae Jeon 2026-02-13  2926  				le64_to_cpu(a->data.non_resident.data_size),
495e90fa334828 Namjae Jeon 2026-02-13  2927  				le64_to_cpu(a->data.non_resident.initialized_size),
495e90fa334828 Namjae Jeon 2026-02-13  2928  				cs ? le64_to_cpu(a->data.non_resident.compressed_size) : 0,
495e90fa334828 Namjae Jeon 2026-02-13  2929  				cs ? a->data.non_resident.compression_unit : 0);
495e90fa334828 Namjae Jeon 2026-02-13  2930  	} else {
495e90fa334828 Namjae Jeon 2026-02-13  2931  		s64 l = le32_to_cpu(a->data.resident.value_length);
495e90fa334828 Namjae Jeon 2026-02-13  2932  
495e90fa334828 Namjae Jeon 2026-02-13  2933  		ntfs_attr_init(ni, false, a->flags & ATTR_IS_COMPRESSED,
495e90fa334828 Namjae Jeon 2026-02-13  2934  				a->flags & ATTR_IS_ENCRYPTED,
495e90fa334828 Namjae Jeon 2026-02-13  2935  				a->flags & ATTR_IS_SPARSE, (l + 7) & ~7, l, l,
495e90fa334828 Namjae Jeon 2026-02-13  2936  				cs ? (l + 7) & ~7 : 0, 0);
495e90fa334828 Namjae Jeon 2026-02-13  2937  	}
495e90fa334828 Namjae Jeon 2026-02-13  2938  	ntfs_attr_put_search_ctx(ctx);
495e90fa334828 Namjae Jeon 2026-02-13  2939  out:
495e90fa334828 Namjae Jeon 2026-02-13  2940  	ntfs_debug("\n");
495e90fa334828 Namjae Jeon 2026-02-13  2941  	return err;
495e90fa334828 Namjae Jeon 2026-02-13  2942  
495e90fa334828 Namjae Jeon 2026-02-13  2943  put_err_out:
495e90fa334828 Namjae Jeon 2026-02-13  2944  	ntfs_attr_put_search_ctx(ctx);
495e90fa334828 Namjae Jeon 2026-02-13  2945  err_out:
495e90fa334828 Namjae Jeon 2026-02-13  2946  	kfree(newname);
495e90fa334828 Namjae Jeon 2026-02-13  2947  	goto out;
495e90fa334828 Namjae Jeon 2026-02-13  2948  }
495e90fa334828 Namjae Jeon 2026-02-13  2949  

:::::: The code at line 2875 was first introduced by commit
:::::: 495e90fa334828d4119061e2726af51d0a0fb4ed ntfs: update attrib operations

:::::: TO: Namjae Jeon <linkinjeon@kernel.org>
:::::: CC: Namjae Jeon <linkinjeon@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
