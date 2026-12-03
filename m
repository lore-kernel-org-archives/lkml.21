Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299625;
	b=NEMO9u39DcBH6xi8G0TFeUXwtp4ar43sO7RrdAAo/pJEq5Rq3VuS+ntTKk/XmncpHZLP
	 zQd+Ezvq+qE1TJsju/JlHWfLic/Myc5UQ8cmExXmInTGajMfzCxe05aQDyHH/UC6LtMhP
	 lNC0ukh5leBkotyG2MDOsD2HcmdKHcWTUZ73MvJwxAe3EkNyjOkScBo5znT2GcetbhGgw
	 oVwGGXcAu5/sQboCsmXjwdt9LdmmsyiJeWo/M7FuwzHJXaPHg/yv8VvHmVuIVt+CHJpEu
	 RtTpc/HdxchBITqloXIOKDXWj/dwFWo05e6rCuxDk8gO0Z+l8JqqOAGr3A9atBcrJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299625;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qkaH2czVx3ciIaKTIDz6a9H1ToZtlSwCrWsr2bAx8jI=;
	b=UfPhxVKdk12ZytLiRXEoPG7bZH/U9+RgUrRVTor3yx7l+rnZKouHIUghW86jW5P0qk06
	 uhO3nQY7ifuHF0EWiMEEgzgUyUytRm4E/Ex/H0pR23r9WGjdu2YTbgWCleUc5qgSM83Dp
	 s/TexLfGNbX7dzmfZ3zT+JKR6hnFx3cnjRwZA1NlU999UrkCC7kWnGm6IwQe7gd/zzB5D
	 qMAyBaxtHRNpB3IRg84MnZhxPXjGq7soAS4R5FoVIvd208SsxnSx4+u63PnJ8LU3s9ddR
	 yeoXpB2QYtUjx5zRXlYgpx8HsHG1Z7+xe5N6L1vl/k7BdhFoGJqNrXO37mHZ2HovkkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rh43sXw8;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA8A606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA8A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rh43sXw8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299625; x=1827835625;
  h=date:from:to:cc:subject:message-id;
  bh=48Pw2VXD5pnJHwKTMW1SrWDbO+peVcsnTzZq3CHVIZU=;
  b=Rh43sXw8FFK36EdtBL7TPHkQe1+vW+XQRy/CjN708phIyVJ+QiGMhgHM
   nN1cEkcv30fNiYZYutoAbOgAJcXisSCIQ1AlTqZxF4ntRvezKTx9gU07g
   gVWfel0AHWJKY3YLAMz3dMQq0PBWjmkieuXIBwLMwwfZikXUEubAe+J6O
   cFXiwDkrzia28pSmysg890b1dLNW/8OzCCEXXX3EbrJtMwpaQKTRUc6ZO
   /MmbebdkcJ1rHJcF7H9PfLw6nkFNROLx3hBb082fiMowAzmvJy5LcPQz5
   NAw5gGeFGvxXBM/97euol9J29iu7Tz99rVVqE5g1mrl2LMj954tEkmAyv
   A==;
X-CSE-ConnectionGUID: lUpXfzkDRLK3RBwxuHUH+g==
X-CSE-MsgGUID: eyzbvQjrREWMmJySlPXUYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5988"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5988"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:07:03 -0800
X-CSE-ConnectionGUID: hRFOsYJvQCWBxVchBOIQJA==
X-CSE-MsgGUID: gTvCd9aJTkqsvHc8zr00bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14303495"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 04:07:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ5aV-000000003j4-0opJ;
	Thu, 03 Dec 2026 12:06:59 +0000
Date: Thu, 03 Dec 2026 13:06:57 +0100
From: kernel test robot <lkp@intel.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Subject: drivers/regulator/mt6316-regulator.c:329:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203130446.zIt70YtP-lkp@intel.com>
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
commit: a87a7b3530728fb7477a74c27fc27e060bf5684f regulator: Add support for MediaTek MT6316 SPMI PMIC Regulators
date:   1 year, 1 month ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203130446.zIt70YtP-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203130446.zIt70YtP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a87a7b353072 ("regulator: Add support for MediaTek MT6316 SPMI PMIC Regulators")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203130446.zIt70YtP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/regulator/mt6316-regulator.c:329:9: sparse: sparse: Initializer entry defined twice
   drivers/regulator/mt6316-regulator.c:330:9: sparse:   also defined here

vim +329 drivers/regulator/mt6316-regulator.c

   325	
   326	static const struct of_device_id mt6316_regulator_match[] = {
   327		{ .compatible = "mediatek,mt6316b-regulator", .data = (void *)MT6316_TYPE_2PHASE },
   328		{ .compatible = "mediatek,mt6316c-regulator", .data = (void *)MT6316_TYPE_3PHASE },
 > 329		{ .compatible = "mediatek,mt6316d-regulator", .data = (void *)MT6316_TYPE_4PHASE },
   330		{ /* sentinel */ }
   331	};
   332	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
