Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757646;
	b=okNAVU3VM7E2l6jIT/fnn2MvFo3U2OfhYdHnwBuh1eyypsm28hCuv6j1jwHATIY//QXR
	 vLwrKxbwVrcHcljRyHO7/UZ+OQJRnGA4bR+hjZSQgmyKyZfFm8h1ajMdgn9UGcBmfD778
	 yxoLNa55Jnb/8TdAV7HNzn1jpa9UuTSGPRg35Gez1fMpRNeAj9E/X/eGoa0MUCxgwRWfL
	 Pp+NxhbjiOnObG04x+Lk0V3FnEpV+Bxx60cEH0oZ7VCgm5pL52WnDDiZav3jbXxo2Fb24
	 a2Vjccql+TNTaqx5OwOy6y8IvBmRDIaQ6891Yy4QhYR5Kg3s42iNsgyuvm2FTkpWmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757646;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CHOavRBWqMv4XgetpcRnWlEI+Z0ulPhNZuTzM6BHF3U=;
	b=SufNvzXNx32zR9NLpYinclag6DqvoVIKcKIY1g31GyDWAeV1JAsGyldXov5zNTa7I1QZ
	 e7uPczHXuBohj39WBaLit0B3KAkM6VZ79jQy9NXRAqVNPIbqApRhSGN4ipqdhx6H/Z2ri
	 ScBnsmChfsjcCOCKhqyVOegw57NQYCPeSL3q8LqaBJVJRiRT157p7lPvOWSEJfICyx64J
	 4jI5Gv9JMgJ0qW1XtG7/RaGDS7E/11t2B9gIwRZ4Kn9DC68SWlXCO5GQKo4SsiMlMBmPf
	 Bzjz+nMTwTQYAJ6GmYVcNahRdil6Y8jdYAszVrVaBF9qMKrFir6aCavoaKhpeprt5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WnoW05ka;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C28C2606A31D;
	Tue,  8 Dec 2026 19:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WnoW05ka
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44E4C1476;
	Tue,  8 Dec 2026 11:20:42 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D16FB3F632;
	Tue,  8 Dec 2026 11:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757645; bh=Q7rsy71rFSosHaEj/o9bYJ1DJ+UekfwCKuwgg4IwYw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WnoW05kak/Y2G1FJWe5irxURkIaNAHHEMVlgNcRrIXRtcF5H30BrNGi7E7i1BIC6E
	 eW450A2xO7J2Sjey4kPyHFFxvKyMmVXWugv8GYNDOWK2T3SKuU4c8B3mfaLDBa9hsI
	 1WF6sArVq+Xl2Uc9zOMzeRg1a9VUFn8dmKmOcbfA=
Message-ID: <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Date: Tue, 8 Dec 2026 19:20:41 +0000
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
Subject: Re: [PATCH v19 4/8] qcom-tgu: Add signal priority support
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
 <20261117073305.3854951-5-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-5-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Like circuit of a Logic analyzer, in TGU, the requirement could be
> configured in each step and the trigger will be created once the
> requirements are met. Add priority functionality here to sort the
> signals into different priorities. The signal which is wanted could
> be configured in each step's priority node, the larger number means
> the higher priority and the signal with higher priority will be sensed
> more preferentially.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |   7 +
>   drivers/hwtracing/qcom/tgu.c                  | 211 ++++++++++++++++++
>   drivers/hwtracing/qcom/tgu.h                  |  79 +++++++
>   3 files changed, 297 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index 798a0e51e27a..3be0b912c937 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -7,3 +7,10 @@ Description:
>   		Accepts only one of the 2 values -  0 or 1.
>   		0 : disable TGU.
>   		1 : enable TGU.

...

>   
> +#define tgu_dataset_rw(name, step_index, priority, reg_num)              \
> +	(&((struct tgu_attribute[]){ {                                   \
> +		__ATTR(name, 0644, tgu_dataset_show, tgu_dataset_store), \
> +		step_index,                                              \
> +		priority,                                                \
> +		reg_num,                                                 \
> +	} })[0].attr.attr)
> +
> +#define STEP_PRIORITY(step_index, reg_num, priority)              \
> +	tgu_dataset_rw(reg##reg_num, step_index, priority, reg_num)
> +
> +#define STEP_PRIORITY_LIST(step_index, priority) \
 > +	{STEP_PRIORITY(step_index, 0, priority), \

nit:

	(struct attribute*[]) {				\
	 STEP_PRIORITY(step_index, 0, priority), 	\

> +	 STEP_PRIORITY(step_index, 1, priority),  \
> +	 STEP_PRIORITY(step_index, 2, priority),	 \

...

> +	 NULL                   \
> +	}
> +
> +#define PRIORITY_ATTRIBUTE_GROUP_INIT(step, priority)\
> +	(&(const struct attribute_group){\
> +		.attrs = (struct attribute*[])STEP_PRIORITY_LIST(step, priority),\

and:
		.attrs = STEP_PRIORITY_LIST(step, priority),	\


With those addressed

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

