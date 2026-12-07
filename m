Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604703;
	b=v5xEgoaRJw7b8lAW7Z1wFj4OjCGsgpezzL+Sgsnl08cNixm2br6+4HK7Zpd+6n9AQfKs
	 U8KaQ4yp0tbuL1izAH/yMICgXvsGX3QZBFK6anI6AcitiAyzKeXkSt8XvBpIgb49fDgSG
	 N//l8K9yAvYWH5LkcG0OM8/+U0MfRvAMe35RE13addc0KCV4jyd9RrOLK+kn6crT7Wd7e
	 ZA9m72BQtx2KcLPahFP5LfdSwfyFKKgtZ6+bGKETxkQt8ZnKNtFpPGTYanFhjOelX5wMZ
	 OpPW1eAPFuIWnWHJpMjU1zoajpJes+K0Jeiwi63TklnSPwN+HoQ7/iTHWOVvvDv5kGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lGoijoPZ7Pn1SIYd4JOvfrdm5R/CLurKwQVxvZzmKrU=;
	b=ViJ/I73t07mL+hY3+6fdl26lDgsK+ch99JQEKW8ah4iy7/4Yycbw4S6lBdIdwBqRfzV3
	 F95I8ELTCS/cq8rFalJ8/sF4z5mCmR6SianNggjXVvUjC0NI/h1fBgIc4TglapErlKA76
	 HurvYeHtj/37v10tdbuytQXqmXdiDgHnFpPUm8ScJWV5CNSPL52TcHH9yzF/m+OUUx3zr
	 ucZ3UYIJ8p2pvOZeeYWbKgnsBHDsPo90FJNdcmjw9j9CHnFaDL95e4YfgGW0XK4kb3rau
	 4usv5iM1x2/dZXxWSFYGm6f6CBiqbxzb1fMLqB33VzKXwdmwM0ghO786pmprSOGLNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBLE0m76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AF5606A31F;
	Mon,  7 Dec 2026 00:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBLE0m76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8230E1F00A07;
	Mon,  7 Dec 2026 00:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796604703;
	bh=lGoijoPZ7Pn1SIYd4JOvfrdm5R/CLurKwQVxvZzmKrU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KBLE0m76i6txuWCymvaHXxK0cryEHrdhJ8r9+Q7t1oo5a589MyMFPtLAIzRyjXKwv
	 bOrP1DPLF90U1TYD1vawMYusIRrY0FtXfkMJyKoR9RRshAT8A7/JSpRZu98ODdVGPB
	 Hzr6Mcr5zPOTOgo/231zp4g6Y/0Ru0RB+4a+dAIywmjhgbPRKwL2HL03bm9KdGoiR1
	 bYKTm+U29q+TGXbs2QZRQ7qGUJK/pX0STJ0R9VtrNmRzEsriat6tck8gPX4BUH4N4o
	 de5unxLbYCUWi/dmSJFbua3IiwK9qzNGmjpra4VGFABge5QCK8TSSXg2/vzLmUgGg0
	 t/0MusADCeLrg==
Date: Mon, 7 Dec 2026 00:51:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: Radu Sabau <radu.sabau@analog.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, David Lechner <dlechner@baylibre.com>
Subject: Re: drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261207005135.7a51654e@jic23-hlaptop>
In-Reply-To: <20261203111302.ktkJAvh1-lkp@intel.com>
References: <20261203111302.ktkJAvh1-lkp@intel.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 03 Dec 2026 11:21:17 +0100
kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: 40850443aa1239f71fc65b870a0f0ecd54e42c9d iio: adc: ad4691: add initial driver for AD4691 family
> date:   6 months ago
> config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 40850443aa12 ("iio: adc: ad4691: add initial driver for AD4691 family")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203111302.ktkJAvh1-lkp@intel.com/
> 
> sparse warnings: (new ones prefixed by >>)
> >> drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer entry defined twice  
>    drivers/iio/adc/ad4691.c:758:9: sparse:   also defined here
> 
> vim +757 drivers/iio/adc/ad4691.c
> 
>    752	
>    753	static const struct of_device_id ad4691_of_match[] = {
>    754		{ .compatible = "adi,ad4691", .data = &ad4691_chip_info },
>    755		{ .compatible = "adi,ad4692", .data = &ad4692_chip_info },
>    756		{ .compatible = "adi,ad4693", .data = &ad4693_chip_info },
>  > 757		{ .compatible = "adi,ad4694", .data = &ad4694_chip_info },  
>    758		{ }

I've stared at this for a while and have no idea what sparse is on about...

>    759	};
>    760	MODULE_DEVICE_TABLE(of, ad4691_of_match);
>    761	
> 

