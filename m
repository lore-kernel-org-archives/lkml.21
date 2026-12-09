Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811658;
	b=hGk4M8NKSVHxn/TNTnRxANfzrXGAKVon54ssRpZnmqTZFLsjxZUaRIJtHN+IYGLLvg98
	 0i5x0c4DmHSL60KKN0n3QZwDZCi8L6IVA1//5bCqwUXcEFS7lKWnXzwxFhCznQEkPr+NC
	 YxyukXB6vAb7d/DH1VgG5wv21tweobX8a3oTR6WsTa5i+sIgRw9YAHNfO83/oZ3iE1yXW
	 2zw4UE7E5IHyQQxpQMNpUBPL3HDWY1ksUAjz8hcvy7Syy3gVijIh/Q1JBBCdrGoZYYe+V
	 BERWCsrYw+DBJpgZzQJHJgbRit3u5JTuSjjBWZ25lE832CK319/u6fcGOltIcffaYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811658;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NPJeui3GTV8Jf/ICeh2Ji4CwCN/s697lN1vbVmV2EcI=;
	b=BPmqLJQPEoaAx89emvn+U+RKOig62gTMs3rNExtLP8qUuHHiIhZbVvzvn4e6gWAoggjq
	 PvIfbHKNlWh6rRDBMOl3VzFCrZQZxitCpwvdtR34UTvyor7oS/bpodKK+utq/U4VILH0p
	 ulCFz82myxUlCLR1Qc8T6DsGjLDms3LhddZnAH2aZwn/NRWUjcJ2h+UaK3aHeP68PWPaf
	 zkK4pSebuIUd9SEWDH6paPtY0duHtUaVzyUgdkf/J3pCyWaby5ij75FeGFU0M2G72YVVl
	 N4TZoJ/zWCCrF+eRMsOT91Ch9+uETrMLogNJIpD+izwVYDZqBjK49Ijxff4ScexQt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBZIOohF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B315F606A31D;
	Wed,  9 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B315F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBZIOohF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DF6AE1476;
	Wed,  9 Dec 2026 02:20:53 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7B2973F7B4;
	Wed,  9 Dec 2026 02:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796811656; bh=KBQUysf1fB/UNhDyDket8HlS51NVxNrQTottDOaxliU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XBZIOohFpXQtO2RvlICzEavk3sYTLFKIjHuKFNOucjJoMjUw+qoJhrCGT2Pwr5B9w
	 WmWEemZsC4EeFaDAER8drXwWSC0M7sTturlKzWPh4VyQ7PUCoI6h3mXJNh0Yz0vmjZ
	 DHH7CnXWAuaWSFj5/ytWIiPUIOT3szL9e6oOP60Y=
Message-ID: <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Date: Wed, 9 Dec 2026 10:20:52 +0000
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
Subject: Re: [PATCH v19 7/8] qcom-tgu: Add timer/counter functionality for TGU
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
 <20261117073305.3854951-8-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-8-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Add counter and timer node for each step which could be
> programed if they are to be utilized in trigger event/sequence.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  14 ++
>   drivers/hwtracing/qcom/tgu.c                  | 120 +++++++++++++++++-
>   drivers/hwtracing/qcom/tgu.h                  |  39 ++++++
>   3 files changed, 172 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index c30b58166a0f..71187071cbc8 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -37,3 +37,17 @@ Description:
>   		(RW) Set/Get the default next action for a specific step of the
>   		TGU. This is the last register of the condition select region
>   		and is applied when none of the numbered select registers match.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_timer/reg[0:1]
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the timer value with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_counter/reg[0:1]
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the counter value with specific step for TGU.
> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index dc4e60380565..5045c0f344d0 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c
> @@ -63,6 +63,10 @@ static int calculate_array_location(struct tgu_drvdata *drvdata,
>   			reg_index = drvdata->num_condition_select - 1;
>   		return step_index * (drvdata->num_condition_select) +
>   			reg_index;
> +	case TGU_COUNTER:
> +		return step_index * (drvdata->num_counter) + reg_index;
> +	case TGU_TIMER:
> +		return step_index * (drvdata->num_timer) + reg_index;
>   	default:
>   		break;
>   	}
> @@ -105,6 +109,12 @@ static ssize_t tgu_dataset_show(struct device *dev,
>   	case TGU_CONDITION_SELECT:
>   		return sysfs_emit(buf, "0x%x\n",
>   				drvdata->condition_select[index]);
> +	case TGU_TIMER:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->timer[index]);
> +	case TGU_COUNTER:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->counter[index]);
>   	default:
>   		break;
>   	}
> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device *dev,
>   		tgu_drvdata->condition_select[index] = val;
>   		ret = size;
>   		break;
> +	case TGU_TIMER:
> +		tgu_drvdata->timer[index] = val;
> +		ret = size;
> +		break;
> +	case TGU_COUNTER:
> +		tgu_drvdata->counter[index] = val;
> +		ret = size;
> +		break;
>   	default:
>   		ret = -EINVAL;
>   		break;
> @@ -199,6 +217,18 @@ static umode_t tgu_node_visible(struct kobject *kobject,
>   		if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
>   			return attr->mode;
>   		break;
> +	case TGU_COUNTER:
> +		if (!drvdata->num_counter)
> +			return SYSFS_GROUP_INVISIBLE;
> +		if (tgu_attr->reg_num < drvdata->num_counter)
> +			return attr->mode;
> +		break;
> +	case TGU_TIMER:
> +		if (!drvdata->num_timer)
> +			return SYSFS_GROUP_INVISIBLE;
> +		if (tgu_attr->reg_num < drvdata->num_timer)
> +			return attr->mode;
> +		break;
>   	default:
>   		break;
>   	}
> @@ -249,6 +279,30 @@ static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   				drvdata->base + CONDITION_SELECT_OFFSET(i, j));
>   		}
>   	}
> +
> +	for (i = 0; i < drvdata->num_step; i++) {
> +		for (j = 0; j < drvdata->num_timer; j++) {
> +			index = calculate_array_location(drvdata, i, TGU_TIMER, j);

minor nit: Since you are respinning, it would be good to use meaningful
loop variables, for all loops. e.g.

	for (step = 0; step < drvdata->num_step; step++)
		for (timer = 0; ...)

And similarly for the "prio" rity. It may be even fine to use:

s, t, p, rather than i, j, k which is confusing when you see how they 
are used in the functions.



> +
> +			if (index == -EINVAL)
> +				goto exit;
> +
> +			writel(drvdata->timer[index],
> +				drvdata->base + TIMER_OFFSET(i, j));
> +		}
> +	}
> +
> +	for (i = 0; i < drvdata->num_step; i++) {
> +		for (j = 0; j < drvdata->num_counter; j++) {
> +			index = calculate_array_location(drvdata, i, TGU_COUNTER, j);
> +
> +			if (index == -EINVAL)
> +				goto exit;
> +
> +			writel(drvdata->counter[index],
> +				drvdata->base + COUNTER_OFFSET(i, j));
> +		}
> +	}
>   	/* Enable TGU to program the triggers */
>   	writel(1, drvdata->base + TGU_CONTROL);
>   exit:
> @@ -260,7 +314,8 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   {
>   	int num_sense_input, num_prio_regs, num_step;
>   	int num_condition_decode, num_condition_select;
> -	u32 devid;
> +	int num_timers = 0, num_counters = 0;
> +	u32 devid, devid2;
>   
>   	devid = readl(drvdata->base + CORESIGHT_DEVID);
>   
> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   		num_condition_select = TGU_MAX_CONDITION_SELECT;
>   	}
>   	drvdata->num_condition_select = num_condition_select;
> +
> +	devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
> +
> +	if (TGU_DEVID2_TIMER0(devid2))
> +		num_timers++;
> +	if (TGU_DEVID2_TIMER1(devid2))
> +		num_timers++;
> +
> +	if (TGU_DEVID2_COUNTER0(devid2))
> +		num_counters++;
> +	if (TGU_DEVID2_COUNTER1(devid2))
> +		num_counters++;
> +
> +	drvdata->num_timer = num_timers;
> +	drvdata->num_counter = num_counters;
>   }
>   
>   static int tgu_enable(struct tgu_drvdata *drvdata)
> @@ -487,6 +557,38 @@ static const struct attribute_group tgu_common_grp = {
>   		.name = "step" #step "_condition_select" \
>   	})
>   
> +#define STEP_TIMER(step_index, reg_num) \
> +	tgu_dataset_rw(reg##reg_num, step_index, TGU_TIMER, reg_num)
> +
> +#define STEP_TIMER_LIST(step_index) \
> +	{STEP_TIMER(step_index, 0), \
> +	 STEP_TIMER(step_index, 1), \
> +	 NULL                       \
> +	}
> +
> +#define TIMER_ATTRIBUTE_GROUP_INIT(step)\
> +	(&(const struct attribute_group){\
> +		.attrs = (struct attribute*[])STEP_TIMER_LIST(step),\
> +		.is_visible = tgu_node_visible,\
> +		.name = "step" #step "_timer" \
> +	})
> +
> +#define STEP_COUNTER(step_index, reg_num) \
> +	tgu_dataset_rw(reg##reg_num, step_index, TGU_COUNTER, reg_num)
> +
> +#define STEP_COUNTER_LIST(step_index) \
> +	{STEP_COUNTER(step_index, 0), \
> +	 STEP_COUNTER(step_index, 1), \
> +	 NULL                         \
> +	}

Same as the previous ones.

With the above addressed:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Suzuki
