Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757923;
	b=cJ1gB95+uhFtKBQ56dfL7VP90ARfF5vbKqU1ZZYSeJliJs4aYZaWCSkJ4yTg40+wYGS9
	 3QqTJEujuf+jnLzayEz7nO/ZaSVwDU9h0H9QNd7LsBOlSlhSFlCK+Gs/11X3wZ4+NiXnO
	 RG/aw8TSyVyD9B1ki5lCTK7L7qUc1vLsAhAiX6wsHI4EZCrxmnfILq/EN9guaFkt4RQSP
	 aOBowgy2Fqec0OEp51z3m/4E3IArVpaLzgYQP2xB0x7fti80eLB5DntqVlSSnXYJF7rLJ
	 fOGCyhf1IXVhnCsBSYGUnZR/WoJE4yN+N7q6RW+kmUrL4HCEw2qmJO6tLuNQ2d1tk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757923;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YV5aDFklOk2Of8v3CJ/Y5+KGkX+EPhXhnjxP/5ArhQA=;
	b=M2SF5y/lZ1VE+iuDNc4C5u8CQkTH1ZgWWuTlcnhq5ucFndNXXtdUqsJ1sHB2GzLMgSn+
	 79ontJ+WptqsSk3PsQ7ctvZD2ssx3KJLm4fEfiPmy/9FqmG9SaF4uDiOLHUpwRQNlQj67
	 5ZF/6eu7HDc3NqFb3D3sjyofzSeOZuHH5IDDsTD3mdKNfp4rKKR0QX8wbvxPLEi44QHR+
	 NhSY0kX47tJOTiGoSB9EPc3hKI1JDzeJ3LwSjoD40ISQJqgalBOoeGMGiiWb1KZnuBx3Q
	 NubaEa2dBaQ0eoVZ2wNqmsxVNrIc6z4DUHUg5T8IQANbDnQN+XUIFqOYDTeODlBNKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="umCD/8wj";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BCDC606A31D;
	Tue,  8 Dec 2026 19:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=umCD/8wj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 318C51476;
	Tue,  8 Dec 2026 11:25:19 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C4FFC3F632;
	Tue,  8 Dec 2026 11:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757921; bh=jOiCLXtkE6ZdTHZs6MN8W9QiPXPq8nrRaU2L7WdD5og=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=umCD/8wjLTabHkvesDZvPrXE7QeYGAQAOzFAs856njeEWZD4hPnzv1MzYDwJ+4WdM
	 b/olh/4ro33s4fygm2kGnrbDB541AAbA6YvyUJdq0udzekB4oRnh/Eg9rESB5lFNm0
	 wKOBLnBIYJ4qH9O3757spfMID97hAaXXyw8Uaym0=
Message-ID: <bf30e896-6d80-41c6-b5f5-94a6437ee60e@arm.com>
Date: Tue, 8 Dec 2026 19:25:17 +0000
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
Subject: Re: [PATCH v19 5/8] qcom-tgu: Add TGU decode support
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-6-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-6-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Decoding is when all the potential pieces for creating a trigger
> are brought together for a given step. Example - there may be a
> counter keeping track of some occurrences and a priority-group that
> is being used to detect a pattern on the sense inputs. These 2
> inputs to condition_decode must be programmed, for a given step,
> to establish the condition for the trigger, or movement to another
> steps.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |   7 +
>   drivers/hwtracing/qcom/tgu.c                  | 191 +++++++++++++++---
>   drivers/hwtracing/qcom/tgu.h                  |  39 +++-
>   3 files changed, 211 insertions(+), 26 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index 3be0b912c937..c7e6f13da83d 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -14,3 +14,10 @@ KernelVersion:	7.5
>   Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
>   Description:
>   		(RW) Set/Get the sensed signal with specific step and priority for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_condition_decode/reg[0:3]
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the decode mode with specific step for TGU.
> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index c876b98e43e2..5562b3d83ff9 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c
> @@ -18,8 +18,8 @@
>   
>   struct tgu_attribute {
>   	struct device_attribute attr;
> +	enum operation_index operation_index;
>   	u8 step_index;
> -	u8 priority;
>   	u8 reg_num;
>   };
>   
> @@ -27,11 +27,26 @@ struct tgu_attribute {
>    * drvdata->priority is a flat [priority][step][reg] array.
>    */
>   static int calculate_array_location(struct tgu_drvdata *drvdata,
> -				    int step_index, int priority,
> +				    int step_index, int operation_index,
>   				    int reg_index)
>   {
> -	return priority * (drvdata->num_step) * (drvdata->num_prio_regs) +
> -		step_index * (drvdata->num_prio_regs) + reg_index;
> +	switch (operation_index) {
> +	case TGU_PRIORITY0:
> +	case TGU_PRIORITY1:
> +	case TGU_PRIORITY2:
> +	case TGU_PRIORITY3:
> +		return operation_index * (drvdata->num_step) *
> +			(drvdata->num_prio_regs) +
> +			step_index * (drvdata->num_prio_regs) + reg_index;
> +	case TGU_CONDITION_DECODE:
> +		return step_index * (drvdata->num_condition_decode) +
> +			reg_index;
> +	default:
> +		break;
> +	}
> +
> +	dev_err(drvdata->dev, "calculate array location - Fail\n");
> +	return -EINVAL;
>   }
>   
>   static ssize_t tgu_dataset_show(struct device *dev,
> @@ -43,8 +58,10 @@ static ssize_t tgu_dataset_show(struct device *dev,
>   	int index;
>   
>   	index = calculate_array_location(drvdata, tgu_attr->step_index,
> -					 tgu_attr->priority,
> -					 tgu_attr->reg_num);
> +			tgu_attr->operation_index, tgu_attr->reg_num);
> +
> +	if (index == -EINVAL)
> +		return index;
>   
>   	/*
>   	 * Serialise against tgu_dataset_store() and tgu_enable(), which read
> @@ -53,7 +70,20 @@ static ssize_t tgu_dataset_show(struct device *dev,
>   	 */
>   	guard(mutex)(&drvdata->lock);
>   
> -	return sysfs_emit(buf, "0x%x\n", drvdata->priority[index]);
> +	switch (tgu_attr->operation_index) {
> +	case TGU_PRIORITY0:
> +	case TGU_PRIORITY1:
> +	case TGU_PRIORITY2:
> +	case TGU_PRIORITY3:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->priority[index]);
> +	case TGU_CONDITION_DECODE:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->condition_decode[index]);
> +	default:
> +		break;
> +	}
> +	return -EINVAL;
>   }
>   
>   static ssize_t tgu_dataset_store(struct device *dev,
> @@ -73,12 +103,30 @@ static ssize_t tgu_dataset_store(struct device *dev,
>   
>   	guard(mutex)(&tgu_drvdata->lock);
>   	index = calculate_array_location(tgu_drvdata, tgu_attr->step_index,
> -					 tgu_attr->priority,
> +					 tgu_attr->operation_index,
>   					 tgu_attr->reg_num);
>   
> -	tgu_drvdata->priority[index] = val;
> +	if (index == -EINVAL)
> +		return index;
> +
> +	switch (tgu_attr->operation_index) {
> +	case TGU_PRIORITY0:
> +	case TGU_PRIORITY1:
> +	case TGU_PRIORITY2:
> +	case TGU_PRIORITY3:
> +		tgu_drvdata->priority[index] = val;
> +		ret = size;
> +		break;
> +	case TGU_CONDITION_DECODE:
> +		tgu_drvdata->condition_decode[index] = val;
> +		ret = size;
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
>   
> -	return size;
> +	return ret;
>   }
>   
>   static umode_t tgu_node_visible(struct kobject *kobject,
> @@ -95,15 +143,32 @@ static umode_t tgu_node_visible(struct kobject *kobject,
>   	if (tgu_attr->step_index >= drvdata->num_step)
>   		return SYSFS_GROUP_INVISIBLE;
>   
> -	if (tgu_attr->reg_num >= drvdata->num_prio_regs)
> -		return 0;
> +	switch (tgu_attr->operation_index) {
> +	case TGU_PRIORITY0:
> +	case TGU_PRIORITY1:
> +	case TGU_PRIORITY2:
> +	case TGU_PRIORITY3:
> +		if (!drvdata->num_prio_regs)
> +			return SYSFS_GROUP_INVISIBLE;
> +		if (tgu_attr->reg_num < drvdata->num_prio_regs)
> +			return attr->mode;
> +		break;
> +	case TGU_CONDITION_DECODE:
> +		if (!drvdata->num_condition_decode)
> +			return SYSFS_GROUP_INVISIBLE;
> +		if (tgu_attr->reg_num < drvdata->num_condition_decode)
> +			return attr->mode;
> +		break;
> +	default:
> +		break;
> +	}
>   
> -	return attr->mode;
> +	return 0;
>   }
>   
> -static void tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
> +static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   {
> -	int i, j, k, index;
> +	int i, j, k, index = 0;
>   
>   	CS_UNLOCK(drvdata->base);
>   	for (i = 0; i < drvdata->num_step; i++) {
> @@ -111,6 +176,8 @@ static void tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   			for (k = 0; k < drvdata->num_prio_regs; k++) {
>   				index = calculate_array_location(
>   							drvdata, i, j, k);
> +				if (index == -EINVAL)
> +					goto exit;
>   
>   				writel(drvdata->priority[index],
>   					drvdata->base +
> @@ -118,14 +185,28 @@ static void tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   			}
>   		}
>   	}
> +
> +	for (i = 0; i < drvdata->num_step; i++) {
> +		for (j = 0; j < drvdata->num_condition_decode; j++) {
> +			index = calculate_array_location(drvdata, i,
> +						TGU_CONDITION_DECODE, j);
> +			if (index == -EINVAL)
> +				goto exit;
> +
> +			writel(drvdata->condition_decode[index],
> +				drvdata->base + CONDITION_DECODE_OFFSET(i, j));
> +		}
> +	}
>   	/* Enable TGU to program the triggers */
>   	writel(1, drvdata->base + TGU_CONTROL);
> +exit:
>   	CS_LOCK(drvdata->base);
> +	return index >= 0 ? 0 : -EINVAL;
>   }
>   
>   static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   {
> -	int num_sense_input, num_prio_regs, num_step;
> +	int num_sense_input, num_prio_regs, num_step, num_condition_decode;
>   	u32 devid;
>   
>   	devid = readl(drvdata->base + CORESIGHT_DEVID);
> @@ -153,12 +234,28 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   		num_step = TGU_MAX_STEPS;
>   	}
>   	drvdata->num_step = num_step;
> +
> +	num_condition_decode = TGU_DEVID_CONDITIONS(devid);
> +
> +	if (num_condition_decode > TGU_MAX_CONDITION_DECODE) {
> +		dev_warn(drvdata->dev,
> +			"DEVID reports %d condition decode regs, clamping to %d\n",
> +			num_condition_decode, TGU_MAX_CONDITION_DECODE);
> +		num_condition_decode = TGU_MAX_CONDITION_DECODE;
> +	}
> +	drvdata->num_condition_decode = num_condition_decode;
>   }
>   
> -static void tgu_enable(struct tgu_drvdata *drvdata)
> +static int tgu_enable(struct tgu_drvdata *drvdata)
>   {
> -	tgu_write_all_hw_regs(drvdata);
> +	int ret;
> +
> +	ret = tgu_write_all_hw_regs(drvdata);
> +	if (ret)
> +		return ret;
> +
>   	drvdata->enabled = true;
> +	return 0;
>   }
>   
>   static void tgu_disable(struct tgu_drvdata *drvdata)
> @@ -212,7 +309,11 @@ static ssize_t tgu_enable_store(struct device *dev,
>   		if (ret)
>   			return ret;
>   
> -		tgu_enable(drvdata);
> +		ret = tgu_enable(drvdata);
> +		if (ret) {
> +			pm_runtime_put(dev);
> +			return ret;
> +		}
>   	} else {
>   		if (!drvdata->enabled)
>   			return -EINVAL;
> @@ -234,12 +335,13 @@ static const struct attribute_group tgu_common_grp = {
>   	.attrs = tgu_common_attrs,
>   };
>   
> -#define tgu_dataset_rw(name, step_index, priority, reg_num)              \
> -	(&((struct tgu_attribute[]){ {                                   \
> -		__ATTR(name, 0644, tgu_dataset_show, tgu_dataset_store), \
> -		step_index,                                              \
> -		priority,                                                \
> -		reg_num,                                                 \
> +#define tgu_dataset_rw(name, step_idx, operation, reg_idx)                   \
> +	(&((struct tgu_attribute[]){ {                                      \
> +		.attr = __ATTR(name, 0644, tgu_dataset_show,                \
> +				tgu_dataset_store),                         \
> +		.operation_index = operation,                               \
> +		.step_index = step_idx,                                    \
> +		.reg_num = reg_idx,                                         \
>   	} })[0].attr.attr)
>   
>   #define STEP_PRIORITY(step_index, reg_num, priority)              \
> @@ -280,6 +382,24 @@ static const struct attribute_group tgu_common_grp = {
>   		.name = "step" #step "_priority" #priority \
>   	})
>   
> +#define STEP_DECODE(step_index, reg_num) \
> +	tgu_dataset_rw(reg##reg_num, step_index, TGU_CONDITION_DECODE, reg_num)
> +
> +#define STEP_DECODE_LIST(step_index) \
> +	{STEP_DECODE(step_index, 0), \

Similar comment as the STEP_PRIORITY_LIST

> +	 STEP_DECODE(step_index, 1), \
> +	 STEP_DECODE(step_index, 2), \
> +	 STEP_DECODE(step_index, 3), \
> +	 NULL                        \
> +	}
> +
> +#define CONDITION_DECODE_ATTRIBUTE_GROUP_INIT(step)\
> +	(&(const struct attribute_group){\
> +		.attrs = (struct attribute*[])STEP_DECODE_LIST(step),\

Same comment  as the STEP_PRIORITY_LIST


With that:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

