Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212548;
	b=LH7Omi/PhQyUUV1YrHGgLTS8OETc81HL5xLjVLE4fSvwsEpZr1m83YmJSsXOpiKU4mWq
	 lnS9QalyrmcbfDxWFxjiwGxZruMBSEvpYbMB5rkM79F3feKQrH/oQlE3d/sjXZAnSsE9k
	 CuR342Y0X6hD+7YXVSp13x2eLPAqRKTe5KLIeTJqUdJf5iN3dlDnsEIWp9VInkI/55IEL
	 PTYlLdvu8GDdMmkavp/7k0WmJ/zrOGFjq4MVpJgDBHzsS1etj9C3DFBj1RynOKT7GS7jj
	 Tu2lrwLlzzsAe/+6lK7VqUJ4dLG+fCk8uCGBC10QW0GfTKUM7XpQqKTIFQofzl5+Ftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
	b=f8ZyGYc4j6d0ejIq4qSEsF+zVe29Riz/CbF2SG47D/qDQl0VLCXG9gkIenzsV5ATJDms
	 71qXHqr39cUAfXbfCz3cDV81Flpd1n0m+W2EY9HgXXQgqOFrfdu8/7sIdTk+fT4NR15r3
	 BtePEnSD00EOUc+dvm5sikL1nDyLZu1XtVIVmRNGzVhPXiEKRev6AglP0eR5hp8bPd/TB
	 sWvfp/w+0Zd3zGvh5/C3WOviH7NmKCpgkL+Pf+lkRZnushqKvoFxk44Q5cgwAiRUSJpuU
	 vdc/avJdHckip+c/D4U6LDaAbzjjyB3iVWJzkzcrhnf1ZitVey1C/JiXOCkwEJc7HCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ehamqi92;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ISblst/l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD17C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD17C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ehamqi92;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ISblst/l
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dXV848594
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:55:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=; b=ehamqi923tWcv/jt
	NixJcD2o0Bu2SwI0WtfbRBvH32QGyz7LDTrxyY1LlUSXVjvc7PEXeGMvuzpynPOg
	LK8xnneGH79dV6CFT8ApVjrbqmcEQc7G4iMUd2783pWJ8jZ/aXf41jhlfqSPPBlD
	FXbx/t0OvOFODgriN9tu195WdmNyG5k5sZdvUpdy8x9ViBs744EPcjudrPl1Dmmc
	FPzHdENQWd79XNchz2ZXZU5AqvKCcBCdJbmYCvJ/Vh5lI9a9yg0tGqzWCi/UfvPo
	YrjNy9vomqO7kPOvoCgGenRcDsIY5NEontc7lgCzUeG5W5+U03UCu5w1xWE7KKIQ
	CHL5aw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4306dr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:55:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso28007631cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212546; x=1796817346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
        b=ISblst/lIDhbPUaieKxGK8GzBD9b60u1vSVbVW5AF5WEzmSiqVZH3meAbTT5Mif0Z6
         yzPIRG66to6MxqypjrBjFtlXucd9M2fAsfEeA3R7LZLn4BXz8ifJwft4nW5KNSl+AxiB
         EwKEQtIRS48XHk7jMRTIGtLnszXQ8p/kMEcy1946FiH8I/+jqmbkY/ZLVuBGJWWsxZke
         7RzlwXN9FQoGCnIksj14RVyVN4bQytrv6JZEXi584DH+Ku927I1n+VUObkjZ/Jxxf+Pt
         GmBVbOTKSPKuUzNCsiv2Nhvs1kQQWzyIuvmWwGpOOSXW7s3P9JlLbY3pn4IDSPzIuw8L
         H2Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212546; x=1796817346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
        b=V8emyL3Ovz70bizUFxhv+6ZGWFe8JKi0Lznqw94/Gd4H4DBCY+Fo28WZetUWux7FN4
         MXGHJs3vxrgl0v6sh5ZJmo7ZIweLG2Bxx7IPvQ7Cyw988N7gCiReIbZ25NBUbmlMPE3n
         Gk0j4A7OMYrYbc4jwcNyvKvq5CjVhqkQ1Dm471o+IoFRuw6838+CRa/0/b6bw0crcalw
         VJb6FR2VdjALdhIA8qVP/O0Slpc3FeyIxVc1c4oBIc1NkeffpE1mp1muYADFwgMmwl4x
         +QxeLdhNVwMXzHA4iUXJsXY2inPU2dY0+0jFvkrjZUr6MKJ9AiLR/YXEJb9TZeiOPklg
         r87w==
X-Forwarded-Encrypted: i=1; AL+hErEtadUKZJuRXO5E9IkSU/qKHs/s9nOZsfiu8InAkepNHbmPpF8/ZsCtBoIOt2c3CqUGiAVlpwFzNfV1Low=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pehTtwX28FaY9gtHI1g7K+h8i4kOqNcLEDcHj7P9qZKeNrsUg
	YuHADcqR9se3AzLFsWhkNE64kWw8PgGiilIKgI8kTD5aX4GR+Gt4sProm0Dd0WjrSdopP/EwKVc
	LDU0PLKDa9nWVB0DstlVHDXguDVzjwcKGX39EY2Yl8LFrdKHjD5ELwEChPid5dCsbIV4=
X-Gm-Gg: AZFdTZeSDcOEbPgortE3uEuSE1l9u1xiIxQZ+xwLgN+Pfy6iAlpiLKidP5ZJdx/7AYI
	2/2v18dzA25V+equiYezubnFI3YTJ/Ys6REDHSUqy4ylqJhLo0G29fVglP2B8qF++FNjuy2m6nq
	iLjDpJ7B5jAtrCMPG6scwUMvaidw1j08yowce8wDkM9xbtp2kc+4jO1NNeKgrecvtgX0iVTPy21
	33ZmHYq/tAIVEYuwuwxnPgBJb9P1JiXqalhdqZC4qHXM/b4P41smFL9145xQCNRyPXAvEJ81gFy
	QLRg53VNlVgpGAPYD5zaGKaaYgwhXm1jfnjLXDbYgq7whOtUb5CQGmJpoooVSbFjkksLXwdIH7Y
	o8FGGjacx2L/NuYfghqwcaDRWO39w3/KdQvaBYwClPxkV2TLXedO0XdFsJigMukS1IIcBVQ==
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr681366791cf.3.1796212545898;
        Wed, 02 Dec 2026 03:55:45 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr681366311cf.3.1796212545334;
        Wed, 02 Dec 2026 03:55:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe01a0sm1345671166b.68.2026.12.02.03.55.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:55:44 -0800 (PST)
Message-ID: <640bd0cd-5a44-40fc-bd22-4d0e9ff153ec@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:55:40 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXzu75zQh5hGjp
 4CxfNiKdxaflqrZ1hr6X4gbu+r/yDINZ9h+Ixh/H20h4xhlXoQn3t3iwf2JuiSp9JOZIxwm0Hnl
 7XCQBkdM9Lf1B8ueeZ466g9ZiajYJacltDcF5hh2/oIxkvzwUZZKEnZuqObhPMvHmp2VXuHDEdC
 2C5llTM4q3MxJapw5cUBxsH/upB0ZLYLIzdaZXGh2mK8QEU1jdrfO11XiYwtrbsUlPxr8QHsEGF
 We2IwlYQYuvzusfH4h2F+HMAd3JuKX8jKhBV1V2qNrxOXN938+OzBg3NCALtBv3KGS3tyoypmNd
 QpFHq4z5htoGVjLXGYGMX/PL1LgNGoFDE8nmiE5rfk8Dp9Dl8QK5tL0kWk6Kt0ouPm2iLKSRm8/
 5HABUmFh7IaEVFCRgsNB91uKAPRdCBwNmCh/Kh0aBtqhRd4FbxF/Q8fFMqIY5YUMyFlmKmkDw0C
 VSBFkuVfKOlxU8JBcoA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b100742 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7PGPYNrE4DesBUSPXOsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX5NO2AC7Bkvd3
 W4HvS9gA6faWqZ8eCy7cmFlKMIRHbCv05sWwC6HT1ERo3qa7S4SWdsayEKXzlivhCnOlGSiSkcC
 zPNfbvSa2U0ctuqd3+CwgEWQgaACweU=
X-Proofpoint-GUID: -5C6YUc7tDzaTzUS_l85w5gVJk9Taosx
X-Proofpoint-ORIG-GUID: -5C6YUc7tDzaTzUS_l85w5gVJk9Taosx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020047

On 11/23/26 8:51 PM, Taniya Das wrote:
> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
> contains a GP_MN clock divider that produces a fractional output
> frequency from a fixed input clock (typically TCXO4):

[...]

> +static int gp_mnd_clk_runtime_resume(struct clk_gp_mnd *gp)
> +{
> +	return pm_runtime_resume_and_get(gp->dev);
> +}
> +
> +static void gp_mnd_clk_runtime_put(struct clk_gp_mnd *gp)
> +{
> +	pm_runtime_put(gp->dev);
> +}

These wrappers are totally unnecessary and confusing, just call
pm_runtime_... directly


> +static int gp_mnd_clk_set_rate(struct clk_hw *hw, unsigned long rate,
> +			       unsigned long parent_rate)
> +{
> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
> +	unsigned long m = 0, n = 0;
> +	unsigned int d_val, n_val;
> +	int ret;
> +
> +	rational_best_approximation(rate, parent_rate,
> +				    (unsigned long)GP_MND_MAX_M,
> +				    (unsigned long)GP_MND_MAX_N,
> +				    &m, &n);
> +	if (!m || !n)
> +		return -EINVAL;
> +
> +	if (n <= 2 * m + 1)
> +		return -EINVAL;
> +
> +	ret = gp_mnd_clk_runtime_resume(gp);
> +	if (ret)
> +		return ret;

Use PM_RUNTIME_ACQUIRE_IF_ENABLED() to shed all the gotos

> +
> +	ret = regmap_write(gp->regmap, GP_MND_MDIV_REG, m);
> +	if (ret)
> +		goto err_runtime_put;
> +
> +	/* N divider holds the 1's complement of (N - M), N_WIDTH bits wide */
> +	n_val = ~(n - m) & GP_MND_MAX_N;

FIELD_PREP, please

[...]

> +static unsigned long gp_mnd_clk_recalc_rate(struct clk_hw *hw,
> +					    unsigned long parent_rate)
> +{
> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
> +	unsigned int m_val, n_val;
> +	int ret;
> +
> +	ret = gp_mnd_clk_runtime_resume(gp);
> +	if (ret)
> +		return 0;
> +
> +	ret = regmap_read(gp->regmap, GP_MND_MDIV_REG, &m_val);
> +	if (ret)
> +		goto out_runtime_put;
> +
> +	m_val &= GP_MND_MAX_M;

Likewise, FIELD_GET and ACQUIRE

[...]

> +static int clk_gp_mnd_probe(struct platform_device *pdev)
> +{
> +	struct clk_parent_data parent_data = { .index = 0 };
> +	struct clk_init_data init = {
> +		.name		= "gp_mn_clk",

Is there always at most one instance?

> +		.ops		= &clk_gp_mnd_ops,
> +		.parent_data	= &parent_data,
> +		.num_parents	= 1,
> +		.flags		= CLK_GET_RATE_NOCACHE,

Is this really necessary? i.e. do we expect the rate to change
without Linux knowing?

> +	};
> +	struct device *dev = &pdev->dev;
> +	struct clk_gp_mnd *gp;
> +	struct clk *clk;
> +	void __iomem *base;
> +	int ret;

nit: please keep a reverse-Christmas-tree sorting

Konrad
