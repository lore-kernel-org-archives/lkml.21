Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758180;
	b=vzoVe9yfRB4EnNt87qSTiSyNlaLpAuNJeXq8lFI0CW6yFJFErUTTSRqAkl7+QSIeKx50
	 foki5w47lvQ8gx0Ok51a56j/Bkx+89ynwzEQOt7iqEpYMc3OY+K9s2q2CIuRjqOEIT/ZS
	 UmajL2Z0nrjXd62UbdaWX0pM1zKr6m/ikxDuw3PnDo4/9G4lLdV0nA1TbIbpNObfsMljZ
	 f3en+4ZSHx9o11pD7mzuaiC8bVeW3S0VdW1nXJpjdVtYmuu+JwhnXZih5EYGyqnYS2Vzb
	 cmjNIVRUwIRzDvPRmhCv9bOLwBvzixH63hCnv1xa0cs2PiR46dNDxTP3Ap4BHWlT4iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758180;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kAEL0pg3krpuarwNIDHS85bmuSRwuQrz/PrVQIYK1us=;
	b=bbOUHZNdH2Jv/3aIgpDzehuu4MPNrP+rVoZROR7/o8wMzk6GM1PRW9jZFoEMql8L0B8t
	 85svUk9+Muu1dFS+2VU4o73w4FgYag29/fmXcY3B935Bm1nXj0PCwRqmckHjI4tdpBhe6
	 QOIOuVOLRnqAEgIZigewSKoIKToQrwvElPIZkzswgIjaLNQaA+JOnr7Fp47U2CWJIZcJe
	 X0az5Nq0kazvyTszTvQoMnATtElbDgHbbx3Cw34lYBVeUkeSkv3bJPkrykwaJXPPCTopo
	 jyNIXPvmV0+wHZIeLIDXfRQ7xr3HQ8KOliG6D/Gi2vwwFtb5C/QUloSb29ha7Evt8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B38BujJG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C6ED606A31D;
	Tue,  8 Dec 2026 19:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B38BujJG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 370851476;
	Tue,  8 Dec 2026 11:29:36 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3AE273F632;
	Tue,  8 Dec 2026 11:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796758178; bh=dv7pIe4YqL1BAvYrylB3M7kbOjIKTMfEAU4zCL3aF9I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B38BujJGiMAEzovsORj63IysZR8pcV3l3fHEbeXfaIvvWienH2pRtXb2KbrhnsJL6
	 dW3Gk0xakzR6f3Q8FFPfXj3VKi45CFbKBXImpkKnTdIyd6buZ/i4txZYXurtmCr7e7
	 0EFnWfzd2YQfvhcnPe9euEnIPb1uCWBSNEDJhQnA=
Message-ID: <5ac3adf8-0120-4eda-beed-5c1b74e114c4@arm.com>
Date: Tue, 8 Dec 2026 19:29:34 +0000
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
Subject: Re: [PATCH v19 6/8] qcom-tgu: Add support to configure next action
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
 <20261117073305.3854951-7-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-7-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Add "select" node for each step to determine if another step is taken,
> trigger(s) are generated, counters/timers incremented/decremented, etc.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    | 16 +++
>   drivers/hwtracing/qcom/tgu.c                  | 97 ++++++++++++++++++-
>   drivers/hwtracing/qcom/tgu.h                  | 21 +++-
>   3 files changed, 132 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index c7e6f13da83d..c30b58166a0f 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -21,3 +21,19 @@ KernelVersion:	7.5
>   Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
>   Description:
>   		(RW) Set/Get the decode mode with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_condition_select/reg[0:3]
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the next action with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_condition_select/default
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the default next action for a specific step of the
> +		TGU. This is the last register of the condition select region
> +		and is applied when none of the numbered select registers match.
> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index 5562b3d83ff9..dc4e60380565 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c
> @@ -23,6 +23,18 @@ struct tgu_attribute {
>   	u8 reg_num;
>   };
>   
> +/*
> + * The last register of the 'condition select' region is the next-action
> + * ('default') register. Its position depends on the runtime value of
> + * num_condition_select, so it is exposed as a dedicated statically named
> + * "default" attribute carrying a sentinel reg number, rather than renaming
> + * a shared static attribute at runtime.
> + *
> + * Must fit in struct tgu_attribute.reg_num (u8) while staying outside every
> + * legitimate reg_num range (0..23 across priority/decode/select).
> + */
> +#define TGU_SELECT_DEFAULT_REG 0xff
> +
>   /*
>    * drvdata->priority is a flat [priority][step][reg] array.
>    */
> @@ -41,6 +53,16 @@ static int calculate_array_location(struct tgu_drvdata *drvdata,
>   	case TGU_CONDITION_DECODE:
>   		return step_index * (drvdata->num_condition_decode) +
>   			reg_index;
> +	case TGU_CONDITION_SELECT:
> +		/*
> +		 * The 'default' register is the last one in the select region;
> +		 * it is exposed with a sentinel reg number, translated here to
> +		 * its actual position.
> +		 */
> +		if (reg_index == TGU_SELECT_DEFAULT_REG)
> +			reg_index = drvdata->num_condition_select - 1;
> +		return step_index * (drvdata->num_condition_select) +
> +			reg_index;
>   	default:
>   		break;
>   	}
> @@ -80,6 +102,9 @@ static ssize_t tgu_dataset_show(struct device *dev,
>   	case TGU_CONDITION_DECODE:
>   		return sysfs_emit(buf, "0x%x\n",
>   				drvdata->condition_decode[index]);
> +	case TGU_CONDITION_SELECT:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->condition_select[index]);
>   	default:
>   		break;
>   	}
> @@ -121,6 +146,10 @@ static ssize_t tgu_dataset_store(struct device *dev,
>   		tgu_drvdata->condition_decode[index] = val;
>   		ret = size;
>   		break;
> +	case TGU_CONDITION_SELECT:
> +		tgu_drvdata->condition_select[index] = val;
> +		ret = size;
> +		break;
>   	default:
>   		ret = -EINVAL;
>   		break;
> @@ -159,6 +188,17 @@ static umode_t tgu_node_visible(struct kobject *kobject,
>   		if (tgu_attr->reg_num < drvdata->num_condition_decode)
>   			return attr->mode;
>   		break;
> +	case TGU_CONDITION_SELECT:
> +		/*
> +		 * The next-action ('default') register is exposed as its own
> +		 * statically named attribute and is always present. The numbered
> +		 * data registers occupy the positions before it.
> +		 */
> +		if (tgu_attr->reg_num == TGU_SELECT_DEFAULT_REG)
> +			return attr->mode;
> +		if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
> +			return attr->mode;
> +		break;
>   	default:
>   		break;
>   	}
> @@ -197,6 +237,18 @@ static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   				drvdata->base + CONDITION_DECODE_OFFSET(i, j));
>   		}
>   	}
> +
> +	for (i = 0; i < drvdata->num_step; i++) {
> +		for (j = 0; j < drvdata->num_condition_select; j++) {
> +			index = calculate_array_location(drvdata, i,
> +						TGU_CONDITION_SELECT, j);
> +			if (index == -EINVAL)
> +				goto exit;
> +
> +			writel(drvdata->condition_select[index],
> +				drvdata->base + CONDITION_SELECT_OFFSET(i, j));
> +		}
> +	}
>   	/* Enable TGU to program the triggers */
>   	writel(1, drvdata->base + TGU_CONTROL);
>   exit:
> @@ -206,7 +258,8 @@ static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   
>   static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   {
> -	int num_sense_input, num_prio_regs, num_step, num_condition_decode;
> +	int num_sense_input, num_prio_regs, num_step;
> +	int num_condition_decode, num_condition_select;
>   	u32 devid;
>   
>   	devid = readl(drvdata->base + CORESIGHT_DEVID);
> @@ -244,6 +297,17 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   		num_condition_decode = TGU_MAX_CONDITION_DECODE;
>   	}
>   	drvdata->num_condition_decode = num_condition_decode;
> +
> +	/* The select region has an additional 'default' register. */
> +	num_condition_select = TGU_DEVID_CONDITIONS(devid) + 1;
> +
> +	if (num_condition_select > TGU_MAX_CONDITION_SELECT) {
> +		dev_warn(drvdata->dev,
> +			"DEVID reports %d condition select regs, clamping to %d\n",
> +			num_condition_select, TGU_MAX_CONDITION_SELECT);
> +		num_condition_select = TGU_MAX_CONDITION_SELECT;
> +	}
> +	drvdata->num_condition_select = num_condition_select;
>   }
>   
>   static int tgu_enable(struct tgu_drvdata *drvdata)
> @@ -400,6 +464,29 @@ static const struct attribute_group tgu_common_grp = {
>   		.name = "step" #step "_condition_decode" \
>   	})
>   
> +#define STEP_SELECT(step_index, reg_num) \
> +	tgu_dataset_rw(reg##reg_num, step_index, TGU_CONDITION_SELECT, reg_num)
> +
> +#define STEP_SELECT_DEFAULT(step_index) \
> +	tgu_dataset_rw(default, step_index, TGU_CONDITION_SELECT, \
> +			TGU_SELECT_DEFAULT_REG)
> +
> +#define STEP_SELECT_LIST(step_index) \
> +	{STEP_SELECT(step_index, 0), \

Similar to the others.

> +	 STEP_SELECT(step_index, 1), \
> +	 STEP_SELECT(step_index, 2), \
> +	 STEP_SELECT(step_index, 3), \
> +	 STEP_SELECT_DEFAULT(step_index), \
> +	 NULL                             \
> +	}
> +
> +#define CONDITION_SELECT_ATTRIBUTE_GROUP_INIT(step)\
> +	(&(const struct attribute_group){\
> +		.attrs = (struct attribute*[])STEP_SELECT_LIST(step),\

^^^

With the above addressed:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


