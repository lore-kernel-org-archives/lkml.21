Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367454;
	b=aAuLAzz/JwjL+BiuD79wZIgDWHBia3xmAgz6RZpZtIOJU6lCleMB2mIue4e2MTQJVjnS
	 lVAowTDEoD+LuxV9mZwjpDGG3V7DInb3xBI4wBw8J+8mUHPy463cWtCG0WSb/bFDQjiL9
	 24BP7bArxtx3u5rMYLXHAPd1rjKGiduq03rlNsxyg+YAkDZZJi/TIjDPl97B4YWtQl6Q2
	 7YzmjB+NiXOvcIQjGPuY00ukxL+0myaUkuiQHlQzXhAR4IYGUj9iZPso6ykmZpK+nsLx4
	 M+iz5WmRGK8hEF6IopKbkH0CA0xVAt8e6en9gZrgURRwWPkmHvYhaSJJWBGPuWmdakQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=aqqIDJchT6kd46y1g51bjkRY0DIAI9VYphyBep7V0Co=;
	b=xITlcmWjnaT9LBFW0IEsWXHAIwWt0JPnFx1oFCMEeUiJbJzPND057tNDmoeWUjT2KL4W
	 NjQF+VscPBlDrNXpyMNds9LiUwCpGbPr+SpPDn4Jx+pYf6O7wSwPRfIU8JDxsycaOVHtb
	 dnR+Khw6EbPwJF1zCMOWQ0byhZv8S1Lxn9EVI4MgtiXzkMn+A/tjhKA2jkHJotWzfPlfC
	 VYURBrO/5Zkn54kRuBEiSmrCUIeM1NmGQ3a1mSc1deuNxj4mnYzCLPEqx6bG0oqfWXYnp
	 4BPSA20LIEqBDbvG06b9GMpTAJUjbOFurzWUpA1E+2P4X54PooIx72frqwc/lhiRKtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QlMb/oMf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653DD606A31D;
	Tue, 15 Dec 2026 20:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlMb/oMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0AD1F01564;
	Tue, 15 Dec 2026 20:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367454;
	bh=aqqIDJchT6kd46y1g51bjkRY0DIAI9VYphyBep7V0Co=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QlMb/oMfSQi7GxN5pg6H2g0AT20c11J5qROPI3fEMdIEmv5RFk+vOMpvPG2wKa8Z8
	 3pjyzjHFDk0sfoIp4q43DPNbtZRAAnAFlDPFx0Bomb+ZqZvLbWU2wcNjkHwory9pLy
	 Mv2i9XH/ruL5rf9TUelfdHQOUXKL8+iyMRfjkyVHjXqikomXV/atA46V5nhLzOc0rr
	 icpinCW9x2SKwEx8m0ddmZcY02YvJn9aANNWW6nqTFrQOkqb2xJ7nlPUFYO/jMnBlG
	 yqixb03YwIV6z6L4RWfi7BDdos4Yg6EvbdC+UncL4SFa495xngqK2EVaY+aHIm9/3z
	 mKULzjIlGNKow==
From: Thomas Gleixner <tglx@kernel.org>
To: kernel test robot <lkp@intel.com>, Keith Busch <kbusch@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, x86@kernel.org
Subject: Re: [tip:irq/msi 2/6] ERROR: modpost: vmlinux: local symbol
 'disable_irq_noflush' was exported
In-Reply-To: <20261215183127.63T04MIX-lkp@intel.com>
References: <20261215183127.63T04MIX-lkp@intel.com>
Date: Tue, 15 Dec 2026 21:44:10 +0100
Message-ID: <87v74ue0kl.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 15 2026 at 18:38, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/msi
> head:   fd2c105d0347f2f06959123106160d25929a9289
> commit: ed1f25c00cf94252e7d9770fd2aec410a1c038d8 [2/6] genirq: Add disable_irq_noflush()
> config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215183127.63T04MIX-lkp@intel.com/config)
> compiler: loongarch64-linux-gcc (GCC) 16.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215183127.63T04MIX-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215183127.63T04MIX-lkp@intel.com/

There is nothing to fix. The commit is correct and this loongarch build
is completely broken. The new symbol is not the only one which is
flagged as 'local' despite being a global one:

> ERROR: modpost: vmlinux: local symbol 'rt_mutex_base_init' was exported
...
>>> ERROR: modpost: vmlinux: local symbol 'disable_irq_noflush' was exported

More than 200 of those ...
