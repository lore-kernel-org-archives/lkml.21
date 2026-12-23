Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798041025;
	b=GMXfAMbbWtfY39Djfpy2YaHtYesn4fq51WLOws75jn4kOnbbyIRZv9IYYd1COiYIoliQ
	 wH9rAmTlPTBqEQxVlM6Z0PomOvjLBuaYureIKSeZOVJ0zayJM/8XqmHw92DIjt2GJsLQP
	 ae+Jp9+JMJ2FVMTb4VitEvDnessdVoABTeselYBe36fa14fASzI7Vdd/Il+8D8ydypc8q
	 z/cOZqXt4HdfhPl0/0iQIfl3zJrVrN+Aq5O7MIqGEgg/xSCL3pMC5YM4JrZW/7PRX5hA2
	 ObcIYc7FkogB/wBAcLhye1wgDn6gpN94IR2Yg5y4p3qHB236DLbKBUKcgrAf4y7FVGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041025;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JMbMsl9dmy2lP6lP2TOpeUw3yic0b5VAHDNxyYcdvYc=;
	b=ifcuy5rLSwm+WI6Zw9ov0pAY7HMkcUAtcrwANpURDEDi6et8m9FBwXFkKW6ZsEtQm9DL
	 vgQXHNuJO/6nEbjnfmJz7M31If57/kdU/h6iYTnRjLOVzB0dsbTCzlj9nsBEQxMuX2nbU
	 Dm9Wmxb1OSCFc3X025ecANeKyvXNex4furrl0pv21HuKbBcnK32YPjfjvABeghHNRoNZ8
	 p4TdJ7GNyP86JwZ5WipcQT/3967bLFL5LZ62ox3JmFnUCIuYJWDxgsL4VZbuU5j9Q04NQ
	 9sZRWEyBcyaDY7QnoxqloXrBHorG0ELj4CjUyHPU7mZbq/W6+RxgCxL0tSMpDhwowLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Llq2SvIF;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="fD/c7iGA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EAF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Llq2SvIF;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fD/c7iGA
ARC-Seal: i=1; a=rsa-sha256; t=1798041011; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=q1p3aN8Jqa11/UrFaeUxcPtU26itb/yk7IkFf4yabXJes2cBlGJ8dzneDYaWkLVYTO
    NxWK/ixGGA57TBZtn2zJ0sBeqD7Tekhg+C/kLVS7o6GG9gWoJrW6mrqT/L5gIO7d2xm2
    eNIP8RcGPjqgcquY9F6HvhPZpss03MMot9X9AVFeedweb3aOVIwcQvlFqxBBPeyqWrQa
    kjrSmhJ9xe6uub5vBT1nuTInXYlImdzvxC/v9aUqShQYM/l40VSXJBSGeHa7gJb4Qqpx
    JIe4edFOizrEveRPR3fSgTLYKxT/p9F35WJckaLWkcq0pN23Lg7ytx9EtqdwZzF58PYp
    dNsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798041011;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=JMbMsl9dmy2lP6lP2TOpeUw3yic0b5VAHDNxyYcdvYc=;
    b=WRoyHYGlCX5BYfaFAcjz36qII1dU6ky8TttUfRtu1fSTlVmfgTdGqoIpvHvMxzoVo4
    t6rUovMob+5nufk94WSlNpSTraQeW/x8L7tYMaqwDoqLnHKUutJrQhUzNfpxnFnbEHW0
    YsViDt4uYZVl6eZpBxHW8+YCFnMbU1+XhSB6NIR+KxG7fhQ6TKiJnaf3qInHZtLRdikK
    M584zFVgRMG7lSJw0stvO04M8waGOq6BFMIRcp0df0bp5TBLP6FXZp4hyl5AV4GBzEf/
    Yc0NaFiZae7M5+9HuCDjyw1pq6N7PJ41g7KisnSPjdkjF9EixxrHoz4PShPbGoU5AHO3
    umUA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798041011;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=JMbMsl9dmy2lP6lP2TOpeUw3yic0b5VAHDNxyYcdvYc=;
    b=Llq2SvIFHGCLb7YHjHh2OJbAkfkw+jFFyRw225XTQHM68xe/mWQbCXdCumP3Mtf4Sz
    YFamVN5OKi0Dvg0lAHezUb2tYsdBoNluKFbv6Yy+I6+pAOiieqOVwr7QekNY91vz51Js
    /FrSTmR0wYE+otzlmiC/NR7DW6A6ebRq3ic5DXUlyjYs7Y0C70ybfPQcWMHWez7GxL/z
    sOQIkaiunzRddEyFl1H2/bCPRVmjiaz5IefexeXS82On3F0yZGAorM1+NpX9dxjf3UTX
    m1dNFrzQg2AZVXpxeucqt8oLjDJ6bqc4LE5iHKgrjuU9SW6TNGfFOuLPRl1NKMAyIq9E
    fucQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798041011;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=JMbMsl9dmy2lP6lP2TOpeUw3yic0b5VAHDNxyYcdvYc=;
    b=fD/c7iGA86Mg1kjtz+zYC36ABEKJfi43SupwMx7hrWjJ24qsCoKZm62WPw62e550+H
    A2KOBaqlwQXmSn2IZzDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tRkI16oOSW1Ti/f4Kp38="
Received: from [192.168.20.111]
    by smtp.strato.de (RZmta 55.6.9 DYNA|AUTH)
    with ESMTPSA id K2124d2BNFoB7xi
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 23 Dec 2026 16:50:11 +0100 (CET)
Message-ID: <170a17b1-b1d3-43f4-a401-71bb79d94917@hartkopp.net>
Date: Wed, 23 Dec 2026 16:50:05 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: sound/hda/controllers/intel.c:104:12: warning: 'index' defined
 but not used
To: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Takashi Iwai <tiwai@suse.de>
References: <20261223141343.ctYqiRIq-lkp@intel.com>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261223141343.ctYqiRIq-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi test robot,

this is a false positive and not caused by the reported commit.

The root cause is the first error in the log:

   arch/loongarch/include/asm/percpu.h:20:4: error: #error compiler support
   for the model attribute is necessary when a recent assembler is used

The config uses GCC 12.5.0 with binutils 2.44. GCC 12.5.0 does not support
the 'model' attribute, and this combination is intentionally unsupported,
see the comment in arch/loongarch/Makefile. The static assertion error and
the unused 'index' warning are only follow-up errors.

The config has SND_PCI=n, so intel.c was simply not built before this 
commit,
which now allows SND_HDA_INTEL without SND_PCI as intended. cix-ipbloq.c in
the same directory is enabled with and without this commit and hits the same
#error when the attribute is missing.

A test build with GCC 13.3 and the provided config (after olddefconfig)
compiles sound/hda/controllers/ without warnings (AI-assisted test build).

Please use GCC >= 13 or older binutils for loongarch module builds.

Best regards,
Oliver

On 23.12.26 14:22, kernel test robot wrote:
> Hi Oliver,
> 
> First bad commit (maybe != root cause):
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   204d9a62039b78714199e4e77b03d07618af1f3e
> commit: 1516134cb65526aba5319bb446c296fc8a192f84 ALSA: hda: fix Kconfig dependency of HD Audio PCI
> date:   7 months ago
> config: loongarch-randconfig-r2304-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223141343.ctYqiRIq-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 12.5.0
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223141343.ctYqiRIq-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 1516134cb655 ("ALSA: hda: fix Kconfig dependency of HD Audio PCI")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261223141343.ctYqiRIq-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
>     In file included from include/linux/irqflags.h:19,
>                      from include/linux/spinlock.h:59,
>                      from include/linux/sched.h:37,
>                      from include/linux/delay.h:13,
>                      from sound/hda/controllers/intel.c:23:
>     arch/loongarch/include/asm/percpu.h:20:4: error: #error compiler support for the model attribute is necessary when a recent assembler is used
>        20 | #  error compiler support for the model attribute is necessary when a recent assembler is used
>           |    ^~~~~
>     In file included from include/asm-generic/div64.h:27,
>                      from ./arch/loongarch/include/generated/asm/div64.h:1,
>                      from include/linux/math.h:6,
>                      from include/linux/delay.h:12:
>     include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
>       200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
>           |                                                                                  ^
>     include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
>       205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
>           |                                 ^~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/array_size.h:11:59: note: in expansion of macro '__must_be_array'
>        11 | #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]) + __must_be_array(arr))
>           |                                                           ^~~~~~~~~~~~~~~
>     include/linux/moduleparam.h:544:20: note: in expansion of macro 'ARRAY_SIZE'
>       544 |         = { .max = ARRAY_SIZE(array), .num = nump,                      \
>           |                    ^~~~~~~~~~
>     include/linux/moduleparam.h:528:9: note: in expansion of macro 'module_param_array_named'
>       528 |         module_param_array_named(name, name, type, nump, perm)
>           |         ^~~~~~~~~~~~~~~~~~~~~~~~
>     sound/hda/controllers/intel.c:125:1: note: in expansion of macro 'module_param_array'
>       125 | module_param_array(index, int, NULL, 0444);
>           | ^~~~~~~~~~~~~~~~~~
>>> sound/hda/controllers/intel.c:104:12: warning: 'index' defined but not used [-Wunused-variable]
>       104 | static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
>           |            ^~~~~
> 
> 
> vim +/index +104 sound/hda/controllers/intel.c
> 
> 33124929a23c5b5 sound/pci/hda/hda_intel.c Takashi Iwai      2014-06-26  102
> ^1da177e4c3f415 sound/pci/hda/hda_intel.c Linus Torvalds    2005-04-16  103
> 5aba4f8ec72b2b8 sound/pci/hda/hda_intel.c Takashi Iwai      2008-01-07 @104  static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
> 5aba4f8ec72b2b8 sound/pci/hda/hda_intel.c Takashi Iwai      2008-01-07  105  static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
> a67ff6a54095e27 sound/pci/hda/hda_intel.c Rusty Russell     2011-12-15  106  static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;
> 5aba4f8ec72b2b8 sound/pci/hda/hda_intel.c Takashi Iwai      2008-01-07  107  static char *model[SNDRV_CARDS];
> 1dac6695c683c66 sound/pci/hda/hda_intel.c Takashi Iwai      2012-09-13  108  static int position_fix[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] = -1};
> 5c0d7bc103dd1ae sound/pci/hda/hda_intel.c Takashi Iwai      2008-06-10  109  static int bdl_pos_adj[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] = -1};
> 5aba4f8ec72b2b8 sound/pci/hda/hda_intel.c Takashi Iwai      2008-01-07  110  static int probe_mask[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] = -1};
> d4d9cd0338892e7 sound/pci/hda/hda_intel.c Takashi Iwai      2008-12-19  111  static int probe_only[SNDRV_CARDS];
> 26a6cb6cca225f6 sound/pci/hda/hda_intel.c David Henningsson 2012-10-09  112  static int jackpoll_ms[SNDRV_CARDS];
> 41438f1314b0f6f sound/pci/hda/hda_intel.c Takashi Iwai      2017-01-12  113  static int single_cmd = -1;
> 71623855e20c3fe sound/pci/hda/hda_intel.c Takashi Iwai      2009-09-28  114  static int enable_msi = -1;
> 4ea6fbc8eb23c3a sound/pci/hda/hda_intel.c Takashi Iwai      2009-06-17  115  #ifdef CONFIG_SND_HDA_PATCH_LOADER
> 4ea6fbc8eb23c3a sound/pci/hda/hda_intel.c Takashi Iwai      2009-06-17  116  static char *patch[SNDRV_CARDS];
> 4ea6fbc8eb23c3a sound/pci/hda/hda_intel.c Takashi Iwai      2009-06-17  117  #endif
> 2dca0bba70ce3c2 sound/pci/hda/hda_intel.c Jaroslav Kysela   2009-11-13  118  #ifdef CONFIG_SND_HDA_INPUT_BEEP
> 0920c9b4c4d8960 sound/pci/hda/hda_intel.c Takashi Iwai      2012-07-03  119  static bool beep_mode[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] =
> 2dca0bba70ce3c2 sound/pci/hda/hda_intel.c Jaroslav Kysela   2009-11-13  120  					CONFIG_SND_HDA_INPUT_BEEP_MODE};
> 2dca0bba70ce3c2 sound/pci/hda/hda_intel.c Jaroslav Kysela   2009-11-13  121  #endif
> 7fba6aea4472f01 sound/pci/hda/hda_intel.c Takashi Iwai      2020-01-09  122  static bool dmic_detect = 1;
> d045bceff5a904b sound/pci/hda/hda_intel.c Jaroslav Kysela   2023-02-02  123  static bool ctl_dev_id = IS_ENABLED(CONFIG_SND_HDA_CTL_DEV_ID) ? 1 : 0;
> ^1da177e4c3f415 sound/pci/hda/hda_intel.c Linus Torvalds    2005-04-16  124
> 
> :::::: The code at line 104 was first introduced by commit
> :::::: 5aba4f8ec72b2b880c694b5ce58e67be508f7b7a [ALSA] hda-intel - Support multiple devices
> 
> :::::: TO: Takashi Iwai <tiwai@suse.de>
> :::::: CC: Jaroslav Kysela <perex@perex.cz>
> 

