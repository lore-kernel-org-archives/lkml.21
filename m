Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580654;
	b=Q61raU1isn2xK8s1cyZOL4lgSw+nZvzZubOBHbCTgZkyi20Icv2GI0Z0y2PNPsyQcvoN
	 K70IRhaQT0koP6W8wD+NwiL+kO4kJ/CT6yfNEpmzctU7+gZvHf5K8mhLXzcYiFs16p/Rh
	 SrJAosQIB1stojiusvNm/HtICxJTxVlBR0plOSTSadJVeYYOBUBsWp7xSE9/RdFJ6PU5N
	 nA1LoLhGD4UvyfAaT5LpSu5kINBKxZcrNsztnCW9NCCtDVdad1zr9jtSNeKAgNZA/5TSl
	 vibtPifNhFSf7fH7wnplyHMPP5v9gqovWLxrpsaqtOFKfjc9lPTfSL0StEgWN6h/moQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ksRvcfBBQ88BxFelXlZkpBDqPn7IKWChILs7MeXNu1E=;
	b=Q1SJ98oZuzu9fV8tA/IIGU+3v8FOSzpSquhh3uxtPmW6UeuuqwjZ8pqoQKpeJyKm/tIB
	 mKjALZEmCsGvcuRUzYkS3L6hZIdpYq7j4Cumxsx4kz4mPebVzQAZ5aqZNP57PkdOaFLmB
	 fDI2O9gDR2qVS9gWupaEZoiTevlk7kQjva3/4v2eImKNt/mZ9UlBFkWeEGbsi9lCmz8kV
	 mRedCuu0j/OvCx4UnmCLQGFgQDgjv0W7n+ZbyljhrDbqhRhE1fcQMwnsSEacjj845+j8E
	 pV3m4EmOOqM9R9u31XeoCBM10hpmihdohAz8xqy2hyAg1weQstYUSk6uyJpyoCD0T/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n15jzv0j;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0AE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n15jzv0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580655; x=1829116655;
  h=date:from:to:cc:subject:message-id;
  bh=ksRvcfBBQ88BxFelXlZkpBDqPn7IKWChILs7MeXNu1E=;
  b=n15jzv0j/PjsxhEjeVPCRszdrINLLyPNnWCkvNnHpPoNlYInK52QgeDh
   GSoJHDzoegtrXN4W8OPz3/EAP6qr+bAE3KXQntYcswu4AVga1tgAJyEQf
   5Iqk5kDz17Vx3LVZCZYT8CocA24EfNH9zVVzoODtAGPF3vLwiJYCNMXT1
   HZu6916JaGm9Dt1dVpKJq5QIUfYtYm2UazVUOO3CtAH8bHqMG7ndtlLKo
   8wUyTJABModP+Qei2dvMIIyA2HdyVri+qNHZ00gYcA6V8FS8TnXw6Y1Mc
   pOXDlsQ3yvGaW1KHz5MkNsUh+J8mu3cWUiEXh0LSFlxGaA/Vj2g7cNoSb
   w==;
X-CSE-ConnectionGUID: sOIyl28FTxKV4mKChndBoQ==
X-CSE-MsgGUID: XbaS0jM0QWa8iqAFXBo0dA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6609898"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6609898"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:57:33 -0800
X-CSE-ConnectionGUID: 3OfA5FtdTRiyiCcNTRwoyQ==
X-CSE-MsgGUID: AQQHr0cATpyQCVQ+2MwibQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18092726"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 23:57:30 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeSqG-00000000PvL-1XJC;
	Fri, 18 Dec 2026 07:57:28 +0000
Date: Fri, 18 Dec 2026 15:56:55 +0800
From: kernel test robot <lkp@intel.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344
 bytes is larger than 1280 bytes
Message-ID: <20261218154953.H56q2FIE-lkp@intel.com>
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
commit: b82144c319f92784f3ac2ee8c989cf8e265c64c8 ext4: add KUnit tests for fs/ext4/namei.c
date:   3 weeks ago
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218154953.H56q2FIE-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218154953.H56q2FIE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b82144c319f9 ("ext4: add KUnit tests for fs/ext4/namei.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218154953.H56q2FIE-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_fallback':
>> fs/ext4/namei-test.c:1796:1: warning: the frame size of 1344 bytes is larger than 1280 bytes [-Wframe-larger-than=]
    1796 | }
         | ^


vim +1796 fs/ext4/namei-test.c

  1583	
  1584	/*
  1585	 * Test 10: HTree index level growth (splitting full dx_root into a 2-level
  1586	 * tree with indirect_levels == 1), max htree level -ENOSPC enforcement, and
  1587	 * corrupted dx_root fallback in __ext4_find_entry and __ext4_add_entry.
  1588	 */
  1589	static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
  1590	{
  1591		struct namei_test_ctx *ctx = test->priv;
  1592		struct inode *root_dir = get_mock_inode(ctx, TEST_ROOT_INO);
  1593		struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
  1594		struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
  1595		struct dentry parent_dentry, child_dentry;
  1596		struct buffer_head *bh0, *bh1, *found_bh;
  1597		struct dx_root *root;
  1598		struct ext4_dir_entry_2 *de = NULL;
  1599		unsigned int root_limit;
  1600		int i, err;
  1601	
  1602		ctx->es.s_feature_ro_compat |=
  1603			cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
  1604	
  1605		KUNIT_ASSERT_EQ(test, ext4_init_new_dir(NULL, root_dir, dir), 0);
  1606		init_mock_dentry(&parent_dentry, NULL, "dir", dir, &ctx->sb);
  1607	
  1608		/* Set up a 1-level HTree where root->entries is completely full */
  1609		ext4_set_inode_flag(dir, EXT4_INODE_INDEX);
  1610		dir->i_size = 2 * TEST_BLK_SIZE;
  1611		bh0 = map_and_get_dir_bh(ctx, dir, 0);
  1612		bh1 = map_and_get_dir_bh(ctx, dir, 1);
  1613		KUNIT_ASSERT_NOT_NULL(test, bh0);
  1614		KUNIT_ASSERT_NOT_NULL(test, bh1);
  1615	
  1616		setup_valid_dx_root(dir, bh0);
  1617		root = (struct dx_root *)bh0->b_data;
  1618		root_limit = dx_root_limit(dir, sizeof(struct dx_root_info));
  1619		dx_set_limit(root->entries, root_limit);
  1620		dx_set_count(root->entries, root_limit);
  1621		/* Point every index entry at leaf block 1 in ascending hash order */
  1622		for (i = 0; i < root_limit; i++) {
  1623			if (i > 0)
  1624				dx_set_hash(root->entries + i, (u32)i * 0x02000000U);
  1625			dx_set_block(root->entries + i, 1);
  1626		}
  1627		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
  1628	
  1629		/* Fill leaf block 1 completely so adding one more entry splits it */
  1630		KUNIT_ASSERT_EQ(test,
  1631			ext4_init_dirblock(NULL, dir, bh1, TEST_ROOT_INO, NULL, 0), 0);
  1632		for (i = 0; i < 60; i++) {
  1633			char name[16];
  1634			struct qstr q;
  1635			struct ext4_filename fname;
  1636	
  1637			snprintf(name, sizeof(name), "leaf_%05d", i);
  1638			q.name = (const unsigned char *)name;
  1639			q.len = strlen(name);
  1640			KUNIT_ASSERT_EQ(test,
  1641				ext4_fname_setup_filename(dir, &q, 0, &fname), 0);
  1642			err = ext4_find_dest_de(dir, bh1, bh1->b_data,
  1643						TEST_BLK_SIZE -
  1644						sizeof(struct ext4_dir_entry_tail),
  1645						&fname, &de);
  1646			if (err == 0)
  1647				ext4_insert_dentry(dir, file1, de, TEST_BLK_SIZE,
  1648						   &fname);
  1649			ext4_fname_free_filename(&fname);
  1650			if (err == -ENOSPC)
  1651				break;
  1652		}
  1653		KUNIT_ASSERT_EQ(test, ext4_handle_dirty_dirblock(NULL, dir, bh1), 0);
  1654	
  1655		/*
  1656		 * Adding "trigger_split_entry" finds leaf block 1 full and root index
  1657		 * full (count == limit), triggering the add_level branch in
  1658		 * ext4_dx_add_entry (indirect_levels: 0 -> 1).
  1659		 */
  1660		init_mock_dentry(&child_dentry, &parent_dentry, "trigger_split_entry",
  1661				 file1, &ctx->sb);
  1662		err = ext4_add_entry_test(NULL, &child_dentry, file1);
  1663		KUNIT_ASSERT_EQ(test, err, 0);
  1664		KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
  1665		KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 1U);
  1666	
  1667		/* Verify the newly inserted entry can be found in the 2-level tree */
  1668		found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
  1669		KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
  1670		brelse(found_bh);
  1671	
  1672		/*
  1673		 * Test interior dx_node split (!add_level in ext4_dx_add_entry) and
  1674		 * max htree level (-ENOSPC when levels == ext4_dir_htree_level(sb)):
  1675		 * Block 2 is the new interior dx_node created by the root split above.
  1676		 * Point all node_limit entries in block 2 to leaf block 1 and refill
  1677		 * leaf block 1 so the next insertion splits the interior dx_node.
  1678		 */
  1679		{
  1680			struct buffer_head *bh2 = map_and_get_dir_bh(ctx, dir, 2);
  1681			struct dx_node *node;
  1682			unsigned int node_limit = dx_node_limit(dir);
  1683	
  1684			KUNIT_ASSERT_NOT_NULL(test, bh2);
  1685			node = (struct dx_node *)bh2->b_data;
  1686			dx_set_limit(node->entries, node_limit);
  1687			dx_set_count(node->entries, node_limit);
  1688			for (i = 0; i < node_limit; i++) {
  1689				if (i > 0)
  1690					dx_set_hash(node->entries + i,
  1691						    (u32)i * 0x01000000U);
  1692				dx_set_block(node->entries + i, 1);
  1693			}
  1694			ext4_dx_csum_set_test(dir,
  1695					      (struct ext4_dir_entry *)bh2->b_data);
  1696	
  1697			/* Refill leaf block 1 to capacity */
  1698			for (i = 60; i < 120; i++) {
  1699				char name[16];
  1700				struct qstr q;
  1701				struct ext4_filename fname;
  1702	
  1703				snprintf(name, sizeof(name), "leaf_%05d", i);
  1704				q.name = (const unsigned char *)name;
  1705				q.len = strlen(name);
  1706				KUNIT_ASSERT_EQ(test,
  1707					ext4_fname_setup_filename(dir, &q, 0, &fname),
  1708					0);
  1709				err = ext4_find_dest_de(dir, bh1, bh1->b_data,
  1710							TEST_BLK_SIZE -
  1711							sizeof(struct ext4_dir_entry_tail),
  1712							&fname, &de);
  1713				if (err == 0)
  1714					ext4_insert_dentry(dir, file1, de,
  1715							   TEST_BLK_SIZE, &fname);
  1716				ext4_fname_free_filename(&fname);
  1717				if (err == -ENOSPC)
  1718					break;
  1719			}
  1720			KUNIT_ASSERT_EQ(test,
  1721					ext4_handle_dirty_dirblock(NULL, dir, bh1), 0);
  1722	
  1723			/*
  1724			 * First test max htree level check: if both root (level 0) and
  1725			 * interior node (level 1) are full when LARGEDIR is disabled
  1726			 * (max level 2), ext4_dx_add_entry returns -ENOSPC.
  1727			 */
  1728			dx_set_count(root->entries, root_limit);
  1729			for (i = 0; i < root_limit; i++) {
  1730				if (i > 0)
  1731					dx_set_hash(root->entries + i,
  1732						    (u32)i * 0x02000000U);
  1733				dx_set_block(root->entries + i, 2);
  1734			}
  1735			ext4_dx_csum_set_test(dir,
  1736					      (struct ext4_dir_entry *)bh0->b_data);
  1737			init_mock_dentry(&child_dentry, &parent_dentry,
  1738					 "max_level_enospc", file1, &ctx->sb);
  1739			KUNIT_EXPECT_EQ(test,
  1740					ext4_add_entry_test(NULL, &child_dentry, file1),
  1741					-ENOSPC);
  1742	
  1743			/*
  1744			 * Restore root count to 1 and insert again: now root has room
  1745			 * while interior node at block 2 is full, exercising the
  1746			 * !add_level interior node split in ext4_dx_add_entry.
  1747			 */
  1748			dx_set_count(root->entries, 1);
  1749			dx_set_block(root->entries + 0, 2);
  1750			ext4_dx_csum_set_test(dir,
  1751					      (struct ext4_dir_entry *)bh0->b_data);
  1752			init_mock_dentry(&child_dentry, &parent_dentry,
  1753					 "interior_node_split", file1, &ctx->sb);
  1754			KUNIT_ASSERT_EQ(test,
  1755					ext4_add_entry_test(NULL, &child_dentry, file1),
  1756					0);
  1757			KUNIT_EXPECT_EQ(test, root->info.indirect_levels, 1);
  1758			KUNIT_EXPECT_EQ(test, dx_get_count(root->entries), 2U);
  1759		}
  1760	
  1761		/*
  1762		 * Now test corrupted dx_root handling:
  1763		 * 1) With METADATA_CSUM enabled, __ext4_add_entry refuses to clear
  1764		 *    EXT4_INODE_INDEX and returns -EFSCORRUPTED.
  1765		 */
  1766		root->info.hash_version = 99;
  1767		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
  1768		init_mock_dentry(&child_dentry, &parent_dentry, "after_corrupt",
  1769				 file1, &ctx->sb);
  1770		KUNIT_EXPECT_EQ(test,
  1771				ext4_add_entry_test(NULL, &child_dentry, file1),
  1772				-EFSCORRUPTED);
  1773	
  1774		/*
  1775		 * 2) __ext4_find_entry falls back to linear block scan on
  1776		 *    ERR_BAD_DX_DIR and still finds "leaf_00000" in block 1!
  1777		 */
  1778		init_mock_dentry(&child_dentry, &parent_dentry, "leaf_00000",
  1779				 file1, &ctx->sb);
  1780		found_bh = ext4_find_entry_test(dir, &child_dentry.d_name, &de, NULL);
  1781		KUNIT_ASSERT_FALSE(test, IS_ERR_OR_NULL(found_bh));
  1782		KUNIT_EXPECT_EQ(test, le32_to_cpu(de->inode), TEST_FILE1_INO);
  1783		brelse(found_bh);
  1784	
  1785		/*
  1786		 * 3) Without METADATA_CSUM, __ext4_add_entry clears EXT4_INODE_INDEX
  1787		 *    on ERR_BAD_DX_DIR and falls back to linear append.
  1788		 */
  1789		ctx->es.s_feature_ro_compat &=
  1790			~cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
  1791		init_mock_dentry(&child_dentry, &parent_dentry, "fallback_new_entry",
  1792				 file1, &ctx->sb);
  1793		KUNIT_EXPECT_EQ(test,
  1794				ext4_add_entry_test(NULL, &child_dentry, file1), 0);
  1795		KUNIT_EXPECT_FALSE(test, ext4_test_inode_flag(dir, EXT4_INODE_INDEX));
> 1796	}
  1797	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
