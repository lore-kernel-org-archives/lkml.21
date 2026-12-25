Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173505;
	b=rq8qTRHHDLsSdbcF3KtKH8KwXdBf0jQHhBFDMh185zMEuX4km5xOE2DVDwNpKwNQzAvh
	 gb2dOGC01YVvU3FmH2+prFowhaT4N+jTxxmCe+B4OaPO7554fHbSxoWcGljhLD5q5JJjb
	 jyk4sL4/okZi14fgPFuLJQAyRFdqO6xifuK1C27JvDD+R9RWMypPkwGFyhVRmPDMOaTjE
	 PsCwwyqtj8jCPPY01arf4Tr7487TaF8ltepYE5lajqKQ5V14PLy+oR1wSAnGIxjMEFyh6
	 eVLAFlawOymQ55Nx5j2nm52KAKRrMAX4+fJgdtROKL2N00tsSgA4qFZ3V40cyfHFkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uTyCsFw0mmHJ4wNLxJkOmVGES/kFeMWhHmuPhZ5dEPo=;
	b=zXFTp6auwhEIDFxGIBDb3k8DVAx8TrqUtCh9BvEMZ1f/159RsKGFXdl99TXO/K+Wvw5n
	 FupzTOLj19ws3AaJyZo94erJhTWePJLEI+PuDl3nwi2XqE95zn+QLyjkB8UOAlQwZovo0
	 WF4QeAwytk+6tPgJyHj/tDD1Kimw3g1OPmtgIbSHhxzw/vkz5s/mmH0MWjOB1e+CHJvgS
	 15oMB85Q2UTmVfJu3nRDFe/Thcu2M9wbQELtPLb8HRg+Ry88UZTnw5yt4FwO5/jVdfyQ4
	 fsnagkwrp0KaVHwZ6WIm3hJR5GhlHmlfSe7yYIFSw+IVcFhMv6Su7MXfKeacsJNx/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeeHGz3P;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6347A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6347A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeeHGz3P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798173505; x=1829709505;
  h=date:from:to:cc:subject:message-id;
  bh=uTyCsFw0mmHJ4wNLxJkOmVGES/kFeMWhHmuPhZ5dEPo=;
  b=CeeHGz3P4xTRcg35RLoxD3H44AzyEAuWOkqQBzYE1fqRP6mkD+8g+EdT
   8wh+JE3Bx9IiIUumolVeNSAzcbjfgh4d58ilT7edIXifbEyDSGqVUBViJ
   O727JuS/hFL/BqkYN5YFVI8jD/JAxwgwSv/3GIZieXktIAbx3vPi6EStI
   PGt3JIvVXIrsS7Ab4eXrzsiT0AzG8Xj9Xj9tL0K7i5MqFYc6wPlKcq4Sd
   d+5scm5NLlX/cuUhq2DShvjZRSFbr19xJbRb8mbOo32xjvOEUjATGat42
   zA9Buf5+36mvbNl+H4VrpkhC1zX7OAV0tTVC35xunsFY2/1sAgI80fiEu
   w==;
X-CSE-ConnectionGUID: 3x0D36LnSdS7Do/pqj/kYg==
X-CSE-MsgGUID: ZZzEIQdfRba+Tb99cyB6bw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7289946"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7289946"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:38:25 -0800
X-CSE-ConnectionGUID: 4Md+1uLlTa2quryrNgK+ug==
X-CSE-MsgGUID: D1sroM42Rvu2QpR3A7amKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21391848"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 24 Dec 2026 20:38:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgx4P-000000002BL-16yO;
	Fri, 25 Dec 2026 04:38:21 +0000
Date: Fri, 25 Dec 2026 05:38:16 +0100
From: kernel test robot <lkp@intel.com>
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 John Garry <john.g.garry@oracle.com>
Subject: drivers/md/dm.c:1324:9: sparse: sparse: cast from restricted
 blk_opf_t
Message-ID: <20261225053214.dDMDRgET-lkp@intel.com>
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
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: de67c139b3846ece6b8bbb62abf1f010ae85c083 dm: test for REQ_ATOMIC in dm_accept_partial_bio()
date:   1 year ago
config: mips-randconfig-r2307-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225053214.dDMDRgET-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225053214.dDMDRgET-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: de67c139b384 ("dm: test for REQ_ATOMIC in dm_accept_partial_bio()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225053214.dDMDRgET-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/md/dm.c:1324:9: sparse: sparse: cast from restricted blk_opf_t

vim +1324 drivers/md/dm.c

  1283	
  1284	/*
  1285	 * A target may call dm_accept_partial_bio only from the map routine.  It is
  1286	 * allowed for all bio types except REQ_PREFLUSH, REQ_OP_ZONE_* zone management
  1287	 * operations, zone append writes (native with REQ_OP_ZONE_APPEND or emulated
  1288	 * with write BIOs flagged with BIO_EMULATES_ZONE_APPEND) and any bio serviced
  1289	 * by __send_duplicate_bios().
  1290	 *
  1291	 * dm_accept_partial_bio informs the dm that the target only wants to process
  1292	 * additional n_sectors sectors of the bio and the rest of the data should be
  1293	 * sent in a next bio.
  1294	 *
  1295	 * A diagram that explains the arithmetics:
  1296	 * +--------------------+---------------+-------+
  1297	 * |         1          |       2       |   3   |
  1298	 * +--------------------+---------------+-------+
  1299	 *
  1300	 * <-------------- *tio->len_ptr --------------->
  1301	 *                      <----- bio_sectors ----->
  1302	 *                      <-- n_sectors -->
  1303	 *
  1304	 * Region 1 was already iterated over with bio_advance or similar function.
  1305	 *	(it may be empty if the target doesn't use bio_advance)
  1306	 * Region 2 is the remaining bio size that the target wants to process.
  1307	 *	(it may be empty if region 1 is non-empty, although there is no reason
  1308	 *	 to make it empty)
  1309	 * The target requires that region 3 is to be sent in the next bio.
  1310	 *
  1311	 * If the target wants to receive multiple copies of the bio (via num_*bios, etc),
  1312	 * the partially processed part (the sum of regions 1+2) must be the same for all
  1313	 * copies of the bio.
  1314	 */
  1315	void dm_accept_partial_bio(struct bio *bio, unsigned int n_sectors)
  1316	{
  1317		struct dm_target_io *tio = clone_to_tio(bio);
  1318		struct dm_io *io = tio->io;
  1319		unsigned int bio_sectors = bio_sectors(bio);
  1320	
  1321		BUG_ON(dm_tio_flagged(tio, DM_TIO_IS_DUPLICATE_BIO));
  1322		BUG_ON(bio_sectors > *tio->len_ptr);
  1323		BUG_ON(n_sectors > bio_sectors);
> 1324		BUG_ON(bio->bi_opf & REQ_ATOMIC);
  1325	
  1326		if (static_branch_unlikely(&zoned_enabled) &&
  1327		    unlikely(bdev_is_zoned(bio->bi_bdev))) {
  1328			enum req_op op = bio_op(bio);
  1329	
  1330			BUG_ON(op_is_zone_mgmt(op));
  1331			BUG_ON(op == REQ_OP_WRITE);
  1332			BUG_ON(op == REQ_OP_WRITE_ZEROES);
  1333			BUG_ON(op == REQ_OP_ZONE_APPEND);
  1334		}
  1335	
  1336		*tio->len_ptr -= bio_sectors - n_sectors;
  1337		bio->bi_iter.bi_size = n_sectors << SECTOR_SHIFT;
  1338	
  1339		/*
  1340		 * __split_and_process_bio() may have already saved mapped part
  1341		 * for accounting but it is being reduced so update accordingly.
  1342		 */
  1343		dm_io_set_flag(io, DM_IO_WAS_SPLIT);
  1344		io->sectors = n_sectors;
  1345		io->sector_offset = bio_sectors(io->orig_bio);
  1346	}
  1347	EXPORT_SYMBOL_GPL(dm_accept_partial_bio);
  1348	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
