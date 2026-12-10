Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899944;
	b=fW1UytYyRwItTLYjzJGipekREvHFUuE3G8cBi3qKug8xjjLjJxpHsfqFyQQhn+zCUOSJ
	 /3HVv8J/gr0zJX+VSrq+ySbyLmVKztYPQoSRBuTD/liNwR9NQaNDx9Yl/Ezyqt1lAb2d3
	 0FyWWN0DCTXhMeBl0L0wqXThi1d4sZzr+7ud+NS/KRf0OUgjTFIF1uUnDUSDLSMi12USg
	 lX0Gw1RjnLRt9DI/+hDaYE9q4kqOb7sfgOp/sqXwbcKYXtg6iDL5/GJIFy4EHD6S86Thm
	 YRKrZfBHFQ3+vnjkdhpUCQ5fsMns4cB5HH0mU8lvPH0JHf6qql/p8GXhSViALi4f0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
	b=Vsg3KoOvPjFErcDAyv8qO8e4F9q6fvHydZteOfdcFLfORTYhp6MA50HREmnIX8OnhDKy
	 Dsw9CSjlamdgMMLvgaU/+MFAF1smsprUDeenXukKPZQXV2aiAod7+rSXpIfSz3efCrb3T
	 80Ij7AgA0T3qtQ1SR81czVgvs+L09UwqLH7j1r5dSYdVi7B2UXfSD6mhqoLweCy/pxKNq
	 cv0zKgjJuOCW6qB8I9mcihQVuOFA6TmkBlU+QNIreKWoKNjNia52meX9xhl/R03a1kpsC
	 UidQ48AkkwQiXqPpq+VwohId15ZHoN1QYxymu4NdySNrCkrjYIoj26y9CWETT19hV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NK4qVz0F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CO0JyxAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19194606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19194606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NK4qVz0F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CO0JyxAs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9oIFw3562717
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:52:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UPssCOxJdfy71bqaDc9PN26L
	8fPRM77+yFCs8kdsCO8=; b=NK4qVz0FE2sF8InzIUxAV3Ox9CvnOS2hJ0hjKBBg
	d8/QR+0nmTZCtNoyKE8KPUnKuMmsE2gayasNeyaL2bZEP5J6VHVgftbt+HE9eFm6
	0YEtXA3+rlVBIogZx/aPseQ5y8ERRD3gyB8UnXFPuiEf0MqfF2PphLGpxoUDOETc
	GMJxjxCbMJG7Q8Y/yl2VH3zj3lVV0HcBRLz/1c3REWRg8tbNZs5TVSwA3RFYMA3h
	jk2HPSeauMPtHcd5NeYLJWwv7CwL7rO3VMR5Pf3B5xgP1/eGHP+rrbIRVk1bHZjN
	r5qTf1NYR9ScTMnNb6JIW4R0IHERP2VyP4Q8T36pzlEqKQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu09x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:52:22 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so430533137.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899941; x=1797504741; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
        b=CO0JyxAsp7DjxKNyfGFO9cNan2y2quwLLiPBRm2XcLzZb3pmPA58G39NtVDnT1EaWs
         v2KJco6rww2aBqbDNM6j4QMag6vf4XuG08eQvXRqImP0frdfXUqGqPhHLaTEeAbZeo9C
         TZNCKF/8CUEgWPfO+MHJfcIbkmb4yMcyg1y2h2H7FxXBs0+Y7RGiBIEu38cF+iezy5pR
         w4XuH+VMUUjmUMSHHKidYkyh3osMySVVZHMwAlT/GWHjpUv6PKjYizUTjoN6JHxiq3D2
         4QQpGvTLl/bUQmGRIDOBNJBMILlih++z+kF7RllW9IpOCTBDANhAEMxALb/4HenqjSuD
         omjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899941; x=1797504741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPssCOxJdfy71bqaDc9PN26L8fPRM77+yFCs8kdsCO8=;
        b=0mnaNGuVvVUFqJBkvMMUzSiWEP7kcm92UiNEudr1INcSlcDp5GNqvSyK1DPOk2OmPE
         NyqqRkyzzz09RGe5EOn8BvoRrItetVhZyCbWEuqAY85SO6V1cmrdBwAh9oACLWphUR/5
         1KUP2xjHqQb9rD0QTvHGeoxKgXi8fESGTp+7gbGcu4HfxiGOnhKOKSzph3T3PAoa0YPK
         qdU+NixdzbDfoOLsegrxrbKGIOZ6ugtrJw+cgLqOA1UBQ/a1pUqaQS5HxIUebLs00lZl
         OobItbNDZbfmyQsTvkMbsWh/mrh+ocZUHWoRZx9kkjlNeMDkHr3SlDk6/E4mVAn6FGuv
         s/hw==
X-Forwarded-Encrypted: i=1; AL+hErHczoVovObRp7psLY89jKXhKXKnNAM0rwwaHHGfbeD6BUtEkeqatqSpL3Pvb1OflrOx/34tLrlw4zY8TO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqglcrSctzmmKmWbUhd5w1Qst5ffx6h+S0KIjNe8jDlzG4UBA/
	HN4Prlr++ezGs+uFSWRMULxC+jSbD94O9PjFysNvHdd2BIiCliIHYQgFOr3cLeTA+DZHUNQXft9
	4lv/DzihdzCnbMVAtDw1vhwhW90qPydj60BI+IL6TKweasBKtiiRGxYNP2dVko/OAgw4=
X-Gm-Gg: AZFdTZfuastnOGxAHar6P6cA3pdRhxkt+qX+6PSiP2a1McpCyODl6YotswXHnRj9q+0
	+XmHbBSaKqDlrbws3q18y7c0Cz8v00rbpKeR+p4ohy4tNyeP/4zztPQS6mUAkk0Rut85ITRthKk
	4xObFFAX2pLDTCclgJj4EpUL8rxLUrvOSaVr/kprPRNfyGlfA1sP/3oFUVtcsmaW89KL5sbXoKB
	Ckk2MOAh9Sh47zENoT8ftv0wpGDrUbsJLsTnTxvA72BTJAFMpp9f1hQrsutS5on9h5LtSLoyq0/
	hLzz3qzzDqPIcLtOHnmOqfOwTi+LXM5YiPJYHEDj73Aw+UVqsDVFDlXO+K1AYHRIQzFriQk3Jkf
	o4byG3ShoNWU1/UJWbwmjFmV+nguW6pwEvwKjO8dD0GVZU/XZ+qIlqzBV6yPr7Q==
X-Received: by 2002:a05:6102:54a1:b0:7db:320c:8f28 with SMTP id ada2fe7eead31-7db48f9a634mr2965749137.28.1796899941005;
        Thu, 10 Dec 2026 02:52:21 -0800 (PST)
X-Received: by 2002:a05:6102:54a1:b0:7db:320c:8f28 with SMTP id ada2fe7eead31-7db48f9a634mr2965734137.28.1796899940212;
        Thu, 10 Dec 2026 02:52:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm12221631f8f.49.2026.12.10.02.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:52:19 -0800 (PST)
Date: Thu, 10 Dec 2026 12:52:17 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Message-ID: <clcwvgjbve4kotgo4zh4tu7g26f5bbt7dvacgffmol36bewm7e@i7zmrsdbayki>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
 <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-2-6f67aecea077@linaro.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX2bnc7OUMjJWw
 iiOXMkBUvbFdE2H7pJsdT6AoZUXK5QadyRvYfvXrR2mi9zjulSF5dB1qBcfRPOtgIv2RkNZOiIK
 DE7Cj39mdXgIX8phoZj0a36bj83sp5o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7QMhIL5vuN4I
 IkAZQ50jpH4cS/BasWngj1suOUaSn4/6cJu/RXJ15yz+GRkouV5xirzxFCa6uVsb1bxvFScn7Zc
 9sY7oKL23RUVEUPStioMzb7etIW/yJUskd/y7WW2NMDqiHJmHefDi/SUolOEB/CEC7DkfarTYcU
 C2sE63peDsy9Qd6Lwa0/B4Zj7g7WV/6iLLAfFsxYwGedICXjeLk3wVMhgZn1fhPkgZ4Ka07NHOA
 st2WJkHs8mPa7qrIIjEc6vdzS8L1KwSEzIzz86oMIw2Xz97z7VCqvenuErAPPS/qboQ0LuiF1SU
 f+Kr9GRMwe4tBjwq0TVpUoTVH8JBFJllxbUSz+AEJPOX2htd3LeFBYHHQKVRtYd1b2VTS826+nC
 ZD+IfLXN45TGy9NxLYxfE8vUkxXnQVdmnZ6QDWCujchjrv7OZXacosIiLDIp2HF8yYUVqleqi9t
 qOuoc1mUmsP+I1LXsUQ==
X-Proofpoint-ORIG-GUID: vqgT4PWaKq-ZAVpTmf53GdPLfM1ml-53
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a8466 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=6e8CI8tqYYPCjrt00wwA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: vqgT4PWaKq-ZAVpTmf53GdPLfM1ml-53
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-12-10 09:58:46, Neil Armstrong wrote:
> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
> 
> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
> controllers, the HM, audio and AON controllers. With the audio
> and AON keeping their iface clock enabled while in use.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

[...]

> diff --git a/drivers/clk/qcom/lpassaudiocc-sm8650.c b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> new file mode 100644
> index 000000000000..935e2779a7b7
> --- /dev/null
> +++ b/drivers/clk/qcom/lpassaudiocc-sm8650.c
> @@ -0,0 +1,769 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2021, The Linux Foundation. All rights reserved.
> + * Copyright (c) 2025, Qualcomm Innovation Center, Inc. All rights reserved.

New files, so please use "Copyright (c) Qualcomm Technologies, Inc.
and/or its subsidiaries." (or drop it if this is not derived from
Qualcomm code). Same in lpasscorecc-sm8650.c.

> + */
> +
> +#include <linux/clk.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_clock.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +
> +#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
> +
> +#include "clk-branch.h"
> +#include "clk-rcg.h"
> +#include "clk-regmap.h"
> +#include "clk-regmap-divider.h"
> +#include "clk-regmap-mux.h"
> +#include "common.h"
> +#include "gdsc.h"
> +#include "reset.h"

kernel.h, of.h, clk-regmap-mux.h and reset.h are not needed.

[...]

> +static const struct dev_pm_ops lpass_audio_cc_sm8650_pm_ops = {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

Also used by the AON driver, so maybe lpass_cc_sm8650_pm_ops.

[...]

> +static int __init lpass_audio_cc_sm8650_init(void)
> +{
> +	int ret;
> +
> +	ret = platform_driver_register(&lpass_aon_cc_sm8650_driver);
> +	if (ret)
> +		return ret;
> +
> +	ret = platform_driver_register(&lpass_audio_cc_sm8650_driver);
> +	if (ret)
> +		platform_driver_unregister(&lpass_aon_cc_sm8650_driver);
> +
> +	return ret;
> +}
> +subsys_initcall(lpass_audio_cc_sm8650_init);

platform_register_drivers()/platform_unregister_drivers() and
module_init() would be simpler. subsys_initcall() doesn't buy anything
for a driver that defaults to m.

