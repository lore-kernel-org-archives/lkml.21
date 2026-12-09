Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813723;
	b=QTRbXcC2VF+fbdVWfDYeUlXfESDa6Q38DahZ71FuXMoADpXf/cRQwa19gx+jKM6i34rq
	 /Gj9NjettWU+1OYRihgxPRfDWfjC3WWX9Fv8LdHgQp5NmU9p7HryxsWQJjHygQaNqPVhV
	 +vMS2UbGEUcEX96fUdXuiUWtkjtx3DOzwGjSGkB2I0EvO34kpwVin+V56sqLxqOnq+NKa
	 F1PC7YR9MY85aFH7J256AKNJIKCsyN4VhUk4SaR7QFSzOPGa3A9aykxnhrQT/I1687vNo
	 E/NUAsPcxz0QObP/MXZm+tyFdgCCnB5M4OPNPTQqbWPtAjWqmH3dsraRLdH3cAzkZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813723;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uNU5UeUOZt4rDxjYrsHiEIEmpcVl9TQyvmgZM2LUvYA=;
	b=ZyohfvbCG4Wm/RFuXV/rbKw10Am53XAha7smjkCblUBbOMFontiF+DKZir5todZ0w8tQ
	 oNnVgdTRNBlqAYriexitMznKQIsVAquUh933H/WCgQlpl3m1RYUZtvCOVVuQUDNzxUGTD
	 YNoVz/QYLVoYMpIBgzeGcVvBge5IVciOG30eVs6j/UqxM1habUTOav5ZpyCtkOfbal7HJ
	 RCbv/Mfuy2+MdW0DNJCG3uOhbVq26xay8zKdD2tkPUDMVBEu4yC/ocBH62KCsAe41c8fn
	 l8A1y58nN7yJWEcxauuAP4bsn+XhanODOHZMjinENeEQRYjvjkbfIByK7bjcLCprFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NC5Y2lSM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0753F606A32D;
	Wed,  9 Dec 2026 10:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0753F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NC5Y2lSM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EDBE1476;
	Wed,  9 Dec 2026 02:55:19 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 467BB3F7B4;
	Wed,  9 Dec 2026 02:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796813721; bh=zvwH9avpl2aOGLrxeShB0AvAhKstKWeWlTpkZyFW7Js=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NC5Y2lSM8poXSHm1OkCYsKLDSyIYCBGtviPIdtioF7YkllNZl6M4F9+lAGKq8IrNM
	 i9L+rSNNMwBPrZfVXthDyxZ3MGk+E+TVhNwval4QujXq1edNmOsN5TQ5YZiAq5GxFr
	 i/Q90bvVHhgiEQw7WNtBn0+vByf7PSra7Qw/LXrc=
Message-ID: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Date: Wed, 9 Dec 2026 10:55:17 +0000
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
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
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
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Add driver to support device TGU (Trigger Generation Unit).
> TGU is a Data Engine which can be utilized to sense a plurality of
> signals and create a trigger into the CTI or generate interrupts to
> processors. Add probe/enable/disable functions for tgu.
> 
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---

...

> +
> +static const struct amba_id tgu_ids[] = {
> +	{
> +		.id = 0x000f0e00,
> +		.mask = 0x000fffff,
> +	},

AI review complains about this :

" [P1] TGU can bind to TPDM devices — drivers/hwtracing/qcom/tgu.c:821, 
introduced by 0463370b7707.
      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
wrong register programming interface. AMBA does not use the DT 
compatible to disambiguate. Preserve bits 23:20 in the mask."

Please could you fix this ?

Suzuki

