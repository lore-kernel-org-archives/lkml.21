Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813635;
	b=hVS1VVJkTfPphJ7b+x1FxX6yYNVVBunitkduWLzVOkxT8JWOdkzWT0fxXKwBGXj6Cehh
	 nmW/B4/1oZ+QHWce85IwDTFFkGxynMPf6wvfOEbERmepwzdHsDSGBem/7AI1bR/7I2fkp
	 mAR8nEzCfjc6jUu3Qve6w4vLlxQGpyeAIm8G0aPyUbeoU1C6gyUMNiWmeFe+2z2/rrR+V
	 Rw94jZNCfkYon0MpBEzsrIkJWhfc2fif9qm4oe50EAosJ4B0blIzU1/rcWCpHpXWaeZ3p
	 odvaV2h9i5YpOAefhakoZ/suPX5ko5NlKiZ0pHG15+E10tEC/QBpraNncI8CS1hvnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813635;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Wsitez6TdJWybv1FmBMw/7oCy3vK1d/KdeLDkprHjvE=;
	b=FJZuGABDDP7xBI0h87QJVG4XMUjYomGUAGgXgC3+z4FWMmTdFcgZTY7NjGIxUDvF6PUq
	 CcI60W/iMtaWC/rG3C55CSksJaQ0kfZZq3/qC5QuAD5vGNYGbCIPL5BFKHikloRDGvqpM
	 8Q9MpKHPyCeEQrkltlLGgaIhkIx0rlsXY6v3q1tRdRn8lMulaqqmieeFfQTUMS5Z+w/yh
	 vIJCP8c3w0zWTkqUs7IDq0T/hbdw1+7zlFApENyKQ0h9Z50U7gZXYPaz+hgXBisulVsGC
	 xbxModElWpi4PY8fR15rZQZ0XtlpGU4+BUwYO13sudWbx2mDopuJH2BypncJuqwOU0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BHYYowhq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E81E7606A32D;
	Wed,  9 Dec 2026 10:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BHYYowhq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 13B641476;
	Wed,  9 Dec 2026 02:53:51 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A69B43F7B4;
	Wed,  9 Dec 2026 02:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796813633; bh=+u63F4MlpOHFDQJvTwHz4uMlISi51iqCFvj0If2ilVg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BHYYowhq6ef5WOqm/+qqGv86IpX3m5kvmVAIFzPNwArLnRmmXKJQAvx7lTvY0lX4Z
	 Irl2wIrpqPJuN/EWK5tEvNml16jVMwyssZUygAC7DoW6b5C3ABhn04ofgVOtNzPhZu
	 NzTEMAK31I9fXGQ0s+Ss3c1KzPlXylkiGb4fwgjc=
Message-ID: <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Date: Wed, 9 Dec 2026 10:53:50 +0000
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
Subject: Re: [PATCH v19 8/8] qcom-tgu: Add reset node to initialize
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
 <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Add reset node to initialize the value of
> priority/condition_decode/condition_select/timer/counter nodes.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  7 ++
>   drivers/hwtracing/qcom/tgu.c                  | 85 +++++++++++++++++++
>   2 files changed, 92 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index 71187071cbc8..b3a2fb9cba6e 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -51,3 +51,10 @@ KernelVersion:	7.5
>   Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
>   Description:
>   		(RW) Set/Get the counter value with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/reset_tgu

Minor nit: "reset" is good enough ? The user knows they are dealing with 
a TGU.


Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

