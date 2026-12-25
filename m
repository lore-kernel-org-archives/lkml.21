Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224238;
	b=uRpic6l4Aita+8KzzS7YH4ycfC/WbwYZpiYmxEaskLJs5NA6cM2V9VsYpSgJ5l2B8mB/
	 DRS9GMVjc6wHzRB1082Qa6n1bawx6lYb+9ur/7ymMhmFJ138dpGQySJUJJu/rqt4oYuEv
	 LOHyd++SGp2wOkvNOd4Zvm6Zhy9H/WazcWIX0NJGilQFVcyE4cji6JBC0THPLbGPt75vc
	 wK2E7hBMf0qxfPJ7jeg+PuJ+WOSXVcvlMKHiPrmjYgG7wNI8DjNl5/SPV/mf9XlgC7prv
	 7aBA579PfIMslelYUbY1LU2ID9Se0GWlGzFgp166ehmbh7g+q6OcvU0u9L2qJuL3mrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224238;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RkFtKmrsQL7yL7HCPEi66KQFaCJC4Nq3NdCy7yoXy7M=;
	b=Yw0N6wuFnurbaMJfoS779Xd+0dlxtYMyq5OLsw3Z912A8ZnI7tJGV4JTnNMvh6Ru2y5q
	 Hpq5SivGm9uOv693KjMunjmvEInqWPSVwxfsmiO1pMaMZxe5OdiLTwYMVfayR18dF2+9h
	 JlRNNC/zOzOtb3rVX5FAsSpVDJnL0DY/JQAekQKM3dw+XkxriM4vQVIeULuDOAFBDg7mi
	 D9Mcs2JgUc4k/FWUS0yVMsltXVEqCH8JXg9xkCCyxNDc+USEZxPDmqWz9pgPzLFYyWNcP
	 NWWD4fDnBfyw5s1Pye2i43ninQP5UOJXy6pom86QKruZBcXfJgL6HDHVsHJG0zSP6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nuVJ2VtC;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5526B606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5526B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nuVJ2VtC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798224237; x=1829760237;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RkFtKmrsQL7yL7HCPEi66KQFaCJC4Nq3NdCy7yoXy7M=;
  b=nuVJ2VtC3l3jc+eP3SLLZhA8ddsXAAYqkCLkRiPueMlsO/I25EH2A3UN
   w7zlwHEVNxOBMED1BHaH3bINFIln0/B/8ayYxmgNAPe2tS0g4sr3mpL9l
   QjjLM6UJqtzd/OvzwaJTkQBwYJK9L6sXrFX04luCSaUwHmTIU+A+ipiwy
   PcCgYpCF0/bb6/4wH74SnuZBKmXMLPeBhbHs/rK7laa/i/Uo+MdX3sHjA
   AKxtjczZ6MfTI5r2Fi5bpQdY136nFmOZbqSktUxAPKtqGwjScZBrSfWF4
   uecD2+4a/5m+Qln7g9S013VA3iGtbjZMEoxoQ7ISLknSN1M0NatvOfw4U
   Q==;
X-CSE-ConnectionGUID: +QXK+no+SdWWRGP+fu+ksA==
X-CSE-MsgGUID: APw6WJgVS5ScrbOFWpWDYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7259264"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7259264"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:43:57 -0800
X-CSE-ConnectionGUID: HQYMpJDJTDaDVs6AH6N9aQ==
X-CSE-MsgGUID: Dcku+qCLTX2M11pEevLFOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19840256"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 25 Dec 2026 10:43:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhAGe-000000002YT-2OmF;
	Fri, 25 Dec 2026 18:43:52 +0000
Date: Fri, 25 Dec 2026 19:43:45 +0100
From: kernel test robot <lkp@intel.com>
To: Andrey Zakharov <dedemorow@gmail.com>, linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: oe-kbuild-all@lists.linux.dev, yuezhang.mo@sony.com,
	exfat@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and
 names
Message-ID: <20261225193949.9WkZc7ng-lkp@intel.com>
References: <20261225130613.391157-1-dedemorow@gmail.com>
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
In-Reply-To: <20261225130613.391157-1-dedemorow@gmail.com>

Hi Andrey,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261221]
[also build test WARNING on linus/master v7.4]
[cannot apply to brauner-vfs/vfs.all v7.4 v7.4-rc7 v7.4-rc6]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Andrey-Zakharov/exfat-add-KUnit-tests-for-checksums-timestamps-and-names/20261225-160613
base:   next-20261221
patch link:    https://lore.kernel.org/r/20261225130613.391157-1-dedemorow%40gmail.com
patch subject: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and names
config: m68k-defconfig (https://download.01.org/0day-ci/archive/20261225/20261225193949.9WkZc7ng-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225193949.9WkZc7ng-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225193949.9WkZc7ng-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/exfat/exfat_test.c: In function 'exfat_nls_roundtrip_test':
>> fs/exfat/exfat_test.c:306:1: warning: the frame size of 1568 bytes is larger than 1280 bytes [-Wframe-larger-than=]
     306 | }
         | ^


vim +306 fs/exfat/exfat_test.c

   286	
   287	static void exfat_nls_roundtrip_test(struct kunit *test)
   288	{
   289		struct exfat_test_ctx *ctx = test->priv;
   290		static const char * const names[] = {
   291			"plain.txt", "Mixed Case",
   292			"\xc3\xa9t\xc3\xa9", "\xf0\x9f\x98\x80 smile",
   293			"\xe4\xb8\xad\xe6\x96\x87",
   294		};
   295		struct exfat_uni_name uni;
   296		unsigned char out[4 * MAX_NAME_LENGTH + 4];
   297		int i, lossy, ret;
   298	
   299		for (i = 0; i < ARRAY_SIZE(names); i++) {
   300			ret = exfat_test_to_utf16(ctx, names[i], strlen(names[i]), &uni, &lossy);
   301			KUNIT_ASSERT_GT(test, ret, 0);
   302			KUNIT_EXPECT_EQ_MSG(test, exfat_utf16_to_nls(ctx->sb, &uni, out, sizeof(out)),
   303					    (int)strlen(names[i]), "name %s", names[i]);
   304			KUNIT_EXPECT_STREQ(test, (char *)out, names[i]);
   305		}
 > 306	}
   307	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
