Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546575;
	b=HlBbLvLRaHR21D8vjrhBWF1rMyRr50vGqWA27fB6IJt1p9PPBHoQvGvpOk1V/jfMUzwy
	 /U22WrNLnD0JkaJGVqnCMDHS5en+XrWv0/h4m5Yl/iwxUrMMnJCLwijJOmQBblMcQf9sq
	 8DKgcrpc5rzn/u4FITyQd67PiA76KGZ3PLcQ0sPJ/nGyRxablrEo7aIYHBYPhAHb2wUSZ
	 2jc/T5Ux9AaJQ3Z997ierpkIfbR1iQ+2MeDYhcO8XQdWd1Nvwi+jyCv2PglnjbkRBGMHH
	 ZWlkhEU3a83xR9mK9fv1LLqOl95k2F2yTeg4oZlQY3QnPsw/1es4JSD3mK6ToThQBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546575;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=TLAP60AxvGKxFFyNymjVx3+GydNKcUN+fuMX+3pkdbg=;
	b=TLVgWGy/d/kyw0EvZPizSrwjQqszhBfHeqlVilZXAAsh1BSOR5LZePbt2eyxftCnvgd2
	 nApcUZyO5kdHye5iCWrIZ8ei1cs2VNe1CJkyPT4WD9Dg9IfpALMU+SlRkAkAcAN5IqR/q
	 mbnQDfseMk/UJ/DsXExgYPxsHKB1AJ0S2vGYjIqypZgHkBu33QKtxxP5uU7BJ4Gnpkni8
	 hz2VSwNSdP9g/5KtN6l1iPxNH7LUVkpELVS27jjPTgHqCqhWVy+RTpdCOPCzT51Mye42n
	 t4IFMmiBZ0uOPNAnm94turumlU6+KlOYCUBAqzZcD9oQBVYbvt463nK64dd5h4RvKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l6D15qaD;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1E9606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1E9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l6D15qaD
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7bxRzHJ; Tue, 29 Dec 2026 13:16:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546567; bh=f9wPa7XLRvZVHhSni42xWHqjHinjInxs9yxUS1xt0Eg=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=l6D15qaDNXjRZ0T3Bsv6fGeRdfdChpKwKwUOtXp/r34hp022nwUXd/zZYsmWMf7MG
	 SPoythDzqa5lZ1EjDakBM0ii88EmfvwftCSsmWVUW2LSD234lQW12YZ2ZLH2rdVTTt
	 USlV66u+Jd/O7qhB/MDqQSSmd3Lln9xzaFxLIwmQaWOiCJVZXysRbLcoZ4rcPaBj8k
	 dmdeALXVrcqCMHY3yVnEh7xtntjYeEuhCFHrG2sIOsWVeEu8kOjtcqRt0no6QpKpdv
	 fXouGUVPM66w1kP55MGqwEOtZgjPSZFS5rTdZzGLoUfgOCqWYTshMscca5ZibLH3tm
	 Izo5zwuDZZT5g==
Message-ID: <3f664b2d-30dc-4ab7-be66-e344d802041a@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:06 +0100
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
Subject: Re: [PATCH 3/5] pps: generators: handle character device registration
 failure
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-4-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-4-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfMIl55td/Tw3ZZGaI4k3bygU9dt125RtNkOxLAquwPD/QamwzwUSl6ZsKnbPJpY9JOXYgYrwIDXgT5QjxXObiDXBZYMMjlrior4ArjFf7t1Xl0f77qfr
 6aWGO+HfcmxWZqHes9DpIOf31sdqKVSBXt2XTvGEk/+HCVyaeyltabDkHzVb0q7hIMrv9bqpSR3C2bOCLy6jjQzYJhWeqxVyMUVeN8c80hhRxkvswLCka7f9
 GQXEemBWTm6L+icSPOtkEN5v1eIk6Lbs60NNY19GqcNY65elSiX5pxJVUq3Jn1JwLhP89EEd+hLJWgos8RpyrjR2kM7JScdi9CGI1dsGjkerzQBhZBfvb/c3
 ldN9XYj+kqTKh2PNrx/qonx8lYkjKpnkfuxYFoCEOB3coDHBfIs0twrMTlI38IgUlA0Qd/Ivhj0HMHp9/NlQfjynK0s3lUBiReBGxWsdhuTbRxo4rmkyY62Q
 GJ+GeqQdFnKGI3eV8eAwtuUmh3dcvlzw0fGw/oxvL4RXoKFs2DvpdNMkRPKEXeHgNJZS0PT8+ZrF4mODqdHSfdEM70U7LDw4DutOgg==

On 24/12/2026 17:59, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> cdev_device_add() publishes the character device before calling
> device_add(). If userspace opens the device through an existing device
> node and blocks in PPS_GEN_FETCHEVENT during that window, a subsequent
> failure of device_add() can leave the ioctl waiting indefinitely.
> 
> The error path drops the device reference without clearing the source
> or waking readers. An open file keeps the PPS device alive, but not
> the driver's private data. A later ioctl can therefore access freed
> driver data and cause a kernel oops.
> 
> On failure, stop the generator if enabled and clear the source under
> info_lock. Wake event readers before dropping the device reference
> so that blocked PPS_GEN_FETCHEVENT calls can return -ENODEV.
> 
> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
> index 9e1fa117a582d..8f68061b86984 100644
> --- a/drivers/pps/generators/pps_gen.c
> +++ b/drivers/pps/generators/pps_gen.c
> @@ -219,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
>  	if (err) {
>  		pr_err("failed to add char device %d:%d\n",
>  				MAJOR(pps_gen_devt), pps_gen->id);
> +		mutex_lock(&pps_gen->info_lock);
> +		if (pps_gen->enabled)
> +			pps_gen->info->enable(pps_gen, false);
> +		WRITE_ONCE(pps_gen->info, NULL);
> +		mutex_unlock(&pps_gen->info_lock);
> +		wake_up_interruptible_all(&pps_gen->queue);

This is almost the same code as in pps_gen_unregister_cdev(). Can you
move it into a helper and call it from both places? Something like this:

static void pps_gen_stop(struct pps_gen_device *pps_gen)
{
	scoped_guard(mutex, &pps_gen->info_lock) {
		if (pps_gen->enabled) {
			pps_gen->info->enable(pps_gen, false);
			pps_gen->enabled = false;
		}
		WRITE_ONCE(pps_gen->info, NULL);
	}

	/* Wake up the readers in PPS_GEN_FETCHEVENT, they fail now as well */
	wake_up_interruptible_all(&pps_gen->queue);
}

>  		goto put_dev;
>  	}
>

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
