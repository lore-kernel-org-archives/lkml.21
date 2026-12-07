Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638870;
	b=aOA/CiEqQDxNbnErIbkBTV2icespmG/18aDLjiHoSKM9BihzVt1XE8UpVCqARNeBIU0T
	 2gQNFRo5zNmnM1mjtvtz/maDQ8vHw9IIhI+u2LYARI2NgwmyrLhusxrvca9Xi72Qmefzd
	 qdkXuDBXktgC/sZnSnSrLbhSOYPIuZmA9TRKJKbjR1W9D7t7cmEKxXDiVwCfdBg8JM0hZ
	 /77zMqfMzVlbhHU+0T1792EvnfOQd3d6eEmZp0jjCOk3wF6NGSh1CVvWT14s+12GCBc6P
	 nSDrUFxLIJohj4D4eZtN5sNllTtg3/Blv/RbxfY50/wNslhpGK6RohjcPsrm1KfVfyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zpd610zv8Nko+N38gmEKyPCLhfGhkz6kVkBWhj50XBo=;
	b=llSZRARfi1Mq6Olf3SUlUURkS2lud+W8iCBFDJN7Jp0XT6hkZDxFUFtlGsXZD809yfSZ
	 m55Cv8z8V/kv2bqU3UOj8P90TCA//lCAD99GAz2G2E9C4y0F7MTSmsY64n1g1V7btmS2q
	 DPFARmAkwNTJIlnRnuK3LhCGKDxXSLbMtUw2l/KrfuFEk03Y/XbFMiFaFGPGzhNq1BFcb
	 SwemswJx6hBrXrAC29yJ27Fl5M4XN07jOl60+1mTSH4wISattTLG1D5Nu1I12Fn5v8z8S
	 ryRJAvRwLmLB7JnjT2JgisyLOxMOJ18bs2YGKKxsdIEXxeVvsCWcROMIKJhQoqHwiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL3oEOPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BC644606A32F;
	Mon,  7 Dec 2026 10:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL3oEOPY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E2191F00936;
	Mon,  7 Dec 2026 10:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638870;
	bh=Zpd610zv8Nko+N38gmEKyPCLhfGhkz6kVkBWhj50XBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UL3oEOPY+pz6IB5Yo9TgNyox1W0zns1ueUv4jNjUwEO06cYqlavobEUTpW4eJMJlb
	 3YRPeVCWzr9Hu+7H+G9V+ymFHUUhR9M3nzhGuCtSfziLD6xfQnRgBuzjLiREScSjKv
	 51Gg2CVPigQ5TaECJ9xytC6pS4KYCRacCRvW6IECIckgHm95sOKazy+7hbeHysmRgn
	 F8ynM2kc5figSrR3tCDVvEWecp8O9+rgoksqt5d1t6JxX4OeRIPA9jU0CL3kpWXfyN
	 WWehROF7mn6KQlAHl9EyEmBLbYhU4genNaHhdW8hNlBRleb6gLPIFtiSiyj5QmMTz3
	 36vJwDTiqP4mg==
Date: Mon, 7 Dec 2026 11:21:06 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type in
 initializer (different base types)
Message-ID: <zxdb7mamgqb5jx6zf23oz4sibtalcs4pj3pz4og6ndcs3qtuxl@xghbhymlpp6e>
References: <20261205085222.ng09iXZK-lkp@intel.com>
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
In-Reply-To: <20261205085222.ng09iXZK-lkp@intel.com>

On Sun, Dec 06, 2026 at 12:28:38PM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
> commit: 6a7b4134fb7ad56c62dcce032607eda51f2ced24 nvmem: protect nvmem_device::ops with SRCU
> date:   9 weeks ago
> config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/config)
> compiler: sparc-linux-gcc (GCC) 14.4.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085222.ng09iXZK-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 6a7b4134fb7a ("nvmem: protect nvmem_device::ops with SRCU")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261205085222.ng09iXZK-lkp@intel.com/
> 
> sparse warnings: (new ones prefixed by >>)
> >> drivers/nvmem/core.c:1061:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
>    drivers/nvmem/core.c:1061:15: sparse:     expected void *__tmp
>    drivers/nvmem/core.c:1061:15: sparse:     got struct nvmem_operations *
>    drivers/nvmem/core.c:1084:15: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct nvmem_operations * @@
>    drivers/nvmem/core.c:1084:15: sparse:     expected void *__tmp
>    drivers/nvmem/core.c:1084:15: sparse:     got struct nvmem_operations *
> 
> vim +1061 drivers/nvmem/core.c
> 
>   1047	
>   1048		blocking_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
>   1049	
>   1050		return nvmem;
>   1051	
>   1052	#ifdef CONFIG_NVMEM_SYSFS
>   1053	err_destroy_layout:
>   1054		nvmem_destroy_layout(nvmem);
>   1055	#endif
>   1056	err_remove_dev:
>   1057		device_del(&nvmem->dev);
>   1058	err_remove_compat:
>   1059		nvmem_sysfs_remove_compat(nvmem);
>   1060	err_put_device:
> > 1061		ops = rcu_replace_pointer(nvmem->ops, NULL, true);
>   1062		synchronize_srcu(&nvmem->srcu);
>   1063		put_device(&nvmem->dev);
>   1064		kfree(ops);
>   1065	
>   1066		return ERR_PTR(rval);
>   1067	}
>   1068	EXPORT_SYMBOL_GPL(nvmem_register);
>   1069	
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

This is a false-positive in sparse like all the other revent reports about
rcu_replace_pointer().

Thanks,
Bartosz
