Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099800;
	b=p8jjbXnfZ9SwQ0EOG50oUnE/vwmoadqKHCjmKEfeCXnheR8NQrIisEMfUVKATOnoLKYE
	 k80WrchQiT0Lk/8S2JBlQfh4pYlnD9PDTGsx9H+Ce3gq0WFvLuDxISSp47H4GZbzLWnWF
	 ar5lBhEKMsKpCt7n5I2yZNn3/h385p0SfwBox2Z57meeT6O1nrDT4h8eJW5zttsBsQraP
	 8pCKu+nvsLsI64uV2Nyho7guSJ0IT84qclNHW+xY3YL6PEDn91sAGLVpb7EOta5J8VhSQ
	 2tr0DZvgLGg4YNHbJTf9vWmGDN5YrLULRTn/e+v6ve4o9x0mYRBW2lZH+eXke6m+VUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FkuuwOyKc2tRQKjqIS99/vLXQAIlJ5GaGMK3X03oVz8=;
	b=iRK37U/bWt6vkbiflQW7/hDvc/UGuxz+BE3qNrm71DLfHqk+sVq0cNR4baIKHsKNq8YM
	 m3jwHXRa3Icl5uZGt5CNx/rdnPI0dWYibK4ffW3SsulfayeegBCsgv4koRaPPP3nn1kLx
	 aa7BPgKSJTB7Sd7VShaOqjiMa3Pxr7Jbp4GLK3YS/GLiriChmG/d2tXfJ5bNikE2x3Iuw
	 Afb6++hDV8WzltbbIZMqIfhOrromwQDfL/cIudUWy8xxSU++wlSGjYfL9/Taa4z+t8vkG
	 qqtoReqsarjTPAHSjUnLmbs10GDaTdq0q9S2SWpTPARvntTOtyzulAKPnJgAa3TQNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n95Ju0Az;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1FC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n95Ju0Az
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798099799; x=1829635799;
  h=date:from:to:cc:subject:message-id;
  bh=FkuuwOyKc2tRQKjqIS99/vLXQAIlJ5GaGMK3X03oVz8=;
  b=n95Ju0AzMbBGsE5trQVCeyZosxmWaknfD1TXRlx5I5ytIkoQ/xSSkoXY
   7oKx5pgKxccMS/o6md1zISzhBUd0ThyFgj1ZECUqbZkDg+stlmm742lPN
   WfAuCRJVe2qJ+UP4/Zat7lSsuMLz3r8wNdsEOMjC0HockBdz9JlQP1qB+
   IhUVnv5wnxohNpjtNMTtZIlvveZW6v3mIO8Avy3uo11m+FXjzFRLTAOY8
   crmHn3ciPNZlbhw8AMH9aEMTp3isRZ3ZEdO+i6PXyKINYHIU/ZCzksF9Q
   an9FxOCABYHuYVH8QXd5awbiHehJ91txx+XHAQ6CGEAPjad4XkIJLKfcZ
   A==;
X-CSE-ConnectionGUID: zE3q0pWlRgOYzio/Ji+U5w==
X-CSE-MsgGUID: 5Ta4y2YkRDWmNjTdnl7WkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7128662"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7128662"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:09:58 -0800
X-CSE-ConnectionGUID: HTktAEYwS3idSTu4g+moAg==
X-CSE-MsgGUID: IrysV1cnSJKyrggUiiwp6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19379272"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 24 Dec 2026 00:09:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgdta-000000001kx-2ZKE;
	Thu, 24 Dec 2026 08:09:54 +0000
Date: Thu, 24 Dec 2026 09:08:55 +0100
From: kernel test robot <lkp@intel.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Mina Almasry <almasrymina@google.com>
Subject: drivers/net/ethernet/sun/sunvnet_common.c:1184:46: sparse:
 sparse: incorrect type in assignment (different base types)
Message-ID: <20261224090814.GBiQyJXd-lkp@intel.com>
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
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 23fe6ac2e97a932cff1472f81498e2c42810125c net: skbuff: make skb_copy_and_csum_bits() report unreadable frags
date:   6 weeks ago
config: sparc-randconfig-r2302-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224090814.GBiQyJXd-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224090814.GBiQyJXd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 23fe6ac2e97a ("net: skbuff: make skb_copy_and_csum_bits() report unreadable frags")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224090814.GBiQyJXd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/net/ethernet/sun/sunvnet_common.c:420:32: sparse: sparse: restricted __be16 degrades to integer
>> drivers/net/ethernet/sun/sunvnet_common.c:1184:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __wsum [addressable] [usertype] csum @@     got restricted __sum16 @@
   drivers/net/ethernet/sun/sunvnet_common.c:1184:46: sparse:     expected restricted __wsum [addressable] [usertype] csum
   drivers/net/ethernet/sun/sunvnet_common.c:1184:46: sparse:     got restricted __sum16
   drivers/net/ethernet/sun/sunvnet_common.c:1195:46: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __wsum [addressable] [usertype] csum @@     got restricted __sum16 @@
   drivers/net/ethernet/sun/sunvnet_common.c:1195:46: sparse:     expected restricted __wsum [addressable] [usertype] csum
   drivers/net/ethernet/sun/sunvnet_common.c:1195:46: sparse:     got restricted __sum16
>> drivers/net/ethernet/sun/sunvnet_common.c:1204:59: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __sum16 [usertype] @@     got restricted __wsum [addressable] [usertype] csum @@
   drivers/net/ethernet/sun/sunvnet_common.c:1204:59: sparse:     expected restricted __sum16 [usertype]
   drivers/net/ethernet/sun/sunvnet_common.c:1204:59: sparse:     got restricted __wsum [addressable] [usertype] csum

vim +1184 drivers/net/ethernet/sun/sunvnet_common.c

31762eaa0d0804d Aaron Young    2016-03-15  1108  
31762eaa0d0804d Aaron Young    2016-03-15  1109  static inline struct sk_buff *vnet_skb_shape(struct sk_buff *skb, int ncookies)
31762eaa0d0804d Aaron Young    2016-03-15  1110  {
31762eaa0d0804d Aaron Young    2016-03-15  1111  	struct sk_buff *nskb;
31762eaa0d0804d Aaron Young    2016-03-15  1112  	int i, len, pad, docopy;
31762eaa0d0804d Aaron Young    2016-03-15  1113  
31762eaa0d0804d Aaron Young    2016-03-15  1114  	len = skb->len;
31762eaa0d0804d Aaron Young    2016-03-15  1115  	pad = 0;
31762eaa0d0804d Aaron Young    2016-03-15  1116  	if (len < ETH_ZLEN) {
31762eaa0d0804d Aaron Young    2016-03-15  1117  		pad += ETH_ZLEN - skb->len;
31762eaa0d0804d Aaron Young    2016-03-15  1118  		len += pad;
31762eaa0d0804d Aaron Young    2016-03-15  1119  	}
31762eaa0d0804d Aaron Young    2016-03-15  1120  	len += VNET_PACKET_SKIP;
31762eaa0d0804d Aaron Young    2016-03-15  1121  	pad += 8 - (len & 7);
31762eaa0d0804d Aaron Young    2016-03-15  1122  
31762eaa0d0804d Aaron Young    2016-03-15  1123  	/* make sure we have enough cookies and alignment in every frag */
31762eaa0d0804d Aaron Young    2016-03-15  1124  	docopy = skb_shinfo(skb)->nr_frags >= ncookies;
31762eaa0d0804d Aaron Young    2016-03-15  1125  	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
31762eaa0d0804d Aaron Young    2016-03-15  1126  		skb_frag_t *f = &skb_shinfo(skb)->frags[i];
31762eaa0d0804d Aaron Young    2016-03-15  1127  
b54c9d5bd6e38ed Jonathan Lemon 2019-07-30  1128  		docopy |= skb_frag_off(f) & 7;
31762eaa0d0804d Aaron Young    2016-03-15  1129  	}
31762eaa0d0804d Aaron Young    2016-03-15  1130  	if (((unsigned long)skb->data & 7) != VNET_PACKET_SKIP ||
31762eaa0d0804d Aaron Young    2016-03-15  1131  	    skb_tailroom(skb) < pad ||
31762eaa0d0804d Aaron Young    2016-03-15  1132  	    skb_headroom(skb) < VNET_PACKET_SKIP || docopy) {
31762eaa0d0804d Aaron Young    2016-03-15  1133  		int start = 0, offset;
31762eaa0d0804d Aaron Young    2016-03-15  1134  		__wsum csum;
31762eaa0d0804d Aaron Young    2016-03-15  1135  
31762eaa0d0804d Aaron Young    2016-03-15  1136  		len = skb->len > ETH_ZLEN ? skb->len : ETH_ZLEN;
31762eaa0d0804d Aaron Young    2016-03-15  1137  		nskb = alloc_and_align_skb(skb->dev, len);
dc153f850daba6e Aaron Young    2016-03-15  1138  		if (!nskb) {
31762eaa0d0804d Aaron Young    2016-03-15  1139  			dev_kfree_skb(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1140  			return NULL;
31762eaa0d0804d Aaron Young    2016-03-15  1141  		}
31762eaa0d0804d Aaron Young    2016-03-15  1142  		skb_reserve(nskb, VNET_PACKET_SKIP);
31762eaa0d0804d Aaron Young    2016-03-15  1143  
31762eaa0d0804d Aaron Young    2016-03-15  1144  		nskb->protocol = skb->protocol;
31762eaa0d0804d Aaron Young    2016-03-15  1145  		offset = skb_mac_header(skb) - skb->data;
31762eaa0d0804d Aaron Young    2016-03-15  1146  		skb_set_mac_header(nskb, offset);
80bfab79b8351c8 Eric Dumazet   2024-02-29  1147  		offset = skb_network_offset(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1148  		skb_set_network_header(nskb, offset);
80bfab79b8351c8 Eric Dumazet   2024-02-29  1149  		offset = skb_transport_offset(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1150  		skb_set_transport_header(nskb, offset);
31762eaa0d0804d Aaron Young    2016-03-15  1151  
31762eaa0d0804d Aaron Young    2016-03-15  1152  		offset = 0;
31762eaa0d0804d Aaron Young    2016-03-15  1153  		nskb->csum_offset = skb->csum_offset;
31762eaa0d0804d Aaron Young    2016-03-15  1154  		nskb->ip_summed = skb->ip_summed;
31762eaa0d0804d Aaron Young    2016-03-15  1155  
31762eaa0d0804d Aaron Young    2016-03-15  1156  		if (skb->ip_summed == CHECKSUM_PARTIAL)
31762eaa0d0804d Aaron Young    2016-03-15  1157  			start = skb_checksum_start_offset(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1158  		if (start) {
31762eaa0d0804d Aaron Young    2016-03-15  1159  			int offset = start + nskb->csum_offset;
31762eaa0d0804d Aaron Young    2016-03-15  1160  
98524e04e0500a0 Shannon Nelson 2017-07-06  1161  			/* copy the headers, no csum here */
31762eaa0d0804d Aaron Young    2016-03-15  1162  			if (skb_copy_bits(skb, 0, nskb->data, start)) {
31762eaa0d0804d Aaron Young    2016-03-15  1163  				dev_kfree_skb(nskb);
31762eaa0d0804d Aaron Young    2016-03-15  1164  				dev_kfree_skb(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1165  				return NULL;
31762eaa0d0804d Aaron Young    2016-03-15  1166  			}
98524e04e0500a0 Shannon Nelson 2017-07-06  1167  
98524e04e0500a0 Shannon Nelson 2017-07-06  1168  			/* copy the rest, with csum calculation */
31762eaa0d0804d Aaron Young    2016-03-15  1169  			*(__sum16 *)(skb->data + offset) = 0;
23fe6ac2e97a932 Josef Bacik    2026-11-04  1170  			if (skb_copy_and_csum_bits(skb, start,
31762eaa0d0804d Aaron Young    2016-03-15  1171  						   nskb->data + start,
23fe6ac2e97a932 Josef Bacik    2026-11-04  1172  						   skb->len - start, &csum)) {
23fe6ac2e97a932 Josef Bacik    2026-11-04  1173  				dev_kfree_skb(nskb);
23fe6ac2e97a932 Josef Bacik    2026-11-04  1174  				dev_kfree_skb(skb);
23fe6ac2e97a932 Josef Bacik    2026-11-04  1175  				return NULL;
23fe6ac2e97a932 Josef Bacik    2026-11-04  1176  			}
98524e04e0500a0 Shannon Nelson 2017-07-06  1177  
98524e04e0500a0 Shannon Nelson 2017-07-06  1178  			/* add in the header checksums */
98524e04e0500a0 Shannon Nelson 2017-07-06  1179  			if (skb->protocol == htons(ETH_P_IP)) {
98524e04e0500a0 Shannon Nelson 2017-07-06  1180  				struct iphdr *iph = ip_hdr(nskb);
98524e04e0500a0 Shannon Nelson 2017-07-06  1181  
31762eaa0d0804d Aaron Young    2016-03-15  1182  				if (iph->protocol == IPPROTO_TCP ||
31762eaa0d0804d Aaron Young    2016-03-15  1183  				    iph->protocol == IPPROTO_UDP) {
98524e04e0500a0 Shannon Nelson 2017-07-06 @1184  					csum = csum_tcpudp_magic(iph->saddr,
98524e04e0500a0 Shannon Nelson 2017-07-06  1185  								 iph->daddr,
31762eaa0d0804d Aaron Young    2016-03-15  1186  								 skb->len - start,
98524e04e0500a0 Shannon Nelson 2017-07-06  1187  								 iph->protocol,
98524e04e0500a0 Shannon Nelson 2017-07-06  1188  								 csum);
31762eaa0d0804d Aaron Young    2016-03-15  1189  				}
98524e04e0500a0 Shannon Nelson 2017-07-06  1190  			} else if (skb->protocol == htons(ETH_P_IPV6)) {
98524e04e0500a0 Shannon Nelson 2017-07-06  1191  				struct ipv6hdr *ip6h = ipv6_hdr(nskb);
98524e04e0500a0 Shannon Nelson 2017-07-06  1192  
98524e04e0500a0 Shannon Nelson 2017-07-06  1193  				if (ip6h->nexthdr == IPPROTO_TCP ||
98524e04e0500a0 Shannon Nelson 2017-07-06  1194  				    ip6h->nexthdr == IPPROTO_UDP) {
98524e04e0500a0 Shannon Nelson 2017-07-06  1195  					csum = csum_ipv6_magic(&ip6h->saddr,
98524e04e0500a0 Shannon Nelson 2017-07-06  1196  							       &ip6h->daddr,
98524e04e0500a0 Shannon Nelson 2017-07-06  1197  							       skb->len - start,
98524e04e0500a0 Shannon Nelson 2017-07-06  1198  							       ip6h->nexthdr,
98524e04e0500a0 Shannon Nelson 2017-07-06  1199  							       csum);
98524e04e0500a0 Shannon Nelson 2017-07-06  1200  				}
98524e04e0500a0 Shannon Nelson 2017-07-06  1201  			}
98524e04e0500a0 Shannon Nelson 2017-07-06  1202  
98524e04e0500a0 Shannon Nelson 2017-07-06  1203  			/* save the final result */
31762eaa0d0804d Aaron Young    2016-03-15 @1204  			*(__sum16 *)(nskb->data + offset) = csum;
31762eaa0d0804d Aaron Young    2016-03-15  1205  
31762eaa0d0804d Aaron Young    2016-03-15  1206  			nskb->ip_summed = CHECKSUM_NONE;
31762eaa0d0804d Aaron Young    2016-03-15  1207  		} else if (skb_copy_bits(skb, 0, nskb->data, skb->len)) {
31762eaa0d0804d Aaron Young    2016-03-15  1208  			dev_kfree_skb(nskb);
31762eaa0d0804d Aaron Young    2016-03-15  1209  			dev_kfree_skb(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1210  			return NULL;
31762eaa0d0804d Aaron Young    2016-03-15  1211  		}
31762eaa0d0804d Aaron Young    2016-03-15  1212  		(void)skb_put(nskb, skb->len);
31762eaa0d0804d Aaron Young    2016-03-15  1213  		if (skb_is_gso(skb)) {
31762eaa0d0804d Aaron Young    2016-03-15  1214  			skb_shinfo(nskb)->gso_size = skb_shinfo(skb)->gso_size;
31762eaa0d0804d Aaron Young    2016-03-15  1215  			skb_shinfo(nskb)->gso_type = skb_shinfo(skb)->gso_type;
31762eaa0d0804d Aaron Young    2016-03-15  1216  		}
31762eaa0d0804d Aaron Young    2016-03-15  1217  		nskb->queue_mapping = skb->queue_mapping;
31762eaa0d0804d Aaron Young    2016-03-15  1218  		dev_kfree_skb(skb);
31762eaa0d0804d Aaron Young    2016-03-15  1219  		skb = nskb;
31762eaa0d0804d Aaron Young    2016-03-15  1220  	}
31762eaa0d0804d Aaron Young    2016-03-15  1221  	return skb;
31762eaa0d0804d Aaron Young    2016-03-15  1222  }
31762eaa0d0804d Aaron Young    2016-03-15  1223  

:::::: The code at line 1184 was first introduced by commit
:::::: 98524e04e0500a04fc461195c99e4385001fc18f sunvnet: add support for IPv6 checksum offloads

:::::: TO: Shannon Nelson <shannon.nelson@oracle.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
