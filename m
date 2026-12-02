Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195640;
	b=rmr+OQv6RiwqM/WCy5g3IRdB1Ck8dVQo1dggiHFPfgpu9BE2WR3IHe9KCkBQjJc7MA9p
	 bhLHLF46Am1VhhCOl6Fi2sCa9GoIB2AXDeb25l3LrYt054D3b7k7WDB82zRGdKDFvdodV
	 zNaMcE/XVc3/n3iu2ASjulPFWfri2GRXhRAaMG1RJFA01/j5EZv4piITysC+JHefRj7k5
	 860gO+xXpOoDlAjGP80NB9sYvqbWaHYIsPCKkYbt7rRYxIFZ9Sklbi7B6u05gURyNwIaj
	 7q4WSHW4s7wWQf5aU8po9him8UPrP6KqMPhLjBVKmIbgSbqtCJxlSsb67HF3+7nc4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
	b=i6nePjWt+EVmdk/VnOQTVsXgQjqs1MqwChaSSsiGuQ8B1dwHgno/cKH9R+ftvAQVgbNt
	 3b4BUX2Ouxaop4GUhp5uJtQNaJ/h0WXB4MrmAHjKXDldB2JLedQ+qxkGbXQBynZ7SqGxo
	 sUfFakxsMrxGmMW/QoFyPdeuJ348SDSge9c6ln70cBPhjSuSwhtoKI1Ja36pCUScC6tXb
	 iXHO0M+G0CFQPUXqPdgwnMVdizicIKXtcZ3GV9LoKx0ANHPF7Zn93q6qMxfMZUB7ikyJn
	 iaLVtGUg9RRsG7gJd1Vqpd1NWD8xJbjLFWzi1nzPXTSw6CqUf7UyKL8VRCWfbUKbgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cNUzzcj/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9042A606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9042A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNUzzcj/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJBx672436
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:13:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=; b=VkpddyAU8QJkr4o9
	rNjvYoFI379Ge7trgEIBI/CyFcILOch4sDGRDIWGlY5/p3TBJbEIFuFOYKqt6Qbg
	3zv4/JRaUdelmxRZ/CxvI5WQFlJyLG4tDpT3CuKnoADE1kplJ2T3/mM/D9HaVBIr
	C2zrJVRaKJAfE8Tk9GKJLJjQ68u0KXK7NvE+rHHVlmQCANS8NNuhYr0EohuQRZIR
	uNyBJwN5M2D3UUN4G491rZd4bbRYGvgPy2exZo13qwsKu9Ap7XurVKL1kqirGdC6
	E2ZszzllhThxzfwIfeQtrK6NZFZzFgfZ1p3pLVXoRm6IRhmRZxHe5OsEQuKy+m2c
	PkzajQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm28w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:13:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so1952794385a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796195631; x=1796800431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=cNUzzcj/+OEEdfLgreW05YPpISFL/1v4UfQn4oG36NogI5IZk9iIv3297iDn+C9+hK
         7LVQ5u10Jf5UlTezfDxdUwyhkAqxZiwgpgFIQnZ2OlvEXqfdHbyTlQdbsDfheX/2gT9t
         pq7CDZCjM4dFHEXtrtauTjj0W0MFU9/oooAH/XIC7FL36fvcqf3lUjfU5eq+lMD5wMCJ
         L0RVcshCR9NcdL+PAXmPvGamkywMSZwMjkXLOGRACNoCZE+cHy9WyaxP+5snnBMDtXBY
         rbwsWINQgaRwNURwUCA2yXmZOlve6+7gx8qvRXCyTedJ8fygcWloRutSurVxAQtmJTRL
         R3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195631; x=1796800431;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=CECUQLKslq2Vw3nvRDpm9xw8vbk0dqxJyLV08zOAhpeIk72lET7v8a2ZL6Ykbw4mSg
         BIzUAuVmYhTNPFXX9Fk2QQ5ypJxeHldkYhIAot9A9RhQw1RDHGmOJ9xDV1DPTiO74Z2d
         Y8lGANm3LfezQ+23yu9oJvV5p2COHx2Pi4wMleCUWuPjyMxR6BumBZZtUDlDSDfeZGXB
         OLeViryHVlLq0uGCBa/qTo+KY5M5h2TveeA842zfk7SE6CLGrNefFI8Y00yYhYdHD9ZV
         PPDtQH3OVW8fok1/aEm6Cy+w/2h0xirSeyxxEDh4C0EX1x2wsGt9UXuYVE/4dnfydkZe
         xGcQ==
X-Forwarded-Encrypted: i=1; AL+hErFrHPcaD9PVvA3Trpksm/o+zc89/XMPgcQkJ2yrc1kixrz1R1MbEXOYEd3h3rmRuwtI3lcte1xvUfoOZ3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XAIWcuwu78JAv4ClUiAcE/crt0wbUtMLWMslOXQVfomWk01+e
	Cl+gsGH1wHNtu9PDV456LMPAVV3gg4IjtpHjXmVP70pQ9YZSAs59yYL3SF7WIIOabfrkPMfDlBp
	a0OffMnqEz/RA066MSu0p4xPsOukQR34syHYYczrUwomKApep7UERhIY5o1TdK1kdhNM=
X-Gm-Gg: AZFdTZdT67+u3AqFYWRgpXu3gCH8zQHJ+18D+bYiVgFRejEhL8YLvmwo2cphC7s+lIn
	7nOmqDv9JXHhgMlOjkGpQ5PdQLct5BGapVWk42iTdHq8qzTJpQV2GakgtlN4+oI/DO/YcBfIGtl
	/eK5Q6lNUmxJ4l9tAg3CsWL3kz2PNzttXk+w2Dss+S81HTEA2gaxtjobdcvQrPNCnMQt7Z0n5hs
	4CumwVj/A4U+xRvfNghIOuMDrmqHrMEYcrLoDg39jfOVLVrzpan3qtn+MhJtbMHgxVusWrwayKO
	s5WmQzfw57va9Rwy9y2pA3Oh95SuXNbvdoXFAHdQ5jQTtF1xQ0vEn3+4qe3dEFBHFV9VhOtFzXu
	hpG3pXoZO5/6ftirmghsf++2CpAMxnFI27qCBPCVj3/A2h0q7xVP0J5ayBHwgXFB0NdaGauN+9o
	4M
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768665685a.65.1796195631264;
        Tue, 01 Dec 2026 23:13:51 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768663085a.65.1796195630757;
        Tue, 01 Dec 2026 23:13:50 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm75185325f8f.51.2026.12.01.23.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:13:49 -0800 (PST)
Message-ID: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 07:13:49 +0000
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        prasad.kumpatla@oss.qualcomm.com
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfXzGFM9kISAT3/
 iDWxdH+miOclC2bvN2YwpVn2Rd4lyC8ZSpnirCuP6AK2hF36QoAXcSz8RUsbTBcbyTK6DlmN7mi
 a3ar7fibjolKs3maxoUyN5YGHFAcIzo=
X-Proofpoint-ORIG-GUID: D4f1q9taIyoXXqeU55u4cR34OS2AMqaz
X-Proofpoint-GUID: D4f1q9taIyoXXqeU55u4cR34OS2AMqaz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfX1iUrhlJutDJV
 YxuZ92gpEGFUpsPxAyaAy5CO/61SFEGMrD8lLjeHsmMuDd9HgxB8fmarUrgmYWTc+A09ir4XKxC
 TPIiMHzIoMk1oduz+/PoifOWcwm6DVvE44dJau7cHVpwGMCGdPleFrilPxlgs49olV40nFHhk3Z
 sBpkb+heIZ6ZHK1FAuEZOKE8LIDP4ENYan1X+9XPFj74AQEiCbz+vWHrRY6gIG1/XrwdArZrXV6
 LbsEwkQVZ762WUfuRPQoD8ZzJ/fpnJC378XW9RS73hBHhmBoWdjC/GsV9XXXIewlkTNsNjopvpr
 h3MeHZDnfSu3QJ5iKu6G3AeK0+yhdguGHsasmoO4sLjFyhIyRvB914BYqaWHAtKrnsLSu6D5gTe
 2v+k8T+D5lFFZSHxyWkvfWfSoWTdLHfgB0HhDb15IM8l/3c5bwp2BSfc//L70h4tx6F/kclBPKO
 dlFJcXdKUIdx+TnZ+WA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fc530 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LehUhHGcymRZP_ZdWPIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020028

On 11/30/26 3:34 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> 
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
> 
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
> 
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
> 
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
> 
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        |  15 +++
>  drivers/clk/qcom/Makefile       |   1 +
>  drivers/clk/qcom/lpass-va-csr.c | 210 ++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 226 insertions(+)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index e6c58e8b1849..f4f4b48e1e5d 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -2159,6 +2159,21 @@ config CLK_GFM_LPASS_SM8250
>  	  Support for the Glitch Free Mux (GFM) Low power audio
>            subsystem (LPASS) clocks found on SM8250 SoCs.
>  
> +config QCOM_CLK_LPASS_HEARTBEAT_PULSE
> +	tristate "Qualcomm LPASS VA CSR heartbeat pulse clock provider"
> +	depends on COMMON_CLK
> +	depends on ARM64 || COMPILE_TEST
> +	depends on PM_CLK
> +	select REGMAP_MMIO
> +	default m if ARCH_QCOM
> +	help
> +	  Qualcomm LPASS VA CSR block contains the rate generator hardware
> +	  that produces the HeartBeat Pulse (also known as RateGen Pulse).
> +	  This driver models the rate generator as a clock provider so
> +	  that consumers can enable or disable it via the common clock
> +	  framework, and it can be used to synchronize the start of DMAs
> +	  and Codec Interfaces or as a periodic wakeup source for the DSP.
> +
>  config SM_VIDEOCC_8450
>  	tristate "SM8450 Video Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index f84d7343a3a4..89cdc43a6b03 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -112,6 +112,7 @@ obj-$(CONFIG_QCOM_A7PLL) += a7-pll.o
>  obj-$(CONFIG_QCOM_CLK_APCS_MSM8916) += apcs-msm8916.o
>  obj-$(CONFIG_QCOM_CLK_APCC_MSM8996) += apcs-msm8996.o clk-cpu-8996.o clk-cbf-8996.o
>  obj-$(CONFIG_QCOM_CLK_APCS_SDX55) += apcs-sdx55.o
> +obj-$(CONFIG_QCOM_CLK_LPASS_HEARTBEAT_PULSE) += lpass-va-csr.o
>  obj-$(CONFIG_QCOM_CLK_RPM) += clk-rpm.o
>  obj-$(CONFIG_QCOM_CLK_RPMH) += clk-rpmh.o
>  obj-$(CONFIG_QCOM_CLK_SMD_RPM) += clk-smd-rpm.o
> diff --git a/drivers/clk/qcom/lpass-va-csr.c b/drivers/clk/qcom/lpass-va-csr.c
> new file mode 100644
> index 000000000000..b4257e8d74e4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpass-va-csr.c
> @@ -0,0 +1,210 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of_clk.h>
> +#include <linux/pm_clock.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +
> +#include "clk-regmap.h"
> +
> +#define LPASS_RATE_GEN_CTRL		0xd000
> +#define LPASS_RATE_GEN_COUNTER_0	0xd004
> +#define LPASS_RATE_GEN_DELAY		0xd010
> +
> +#define LPASS_RATE_GEN_MAX_REG		LPASS_RATE_GEN_DELAY
> +
> +#define LPASS_RG_CTRL_EN		BIT(0)
> +
> +struct lpass_va_csr_data {
> +	u32 counter_0;
> +	u32 delay;
> +};
> +
> +static const struct lpass_va_csr_data hawi_csr_data = {
> +	.counter_0 = 0x960,
> +	.delay = 0x16,
> +};
> +
> +static const struct regmap_config lpass_rate_gen_regmap_config = {
> +	.name = "lpass_rate_gen",
> +	.reg_bits = 32,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = LPASS_RATE_GEN_MAX_REG,
> +};
> +
> +struct lpass_va_csr {
> +	const struct lpass_va_csr_data *data;
> +	struct clk_regmap hb;
> +	bool hb_enabled;
> +};
> +
> +static int lpass_va_csr_hb_enable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +	int ret;
> +
> +	ret = clk_enable_regmap(hw);
> +	if (ret)
> +		return ret;
> +
> +	csr->hb_enabled = true;
> +
> +	return 0;
> +}
> +
> +static void lpass_va_csr_hb_disable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +
> +	clk_disable_regmap(hw);
> +	csr->hb_enabled = false;
> +}
> +
> +static const struct clk_ops lpass_va_csr_hb_ops = {
> +	.enable = lpass_va_csr_hb_enable,
> +	.disable = lpass_va_csr_hb_disable,
> +	.is_enabled = clk_is_enabled_regmap,
> +};
> +
> +static int lpass_va_csr_runtime_resume(struct device *dev)
> +{
> +	struct lpass_va_csr *csr = dev_get_drvdata(dev);
> +	const struct lpass_va_csr_data *data = csr->data;
> +	int ret;
> +
> +	ret = pm_clk_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_COUNTER_0,
> +			   data->counter_0);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_DELAY, data->delay);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	if (csr->hb_enabled) {
> +		ret = regmap_update_bits(csr->hb.regmap, LPASS_RATE_GEN_CTRL,
> +					 LPASS_RG_CTRL_EN, LPASS_RG_CTRL_EN);
> +		if (ret)
> +			goto err_pm_clk_suspend;
> +	}
> +
> +	return 0;
> +
> +err_pm_clk_suspend:
> +	pm_clk_suspend(dev);
> +	return ret;
> +}
> +
> +static int lpass_va_csr_runtime_suspend(struct device *dev)
> +{
> +	return pm_clk_suspend(dev);
> +}
> +
> +static int lpass_va_csr_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	const struct lpass_va_csr_data *data = of_device_get_match_data(dev);
> +	struct lpass_va_csr *csr;
> +	struct clk_init_data init = {
> +		.name = "lpass_heartbeat_pulse",
s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

> +		.ops = &lpass_va_csr_hb_ops,
> +	};
> +	struct regmap *regmap;
> +	void __iomem *base;
> +	int ret;
> +
> +	csr = devm_kzalloc(dev, sizeof(*csr), GFP_KERNEL);
> +	if (!csr)
> +		return -ENOMEM;
> +
Pl get the data here.
data = of_device_get_match_data(dev);
> +	if (!data)
> +		return dev_err_probe(dev, -EINVAL, "missing match data\n");
you should never have this error because your dirver will never be
probed without the matching compatiblity.

> +
> +	base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	regmap = devm_regmap_init_mmio(dev, base,
> +				       &lpass_rate_gen_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "failed to init regmap\n");
> +
> +	csr->data = data;
> +	csr->hb.regmap = regmap;
> +	csr->hb.enable_reg = LPASS_RATE_GEN_CTRL;
> +	csr->hb.enable_mask = LPASS_RG_CTRL_EN;
> +	csr->hb.hw.init = &init;
> +
> +	platform_set_drvdata(pdev, csr);
> +
> +	ret = devm_pm_clk_create(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = of_pm_clk_add_clks(dev);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get vote clocks\n");
> +
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable PM runtime\n");
> +
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_clk_register_regmap(dev, &csr->hb);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &csr->hb.hw);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
may be just add err label here and goto from the two err cases.

Once those are addressed.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
--srini
> +	pm_runtime_put_sync(dev);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id lpass_va_csr_dt_match[] = {
> +	{ .compatible = "qcom,hawi-lpass-va-csr", .data = &hawi_csr_data },
> +	{}
> +};
> +MODULE_DEVICE_TABLE(of, lpass_va_csr_dt_match);
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(lpass_va_csr_pm_ops,
> +				 lpass_va_csr_runtime_suspend,
> +				 lpass_va_csr_runtime_resume, NULL);
> +
> +static struct platform_driver lpass_va_csr_driver = {
> +	.driver = {
> +		.name = "qcom-lpass-va-csr",
> +		.of_match_table = lpass_va_csr_dt_match,
> +		.pm = pm_ptr(&lpass_va_csr_pm_ops),
> +	},
> +	.probe = lpass_va_csr_probe,
> +};
> +
> +module_platform_driver(lpass_va_csr_driver);
> +
> +MODULE_DESCRIPTION("Qualcomm LPASS VA CSR heartbeat pulse clock provider");
> +MODULE_LICENSE("GPL");
> 

