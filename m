Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317980;
	b=N4NUGJQlOHQbvsEijazolN9SVwdf1qofMwOQn6wlHlObxB/a5jSWsHwFEmBuqK5CI5/C
	 xSPtKoBtEKT1RnB/opmYs10ENHIN+4Me7B+Nee7CKrcTJAQfiHQtqjNh/gxhpJWBvJY//
	 520B3wHRfUrObUFDEDOKZV0MBpoKbg7blRQLY1EKy7VuGkui6WgWpqEwjS3LwfGQ4Sygs
	 HzKXV6l2mhkBhBCbG1C2DJf3nsyRlwqZ0S8fGijC9oeKkVo7407tgegVJcf4fFhrOrvjW
	 1570gDr0EWkaknVDMkIBxaL+wuC2Y0PNd48wpf+rJkkdKY8at+PCf72BmSg8Xwl56Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317980;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ANJvJeI54P6eayp9zekFHTYektDMiGDX1SdeqQys+lw=;
	b=F3JG1X1jiB1F0qnVJlxSWnyqKH1VqFI0ZoHRJZitKvHqEO6eSuDPKhzvdaaTVABjYBay
	 VbU6b+TbE2cTm8eMKkPQl2eW9D3NUy+dliNGgfW6L+hx4JpqSg7wS4dih5Xa1SUFCTfxC
	 rO3ucZW6Yu3wkEXuVEAxdSc4rDSEGGzz3/gdJJ4C6Nt6s8lU8g2Wd+tOiOt6WTieP99HC
	 ZeGMrEvJ25DUGD34W3UzbWsfItU7YRkW15RCIsiIPJNeCT/0D8pnrd4Fo6AsZThaSS/w7
	 ycd2z7lYVx8auqQBpe3KmuLVPq/n+3Gd/p6KtT5W6JGu8PnOnzhlz9n0/JgocqvW8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rfpvHe63;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EE1B606A322;
	Thu,  3 Dec 2026 17:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rfpvHe63
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E9B981477;
	Thu,  3 Dec 2026 09:12:55 -0800 (PST)
Received: from [10.57.33.131] (unknown [10.57.33.131])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 45ABA3F7D8;
	Thu,  3 Dec 2026 09:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796317978; bh=RkjaO2UTWu1YNSH1IsgbiDwLZ336lidtNRHyhsahsFQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rfpvHe63PDVpWykRVly0F5EUQAvnv9GtHWMWMLOcolcT16naEmjgO8XapG8n7F/oj
	 jaG1xCjH7P/6rcd+fZhRspfFSNjQ9qS4IHpRHwZSiD7vqehgJYqnd0TfcWvkroN1d6
	 1OyyuTVmpnSl/PIkYvWu2TK6YT4Ce+JcoCv03sdo=
Message-ID: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
Date: Thu, 3 Dec 2026 17:12:50 +0000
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
Content-Language: en-GB
To: Joonhoe Kim <26rote@gmail.com>, mike.leach@arm.com,
 james.clark@linaro.org, andersson@kernel.org, konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 leo.yan@arm.com, jinlong.mao@oss.qualcomm.com, tao.zhang@oss.qualcomm.com,
 jie.gan@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com, abelvesa@kernel.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261203145953.1889-2-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Rob, Krzystoff

On 03/12/2026 14:59, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
> bus reads them to match a driver unless arm,primecell-periphid gives
> the ID.
> 
> Allow the property. primecell.yaml is not referenced because this
> binding also covers qcom,coresight-static-tpdm, which is not an AMBA
> device; primecell.yaml still sets the property type for AMBA nodes.
> 
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
>   .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> index c7301f1b28c13..7eb49815c26c6 100644
> --- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
> @@ -83,6 +83,10 @@ properties:
>       description:
>         Description of a coresight device.
>   
> +  arm,primecell-periphid:
> +    description:
> +      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
> +

Do we need such DT bindings changes ? This is indeed a documented 
property for AMBA (arm,primecell) and is used by the AMBA bus driver
alone. What is the recommendation ?

Suzuki

>     clocks:
>       maxItems: 1
>   

