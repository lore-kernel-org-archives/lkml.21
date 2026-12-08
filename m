Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748284;
	b=Il+0V1W7/28hylDAvezBc8bs+2/7K+qtLjifCzS3KcQm5GA0eBu8viZqjhrFn+Qw9Axk
	 IGF5SUtNCZq2/j0bO8xlua3q8r1P3be2UFX2PkHiRZav5y8Q9dJAeshkYqv11T06eGr+0
	 7I4/rO7JlotQ8J6r97npraT+pQTnV7DOaHAH8zPQJZIC3YoNxmJHaLL6MpOXEgMo9RfEp
	 V0Vvrc2cY7hIQivXkCkn5eP9u7nBUmg+ktsrJzVuLsDqWgoUbdMmeCnmaiG6s4bmP7M2M
	 Pk4f0JRA3JYNorvVrsK4+ua55E8Q0hwQYkIikFKElu6jho8ZLC7yOeXTMc3JUxWNjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/CrE6f6GHRzdPEssjQHQv3k+ameAvN5aPWFJPUyY0is=;
	b=41S4lyG9nE0AdC3R2Qmqa8Ohs+aU/CZV4px0PBAH8/e+YfTwJFfTFQ6eny8KyzzeBRjh
	 wV4OsV7XeMIbWL4DvN90rc9tGG4eAquThgDUmNGsgofg+GAjH/DH7VhdCnyljDfbb8hYW
	 GdUKvmlDAN7Xa3QGIys84OUcTKE+ji4Fj7Umjofj9k4oKVq8cfzuThEdD4zcCO/HsyVqL
	 BFpEIbhl7GroHBwOdQ9+zuzPi8OXO22sxQPSAi2VkT1XNVo6OPP+jhqunU4r1I4ciDReq
	 Pezd3FUwD7N6UkjAfJyrgMqZYZT5OAMpmrHxDyC7MM+2DvDHlrce71zYMZrRAfFqkGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OZjEX4pp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92BCB606A696
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BCB606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OZjEX4pp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CE08D1476;
	Tue,  8 Dec 2026 08:44:39 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 641393F86F;
	Tue,  8 Dec 2026 08:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748282; bh=THVX3WL6uM4jTohKHEH1dkVNzQlzltHAJJxek7MiNb4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OZjEX4ppoF/QT/WFkSM5uez2uekJMwjamVDr2AgTd4Ypq1uBtRnRcp9xI7dp8Qgkk
	 ZmwZw8s3fSJtwUZpSHrpgkx7R51Lsh0KrxhPUJ3OQoW6sGvuE+EworvYjpKOhWOZQt
	 m7VUHhtnibDzOaY1FEU5ynQWA3AypVW5EIwDG4PQ=
Message-ID: <e73be601-5026-4ab9-a38d-3269db2dd679@arm.com>
Date: Tue, 8 Dec 2026 17:44:38 +0100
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
Subject: Re: [PATCH v3 5/8] firmware: smccc: lfa: Add auto_activate sysfs file
To: Nirmoy Das <nirmoyd@nvidia.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Salman Nabi <salman.nabi@arm.com>,
 Vedashree Vidwans <vvidwans@nvidia.com>,
 Trilok Soni <trilokkumar.soni@oss.qualcomm.com>, vsethi@nvidia.com,
 Varun Wadekar <vwadekar@nvidia.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20260706134455.132091-1-andre.przywara@arm.com>
 <20260706134455.132091-6-andre.przywara@arm.com>
 <20260710140856.3323523-1-nirmoyd@nvidia.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20260710140856.3323523-1-nirmoyd@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Nirmoy,

On 7/10/26 16:07, Nirmoy Das wrote:
> On Mon, 6 Jul 2026 15:44:45 +0200, Andre Przywara wrote:
> 
> Hi Andre,
> 
>> The Arm LFA spec places control over the actual activation process in
>> the hands of the non-secure host OS. An platform initiated interrupt or
>> notification signals the availability of an updateable firmware image,
>> but does not necessarily need to trigger it automatically.
>>
>> Add a sysfs control file that guards such automatic activation. If an
>> administrator wants to allow automatic platform initiated updates, they
>> can activate that by echoing a "1" into the auto_activate file in the
>> respective sysfs directory. Any incoming notification would then result
>> in the activation triggered.
>>
>> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
>> ---
>>   drivers/firmware/smccc/lfa_fw.c | 34 ++++++++++++++++++++++++++++++---
>>   1 file changed, 31 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
>> index 5b7f9b07f6c8..ce4f966db475 100644
>> --- a/drivers/firmware/smccc/lfa_fw.c
>> +++ b/drivers/firmware/smccc/lfa_fw.c
>> @@ -89,6 +89,7 @@ enum image_attr_names {
>>   	LFA_ATTR_FORCE_CPU_RENDEZVOUS,
>>   	LFA_ATTR_ACTIVATE,
>>   	LFA_ATTR_CANCEL,
>> +	LFA_ATTR_AUTO_ACTIVATE,
>>   	LFA_ATTR_NR_IMAGES
>>   };
>>   
>> @@ -103,6 +104,7 @@ struct fw_image {
>>   	bool may_reset_cpu;
>>   	bool cpu_rendezvous;
>>   	bool cpu_rendezvous_forced;
>> +	bool auto_activate;
>>   	struct kobj_attribute image_attrs[LFA_ATTR_NR_IMAGES];
>>   };
>>   
>> @@ -550,6 +552,28 @@ static ssize_t cancel_store(struct kobject *kobj, struct kobj_attribute *attr,
>>   	return count;
>>   }
>>   
>> +static ssize_t auto_activate_store(struct kobject *kobj,
>> +				   struct kobj_attribute *attr,
>> +				   const char *buf, size_t count)
>> +{
>> +	struct fw_image *image = kobj_to_fw_image(kobj);
>> +	int ret;
>> +
>> +	ret = kstrtobool(buf, &image->auto_activate);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return count;
>> +}
>> +
>> +static ssize_t auto_activate_show(struct kobject *kobj,
>> +				  struct kobj_attribute *attr, char *buf)
>> +{
>> +	struct fw_image *image = kobj_to_fw_image(kobj);
>> +
>> +	return sysfs_emit(buf, "%d\n", image->auto_activate);
>> +}
>> +
>>   static struct kobj_attribute image_attrs_group[LFA_ATTR_NR_IMAGES] = {
>>   	[LFA_ATTR_NAME]			= __ATTR_RO(name),
>>   	[LFA_ATTR_CURRENT_VERSION]	= __ATTR_RO(current_version),
>> @@ -560,7 +584,8 @@ static struct kobj_attribute image_attrs_group[LFA_ATTR_NR_IMAGES] = {
>>   	[LFA_ATTR_CPU_RENDEZVOUS]	= __ATTR_RO(cpu_rendezvous),
>>   	[LFA_ATTR_FORCE_CPU_RENDEZVOUS]	= __ATTR_RW(force_cpu_rendezvous),
>>   	[LFA_ATTR_ACTIVATE]		= __ATTR_WO(activate),
>> -	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel)
>> +	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel),
>> +	[LFA_ATTR_AUTO_ACTIVATE]	= __ATTR_RW(auto_activate),
>>   };
>>   
>>   static void init_image_default_attrs(void)
>> @@ -631,6 +656,7 @@ static int update_fw_image_node(char *fw_uuid, int seq_id,
>>   	image->kobj.kset = lfa_kset;
>>   	image->image_name = image_name;
>>   	image->cpu_rendezvous_forced = true;
>> +	image->auto_activate = false;
> 
> Following up on our v2 discussion about the udev anchor after the
> SMCCC bus rework: I got a chance to try v3 on a real machine, and
> like the faux device in v2, the SMCCC bus device also works as the
> udev anchor:

Thanks for staying on this and keeping this up-to-date! Wading through 
the Sashiko review comments, there are quite some about concurrency 
issues, in particular between the interrupt/notification based path on 
one side, and the sysfs based path on the other.
So I was wondering if we could get rid of the in-kernel auto-activation 
code altogether, by moving this to userland, using udev.
So in the notification/IRQ handler we would just issue a KOBJ_CHANGE 
uevent, and then return, to leave it up to the userland script to start 
the activation.

Does that make sense? Do you see any problems with that? What was your 
approach, exactly?

Cheers,
Andre

>    ACTION=="bind|change", SUBSYSTEM=="arm_smccc", KERNEL=="arm-smccc-lfa-*", \
>            RUN+="/usr/local/sbin/lfa-auto-activate"
> 
> Matching on "bind" instead of "add" worked better when I tried it,
> bind fires only after probe so /sys/firmware/lfa is already
> populated.
> 
> What is still missing is a notification when the image inventory
> changes at runtime. I tried the KOBJ_CHANGE approach from our v2
> discussion on top of v3, emitting from the SMCCC bus device after
> the image tree is refreshed, and it works: the same rule re-arms
> auto_activate when the event fires. What do you think about adding
> such a notification? I can send a patch on top once this series has
> landed, together with an example udev rule. This is what I tested:
> 
> --- a/drivers/firmware/smccc/lfa_fw.c
> +++ b/drivers/firmware/smccc/lfa_fw.c
> @@ -142,6 +142,7 @@
>   };
>   
>   static struct kset *lfa_kset;
> +static struct arm_smccc_device *lfa_sdev;
>   static struct workqueue_struct *fw_images_update_wq;
>   static struct work_struct fw_images_update_work;
>   static struct attribute *image_default_attrs[LFA_ATTR_NR_IMAGES + 1];
> @@ -229,6 +230,19 @@
>   
>   		delete_fw_image_node(image);
>   	}
> +
> +	/*
> +	 * Notify user space only after the firmware image tree has been
> +	 * fully reconciled, so that consumers reading /sys/firmware/lfa/
> +	 * see a settled inventory.
> +	 */
> +	if (lfa_sdev) {
> +		int ret = kobject_uevent(&lfa_sdev->dev.kobj, KOBJ_CHANGE);
> +
> +		if (ret)
> +			pr_warn("failed to send inventory change uevent: %d\n",
> +				ret);
> +	}
>   }
>   
>   static void set_image_flags(struct fw_image *image, int seq_id,
> @@ -925,6 +939,8 @@
>   	}
>   	INIT_WORK(&fw_images_update_work, remove_invalid_fw_images);
>   
> +	lfa_sdev = sdev;
> +
>   	init_image_default_attrs();
>   	lfa_kset = kset_create_and_add("lfa", NULL, firmware_kobj);
>   	if (!lfa_kset) {
> @@ -966,6 +982,7 @@
>   	flush_workqueue(fw_images_update_wq);
>   	destroy_workqueue(fw_images_update_wq);
>   	clean_fw_images_tree();
> +	lfa_sdev = NULL;
>   	kset_unregister(lfa_kset);
>   }
> 
>>   	set_image_flags(image, seq_id, image_flags, reg_current_ver,
>>   			reg_pending_ver);
>>   	if (kobject_init_and_add(&image->kobj, &image_ktype, NULL,
>> @@ -700,7 +726,8 @@ static int update_fw_images_tree(void)
>>   
>>   /*
>>    * Go through all FW images in a loop and trigger activation
>> - * of all activatible and pending images.
>> + * of all activatible and pending images, but only if automatic
>> + * activation for that image is allowed.
>>    * We have to restart enumeration after every triggered activation,
>>    * since the firmware images might have changed during the activation.
>>    */
>> @@ -719,7 +746,8 @@ static int activate_pending_image(void)
>>   			continue; /* Invalid FW component */
>>   
>>   		update_fw_image_pending(image);
>> -		if (image->activation_capable && image->activation_pending) {
>> +		if (image->activation_capable && image->activation_pending &&
>> +		    image->auto_activate) {
>>   			found_pending = true;
>>   			break;
>>   		}
>> -- 
>> 2.43.0
> 
> Regards,
> Nirmoy

