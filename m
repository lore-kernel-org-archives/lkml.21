Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243681;
	b=kAN5ZrKYztJDKkLURqI050PlAbwx5mIf1lCHb5CM29TWxaiUzMPj7XhI/DjBJ1dTBtf+
	 h/Ae/ppQPbUThxaDxo5+JcPHgoBKI6r+dcNB0HxtUTKBM/0CznwAwwFfD3JwUPrq5CcfA
	 Do3AfePRfN0NlA0mkTHBWrH5JE/GR0QKLhMog5MGcTlaJSVmNl5kNSG5WXIhfriy0DHfu
	 698dt54+bujCtoNBj4Vbf93cg6cvnJXTcqlWUpDcnOkDbyV91GxqBZIjcbu9par1MnzTj
	 NT0blvlMmjgootSE7zZwBSyUDn7Y+dqMwOdoTu6st2SeKqAlgcikSXdfOwH06lBVjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243681;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OiNQ1LZyq0QVeoVZDbkM+BWcdK3NZ2TxOm9xeWmxVvs=;
	b=gHKaWFbVZ9uJc1ykICqLCzuGsgJ30lKT+aP9Liwhr5xI+21k0XT45Lyi4ofy/+e0g2S3
	 nhBEYh8aLYj628VbTVbmI3I+aE0Ve0mm6Ndim6FDCsfxn9J1unfy/3i1JouUZkYGAUh+s
	 lyk5feJ3ea7P0AAec8Dffj4H/J/GRX6s3s0LlFFJ2owjhgT71aXPYFTbFxxAG16bmVo6L
	 MJeJqiBhJmNdAes9N86okTIjw3XqPztDilr+uaBjZpqTKKbIcinpler94TlH1Rp3nID3l
	 J0C+tvegVJRL9upcZ0YA6/AMnQSXKkCSlQfCirwtxBI2pkItK/5ZYAgrhHFaJiqy9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QE85CXqk;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF2D606A31D;
	Mon, 14 Dec 2026 10:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QE85CXqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243680; x=1828779680;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OiNQ1LZyq0QVeoVZDbkM+BWcdK3NZ2TxOm9xeWmxVvs=;
  b=QE85CXqkOjHvCR261osgQ8X8nzfSBSZSZlRDGuaFljD+Ech++L21f8rG
   0laR2pLHjxDQ1kvph4Z0DtKiARxhwK+F4NRFuhDMj7uVgbo1VWCklIRby
   suJao/HxtARoDzrqvhfxgH0LIqJnqtssTr4t2V/xsL/QZNSnE+ByPtxgc
   zFmueJtSIgxZjPWH8uqKVNnKw5ctLLZeI5VpOXIEpvfk7k4ycCm1FOpSf
   bsfO9k9a3i+JqtoIe92jlpVECO35L9rNzJNnCEWwr6ZhVgSbPcN4n54Gq
   NEZvlkmMxREFfqZx2L5uCuNZiB8r4rlw5IXOrXAmwABqzt5iG8YALdGjh
   w==;
X-CSE-ConnectionGUID: eD9rE4gwRAylDDEJ7NIfEg==
X-CSE-MsgGUID: eJ2VPVRyS0yG8tGLwUbGYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6330913"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6330913"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:21:20 -0800
X-CSE-ConnectionGUID: IEtSsVZNRZ+C6Wr0rnAtVA==
X-CSE-MsgGUID: DV8C40I2SX27sVjIVXjkbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18313219"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 02:21:16 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd3BB-00000000GWb-0G0s;
	Mon, 14 Dec 2026 10:21:13 +0000
Date: Mon, 14 Dec 2026 18:20:41 +0800
From: kernel test robot <lkp@intel.com>
To: Tristram.Ha@microchip.com, Woojung Huh <woojung.huh@microchip.com>,
	Dipinder Chhabra <dipinder_chhabra@dell.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Tristram Ha <tristram.ha@microchip.com>
Subject: Re: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver to
 handle enabling tail tagging
Message-ID: <20261214180714.XpJSYSsG-lkp@intel.com>
References: <20261211024928.12686-6-Tristram.Ha@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211024928.12686-6-Tristram.Ha@microchip.com>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Tristram-Ha-microchip-com/dt-bindings-net-dsa-add-Microchip-KSZ-IBA-transport/20261210-184918
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211024928.12686-6-Tristram.Ha%40microchip.com
patch subject: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver to handle enabling tail tagging
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214180714.XpJSYSsG-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214180714.XpJSYSsG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214180714.XpJSYSsG-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/dsa/microchip/ksz_iba.c:201:5: warning: no previous prototype for 'ksz_iba_encode' [-Wmissing-prototypes]
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         |     ^~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:218:5: warning: no previous prototype for 'ksz_iba_decode' [-Wmissing-prototypes]
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         |     ^~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:234:5: warning: no previous prototype for 'ksz_iba_command' [-Wmissing-prototypes]
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         |     ^~~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:242:14: warning: no previous prototype for 'ksz_iba_attempts' [-Wmissing-prototypes]
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         |              ^~~~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:249:5: warning: no previous prototype for 'ksz_iba_validate_control' [-Wmissing-prototypes]
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         |     ^~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:262:14: warning: no previous prototype for 'ksz_iba_transfer_attempts' [-Wmissing-prototypes]
     262 | unsigned int ksz_iba_transfer_attempts(unsigned int operation,
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/dsa/microchip/ksz_iba.c:306:6: warning: no previous prototype for 'ksz_iba_tail_tag_transition' [-Wmissing-prototypes]
     306 | bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:483:6: warning: no previous prototype for 'ksz_iba_response_matches' [-Wmissing-prototypes]
     483 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         |      ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/dsa/microchip/ksz_iba.c:793:6: warning: no previous prototype for 'ksz_iba_supplier_unbinding' [-Wmissing-prototypes]
     793 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/ksz_iba_transfer_attempts +262 drivers/net/dsa/microchip/ksz_iba.c

   260	
   261	VISIBLE_IF_KUNIT
 > 262	unsigned int ksz_iba_transfer_attempts(unsigned int operation,
   263					       bool tail_tag_transition)
   264	{
   265		return tail_tag_transition ? 2 : ksz_iba_attempts(operation);
   266	}
   267	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_transfer_attempts);
   268	
   269	static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
   270					       u32 value, u8 sequence,
   271					       const u8 source[ETH_ALEN])
   272	{
   273		struct sk_buff *skb;
   274		u8 *frame;
   275	
   276		skb = alloc_skb(LL_RESERVED_SPACE(iba->conduit) +
   277				KSZ_IBA_FRAME_LENGTH + KSZ_IBA_TAIL_TAG_LENGTH,
   278				GFP_KERNEL);
   279		if (!skb)
   280			return NULL;
   281	
   282		skb_reserve(skb, LL_RESERVED_SPACE(iba->conduit));
   283		frame = skb_put_zero(skb, KSZ_IBA_FRAME_LENGTH);
   284		ether_addr_copy(frame, iba->destination);
   285		ether_addr_copy(frame + ETH_ALEN, source);
   286		put_unaligned_be16(KSZ_IBA_ETHERTYPE, frame + 12);
   287		frame[KSZ_IBA_MODE_OFFSET] = KSZ_IBA_MODE;
   288		frame[KSZ_IBA_SEQUENCE_OFFSET] = sequence;
   289		put_unaligned_be16(KSZ_IBA_LENGTH, frame + KSZ_IBA_LENGTH_OFFSET);
   290		put_unaligned_be16(KSZ_IBA_FORMAT, frame + KSZ_IBA_FORMAT_OFFSET);
   291		put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
   292		put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
   293		put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
   294		if (iba->tail_tagging)
   295			put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
   296					   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
   297	
   298		skb->dev = iba->conduit;
   299		skb->protocol = htons(KSZ_IBA_ETHERTYPE);
   300		skb_reset_mac_header(skb);
   301		skb_set_network_header(skb, ETH_HLEN);
   302		return skb;
   303	}
   304	
   305	VISIBLE_IF_KUNIT
 > 306	bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
   307					 u32 reg, u32 value, u32 cpu_port_ctrl,
   308					 bool *enabled)
   309	{
   310		if (operation != KSZ_IBA_CMD_WRITE || width != 8)
   311			return false;
   312	
   313		if (reg != cpu_port_ctrl)
   314			return false;
   315	
   316		*enabled = value & PORT_TAIL_TAG_ENABLE;
   317		return true;
   318	}
   319	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_tail_tag_transition);
   320	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
