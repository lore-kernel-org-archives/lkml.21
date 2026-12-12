Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098522;
	b=uXr9LrybBTlio9OBRJQpCTDHBC2bjkWLdgeomFBo/NY5/6qadm/VJNeplqrX/M/oJxsY
	 u2e4x2zHLN72CPA96QNQRABsAplCVfQt61GEiTP9XOdonEIVJh347EX3n7+nUgBinBbtb
	 Fo74PyAZSXPsFlovp2QETpUnnwScs2/xF51St8Bj6w5TPk3fyiVnOqIp3IJTgDpgoFoGF
	 sBtX6oKSLc9hxwv8Oyg4zGLncpqWx7zMZu10TAKMDGzCOm+KXWheNJlIVkzUAXiCeMyTd
	 /CwdJI4pzMOU7Gb3DFei0Fdz7kWIH2Bulymx/g7JdiHeUbNburySqIBuh5PLxbjA8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
	b=vbasIHLTpano7jutCImGQth3443kxVHjQp1Q+YUN67HDTQS+0OKBJtf6arHHDHF+yBE/
	 0tuCtH7g5iHp9UGY1c5FFXaJE1GhENvYCYGp4sluoh6tqPe76mLosCOw+K38QFgEOvyH+
	 pNZ8A8+pLQMDqgrorAaOAWZurOFAq0/Gl3MtW5SlNM6YgtSZ/PAx+nnMZztjnqYevJ99+
	 dV++iS0xiZTEl+SQW2cgLrgNLLzpdoOUxP5+LV0DsWWO7o26K8Vgx+tEW8C1m/JqdywPG
	 v3+0EnXsHsWxqak9Yy+YaKGUCfmzJMbMvHaRIUp4hZBWxpT9TGo5JWThBq1BnjacWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA+goowf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C730F606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C730F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA+goowf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1449090f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098519; x=1797703319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
        b=QA+goowf/mfpdGb4UX3lPqjiE+goK3u1DU83xOeGL1oMi3ZEOZufmGyfetBlD9HYgy
         RYTWsqxUFLGEx0a/3Lo6DqBh/Yuyd3oVNrZd5DanxdRtsYDjbuAvFsGKalLMwn/TK9+D
         Dn89rqzXmkwNca5qAgUJGlJNVh4iVDqlz8tH4TQAtsE+P5KUI/A90kqeOq44CtRJ/zQd
         ow2fnM4J5gpo3/OJkd5KD8sSKsIOBdpx6FXmX9nuy4uEEnt7FqpxUVddyIHB5LMTKeZU
         hHeC0DsYNuq6PHoS12cpCHnuY4nnchS0K2bFxpP7WcL/BPzTCSCkSF8ayecQ7rpDyQ7J
         dHhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098519; x=1797703319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EROjRlK/DUzWsnb/Pyb+K+RWv8bTGLoBJmFORb5TFG8=;
        b=KoUGoiiUCpSURpE/bBqYwCBfRvZ20aLEC656IQgdodpLIZ7oglgMHruEaBSQjXEmU5
         jjg+5sQsLfFJ0gDFHT853foP9/sIymBd3TcHJag7cfdFYkPCLWd+RhY59/deYUATsNBH
         k2L1F7lfuVrwRVTnLyeR5/go+6HIdxFzRA+Q2XmZiSnaBQbCjUsSHI63whaq0Hlm4jov
         fWC4Ijl/2PjPZ+PCi1TgS+z+WnzZd7uyVPRZJcdpkgGLR3uFEHRKvJaUYD2qui6S8lw4
         SBuM3WTvEI5tzvdsrGkjQgM+sgAgx/D9D+E5UgXFnjAj+xPNXe+5oj5/El1FgYjVQcwA
         5NxQ==
X-Forwarded-Encrypted: i=1; AL+hErFBcSebSXOJ5/YDVjHIXdH60J/GbOVEN2lyhajFJe3uB0uvZJ66wB1d+Aer3XHVNvx1DiyDxI761uDrX7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGCGLYGOshIhhyJbg+dKndqnwf9UI49wxN8+c7rV2iAjurBFpX
	d0CU2swyPA/7awRcq0wHk7pRszXOElYKx1ZNDSZ1ZFO84JfE6vh119CJ4gg0rliN
X-Gm-Gg: AZFdTZd0A+YmwfO+t5cgk1h3EmnPLYC9U523n5VghKjP7Q0sfoKGCRzn2ok///B2YcE
	X/a34mbpCHa97ut7svK19k9/dTFuRR1cAWanBFr+Mu5mmEV+GTp3IfU3t0qwPPV3vTC04VHb8rW
	I6CYqnKFO3NUIIbM/keahemfAO53+e/NQ6CmKZEWZVS5tkGYA+LOstSMCEatbekRNLqEk2h8Eko
	t+AONB6+igeMY9R9RSnSrlRkkfRbnVF8TnVZEwRflHeBS9qnxfeqeYu7R3ocBmnQcrrcuHgXyqu
	PsracUHtATJgg1FY1x5LRr5vrtYlcxMHzUa0jQlfm3j7fPUX/fOusA7lN9W2HLB0OTsj8txNG9z
	WVkDnAagVxR6V7YKATD96yhDsFSri2j3fXiFSYRAGPRSW5JU2Q0wyzo7zp5cYNsWkIdPpueVlFJ
	dVEkdwG0ysF0u2lUMvosXxIhnGDd91wTB0vdX/H1SCBlIMcnUsHZQdrjUwo8b4NUnqgz3ROryJx
	TLPdPjKBUqf6telX2vDniniANf/BdnOlsnZzPyMesRPBKty0XpC+nGKxuuwtr3jFvQywwCWmHx1
	L5BiWirzwQCMgsokwi4e68LS7E/OCo8wPcTHDLtwnLCqwfWGwfk+14v7nO39lDUWsw==
X-Received: by 2002:a5d:5d01:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4e5587fe360mr2985346f8f.28.1797098518804;
        Sat, 12 Dec 2026 10:01:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm13815470f8f.11.2026.12.12.10.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:01:58 -0800 (PST)
Date: Sat, 12 Dec 2026 18:01:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Huacai Chen <chenhuacai@loongson.cn>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Jiaxun Yang
 <jiaxun.yang@flygoat.com>
Subject: Re: arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast
 truncates bits from constant value (3fffffffffff becomes ffffffff)
Message-ID: <20261212180156.178c1314@pumpkin>
In-Reply-To: <20261212164655.hx1jgMZU-lkp@intel.com>
References: <20261212164655.hx1jgMZU-lkp@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 16:50:37 +0100
kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   c7e6e95444f8ce006354c276220cbcf1948d086a
> commit: 3d9aba6618d115750729bba2d1f8af180bd7d3bd LoongArch: Adjust build infrastructure for 32BIT/64BIT
> date:   8 months ago
> config: loongarch-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212164655.hx1jgMZU-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 3d9aba6618d1 ("LoongArch: Adjust build infrastructure for 32BIT/64BIT")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261212164655.hx1jgMZU-lkp@intel.com/
> 
> sparse warnings: (new ones prefixed by >>)
>    arch/loongarch/kernel/time.c:41:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:54:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/kernel/time.c:57:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:74:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:87:24: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/kernel/time.c:89:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:102:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:117:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:141:9: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c:241:40: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
> >> arch/loongarch/kernel/time.c:72:33: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)  
>    arch/loongarch/kernel/time.c:100:18: sparse: sparse: cast truncates bits from constant value (3fffffffffff becomes ffffffff)

The problem is the definition of CSR_TCFG_VAL.
It is trying to generate the 64bit value ~3uLL (the bottom two bits are EN
and PERIODIC) and gets it wrong for 32bit.
(Not helped by trying to get asm code to see the correct value.)

ISTM that the value being written is always much less than 32 bits.
So CSR_TCFG_VAL (aka the mask for the value) can just be 32 bits.

David
 
>    arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, arch/loongarch/include/asm/cmpxchg.h, ...):
>    arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrrd_w'
>    arch/loongarch/include/asm/loongarch.h:1435:1: sparse: sparse: undefined identifier '__builtin_loongarch_csrwr_w'
>    arch/loongarch/kernel/time.c: note: in included file (through arch/loongarch/include/asm/loongarch.h, arch/loongarch/include/asm/cpu-info.h, arch/loongarch/include/asm/cpu-features.h, ...):
>    ../lib/gcc/loongarch64-linux/16.2.0/include/larchintrin.h:110:10: sparse: sparse: undefined identifier '__builtin_loongarch_cpucfg'
> 
> vim +72 arch/loongarch/kernel/time.c
> 
> 628c3bb40e9a8c Huacai Chen 2022-05-31  63  
> d43f37b73468c1 Bibo Mao    2023-11-21  64  static int constant_set_state_periodic(struct clock_event_device *evt)
> 628c3bb40e9a8c Huacai Chen 2022-05-31  65  {
> 628c3bb40e9a8c Huacai Chen 2022-05-31  66  	unsigned long timer_config;
> ced7814d3a5c22 Huacai Chen 2025-12-08  67  	u64 period = const_clock_freq;
> 628c3bb40e9a8c Huacai Chen 2022-05-31  68  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  69  	raw_spin_lock(&state_lock);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  70  
> ced7814d3a5c22 Huacai Chen 2025-12-08  71  	do_div(period, HZ);
> d43f37b73468c1 Bibo Mao    2023-11-21 @72  	timer_config = period & CSR_TCFG_VAL;
> d43f37b73468c1 Bibo Mao    2023-11-21  73  	timer_config |= (CSR_TCFG_PERIOD | CSR_TCFG_EN);
> 81f5d15c48c441 Huacai Chen 2025-12-06  74  	csr_write(timer_config, LOONGARCH_CSR_TCFG);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  75  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  76  	raw_spin_unlock(&state_lock);
> 628c3bb40e9a8c Huacai Chen 2022-05-31  77  
> 628c3bb40e9a8c Huacai Chen 2022-05-31  78  	return 0;
> 628c3bb40e9a8c Huacai Chen 2022-05-31  79  }
> 628c3bb40e9a8c Huacai Chen 2022-05-31  80  
> 
> :::::: The code at line 72 was first introduced by commit
> :::::: d43f37b73468c172bc89ac4824a1511b411f0778 LoongArch: Implement constant timer shutdown interface
> 
> :::::: TO: Bibo Mao <maobibo@loongson.cn>
> :::::: CC: Huacai Chen <chenhuacai@loongson.cn>
> 

