Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845337;
	b=cxeAvJcZHPuf4sVGlQXjSkXK0Fdz9ZJk7hcn2QQo695SYxzfWBWF3mXnGFzreyZZ2/Fd
	 OKRHEBJxMCYlp8stQZyTpFk9JM8TBs6/yBXjpeopA0BvYr4L2k2xkMZ9XJyihQgTHJ69/
	 klntEPQyAir5hvePYbBByzV2dlm2nxP7ZAR2ZqoURpiTyQB6KBztkOFqcANfTgK2uNo7C
	 IlbyOEc8AhQrHddJifcGTurPN2QTnlNjYkVmTdHjSmuoV6XQCG3O+jBJyVaXaW+x+WD9I
	 mBQemo0RvxWu6ajSa8bCU0NKUla5iiUUPrBBo0Ym8a0a6EAMurh4RmgKDxuNXMTnzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845337;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=c9+WOEWzswYmdhAND8LsKRjjSMcBzNPNIeydeugp0ds=;
	b=4MSM2ID3kIbbLyC+Y1QYGyw/zqEXWvMH2/l71HRUBr80yR8/XGGts/pRgLKVfP6QnFrs
	 4iB9eJsvrOSXrxniEZvT+FNs8fwzw0J6LSyrEZ+EExVeI6tt6gUGgwaqp8QEYkQ6yXXUJ
	 g3WZ1nfZzaVaPv9avpNK4GCGRidHBieRy7fTFyqeTRvY7+hqjvAbKkKQ5Ym4RdqGoLqxa
	 nrZ+p/LI62Q8WmTWqQOQ0WXg/hKJvZwXJSmyaJJlT87mzYv19cjszQxQN/govDH7k+tRv
	 vN3riEiOBAH+2N4XpRaGJlZ78LEXwq/+WGCVqVJVlhwCTJwNQ92Er87hm0TnCJNQHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DGvk2TO2;
	arc=none smtp.remote-ip=62.149.156.87
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F4E606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F4E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DGvk2TO2
Received: from [192.168.0.184] ([151.47.140.245])
	by Aruba SMTP with ESMTPSA
	id fZhPxFe3K2DgZfZhPxJyU7; Mon, 21 Dec 2026 10:28:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797845336; bh=Bo6PUnfvNFA9tuNA7y8FHhoNSTwevnuaXrOcKuPWdMk=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=DGvk2TO2Dhv/ShFrig7quY7Ch7SZNWZb/ED42wZvsCHY16JId8zmK/NWT1gPbELg4
	 j0TkUt/30AkrCB9esAXeMsi11ZnGh4/yklNO3zlnfrWNkQPl84YtgFAC26sUalEjfJ
	 u6DRKxOWYQ+OOnAqUbsaU+UJlm7CmiIcgSFPEDjL6XQr1RGMeilZ0DbMLvA7NGZ8MY
	 1zW6S1MqPpgaHzR1rspQQrHzNu9Pp3j3TjisW5I7jTcyg0qTAKUvUUxDs2pVy+i7fE
	 Q1H3Vkn/XU0gGqqTsq7A6ncXRHdg4wPE1QmGDQpzaNCY42VD1xyzNeyUKd6lQ6oPZm
	 qBR1WfCMy7ljQ==
Message-ID: <86d64577-1cc7-432d-a2fb-077d44bd4b1e@enneenne.com>
Date: Mon, 21 Dec 2026 10:28:54 +0100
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
Subject: Re: [PATCH 1/4] pps: generators: synchronize sysfs and registration
 failure
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-2-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261202172254.1188109-2-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfN2pKqtFgN4fKlQOs07ztMQ/6bJJ0LMmlj/GH2/YoOiDaHv04CXhf4UAVL8r5i5zJtRRe6N3LNlDVMWbJiMimJvZcQm+VHVxfIhS3b4t3CtVzcnjKQ2b
 EJ//+jmvrae9IHiRBb/b7Cr8vfCeP49J7KbiaXIb7OMqKMHG+rR23KZUYCmGT6Mn3w/KsWtz3ZqNY9d1m0NHEviwA8LserIkHAyg180T0WlIFGxyFX8CWfT9
 3jL7LOYJGuc0LpRB800bbTKCyOCW+a1p8Na3nAdNh+X0PiTI0+oz4Sxs87YrPSZNlnS+bGGNZr81B+dgbgkL2wGFQ93odN0awn9dFC7ZowcXM1aEj4hnzESI
 VWOnwZ6chpc97S8anBxodP27LSc/NiF3sHraPOYNWarIMaI6yMgEBZD3tT8UicIAOrz+pxJDYvxG9PJEogs1JY35L1ZmTE4SI3xiiMsVQp7MUGlB1C9ptbPW
 zPYSkpnDY+Sl7GxdzOOrwWPqHmwoltpgGPNinHugOXEjSbLMZUw+sfRQOAuF7MpxmCd5EQVfPUVIshTeTFmDpcL3Ez3JPwdDp8OpcqQsm/BXltATAu5djsdh
 l5G8J4IaWAiGApWY3foAxPJX

On 02/12/2026 18:21, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> Serialize sysfs callbacks with ioctls and source removal using the
> existing info lock. Reject opens and report a hangup after removal.
> 
> If cdev_device_add() fails after making the character device available,
> stop the generator, invalidate its driver info and wake event readers
> before releasing the device.

IMHO this patch does several things at once: are you sure it cannot
be split into simpler, independent patches? If so, could each message
also say what a user would see without the fix (an oops, a hang, a
wrong value, ...) and how to trigger it?

> 
> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen.c | 20 ++++++++++++++++++--
>  drivers/pps/generators/sysfs.c   | 27 +++++++++++++++++++++++----
>  2 files changed, 41 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
> index 474e17c36458..8f68061b8698 100644
> --- a/drivers/pps/generators/pps_gen.c
> +++ b/drivers/pps/generators/pps_gen.c
> @@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
>  	struct pps_gen_device *pps_gen = file->private_data;
>  
>  	poll_wait(file, &pps_gen->queue, wait);
> +	if (!READ_ONCE(pps_gen->info))
> +		return EPOLLHUP | EPOLLERR;
>  	return EPOLLIN | EPOLLRDNORM;
>  }
>  
> @@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
>  {
>  	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
>  				struct pps_gen_device, cdev);
> +	int ret = 0;
>  
>  	get_device(&pps_gen->dev);
> -	file->private_data = pps_gen;
> -	return 0;
> +	mutex_lock(&pps_gen->info_lock);
> +	if (pps_gen->info)
> +		file->private_data = pps_gen;
> +	else
> +		ret = -ENODEV;
> +	mutex_unlock(&pps_gen->info_lock);
> +	if (ret)
> +		put_device(&pps_gen->dev);
> +	return ret;
>  }
>  
>  static int pps_gen_cdev_release(struct inode *inode, struct file *file)
> @@ -209,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
>  	if (err) {
>  		pr_err("failed to add char device %d:%d\n",
>  				MAJOR(pps_gen_devt), pps_gen->id);
> +		mutex_lock(&pps_gen->info_lock);
> +		if (pps_gen->enabled)
> +			pps_gen->info->enable(pps_gen, false);
> +		WRITE_ONCE(pps_gen->info, NULL);
> +		mutex_unlock(&pps_gen->info_lock);
> +		wake_up_interruptible_all(&pps_gen->queue);
>  		goto put_dev;
>  	}
>  
> diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
> index 6d6bc0006fea..43d833383fe9 100644
> --- a/drivers/pps/generators/sysfs.c
> +++ b/drivers/pps/generators/sysfs.c
> @@ -18,8 +18,15 @@ static ssize_t system_show(struct device *dev, struct device_attribute *attr,
>  				char *buf)
>  {
>  	struct pps_gen_device *pps_gen = dev_get_drvdata(dev);
> +	ssize_t ret;
>  
> -	return sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
> +	mutex_lock(&pps_gen->info_lock);
> +	if (pps_gen->info)
> +		ret = sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
> +	else
> +		ret = -ENODEV;
> +	mutex_unlock(&pps_gen->info_lock);
> +	return ret;

pps_gen_unregister_cdev() says the sysfs files are gone before info is
cleared: can a sysfs callback ever see info == NULL?

>  }
>  static DEVICE_ATTR_RO(system);
>  
> @@ -30,7 +37,12 @@ static ssize_t time_show(struct device *dev, struct device_attribute *attr,
>  	struct timespec64 time;
>  	int ret;
>  
> -	ret = pps_gen->info->get_time(pps_gen, &time);
> +	mutex_lock(&pps_gen->info_lock);
> +	if (pps_gen->info)
> +		ret = pps_gen->info->get_time(pps_gen, &time);
> +	else
> +		ret = -ENODEV;
> +	mutex_unlock(&pps_gen->info_lock);
>  	if (ret)
>  		return ret;
>  
> @@ -49,10 +61,17 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
>  	if (ret)
>  		return ret;
>  
> -	ret = pps_gen->info->enable(pps_gen, status);
> +	mutex_lock(&pps_gen->info_lock);
> +	if (pps_gen->info) {
> +		ret = pps_gen->info->enable(pps_gen, status);
> +		if (!ret)
> +			pps_gen->enabled = status;
> +	} else {
> +		ret = -ENODEV;
> +	}
> +	mutex_unlock(&pps_gen->info_lock);
>  	if (ret)
>  		return ret;
> -	pps_gen->enabled = status;
>  
>  	return count;
>  }

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
