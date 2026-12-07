Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609525;
	b=YQ7BCiWlsjCsR+ZXB7IoGCvd5rP2DF0QU+uKxpdrtWUfZGmi0EDTg5kCJxYKa+ramC+4
	 r6w8Vi/ITzbHVjzPvzv0OEi7yv+75sYsLCsJl/O/oX8PN3ExPbU81swXTN0OMgbSJticn
	 +kL4GA23VqaldV/WM6YjbFny6a/xtJHOsmC1vMMwSjXRvkIdIg2QKZztiuy2hSeFM25Mk
	 V9Mi/2cmF2HlWGO5MMzhLMEkiDcevGqaDUrAV6ZqLqkgNrUCxaDdAMAKYS+Q4pGsIs1u6
	 Ct91dF6wqNcY6o8Qje0wwdq0T8Dm9L4Ad5ilDgPgi2OXnIhn4wHSBPTz2KS4JrTspeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
	b=v9VIYjJK9dkR1BPmxvjc2mec5XdXD5nYy1IaznTi7qehagTJX6PoXEKdOOXKCsKvGN/w
	 OLRYepJ9kIEN6SagayN4KqaxXjyiIPG9Vzzxjg8uS7aCJO+ej/U5yUCKqMy+l4/RL6e85
	 SuBxio0/bu8NE1xC7cycdf/FMYns0xkxJ719zLAGijjjm+vT0rx4r2x5kpvIpBmS1pn5k
	 7/gae5ucILllyKu4jJ+t6D6xYXu6jpH1YbqmFYFenKb8j3LhmBjlQbgX5OlmZRO+Is1DJ
	 OYkz/1mHENN5c4nVMOZjsI/n+ZismNGT37qTvzo/lxDU88BuibmN7LRUGa3uWtLNBgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E17606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d2f5f1e26so28507391cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609524; x=1797214324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=uqjJwwz7G1MmjprQehNX8ABS/oPp+NOB7Um3D4FQm6vOx56xGpwCw9o4BU2KYX/MsY
         SQqkgj/VWKp3Yb34r5ZccpAcLa35M6YfXjsOUgftAcymLYjTyRx2C5m/x0D0aZSARJTN
         jG7qOZSIcVXkNTMItJnCQng72eSBIPrdNtNYfEqWCKeq9ngITgusNAAHG8KlbCZ4zaXy
         ndJPyobL1phMcFw3BKVSmCE3ne5lV6QumNXQ+JV1RSke4F6/YruhpjsV/o/FUZm6P3gE
         aNmCjb91W6umd+WFSG6gIw/GWrjnv85MiMcQQT3OiedGkPqgRJ7OPryTCv6YgcjqjTVf
         y+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609524; x=1797214324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=BFY5mwZNm29ZH+GNHWs/d14NjK4c2y8q8sONRUnUCGvqJWKuE+N7GDWXiqVroolper
         VGZCDuk/Z7qpGvjvdVq3FE9a81s/lhpAzMszt047Mtk4CUawoSi0GEFnyCjK1vY/AJ9I
         Hs9yfoQt1f4ZpZSTuHWmeuCNOG8WdLXl1aJD/93+OMED9Pu0LztE7G6cw3hGJG9nAUnu
         8Mii+X2PuLeRqXl9AoJ13ddg/e9xAzKbapdm12jbs2W9kdoPk3avMr+zgB5PA3EANFgD
         UcQMbv+3TLYGb7zVWdExpILr6zwuhUUcRIPrDdreqcr+daqETJ+wDdDucZYJbEV0/IJV
         1Z2Q==
X-Forwarded-Encrypted: i=1; AL+hErHw3Tn1OGYnI4dugRjKi6SG655Cb2nwalhKkG8g6rI8P/wOBBVNyfcX4CxLeSrolvIq08oK7gOq0KQ/j38=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bav5RcDlDp/UWP5dsTdetu2YA6hVQL8XpedIK4WeVWudpoFsB
	9qvt7VRZMnXu36ltWrRreWSI/8SBimiRzyJLLuz3XWcATjjPR905y9RG
X-Gm-Gg: AZFdTZdyU0LJo7GcXxOaSJmCMekPH6Qk/jySR6k2lBlLPwgX3IygWlEIaI0HJSheKbn
	AboGrFqlQakhpaTZjAmJwuGqac2NQEg/KFyfKgo1iYHfjGnrOlnirQbj0+eB/ty11WMTsS1/CrF
	dR7rWuBk/ZS8ouSAj2OZKhDT0uD01NAwUY8ZuzARNFtVbSFCyUihtyvKtrA4/CAxMBTgXdy88zx
	25ZTx1UJA23v2g5tOudNmowLXdt92MUxylkZCRvpXDRfuoKdeFhhMoa2mUsdQGfwMX5tRujfskx
	oysYz7zI34NNUlOs9Dhzr3UlDWGXatHBS4G00k1neDVOX9thkMlX5kGQN0+vQSBVoFJHDxtRSQo
	kYJVaD6XeE237x4Qd33zy0GhGyZxVXP5lh6uuK+HdVappN0436UrTmitogAtW+aCoVLRINOw+3C
	L0wu3NhcyN5wSzS0WSHtZFGzlREANKZN74tXf/TXhtEizfYrPDQZaVQdEjMHnisbdeqkoPdgOu9
	+J4g0FHmDdHFAlWVKYNJCIN+xdeYmUZD7gciDl23UizUS5K7zhaswbVyEt9vvkRzXiC+GqbHO6u
	1Nd83G969bDU79lOr0w5NTgf0j5GiVLFgmG+Iv+fSJKzHsxfZc0g5NQ8qEeVCMq6WRjObhJzHDG
	A3fIKpnEVmrz/dP4vGVbT6qnwZZXcfKPPWMPBan59SlWBNEG7Oy96
X-Received: by 2002:a05:622a:5e1b:b0:55d:666e:48fa with SMTP id d75a77b69052e-55e38956749mr136128051cf.23.1796609524184;
        Sun, 06 Dec 2026 18:12:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b381asm77871046d6.41.2026.12.06.18.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:12:03 -0800 (PST)
Message-ID: <77265beb-a687-4f18-a757-a091e96fe614@gmail.com>
Date: Sun, 6 Dec 2026 21:12:02 -0500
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 9:28 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---
> Changes in v2:
> - Label the cpu-map core nodes in hamoa.dtsi and delete them by
>   reference instead of by path (Konrad)
> - Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
>  arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
>  arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++
>  3 files changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index 48f47aa6ba3c..02e1e2c80c3d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -250,7 +250,7 @@ core2 {
>  					cpu = <&cpu6>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu7: core3 {
>  					cpu = <&cpu7>;
>  				};
>  			};
> @@ -268,7 +268,7 @@ core2 {
>  					cpu = <&cpu10>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu11: core3 {
>  					cpu = <&cpu11>;
>  				};
>  			};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> index d96202e2afc6..cbe2c1a4adc8 100644
> --- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> @@ -5,7 +5,7 @@
>  
>  /dts-v1/;
>  
> -#include "hamoa.dtsi"
> +#include "x1p64100.dtsi"
>  #include "x1-microsoft-denali.dtsi"
>  
>  / {
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100.dtsi b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> new file mode 100644
> index 000000000000..6f3ffdcaf246
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,14 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu_map_cpu7;
> +/delete-node/ &cpu_map_cpu11;
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> 
> ---
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> change-id: 20261121-sp11-x1p-10core-ece30a046de5
> 
> Best regards,
> --  
> Dale Whinham <daleyo@gmail.com>

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
