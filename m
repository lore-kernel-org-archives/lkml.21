Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287617;
	b=HGhJa7s4jK0z+HnE8GZLCMhCjO1C7/4iPWMQMY/UHp7mI7JkF6vGM9Qw9Bl5WYww3oIv
	 vvMTce3Thkt6eqkeuvIIeaz7i0FuOmcSfWy1ZQjtUIDMS/RVxy4jpp/30ZuDheDrc2Zgh
	 CVMPbUsPUWLGXA6FHHgocTlwNDmUt5IfcF4Xj0tx16Zdi2VtKlyt3cAEKsuTfmRuGu8uh
	 Dfm/MZXlXYn23MOcO3rZNh9jaMnxz25s5QTn14AsWLxtPUNfnQbVksKVY1sjNsp9qh0o+
	 jIukmBIgooNuF28+FAWctI5H0DnXsMDJ2Xir7PLsQxkhHQodN1ibqRDMdCg7JjTg3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cu+1AXG2RPdL0XAq+3Qm4f3CFMfOnfLBxBfaJpFZo8o=;
	b=rc5YzekYZKdrPIZuQR2cRaWrHeux1TS73htr/zEMaKoWuqdbMExBndQQLz287ToVKhZs
	 6a8/HY7TRHnTGSU5NhdKiK2lN37LkoKDoMs9Sa+LBy5h62IKww/FCN6bf/xWRAz+HLn6x
	 bSmlcS1p9OgXt2+boeUofdd7BKwZWbVM3zjpejGXUk2JUEtUuL/sxbvI/K+DCxytqxVUu
	 y+sYVwf1T1zZCX1cVNfeX9/vC/+CzH185mNmGo+TVaqzosxPr+hXl1nOpeyksrUGWN6/e
	 jVvPHGOXhvYpKCR3a9Aa2HLy0opMcgI0v/Zor/dmOWJueICo18QbODpufvmYFCAaOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MEeC5U8Y;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D16606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D16606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MEeC5U8Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287617; x=1827823617;
  h=date:from:to:cc:subject:message-id;
  bh=Cu+1AXG2RPdL0XAq+3Qm4f3CFMfOnfLBxBfaJpFZo8o=;
  b=MEeC5U8Y0bDi+Jq9eWXAs2h5qF+23OeEuLopcSTOpGcpVCAIxiTi6yHb
   MuULkWbOtwyW8FZjeYT+UEQUbGTJc8PAdEST7tIaEkzfcwOZ8D5LVJSqe
   AulU7tdrfhFURRRECFwaqN93qA3xif2eboA02+Dmt7+cwWV2FLdMrTVIu
   aSWmpsChCfVM68MvbO2WTVp+iy0DHO5PsWGK6k8HzXW50Ps0MTndsvyMD
   AU5sHlu0ORstD6bX9STjNqRFuRL2myc0v5RAoh1MsfhI2Oh4Hb2ELjnf1
   u4ERsEnppIS/9f20ih0V/6+wAMFFp/db1jqAwGQR9ShDlbjt5x+ULj4Kk
   Q==;
X-CSE-ConnectionGUID: 8HIgy0K1SJKaylA76MsWOg==
X-CSE-MsgGUID: Q8p4hG1cTCCh0OQ4uSGyQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234337"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234337"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:46:55 -0800
X-CSE-ConnectionGUID: zXPeXIMjQ1u2e5+Uk6IsOA==
X-CSE-MsgGUID: iIAW8GnWTJGP3kLHM4aOzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13685638"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 00:46:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2So-000000003da-1FlU;
	Thu, 03 Dec 2026 08:46:50 +0000
Date: Thu, 03 Dec 2026 09:46:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jiri Kosina <jikos@kernel.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>
Subject: drivers/hid/hid-lenovo-go.c:295:18: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203094116.08YPBFog-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d69ccfcbc9551988190895bc125a8bf709aa5931 HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver
date:   9 months ago
config: parisc-randconfig-r2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094116.08YPBFog-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094116.08YPBFog-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094116.08YPBFog-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-lenovo-go.c:295:18: sparse: sparse: Initializer entry defined twice
   drivers/hid/hid-lenovo-go.c:295:18: sparse:   also defined here

vim +295 drivers/hid/hid-lenovo-go.c

   280	
   281	static int mcu_property_out(struct hid_device *hdev, u8 id, u8 command,
   282				    u8 index, enum dev_type device, u8 *data, size_t len)
   283	{
   284		unsigned char *dmabuf __free(kfree) = NULL;
   285		u8 header[] = { GO_OUTPUT_REPORT_ID, id, command, index, device };
   286		size_t header_size = ARRAY_SIZE(header);
   287		int timeout = 50;
   288		int ret;
   289	
   290		if (header_size + len > GO_PACKET_SIZE)
   291			return -EINVAL;
   292	
   293		guard(mutex)(&drvdata.cfg_mutex);
   294		/* We can't use a devm_alloc reusable buffer without side effects during suspend */
 > 295		dmabuf = kzalloc(GO_PACKET_SIZE, GFP_KERNEL);
   296		if (!dmabuf)
   297			return -ENOMEM;
   298	
   299		memcpy(dmabuf, header, header_size);
   300		memcpy(dmabuf + header_size, data, len);
   301	
   302		dev_dbg(&hdev->dev, "Send data as raw output report: [%*ph]\n",
   303			GO_PACKET_SIZE, dmabuf);
   304	
   305		ret = hid_hw_output_report(hdev, dmabuf, GO_PACKET_SIZE);
   306		if (ret < 0)
   307			return ret;
   308	
   309		ret = ret == GO_PACKET_SIZE ? 0 : -EINVAL;
   310		if (ret)
   311			return ret;
   312	
   313		ret = wait_for_completion_interruptible_timeout(&drvdata.send_cmd_complete,
   314								msecs_to_jiffies(timeout));
   315	
   316		if (ret == 0) /* timeout occurred */
   317			ret = -EBUSY;
   318	
   319		reinit_completion(&drvdata.send_cmd_complete);
   320		return 0;
   321	}
   322	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
