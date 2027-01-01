Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780899;
	b=JIiHqBRLp1Fhm/zbffMmLqCIGAlE7JAxIMo5GsUy0uEWsokgoHJHYyY5J+ZV28fXk6+6
	 QoLrZwHwTZcmIELwBwJ1ZoXjge7IK5rVid1AoI8Nrj4HQoJ4klQU47uNwk1z97YQ7MGXo
	 4K7MjF2el6wnQ/oU+bInZOfbxRImEh57NKG6BaNbO0/+y6rhakgAjb6WYoNCMyj+M9oWl
	 1jioxO6xOT0r2bZcEo2QYR91Ed09oDS2Y4gk6E+1QlrYQqCS5vJ/5cliWGHKxQAzy+CDk
	 T0NqtYLj3FWqseukBuxJsrCxL5RPVxLbwgiGSsQKzdWO2vK1aF22ZAA+mo1myiwu67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eb7XjTxrYtFtGRMUrGtgNpXGT2em/VkuEnHsX/AkZeY=;
	b=0MK5LrILZiscSuziu6IhVzlkM3skEI2/I/rz37LqOx8noXw33aNHNvXH4hq2aXSR7DNP
	 kVnR53xnTdT4ttLh/husAwNLFuQKgKkg6x06dL3IQ+keGf8+9Vb72qz+svw0NlI1Arwas
	 X1aYN6OUWAx5UjvzcJPQNrC9+9Vy3YSF3Oe/2N8y+O3PfesfAINYZVYeVBagEtO5pN95C
	 azaS6MS7PNynZGDNCyRe2tOYvONiuSeNKxlyzCqIqFEYlBfgL/OenfWKmApsjfkKDmJO1
	 ew3JcFVpJuL9QQ3A37q1ti0W50+isxNRGytqRY7mgR2JwKm2BcD9xaxrJO2AhEQTFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YVQxkI59;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6976606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6976606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YVQxkI59
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798780898; x=1830316898;
  h=date:from:to:cc:subject:message-id;
  bh=eb7XjTxrYtFtGRMUrGtgNpXGT2em/VkuEnHsX/AkZeY=;
  b=YVQxkI59QAG+VP5CPXPQrToV8w3XGg+OTVd1ktex8kYALcP65DFmIBB9
   1e+3yJdG1sz8VcrMJHwK5zzRoqy7wauCx1OMqE8dYPgbs8uSG2VDimUy1
   mj+d3fsFQE5pIfkSbpucKUcoF539EvHDhfBX0mhdjuirNn6UNe8js74zl
   UyR/gXL9nWzw04XD8MMhqXBBvu4/ifrxLrkwMjnbR7gkeBAa40f75VYY5
   5NzlEbFYAP6sS/DIFn77q5c8InqCE/QSPbDxnDLNVUsc8d7g1xLIIzqp3
   dipD6DdETc2laFc10J6u5ZLiwXN69eA785xHkihrZftgiBzewuhS5VCjX
   A==;
X-CSE-ConnectionGUID: 5E/zUo6kSs+KkVsmhT0rCA==
X-CSE-MsgGUID: DdmFQ4suQo6S0sqE470HOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7678386"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7678386"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:21:37 -0800
X-CSE-ConnectionGUID: dOCAdJXNT6SwcfEATSqQvQ==
X-CSE-MsgGUID: xR6jR4OpTqqcF0NgzB9iuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20866021"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 21:21:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjV52-000000000oP-3T9I;
	Fri, 01 Jan 2027 05:21:32 +0000
Date: Fri, 01 Jan 2027 06:20:59 +0100
From: kernel test robot <lkp@intel.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>
Subject: fs/ceph/caps.c:1145:1-20: __ceph_remove_cap() asserts
 &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or
 __must_hold_shared(&ci->i_ceph_lock)
Message-ID: <20270101061744.AbUU4EBr-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 0cb176595797466da1792aaff1124b74d9df6e81 ceph: pass inode pointer around instead of reloading it
date:   4 months ago
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101061744.AbUU4EBr-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0cb176595797 ("ceph: pass inode pointer around instead of reloading it")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101061744.AbUU4EBr-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/ceph/caps.c:586:1-20: __check_cap_issue() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:629:1-20: change_auth_cap_ses() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
>> fs/ceph/caps.c:1145:1-20: __ceph_remove_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
>> fs/ceph/caps.c:1220:1-20: ceph_remove_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
>> fs/ceph/caps.c:1410:1-20: __prep_cap() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock)
   fs/ceph/caps.c:1804:1-20: __ceph_mark_dirty_caps() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2752:1-20: ceph_kick_flushing_inode_caps() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2781:1-20: ceph_take_cap_refs() asserts &ci->i_ceph_lock is held but lacks __must_hold(&ci->i_ceph_lock) or __must_hold_shared(&ci->i_ceph_lock); check prototype
   fs/ceph/caps.c:2717:1-20: ceph_kick_flushing_caps() asserts &session->s_mutex is held but lacks __must_hold(&session->s_mutex) or __must_hold_shared(&session->s_mutex); check prototype

vim +1145 fs/ceph/caps.c

9215aeea622fec7 Yan, Zheng     2013-11-30  1123  
a8599bd821d084d Sage Weil      2009-10-06  1124  /*
f818a73674c5d19 Sage Weil      2010-05-11  1125   * Remove a cap.  Take steps to deal with a racing iterate_session_caps.
f818a73674c5d19 Sage Weil      2010-05-11  1126   *
be655596b3de587 Sage Weil      2011-11-30  1127   * caller should hold i_ceph_lock.
a6369741c48815f Sage Weil      2010-02-22  1128   * caller will not hold session s_mutex if called from destroy_inode.
a8599bd821d084d Sage Weil      2009-10-06  1129   */
0cb176595797466 Max Kellermann 2026-07-06  1130  static void __ceph_remove_cap(struct ceph_inode_info *ci, struct ceph_cap *cap, bool queue_release)
a8599bd821d084d Sage Weil      2009-10-06  1131  {
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1132  	struct ceph_mds_session *session;
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1133  	struct ceph_client *cl;
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1134  	struct inode *inode;
e5cafce3ad0f865 Luis Henriques 2020-11-12  1135  	struct ceph_mds_client *mdsc;
f818a73674c5d19 Sage Weil      2010-05-11  1136  	int removed = 0;
a8599bd821d084d Sage Weil      2009-10-06  1137  
8619a36ff55ac87 Max Kellermann 2026-07-06  1138  	if (ceph_cap_is_removed(cap))
e5cafce3ad0f865 Luis Henriques 2020-11-12  1139  		return;
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1140  
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1141  	session = cap->session;
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1142  	cl = session->s_mdsc->fsc->client;
a354d7eaa1a57f1 Xiubo Li       2026-07-14  1143  	inode = &ci->netfs.inode;
e5cafce3ad0f865 Luis Henriques 2020-11-12  1144  
a76d0a9c288ea7f Xiubo Li       2021-08-25 @1145  	lockdep_assert_held(&ci->i_ceph_lock);
a76d0a9c288ea7f Xiubo Li       2021-08-25  1146  
38d46409c4639a1 Xiubo Li       2023-06-12  1147  	doutc(cl, "%p from %p %llx.%llx\n", cap, inode, ceph_vinop(inode));
a8599bd821d084d Sage Weil      2009-10-06  1148  
5995d90d2d19f33 Xiubo Li       2023-06-12  1149  	mdsc = ceph_inode_to_fs_client(&ci->netfs.inode)->mdsc;
e5cafce3ad0f865 Luis Henriques 2020-11-12  1150  
ea60ed6fcf29eeb Luis Henriques 2019-10-25  1151  	/* remove from inode's cap rbtree, and clear auth cap */
ea60ed6fcf29eeb Luis Henriques 2019-10-25  1152  	rb_erase(&cap->ci_node, &ci->i_caps);
a76d0a9c288ea7f Xiubo Li       2021-08-25  1153  	if (ci->i_auth_cap == cap)
ea60ed6fcf29eeb Luis Henriques 2019-10-25  1154  		ci->i_auth_cap = NULL;
ea60ed6fcf29eeb Luis Henriques 2019-10-25  1155  
a8599bd821d084d Sage Weil      2009-10-06  1156  	/* remove from session list */
a8599bd821d084d Sage Weil      2009-10-06  1157  	spin_lock(&session->s_cap_lock);
7c1332b8cb5b276 Sage Weil      2010-02-16  1158  	if (session->s_cap_iterator == cap) {
7c1332b8cb5b276 Sage Weil      2010-02-16  1159  		/* not yet, we are iterating over this very cap */
38d46409c4639a1 Xiubo Li       2023-06-12  1160  		doutc(cl, "delaying %p removal from session %p\n", cap,
38d46409c4639a1 Xiubo Li       2023-06-12  1161  		      cap->session);
7c1332b8cb5b276 Sage Weil      2010-02-16  1162  	} else {
a8599bd821d084d Sage Weil      2009-10-06  1163  		list_del_init(&cap->session_caps);
a8599bd821d084d Sage Weil      2009-10-06  1164  		session->s_nr_caps--;
4f1d756def68588 Xiubo Li       2020-06-30  1165  		atomic64_dec(&mdsc->metric.total_caps);
a8599bd821d084d Sage Weil      2009-10-06  1166  		cap->session = NULL;
f818a73674c5d19 Sage Weil      2010-05-11  1167  		removed = 1;
7c1332b8cb5b276 Sage Weil      2010-02-16  1168  	}
af05588c9700de1 Max Kellermann 2026-07-06  1169  
af05588c9700de1 Max Kellermann 2026-07-06  1170  	/* protect removal marker with both i_ceph_lock and
af05588c9700de1 Max Kellermann 2026-07-06  1171  	   s_cap_lock, so either one can be used to check for
af05588c9700de1 Max Kellermann 2026-07-06  1172  	   removal */
af05588c9700de1 Max Kellermann 2026-07-06  1173  	RB_CLEAR_NODE(&cap->ci_node);
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1174  
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1175  	/*
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1176  	 * s_cap_reconnect is protected by s_cap_lock. no one changes
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1177  	 * s_cap_gen while session is in the reconnect state.
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1178  	 */
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1179  	if (queue_release &&
52d60f8e18b855d Jeff Layton    2021-06-04  1180  	    (!session->s_cap_reconnect ||
52d60f8e18b855d Jeff Layton    2021-06-04  1181  	     cap->cap_gen == atomic_read(&session->s_cap_gen))) {
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1182  		cap->queue_release = 1;
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1183  		if (removed) {
e3ec8d6898f7163 Yan, Zheng     2019-01-14  1184  			__ceph_queue_cap_release(session, cap);
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1185  			removed = 0;
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1186  		}
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1187  	} else {
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1188  		cap->queue_release = 0;
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1189  	}
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1190  	cap->cap_ino = ci->i_vino.ino;
745a8e3bccbc6ad Yan, Zheng     2015-05-14  1191  
7c1332b8cb5b276 Sage Weil      2010-02-16  1192  	spin_unlock(&session->s_cap_lock);
a8599bd821d084d Sage Weil      2009-10-06  1193  
f818a73674c5d19 Sage Weil      2010-05-11  1194  	if (removed)
37151668bad3fd0 Yehuda Sadeh   2010-06-17  1195  		ceph_put_cap(mdsc, cap);
a8599bd821d084d Sage Weil      2009-10-06  1196  
bd84fbcb319852f Xiubo Li       2019-12-03  1197  	if (!__ceph_is_any_real_caps(ci)) {
db40cc1702d6a70 Yan, Zheng     2015-03-23  1198  		/* when reconnect denied, we remove session caps forcibly,
db40cc1702d6a70 Yan, Zheng     2015-03-23  1199  		 * i_wr_ref can be non-zero. If there are ongoing write,
db40cc1702d6a70 Yan, Zheng     2015-03-23  1200  		 * keep i_snap_realm.
db40cc1702d6a70 Yan, Zheng     2015-03-23  1201  		 */
bd84fbcb319852f Xiubo Li       2019-12-03  1202  		if (ci->i_wr_ref == 0 && ci->i_snap_realm)
874c8ca1e60b2c5 David Howells  2022-06-09  1203  			ceph_change_snap_realm(&ci->netfs.inode, NULL);
db40cc1702d6a70 Yan, Zheng     2015-03-23  1204  
a8599bd821d084d Sage Weil      2009-10-06  1205  		__cap_delay_cancel(mdsc, ci);
a8599bd821d084d Sage Weil      2009-10-06  1206  	}
bd84fbcb319852f Xiubo Li       2019-12-03  1207  }
a8599bd821d084d Sage Weil      2009-10-06  1208  
197b7d792d6aead Xiubo Li       2023-06-09  1209  void ceph_remove_cap(struct ceph_mds_client *mdsc, struct ceph_cap *cap,
0cb176595797466 Max Kellermann 2026-07-06  1210  		     struct ceph_inode_info *ci,
197b7d792d6aead Xiubo Li       2023-06-09  1211  		     bool queue_release)
a76d0a9c288ea7f Xiubo Li       2021-08-25  1212  {
a76d0a9c288ea7f Xiubo Li       2021-08-25  1213  	struct ceph_fs_client *fsc;
a76d0a9c288ea7f Xiubo Li       2021-08-25  1214  
8619a36ff55ac87 Max Kellermann 2026-07-06  1215  	if (ceph_cap_is_removed(cap)) {
38d46409c4639a1 Xiubo Li       2023-06-12  1216  		doutc(mdsc->fsc->client, "inode is NULL\n");
a76d0a9c288ea7f Xiubo Li       2021-08-25  1217  		return;
a76d0a9c288ea7f Xiubo Li       2021-08-25  1218  	}
a76d0a9c288ea7f Xiubo Li       2021-08-25  1219  
a76d0a9c288ea7f Xiubo Li       2021-08-25 @1220  	lockdep_assert_held(&ci->i_ceph_lock);
a76d0a9c288ea7f Xiubo Li       2021-08-25  1221  
5995d90d2d19f33 Xiubo Li       2023-06-12  1222  	fsc = ceph_inode_to_fs_client(&ci->netfs.inode);
a76d0a9c288ea7f Xiubo Li       2021-08-25  1223  	WARN_ON_ONCE(ci->i_auth_cap == cap &&
a76d0a9c288ea7f Xiubo Li       2021-08-25  1224  		     !list_empty(&ci->i_dirty_item) &&
a76d0a9c288ea7f Xiubo Li       2021-08-25  1225  		     !fsc->blocklisted &&
874c8ca1e60b2c5 David Howells  2022-06-09  1226  		     !ceph_inode_is_shutdown(&ci->netfs.inode));
a76d0a9c288ea7f Xiubo Li       2021-08-25  1227  
0cb176595797466 Max Kellermann 2026-07-06  1228  	__ceph_remove_cap(ci, cap, queue_release);
a76d0a9c288ea7f Xiubo Li       2021-08-25  1229  }
a76d0a9c288ea7f Xiubo Li       2021-08-25  1230  

:::::: The code at line 1145 was first introduced by commit
:::::: a76d0a9c288ea7f5fc01bf05485573ce6b36b839 ceph: don't WARN if we're forcibly removing the session caps

:::::: TO: Xiubo Li <xiubli@redhat.com>
:::::: CC: Ilya Dryomov <idryomov@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
