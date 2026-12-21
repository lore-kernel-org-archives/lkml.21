Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845352;
	b=1C12Xuu+K9ogv7m7HUZxiS7de5DrwidAjuKIShQzCIlJucoQhv0QKWbtQ+A4pWuJDiTR
	 D/+2cA5fuh5DXFNElVfPHDeFNpGZbcJcVF4urOE/hi3OT4GMWrxfbyQShrhKeQlcl5bXt
	 gNzFcxxwoMUg5UG7r/7KNyKghgXRUmsAsRMph0yR367SJDsfvPtV9uIlkBP5SD1A5csKb
	 AlBTsa6DoXz7J+StwpZejl/xuOLwRzduTMiUqFQlESrB8NIY0CzlQdE+b9rJaW2x8D6Xb
	 rchybHPdeNToe4xwBxDnI5yygLR4v2RYyAf9CrxH73dJeqkz4Rm/rKyvNER45yJktAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845352;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=5aHtfm7/hroPCW6siCijQ7tyNPC8uaw/A1/GNdmp6x8=;
	b=TMGhDdVUbqs84NPN2WAOtFrPy+yJvpkdgoXWWoWplSUxC0WODHnZabXD+sgFYFAVcEXi
	 faR+vdA7UkwOzdFPxaSODCGVhyZ/2xSE0umFTpKeFD0HPE9bK/e/4FbyABS+8L9kiP5DX
	 Xsf3dfA7oYb+VtxMA/qNgaP5m6sCgFN8DEzF+U8iFLL7l4pUd5RXedBBrKfZIxquUdl7V
	 RMBjbEekYFDRlmn8Kb492vZB9Qe/RrC5+G3Z5mmcXFcMpsTiMEqpB3OqM+BFbPl7zoUAd
	 XgxVdp4hz6Dxdii3L8LkP8jjAX96RNr7h4WlU9gcB+n8vSGSGojgKdmpvbtkeLM/hug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nsBa8gJe;
	arc=none smtp.remote-ip=62.149.156.87
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401AF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nsBa8gJe
Received: from [192.168.0.184] ([151.47.140.245])
	by Aruba SMTP with ESMTPSA
	id fZhdxFeE22DgZfZhexJydr; Mon, 21 Dec 2026 10:29:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797845350; bh=Ynkq4OnrpldQQk2Sz59s6kEfM6olXF+D01jykI0ENvc=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=nsBa8gJe+At2o/p2HNA5rYbrm3pn6oxmKyxJUPB4/Bvtt9G2pth+umzZ4hYfcJHZ5
	 wNwM5GCVU9PtxCjgRJXRCjde8LYS8GP1/YSLiNNvK2QGFDmIjRKOiqSy3fgEfFI1lV
	 EAvqZOd9pKmou8fazdnms3Y73wVbpC+6L+u6ZPsUpnfnAE34JhSOrPs7qNBNevNpCs
	 ycwoTsb2N0vi6DcIJScCkYnTy/Tz76hf39GMSgcUbi2rrSTm8h/NkPj71ImHwNnz8K
	 Xg1VLU7vI4cEKybgCHha4YSpX00+1GG6H+V+dK2s9HrlkBejSVCWwd989gKi/VSU0a
	 a9K1CgMh2LPlw==
Message-ID: <2af530dc-9bc5-48b9-a8ec-5bf5f1cedde6@enneenne.com>
Date: Mon, 21 Dec 2026 10:29:09 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 2/4] pps: generators: cancel TIO timer outside spinlock
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-3-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261202172254.1188109-3-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfKey6nSwxCvMPwQeUTS9xM9W/otQhgF74Lu6jmCoaFOtOUzSoHceTbfG4jfd2ZXZ9gQMyruLqzWHT0cIGlxVOLVRqd3lTwUTOuDGwQI5Dx/0zjAhn9eW
 byq/iEdHfCK/G1GHDgsN8z3cEeM+EIwDHi5KITUM8pdbS5vNb0kbZNdT51+R02YpRKrjx6WbFs4HyMzRHOl3xu7hvnz4Tm0xBVXW0XRVCstUwlhtzmZiWdbj
 qk1s53yoDHVEKbuhkcL8nkF3OJSa9y2P3FjngjBDWtAjZmg5eXls4oibaF8d9HqRJhD/BxlJ4KHGy3qXDCwAmE8fDe3YQtPl0iPonkizZJsG0dwrOHnvGN1z
 IhADM92/m3jNQl5Oyrc45CNn8tt3grOfUr85QUacLYhHI0j4U4Q6Feb4Bgqslk40kFfGbkIt06kv7yYJAxJcD9djrvGNIHm+7QuhjzY6s2v4FNhA2gbnJ+fV
 2u5wBkWflDqhIu7c9zM0iClvE1D5hsSxvUKmmJjD0ro4kS5UFRzwkcZ5ZBE7EKB4MRY83/KTdZAtZ/4ZSklAvKWZTemDP9/BZRtTFQys/BhxAYkcB/ZdgLdR
 SlQF2PGHrzmKNc2Ql+edinJw

On 02/12/2026 18:21, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> Move hrtimer_cancel() out of the spinlocked section. The timer
> callback takes the same lock, so cancelling while holding it can
> deadlock. Serialize enable, disable and removal with a mutex.

About the mutex: after 1/4 every ->enable() call runs under
pps_gen->info_lock, so what does it protect besides removal?

If the mutex is needed only from 3/4 on, could it move there, and
this patch just move hrtimer_cancel() out of the spinlock?

> 
> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen_tio.c | 25 +++++++++++++++++++++----
>  1 file changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
> index c6d41fb2105f..9e3142041269 100644
> --- a/drivers/pps/generators/pps_gen_tio.c
> +++ b/drivers/pps/generators/pps_gen_tio.c
> @@ -13,6 +13,7 @@
>  #include <linux/hrtimer.h>
>  #include <linux/io-64-nonatomic-hi-lo.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/platform_device.h>
>  #include <linux/pps_gen_kernel.h>
>  #include <linux/timekeeping.h>
> @@ -44,6 +45,7 @@ struct pps_tio {
>  	struct hrtimer timer;
>  	void __iomem *base;
>  	u32 prev_count;
> +	struct mutex mutex;
>  	spinlock_t lock;
>  	struct device *dev;
>  };
> @@ -167,22 +169,31 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
>  static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
>  {
>  	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
> +	unsigned long flags;
> +	int ret = 0;
>  
> +	mutex_lock(&tio->mutex);
>  	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
>  		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
> -		return -ENODEV;
> +		ret = -ENODEV;
> +		goto out_mutex;
>  	}
>  
> -	guard(spinlock_irqsave)(&tio->lock);
> +	if (!enable)
> +		hrtimer_cancel(&tio->timer);
> +
> +	spin_lock_irqsave(&tio->lock, flags);
>  	if (enable && !pps_gen->enabled) {
>  		pps_tio_direction_output(tio);
>  		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>  	} else if (!enable && pps_gen->enabled) {
> -		hrtimer_cancel(&tio->timer);
>  		pps_tio_disable(tio);
>  	}
> +	spin_unlock_irqrestore(&tio->lock, flags);
>  
> -	return 0;
> +out_mutex:
> +	mutex_unlock(&tio->mutex);
> +	return ret;
>  }
>  
>  static int pps_tio_get_time(struct pps_gen_device *pps_gen,
> @@ -206,6 +217,7 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>  	tio = devm_kzalloc_obj(dev, *tio);
>  	if (!tio)
>  		return -ENOMEM;
> +	mutex_init(&tio->mutex);
>  
>  	tio->gen_info.use_system_clock = true;
>  	tio->gen_info.enable = pps_tio_gen_enable;
> @@ -233,9 +245,14 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>  static void pps_gen_tio_remove(struct platform_device *pdev)
>  {
>  	struct pps_tio *tio = platform_get_drvdata(pdev);
> +	unsigned long flags;
>  
> +	mutex_lock(&tio->mutex);
>  	hrtimer_cancel(&tio->timer);
> +	spin_lock_irqsave(&tio->lock, flags);
>  	pps_tio_disable(tio);
> +	spin_unlock_irqrestore(&tio->lock, flags);
> +	mutex_unlock(&tio->mutex);
>  	pps_gen_unregister_source(tio->pps_gen);
>  }
>

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
