Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004264;
	b=V3c1PAb438C/DbSV4vNi5iBOr2dpcR+NyX0VV081xBFy+RGK5Ebs9vUQwo2efzFHOUaz
	 KP7bP0W3wz78veAi/12VJBn5QILISZa0qa9NrsWcioDsI2EUaeUXyQgj6zNyeADElw8Lo
	 z+2Mt0V6EOm9Mzo1J38hDaJNQ8qJ/6hRTfifQCyTG56zQTJEenY9L4b6PMw94OPBkThlP
	 uxf8c5kFYBHojzdffvtc0Uw/p8mf6QTiwA9ZVvyHl8ab631R/1SmqEVOn7yIEans5d/fA
	 PH1cvEyhtLrNQpF0lrjy1gPjPS1Qv5ZrQGeW4grWgkFWRxiTNCwPtCAM5XVZN+oP0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004264;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r0puiSo5sBfPBxvA0jbfzTvWMRfQpF09jwphIc1PWhU=;
	b=loRbj8FHYSP8KqQaZ1HCNsvlm63mfCcrpDEH4iq155mtG9OiMCRji9Qjnm+OWyIvqBuR
	 KmJqaZVtV++4Cqft5b8WWJ+GPzPox91pVIFfRCnhiXu1k6FSra7NUPOpEm1aYppTSEdM6
	 0PxiS0fsIs9aFG8+TC57ub5ZqEARcCntU7rFwv0vXSWKzYGA7DNRTAD2ZJEFJJdXQOJrD
	 X1VZx7I/BIlvIS+djcU73OJPVQjqTNnJPnzGbrKD16BNp84bq2urYhdv7TS81kgdpYiey
	 NSJTRo63WoN/CzhrsWh/sYvMcJ46R9afcrT49wt0pDSw7fobYPvzUa22NaCLhVSowJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Tzoyo7a8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39561606A31A;
	Fri, 11 Dec 2026 15:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39561606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Tzoyo7a8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B7007143D;
	Fri, 11 Dec 2026 07:51:00 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A8F8D3F7B4;
	Fri, 11 Dec 2026 07:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004263; bh=XaSlHBvu1K43fibq/xuazWB4wFCGuVM1eO5nHxOiZPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tzoyo7a8KZ0/ljya8QFujz4ttYbG2mb/E8XfT2RMNUUlJ3H9M3492k7P/cxOXq2rB
	 R3AZddKFyfKFMENDFE+4hAZsVYjJRT6oFWmr+BKb2DVKvBCpAY7uxNR1/CkbbQbuwE
	 5/ZXYsrYrBKBMSLArSGXtdZCrm2vvNr+49FSuhNY=
Message-ID: <21ace9d0-c23a-4a6f-95e3-aa2ba8d1965b@arm.com>
Date: Fri, 11 Dec 2026 15:50:47 +0000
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
Subject: Re: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Will Deacon <will@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 3:30 pm, Abel Vesa wrote:
[...]
> +static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
> +{
> +	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> +	struct arm_smmu_device *smmu = smmu_domain->smmu;
> +	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(smmu->dev);

Oh, and I guess you could also change this to get_if_active, as there 
would now clearly be no need to wake the SMMU up just for some register 
writes that will be done by the next resume anyway.

Cheers,
Robin.

> +	if (ret < 0) {
> +		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> +		return;
> +	}
> +
> +	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
> +	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
> +	pm_runtime_put_autosuspend(smmu->dev);
> +}
