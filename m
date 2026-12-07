Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630713;
	b=khCGMnV7OpwwX7AcjrtWQJq9YGEacfjD63jX7jbWG7mDp+AGrbBGQFjPC+ZcupRqu3Ta
	 2bmRLv6CeoBr46/37z1JJpEffdwT1sBrvgnQKafKTuXurIViEPyKoqyPfVYDqz5BHk/Nw
	 GaIgbOGN3LcyQTHZ+PSMD2wY40hO/mt363VKS2OQxGd8vfXTyUbB8yFvcf7lkaq36KlpH
	 D+oRY+P738wN7XbuuOsgDMEbk4R1KGh1JCKt1MXpuUkVUZy4jei12RJyitztnAwVmUuJ3
	 mzc1qqGSt7TM76i2PH3y5B+fABshwm0oAlksfhpZwnN0nEjkRdeNEg0RwMS0p5sGo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
	b=fM1kub8zZUPhfWzD5Zi36Ec5dy2Uex/nq5J+Ckm0Nbsjtdz66lxiw/jf8TEOuSeCCla4
	 kI2/CFouTZNmXkH9zxt6VPjenryexPyVujuO9LXHQr28/nbsIuDS3gNHUnD5m9OlkCjSi
	 9yrggjQLUOdRZC7s6iXD2+pVHrKzmcdIy3UHHS2UnPKYA7YHNvdAMdkGOyxFQrdiRlZT7
	 9AyI8k5UwNqLlpq/0eyd+5ifCLm4D4x8soRZB1Q6t8ggpZD6IUUP0eBz6fU1b37q3assp
	 ACsTkiS9GVF407OnsSXiSdoqsVONK1StCF8C8sNrW+gq3clnyGBYYhFG1erQXHaf4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C23C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C23C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dHEX1RfY
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c397630d1fso49981e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796630712; x=1797235512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=dHEX1RfY9Bgh7ZP2pkIzfMDDPVfLeocft8fUY360rKuTeI7/tAQE7eaqeEbA3dD1V3
         einrM9Xdw73Em1I9Y4/L94JX87cW6mp9e5vJUMa0i7yhvnhABX733mhyPwPmJUickdFi
         P0eGoFi7ryj6DZYpz+xCPSPytdnbQ+hPM5T8MCbM/p4g2nr/G3gUWicoDlWSmkH4ar/g
         Qt9lW6JrBvMlh1fFX0X1HpMXdKDMrf7izdrlep/2EaeRxmS9ze/Gc521NiBzfaxnu8GW
         uIwmCNk3pIF9ta+FxDFvrCmpyPHBgk1YQzjSSozWnZHDNfKi7xuRnab+BZHbx8Qd/NGB
         rLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630712; x=1797235512;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JS+bzXCqPfLefkTgrh5FHZzG3bXiBKx61D9ODu0AeCM=;
        b=F4rjlR5fYx80fqC06w7ndwe+gR0GYjzZwWouLEj6a7Qo7v82kXc4a0txui561r7nOf
         R18dfpUrNZ6DuMNUQPqlLHkoMT5J4lBfj27BJ7py38AFnk6GETfRVRr/Pp+ob4lkWISu
         kU2fPPdLrngs0qdVDegZaQ9nvSV6hcNO9e8Nm+xgSvM8Q0kZtoCfRx7wqiYOQ/svYoN0
         1PPfaGyliVkR07b3EiDwQEIr1Co9jfLdqlHLcThBcks5JAsYPNm1KJ8+ketq/QDoENTT
         ThCdY+OHWswUpJiW3lTHCE7ye93qTqNIwOY5MrVsxRVMJyofPdobBGfWd1tIopZxUyEq
         g5FQ==
X-Forwarded-Encrypted: i=1; AL+hErHtlLMC7swVYQ0NC7SMVKFZ3I6FKLmtXow/og7IqvVYPonerY/n+AKuMNQgBVuBB1J9lljBC34l4e8kVMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw1l0bFPqfxhgF5qGIGYEyq8lZz7caOHYZNNfz1zXhXIfZ0PdG
	KxradWVTRg/BvievIUJtABQF1SP1Yx8vZDA2pI2KSIczwBpu0OdAee2GIheJxtSiIolQQwI6nzz
	ptednE3c=
X-Gm-Gg: AZFdTZcKctB27d2IEr2BZ3XOp0Sr+oo6gNS7SH/ah6PtbBGYI9IXQGeKjDV6tYw+vdP
	KrTJmHxzEL3GVzwpNtEMta8WIV8JpCCBf8dPsQB98OPTQlP/JApNPGiVLN+4Hv/U3CCOZ3K93xE
	15reyLQoDct51Pwwtl+BztvfLLoY3bnIGU0VPlWtZV0Um4z+btVcH5mUhpennrlQsIK33Y7gqPm
	v5tzSN34tF4j8d1h36NpE7pyy9BJ0LQ/HobEb0wVBD89uB0zPXwOjUy94WPOur2M6ejRA35cItc
	majwnGT1lRHZ/HcSYoz2o4YxtALJjfIFBAZgpnAXWk2LWqwJdENv3AU4bHNQp/rfrd3NKWUyFjF
	2Taj4RofW0H109s6xf6SlOzG8JebifUgsnBc8lxieOSedfWABkbiJ+iiiG6i5QJFZKKcVnOxw43
	ChOGVqrL+WF+3YWJ1CIJjQ5jhNad3pjPefld0y7TTKijk96H3XX1S+B5GS2xCdVM/lxq7SZxzoG
	Qghi81i93M+IWF7+bTQuhW4YAj2k+GfIw0yUxW92jfNy8pdJBQ9BayDs7+4nrTaziSCkWOiYTnc
	wFXKKi+pUrqn8NKrZpB+6B4ukucmCUWey6hbrjJ+OKT5hfHgrRPqn2NT0a9Jd0NWZK54Rr5M2da
	aF3ViXw==
X-Received: by 2002:a05:6512:3159:b0:5c3:8f67:419d with SMTP id 2adb3069b0e04-5c38f674372mr973630e87.3.1796630711693;
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm14325501fa.24.2026.12.07.00.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:05:11 -0800 (PST)
Message-ID: <73159022-cc6e-4603-952e-f1cce41acc36@linaro.org>
Date: Mon, 7 Dec 2026 10:05:05 +0200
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
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207002900.2387449-1-sashal@kernel.org>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 02:29, Sasha Levin wrote:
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

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
