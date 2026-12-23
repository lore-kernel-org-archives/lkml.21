Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015358;
	b=YzgJFDI0zbjDRTyOnLwPz27Ik3ed3cIo6vmD714cuPZS2uSmQKoZTjPEltbce9QU4Ytg
	 OswxHz4WPzEjs2uXi9VtWnjO6O1UFqHPc1PSm7gEE3wz/JymR3S/CFAK1B5UFw6dE1srK
	 kiErkSd6MqFxNSrHrzNRf62F5ihN/qhalkyx2+0Dkgp1i0OCzsUqiGVqA5SR5F0tu/WaH
	 jCh6PzxXnRvozFrJxFpa9DOUQBlIC4qPyW+pxfNkdFb3pAgEpxb+JumuqxAspquhryE1j
	 Rk5A93BtpQ+S57Iszrc+VNOTQd/CETVSoUIad+HZUzrCtYtTRVQeQLeHGMm9oDlaoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015358;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RbDOptqgMv8St2LlNsCUe4+S7mmYkKV+esz3meHgkyw=;
	b=pLeMCus1in0NQJFHT3y3/hBWFIdg8JunzJYZYKzSqwn/8HsnuejeIJ0WmgXw0SQDvw8c
	 2p9TArR+KdfnurYd+duAgvBGgVBQcoVusxDtGD+QdaTdGwlHqi6xV+KJcbWuKEzRXOgyN
	 wIib6+RVJ+W+7QUfmpa76Z8/3ZcKroDtzm+aDK/NDhPK+l28aAGqEGtoIwm5WIWPRtjQi
	 nwKRT6hm3Z6hV0AknfPV+3q0pFkzzEdOb2srNpvgOBl2IoKIZYQzzW5V08ikvibSI4c1T
	 tKGqCFyfdTdWLlRsrB/5CuTiG+wpHWXrLQvzgtKMM/re2DpAbEbYN+3Bs0a2frJ9/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EGPJilP+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D70606A31A;
	Wed, 23 Dec 2026 08:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EGPJilP+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798015359; x=1829551359;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=RbDOptqgMv8St2LlNsCUe4+S7mmYkKV+esz3meHgkyw=;
  b=EGPJilP+7lSAIwh/qdT+0XbjAxnnokqIDc4Fjonms/lVWPN8F/mAL0oC
   m4VDDuH/ewRC92Gy4duAZ0PKTi2ZFJQfBGpCzo5rMUGpzgBIAp3iAonjt
   fz6368Y00oI1SOA7UpbJzQCF+7Lq4wqo7ICAuYx8blagSX+WJvCt/+mMa
   Wuz2JsTe+ZdgUiThTfP3tob9XzDCRJE09zvo0BDDXa3OFrs7+ABgEfFph
   90FJmc+cwSr3b424MNREMJuHdsBS6POZ3aY7EaJAKm+J+cKd9tTa22hJQ
   tLAxX40TcQpoPiXDJkfWegXQmPX4HxWK0bZJhllFQgALnzoVCdmq/yedz
   w==;
X-CSE-ConnectionGUID: Lot8uZ2sTvWyY2Yft6pYjQ==
X-CSE-MsgGUID: 9hNfqYO1RnWNBBAi5LhPZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7056832"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7056832"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:38 -0800
X-CSE-ConnectionGUID: vO8D6Z9tSjqydgGpWHe0eQ==
X-CSE-MsgGUID: /bZv85lKTLq5Ep4+B0M78w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19796380"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:38 -0800
Received: from [10.107.18.217] (unknown [10.107.18.217])
	by linux.intel.com (Postfix) with ESMTP id 301CC20B8CEE;
	Wed, 23 Dec 2026 00:42:35 -0800 (PST)
Message-ID: <c5da05e7-f915-49c0-a6c3-80e86b96a35a@linux.intel.com>
Date: Wed, 23 Dec 2026 16:42:33 +0800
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
Subject: Re: [PATCH 1/4] pps: generators: synchronize sysfs and registration
 failure
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-2-khai.wen.tan@linux.intel.com>
 <86d64577-1cc7-432d-a2fb-077d44bd4b1e@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <86d64577-1cc7-432d-a2fb-077d44bd4b1e@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 5:28 PM, Rodolfo Giometti wrote:
> On 02/12/2026 18:21, KhaiWenTan wrote:
>> From: Voon Weifeng <weifeng.voon@intel.com>
>>
>> Serialize sysfs callbacks with ioctls and source removal using the
>> existing info lock. Reject opens and report a hangup after removal.
>>
>> If cdev_device_add() fails after making the character device available,
>> stop the generator, invalidate its driver info and wake event readers
>> before releasing the device.
> 
> IMHO this patch does several things at once: are you sure it cannot
> be split into simpler, independent patches? If so, could each message
> also say what a user would see without the fix (an oops, a hang, a
> wrong value, ...) and how to trigger it?
> 
1/4 do can be split into few smaller and simpler independent patches. If 
do so, the commit message for each small patches can be explained in 
more detailed.
>>
>> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
>> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
>> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
>> ---
>>   drivers/pps/generators/pps_gen.c | 20 ++++++++++++++++++--
>>   drivers/pps/generators/sysfs.c   | 27 +++++++++++++++++++++++----
>>   2 files changed, 41 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
>> index 474e17c36458..8f68061b8698 100644
>> --- a/drivers/pps/generators/pps_gen.c
>> +++ b/drivers/pps/generators/pps_gen.c
>> @@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
>>   	struct pps_gen_device *pps_gen = file->private_data;
>>   
>>   	poll_wait(file, &pps_gen->queue, wait);
>> +	if (!READ_ONCE(pps_gen->info))
>> +		return EPOLLHUP | EPOLLERR;
>>   	return EPOLLIN | EPOLLRDNORM;
>>   }
>>   
>> @@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
>>   {
>>   	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
>>   				struct pps_gen_device, cdev);
>> +	int ret = 0;
>>   
>>   	get_device(&pps_gen->dev);
>> -	file->private_data = pps_gen;
>> -	return 0;
>> +	mutex_lock(&pps_gen->info_lock);
>> +	if (pps_gen->info)
>> +		file->private_data = pps_gen;
>> +	else
>> +		ret = -ENODEV;
>> +	mutex_unlock(&pps_gen->info_lock);
>> +	if (ret)
>> +		put_device(&pps_gen->dev);
>> +	return ret;
>>   }
>>   
>>   static int pps_gen_cdev_release(struct inode *inode, struct file *file)
>> @@ -209,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
>>   	if (err) {
>>   		pr_err("failed to add char device %d:%d\n",
>>   				MAJOR(pps_gen_devt), pps_gen->id);
>> +		mutex_lock(&pps_gen->info_lock);
>> +		if (pps_gen->enabled)
>> +			pps_gen->info->enable(pps_gen, false);
>> +		WRITE_ONCE(pps_gen->info, NULL);
>> +		mutex_unlock(&pps_gen->info_lock);
>> +		wake_up_interruptible_all(&pps_gen->queue);
>>   		goto put_dev;
>>   	}
>>   
>> diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
>> index 6d6bc0006fea..43d833383fe9 100644
>> --- a/drivers/pps/generators/sysfs.c
>> +++ b/drivers/pps/generators/sysfs.c
>> @@ -18,8 +18,15 @@ static ssize_t system_show(struct device *dev, struct device_attribute *attr,
>>   				char *buf)
>>   {
>>   	struct pps_gen_device *pps_gen = dev_get_drvdata(dev);
>> +	ssize_t ret;
>>   
>> -	return sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
>> +	mutex_lock(&pps_gen->info_lock);
>> +	if (pps_gen->info)
>> +		ret = sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
>> +	else
>> +		ret = -ENODEV;
>> +	mutex_unlock(&pps_gen->info_lock);
>> +	return ret;
> 
> pps_gen_unregister_cdev() says the sysfs files are gone before info is
> cleared: can a sysfs callback ever see info == NULL?
> 
pps_gen_unregsiter_cdev() will be calling cdev_device_del() before 
clearing pps_gen->info. cdev_device_del() will guarantees that the 
associated sysfs callbacks are not running or runnable, so sysfs 
callback won't be seeing pps_gen->info == NULL.

Since the info NULL check are not needed, I will be removing it.
>>   }
>>   static DEVICE_ATTR_RO(system);
>>   
>> @@ -30,7 +37,12 @@ static ssize_t time_show(struct device *dev, struct device_attribute *attr,
>>   	struct timespec64 time;
>>   	int ret;
>>   
>> -	ret = pps_gen->info->get_time(pps_gen, &time);
>> +	mutex_lock(&pps_gen->info_lock);
>> +	if (pps_gen->info)
>> +		ret = pps_gen->info->get_time(pps_gen, &time);
>> +	else
>> +		ret = -ENODEV;
>> +	mutex_unlock(&pps_gen->info_lock);
>>   	if (ret)
>>   		return ret;
>>   
>> @@ -49,10 +61,17 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
>>   	if (ret)
>>   		return ret;
>>   
>> -	ret = pps_gen->info->enable(pps_gen, status);
>> +	mutex_lock(&pps_gen->info_lock);
>> +	if (pps_gen->info) {
>> +		ret = pps_gen->info->enable(pps_gen, status);
>> +		if (!ret)
>> +			pps_gen->enabled = status;
>> +	} else {
>> +		ret = -ENODEV;
>> +	}
>> +	mutex_unlock(&pps_gen->info_lock);
>>   	if (ret)
>>   		return ret;
>> -	pps_gen->enabled = status;
>>   
>>   	return count;
>>   }
> 
> Ciao,
> 
> Rodolfo
> 
I agree with the reviews for 1/4, will update in v2.

Best Regards,
KhaiWen
