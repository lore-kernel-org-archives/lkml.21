Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128311;
	b=fo1Ps18wXRhD2HVu4L2Oxp0Ra1FZR7tLV1F5++a6bt2KOK9WZ86cv3nS+zUw9BIpydNw
	 a2Bf9NGY/0pxQbiFgoTyKgHDzC83uOLyIWgGIhMSN6i3+K65jxf0Cc3JIrvqkFl1/gBhT
	 2/kvY09K8i0i1txZIb5d5RedvC2Z28FexfUH8MCrZf7QfKM84tcNCwqe2CVd0su5iqZ5u
	 TLoRCXsIbQ7+DuUwz0AW+Ajr0apOfwqRLe37EI9QJ5tL05LfNRdgViQlQX5ETDmGKgBtz
	 jhvZvIB39u0NasgrOGU0kWFABtyxxRbYLmiL570UaopZlUvhZ5ErFNK4Za+vi57Yiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128311;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VcGl3au2n5RcKC1hgK4XU2gQ/T9arfJ0kNASXAuWhNo=;
	b=JjmFXtcrHu4RAiYv8/oIfKvwB3LK2yS9vSHnEHC230M1XI+qDchj+UrApvsF4Fx5uq0y
	 7Eqz8WQE327FV5F85JA/7eXweOSY7lQPok9O4u2tMfP8xz4WN8WTuJ4vwjqz+xzl1wdfw
	 +4JNQQ0xp6YxgSZiwG7I6gx/o0TxKK56KQyCXl6qUcXByVwPr5ep1vzTKms1Z6sK7ylI+
	 QN3BFv5SF7VGwMHi9hUkunW7AEnP+lJ/TYZFQYuq+C67vmOinhPgH2DQJJsfJ2p6dzqOw
	 tPApmyCIKwcxCOvp5KN/OuqOVrkN+ocuhN89nosJEOdqOMxwDthno2JFfPBFQ8zU8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SciRQ7Nt;
	arc=none smtp.remote-ip=95.215.58.231
Received: from out-231.mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D7B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SciRQ7Nt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+EJ03qQ/Az+7iHvyR4yk1yrovmPCqv1J9fvwztflXsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798128308; v=1; x=1798733108;
 b=SciRQ7NtwQxjxyxAVgTpmydSWllG7hpzJV0reJTJpiuUr6Gb6I6mcY7aTpGXr1WV1h1AyZaS
 acDzz/tFr2c9asP7AjnB+IIaF0SYEkT21Z7aN0I5ZZR5CNnWDywAIYDw4RoZPY3RPzrK5VEiclF
 D0wlmA9/IEqkdrSoK12cPZbk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 149f734d0c5ce183;
	Thu, 24 Dec 2026 16:05:07 +0000
X-Mizu-Trace-ID: 149f734d0c5ce183
X-Migadu-Flow: FLOW_OUT
Message-ID: <2651daf4-1e43-45b4-9533-6b8c59310782@linux.dev>
Date: Thu, 24 Dec 2026 16:05:02 +0000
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
Subject: Re: [PATCH] posix-clock: initialize clk->dev and cdev.owner before
 publishing
To: Fanhao Meng <mengfanhao3@huawei.com>, richardcochran@gmail.com
Cc: vdronov@redhat.com, davem@davemloft.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, liuyongqiang13@huawei.com
References: <20261224083342.579711-1-mengfanhao3@huawei.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261224083342.579711-1-mengfanhao3@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 08:33, Fanhao Meng wrote:
> posix_clock_register() calls cdev_device_add() before filling in
> clk->cdev.owner and clk->dev.  As soon as the cdev is visible, another
> task can open the device through chrdev_open() and enter
> posix_clock_open().  That path tests clk->zombie and then calls
> get_device(clk->dev), which is still NULL at that point.  get_device(NULL)
> is a no-op, but the open succeeds and later posix_clock_release() runs
> put_device(clk->dev) after registration has completed, dropping a device
> reference that this open never acquired.
> 
> When the device is a dynamically removed PTP virtual clock, the bogus
> put_device() can release the ptp_clock containing the embedded cdev
> inside posix_clock_release(), before __fput() calls cdev_put() on the
> same cdev.  This produces the KASAN slab-use-after-free in cdev_put
> (or, depending on timing, chrdev_open).
> 
> The cdev.owner assignment has the same publish-before-initialize
> problem: cdev_get() may observe owner == NULL and skip try_module_get(),
> while cdev_put() later sees the owner and calls module_put().
> 
> Initialize both fields before cdev_device_add() publishes the clock.
> 
> Link: https://syzkaller.appspot.com/bug?id=dd35e38993f9b65c42db9314a5072ea01f21d47f
> Fixes: a33121e5487b ("ptp: fix the race between the release of ptp_clock and cdev")
> Signed-off-by: Fanhao Meng <mengfanhao3@huawei.com>
> ---
>   kernel/time/posix-clock.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
> index dab37295c8c26..27da013dbb799 100644
> --- a/kernel/time/posix-clock.c
> +++ b/kernel/time/posix-clock.c
> @@ -164,14 +164,15 @@ int posix_clock_register(struct posix_clock *clk, struct device *dev)
>   	init_rwsem(&clk->rwsem);
>   
>   	cdev_init(&clk->cdev, &posix_clock_file_operations);
> +	clk->cdev.owner = clk->ops.owner;
> +	clk->dev = dev;
> +
>   	err = cdev_device_add(&clk->cdev, dev);
>   	if (err) {
>   		pr_err("%s unable to add device %d:%d\n",
>   			dev_name(dev), MAJOR(dev->devt), MINOR(dev->devt));
>   		return err;
>   	}
> -	clk->cdev.owner = clk->ops.owner;
> -	clk->dev = dev;
>   
>   	return 0;
>   }

That has been already fixed in
https://lore.kernel.org/all/20261116032853.825-1-26031212468@stu.xidian.edu.cn/

Changes to posix clocks have to be reviewed by timekeeping maintainers.
Please, use get_maintainers.pl script when sending patches
