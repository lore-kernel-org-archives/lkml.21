Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228055;
	b=OVMOr+9NqLTfqpSZxTtYOooKfuJfIUF/1zKaU1w7lh/jeC7RfdbtkTAqG3QzruOp+d7y
	 S6Tr/vtCMZiMsiyarH9/TKKavrFl+1a0Ix2pRN466w2xXkY+/+kRn5ubzAExh+4OKLt87
	 ibdCvpRQi2sGWNyXr/Ibn3X1r5ZzTbz6tpTaiaeOh+RzeeZ6A2Zk8pFvwSy4qABcd36q7
	 iksvpCYKOAxhwZdWhUiMznH/G6eVbAaWO0zDreBqc5IF5dSKcpfG8og6mZXSqbiDH+e8O
	 UBYdUESFioXIT+oe3i/rHNH2q5JvamMXhWwz4pMoAr85A/x4XHUlNEhKyRQF6CeaW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=vbgXQy1yiEQJkmO2C3eAO8gLgL0ErX94m25huAkK4sI=;
	b=WmOSEmrSDU8xB1L/sMYH4jQwtTAMMLuh1wdVrh6ihOVvNgSg6qX2cqkNe8f50Vf+v1iY
	 tz2FMH6zuhFrrZjhADwYssjma1bcPlrBWSsE9pdGolDryjgAWQt3V8fzhSQYs2r5vtJUE
	 RM/GdoNVtSbwvFMpaL5xYaVWmjVVV7ac/HWwjBI/s1JS066kAzXkiXIW9rytTTkqaA0Fh
	 uxgBRELCm+T/tjOQY/WyKPGwaiVFoGtqADW1VyMw2+qYc+kCEHcHfrmV8L7cxrM0c16Qm
	 6zRI5vPlVGa8QNIqE/j1qkIgxhP04hAL+MSSGnYXfIXj0TLzmHeo3ETr633KshymlGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Y4l1JZVn;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2443606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2443606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Y4l1JZVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=vbgXQy1yiEQJkmO2C3eAO8gLgL0ErX94m25huAkK4sI=;
  b=Y4l1JZVnXEn2VAJbLS7Jilty1o3Nd3iI3bAD4gWD7rROy7PMMLCwSzKF
   CUSZ6s73IRCpN3oO0cF2Tp3JTKHlIHvBrCWPiGRzG+AoBp7zC2pYHzYmW
   cSkdq1A+TnDoBc/txCTPhgzZ9ltFbuzlt1s8djK0bOGtiBWmC2hoKMO8k
   I=;
X-CSE-ConnectionGUID: ZtpmIFHwThGrO6vVTNV+gQ==
X-CSE-MsgGUID: e1z5soPGQTOFyVBrBUGIzw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,127,1794870000"; 
   d="scan'208";a="311932124"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 20:47:25 +0100
Date: Fri, 25 Dec 2026 20:47:24 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Jack Yu <jack.yu@realtek.com>
cc: Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.de
Subject: sound/soc/codecs/rt1320-sdw.c:2612:2-32: opportunity for str_yes_no((
 c5c3 == 0xf2 && c5c8 == 0x03 )) (fwd)
Message-ID: <c12cc8ef-7bc0-9c1e-76f9-b64f8d5a3e4@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



---------- Forwarded message ----------
Date: Fri, 25 Dec 2026 18:31:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: sound/soc/codecs/rt1320-sdw.c:2612:2-32: opportunity for str_yes_no((
    c5c3 == 0xf2 && c5c8 == 0x03 ))

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jack Yu <jack.yu@realtek.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 3f7c5730351a8c7312c09fc56796e56540018ca6 ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
date:   2 weeks ago
:::::: branch date: 24 hours ago
:::::: commit date: 2 weeks ago
config: loongarch-randconfig-r2100-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225182909.Q4KmW7qb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3f7c5730351a ("ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261225182909.Q4KmW7qb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> sound/soc/codecs/rt1320-sdw.c:2612:2-32: opportunity for str_yes_no(( c5c3 == 0xf2 && c5c8 == 0x03 ))

vim +2612 sound/soc/codecs/rt1320-sdw.c

3f7c5730351a8c7 Jack Yu 2026-12-03  2602
3f7c5730351a8c7 Jack Yu 2026-12-03  2603  static void rt1320_dump_bypass_state(struct rt1320_sdw_priv *rt1320)
3f7c5730351a8c7 Jack Yu 2026-12-03  2604  {
3f7c5730351a8c7 Jack Yu 2026-12-03  2605  	unsigned int c5c3 = 0, c5c8 = 0;
3f7c5730351a8c7 Jack Yu 2026-12-03  2606
3f7c5730351a8c7 Jack Yu 2026-12-03  2607  	regmap_read(rt1320->regmap, 0xc5c3, &c5c3);
3f7c5730351a8c7 Jack Yu 2026-12-03  2608  	regmap_read(rt1320->regmap, 0xc5c8, &c5c8);
3f7c5730351a8c7 Jack Yu 2026-12-03  2609
3f7c5730351a8c7 Jack Yu 2026-12-03  2610  	dev_dbg(&rt1320->sdw_slave->dev, "%s: c5c3=0x%02x c5c8=0x%02x, DSP bypass: %s\n",
3f7c5730351a8c7 Jack Yu 2026-12-03  2611  		__func__, c5c3, c5c8,
3f7c5730351a8c7 Jack Yu 2026-12-03 @2612  		(c5c3 == 0xf2 && c5c8 == 0x03) ? "yes" : "no");
3f7c5730351a8c7 Jack Yu 2026-12-03  2613  }
3f7c5730351a8c7 Jack Yu 2026-12-03  2614

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
