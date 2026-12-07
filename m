Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639640;
	b=GQ4BRmWxTmJd5xXJFsvrx7Gmrgv8U7URAcjbZBOh9no6GM2odEsOMX/Gfu75vhxVzfdA
	 JUb+oHUmDrnDk86EC/95VugVglQBX4i37UfiIZ/mppHjG4YwtHMguSx/yNwnI5w0mlwoX
	 Sz2GdS+Q7mBSjSAYKFLnD44nAhBdEX/PKdu2Q140yoDrzUGKtVYWi8K7cAMapQ47bfl5X
	 zOWLj9SquIrSGWoMRT/8Q8AMGHyex5Us95BqRZXv4fc7GC6FZFj8614IXUgz2H93+3FUe
	 jSJOe5AknnIDrwBeVaFCnz7xYOC5uU/X/gP4FS2mqCpIqObYYErqajmkoyBSMt3vLsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
	b=SSZ/L1Nj17kLNdaQXNUdAsAF6LzGJUiQo8nk5yjsJcazLQC32nBSUiOPLv0aCvtX5XIs
	 1hZ8wcWLibVjOrMva0/b9XYU8OYYjf+A/s9VQPGOq4W8AemGjoddhmaJwK6Xs89fl9MHj
	 qHOxiQABP8YbZ4Ojhp2HqKgNKXFM0uXXNapL8Mj3kreEtvUM6nbZJyrZE/rFVlhZTID0Y
	 V68SY4nPfrlqPZCskOZXpVzILLA9G/fM7sCNCGIE1sz8N5X92553nBXigtFrncsYygu2/
	 O/VirNOjEMAOOS03wdZVCYYVrI+PlCgIm57hGIrmSKVzA/pGDcgVDZlqKPsQUoGvoOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE85C606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE85C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJ3B1RM0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso30066915e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796639638; x=1797244438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=rJ3B1RM0V5QQsccql81caLKrg0zNFb/OQWif5tmnSJRdRtNH87qW7H84zlKDwgSfCK
         qWvTqFx7i63FKX78lMTnnSgnEbSJRmkyDuZP1w8dtqRsWjv5lr3Ef/kYOYnkX7FPBlFv
         30pYBnISJPNt/QYpcT3OTAK8sgnxgVfV9Lzurxv3iRhtEo3z/LL9rdJMgMBjuaapho4p
         rGc7Sx1O1lniIEfEBarAwmtBuewAZcMoCatmQuRPh4OgCS4kLuwqAZvanPkkHpY0H8TO
         62yBzX9ShZxEABpZg0tmbQd+Bpp3fuZk+SUqll34u+Ug6q7iRi+KXeswqEnaS7CVDvi1
         oHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639638; x=1797244438;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdMosxKYKm88QfDfLLAlComMveRxUiYilkuAKtab6aw=;
        b=qqx7pgR4uMbYJ37vWYm1RiomIPgCwF5X7m8NO6aegU6OxW6V6Z0PeweWOJhWOfQuj9
         HToAGrSb+rdwG038J+kjzaEVGTlKeFjx2+Dwj75Og6p+SCbmbRJzi2M9/P6ZQEEPX9be
         eJipgtJYSwQ2R9qQ6a37x9bJrsmNA94beYQCObe5oO5wfu5yW4yjQtddog1B5ckxuua9
         pGj+aiF18Zo2RRI/VhU6ApK0qnB3kD8Ai/15fkbn/fqHKTy/bOnn0HkBn7UNUp0mULp2
         nwwemIjLu+qYqIZBfnO7C0RQohK1aLnHkQJSdlFcTu4iJ2x6CbeFxanE1nQAbAOHcYvi
         2oTw==
X-Forwarded-Encrypted: i=1; AL+hErHk5QMV0Exta+yn8AiPPr7ssRdswmCK+LnB+Hm8zQPVcT7fY0SuXT0azu+uqqCsCUVw4YNmxzQ44QZQRDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z/CkWRd7YTX6YhrhKSz/YXCYwi9TFjaiXCQc5tENZXiVs8G0p
	seRJP4+ZWKLpnk+t7yCg7tw5GkvDUFrWuEd6MS+Q1RfhwI50XrEoyus/geHQOgg+8xU=
X-Gm-Gg: AZFdTZc2eTG0sJRZRKBAoFVQG2kPOCh2TcaKyCBIhWMYfR1yL92PA+ZIXTm9IkgNEIE
	mI0FDOfqpybnucyn+etb9a5/pKC7HBjLRvnBZF2KhGZpU2Ukv0Eq/Rk9M07Ii4vOIDr+VWyjus7
	ONk5k87LghbbpAEqX1MzFB3fCPDyFskkoDa1UhLBo87ZC+LD8pZ+84UXQgJxNXTotjE++q66TE7
	XdgsM5+Ge3p79V9SS0bjIE8AP80s86+mQGrJwt8BXMa2PaeQJhkFKP+7AdWv4kQPjVpDcPqeBpx
	qA91mQuTuhwP5pmpOaFb9bHUiQW+qSmaAQ9oRypq2Ts620OWbrJUTCWIUEfRqfeysvgiPAh7W2x
	9pfz0weip+mYqNC2DlsdXyFauS/mWNBa97kgJmgUqjzrFHsoyPyBk8+3p6zBTjAgVDEpIFEHaKp
	UcazohL3qKR3quy9NfiwlGnpYBmEivqBqfVcii6gov8Wk667gbmw0PfrOTCPdtmWz2n8ZYKCMKJ
	ryZ1jlvHXJ5o2g4sR7kSxSR9/fBGFG4imns1HwRqdYyEYm9dRIVb6kfbIPzT/ptI+7FtTOkrCfa
	SXiyp2q8W8ScZxlpjvd8u/Uy1GYJlBvFNwSfGWIwocKnQ2rwRI2rJz/xtUY6Ng==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr194512875e9.27.1796639638194;
        Mon, 07 Dec 2026 02:33:58 -0800 (PST)
Received: from [192.168.0.167] ([109.76.87.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm131776775e9.3.2026.12.07.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:33:57 -0800 (PST)
Message-ID: <48345c31-45c4-43c1-b80e-de355a4dae7c@linaro.org>
Date: Mon, 7 Dec 2026 10:33:56 +0000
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
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 00:29, Sasha Levin wrote:
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
> 
>    ld.lld: error: undefined symbol: clk_set_rate_range
> 
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
> 
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=y. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
> 
>   drivers/media/platform/qcom/camss/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>   	depends on V4L_PLATFORM_DRIVERS
>   	depends on VIDEO_DEV
>   	depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +	depends on COMMON_CLK
>   	select MEDIA_CONTROLLER
>   	select VIDEO_V4L2_SUBDEV_API
>   	select VIDEOBUF2_DMA_CONTIG
> 
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
