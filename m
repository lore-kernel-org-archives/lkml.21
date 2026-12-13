Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156796;
	b=rFJTJoxiR92BRH0hvQKWIxNNE8ht1JuzgwGGJOuJQZdgBvQOzR3FmBM+tJNkvjTK/GkD
	 ZHFBptlzXnoU5A18DrVKhOznbGnbS0MojrznPw99dyKMpOAJPwW7K0RxXuAKEDvRAbLy8
	 q0BFIEh+CNuuHtdagASGjE/5GLKCJR01aVpOh6LniQ0+3WV7wHzIUWXYR8KnejPoTf6yX
	 ObosHtWV/U8+ALZaXJ1hVP/OyPn32jIqVTt9k1LalvawQNz8c4BPp5w/Ri/727NHahfuv
	 txcdnSSTxgifp0dlIxHu5DmMFmQrI/ik4Egc6cIQ1+QA/e0kXG+2kX10tVfpQaB9X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
	b=zaJTU2Ql+MI5OfC74iDngZl3Zuuj1kSxE3W+xQRwCgtwMMQWBPa6W7vByWjl1cVISjsS
	 19rIInU1Ooy3Fg/6XPdauf9cW8z7pQdx5YAzyeU7G9zj8OGc/fDEouB0xU/gXOBVwMUg0
	 l847uZRsPDqbnxtszvvDMdkgpIkHpALAqyFyHDSZCX30bkQ3hDhc1wGn8CTTpQKJ9CRZ8
	 tNYCqoVvebWMCMTqxwD1uQmv9ho8BlSaZ2Sxmhc2IoPxRPxASlTDGkbKmvV0xDM7V8cAR
	 Ux9tG+tr0yKXL/+8RQVbJ6ge5kVWjZRRK/wYlB8MRG1ATMZtlWgu1Glp6xhyB/2IWmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6686F606A695
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6686F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaEWO2221844
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=; b=AXCIm15Y3OPqIiz0
	IVGHXcaiWyrmtGiiOkU4A+1nGtjcVCZbTiUI1uei9mIbpZdc8r2UmOXQb1NmFGvi
	DSk8rHj3bPEOC/KgIr7AT486IY4iqHfUUszMNglTEGP+BifphWWgJD6LplqVDw08
	NkPjMlGLJHsZYjK8jdTAn8ltXfP3iGnFSpFEV6Sb3DxANfjFciABczQSJ0vqmQab
	E6wPCHKT1U5d/ehpmI9jP+2tCqbeUPxsplCLh9eQKDON+1qQorrfA8qx0YyqH8rY
	taHciV8JfN0wUeNFke/bu6U5IwSNIkKu+Ln910HnhFDRmdKjhCDuDBir0j62oNuS
	bCXOrw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrjfwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso23435225ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797156794; x=1797761594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=KyaDOY9zHmno7gq9KB0RR4Co9eLcyxxFeeIJc+ayf9qKRuOx3obfPSaLqpA21v7H+l
         i+EKhK2cNyJ4ba+QXuiexBxdFwxIKWrQcRgvhBf8W02XFeE+pHHFDuaZEXrKnU/P9B4h
         OZ0BBk66/xaodqroFtmfyBqUQ253F3GOugebqWYT8L+ZbWXKqtB7y2JcttUS9HtYfpIR
         IlE772BwppL5a3A+Gb6jEZVZ4gQosTGkftOKOaRzB+tvds6l5FhoCd9LK1efEbMs03ju
         BonUlYSvsRAiWExWJEf9iA3XOUXrpvTvvb3/4UbhYOC3QYxPdjAwpPv/ikP9RpIDOJ3+
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156794; x=1797761594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=XiyyVendhLQDb5mjKsx6d0SphiMa7F401cKd4f+lgUAYlgVkRhIaE6wx7nbyf5VLn6
         HvJ214uFBvZDhA8uvqp2Rjky8e5pI10HmTCzhSubx0W3X72eQszhwCiCK7foQ6F1Rz1i
         lefZJbraJjssdVXACfofYN3yAg2DjrsVi+jVNDWl6oJ56e+4sN8uLOUdzz8o5Y6OhPJ1
         Fs8C6/RfgvMAVl8FqfdZhgSzXclNf/MGhuFTRYkvqA/aaGTQxSA2ZADVSQ8rwuyQDJhq
         V3x5JonBHx3ro5Q4H7FSrjS7obARTJiXT8QNC8qg94Didj+LPKMOfFVou3t5moucu9lX
         Xbww==
X-Forwarded-Encrypted: i=1; AL+hErE6mat2/VigV2KCWrEH+Bkh2f/CTksAsRQ5ONo4w8vxahd5DxyWuWHKYo/D7SBfUSP29S/6Jb77OD91+Jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBhkwud7qntv2BQZa0S5H7n4FO4Nyb4Pc9v9PTExi+nVm5edfD
	NI0MhewST4j63g9Ma/JA8ZWP80Q/RezF3wF5j20sE7mq9ncOdeqnWC7pHL2WaqApVb9oKL+vu7l
	RhJyrOH0Fi20aTuUe++b4lHB3HdGlhv2ANZ4FwiO7y0I18/zWlKvYP1RYew/VCKRBUMo=
X-Gm-Gg: AZFdTZeT8IMGeIRLB0OvJTrZJ5+t5cErXVH/wKr642GNfMy/FZPDQDTR5CiVlbyeGC8
	TQAp9bWxz3wPSTHZa8Bx0+mMf3XOhqm1v6GjrobcuWpI0our1o7U3iLutEhRVufBhIZM/trpiv4
	hhMOaxAbXbWfigH5npaqAC5hJKquF7dYUG+GeiREB5xwtDTZDkgNPfhQelEra/+SRkxGUqnQ2nm
	EXjkbqx3akb8L7L4/gyC/IAA2AFvtzz29SQsTSsmzVeM2Oesi+Z+pS5AIP0EoVFrO4A+gejfl6c
	zJk3hQ3qWRRFbKMCo/vLjEMeazBNsLRxPWq9GCRKOnL5zI3lNurham5cR7Go8ce9I1ivmb9BmGI
	4ouHZA4vC+w1Hc5QlPUOuhTSU97jOft6JhcJ84RQmw+mRlaTs0W1z5prfd8upH3KCnE+0PQchmS
	x3wXTUGNJDxmNOSIKnF7qZiMz6mP9/L0M3UfkcZg==
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935150a91.31.1797156794264;
        Sun, 13 Dec 2026 02:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935127a91.31.1797156793761;
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Received: from [10.133.33.25] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm7009829a91.1.2026.12.13.02.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Message-ID: <217fa178-7531-4831-9d73-ce20faaa9bac@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:13:07 +0800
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
Subject: Re: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel
 <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
 <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
 <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX+H0nNq0ZmIgp
 OF1TvTWwT4G+twgIzhP0qTtq+vn/oYo7DqthyLQltvjnktXwqgI/bwu0YGQVTGCoRudhCLF2qYC
 r/HhAGiwnO7b99BhBnebu2hrHOz7eQco9caC7GCRNq2Wx6t+4ZaK7ZBcB2VU80ZxUSAxSyJguX+
 JkHT9rBsswXLYq9KtwzAiMBE7bufn4Byz6vYPSq+fHy9tKu0ZzjEi0le4cQiUKn4L+NsiMRoK8d
 fd6JRODASZZNxqcWmhwE+ZrcOK9X7HYxBxh6co7D1L9rnetSi03TpGh8nUhUOPlt6AI09+1AvX/
 0pfwrrlDrTKksQ8bbcshdoZW2dUQqaRIZDdaCdrZ0WXif7T5qGNpMCZrp9NS/l1SDuhlpEZuo3g
 Jf+QwZcMYx4PU9ToKfbdtwfDNlVvLSFG/uzx6DaThYQ4kfywbtwUJvqprN3lvBc2/VJY8dwNa7+
 pA/yg5iRfgN7iJw5eAw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e6fbb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=X6-Py-XEPCrQe9NCFKkA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: URthLH67_FiQjd2_QYYMh0fkvQ9d2E6h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX3XMEPuaOB7lB
 c3HBnN2x3+zL3UqYJeFXX0z05boRG99XmADuMTXjFkI+fgET6ROMz/bzhqHGgq0T6rmIU6NHFoi
 SIBwCgxA1jYDlm46JGwegrcyzl6R4lE=
X-Proofpoint-ORIG-GUID: URthLH67_FiQjd2_QYYMh0fkvQ9d2E6h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130039



On 12/12/2026 9:26 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
>> +				   int reg)
>> +{
>> +	unsigned int offset;
>> +	u32 index;
>> +
>> +	switch (mmd) {
>> +	case MDIO_MMD_PMAPMD:
>> +		index = IPQ5210_AHB_MMD1;
>> +		break;
>> +	case MDIO_MMD_PCS:
>> +		index = IPQ5210_AHB_MMD3;
>> +		break;
>> +	case MDIO_MMD_AN:
>> +		index = IPQ5210_AHB_MMD7;
>> +		break;
>> +	case MDIO_MMD_VEND2:
>> +		index = IPQ5210_AHB_MMD31;
>> +		break;
>> +	default:
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
>> +		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
>> +	if (offset + sizeof(u32) > priv->size)
>> +		return -EINVAL;
> 
> Can that happen? Is the window not sized to allow all 65536 addresses
> in MMD31?
> 

It can't once the window is the right size. The offset decode covers
bits [20:0], so the window is 2MB and the largest offset used (MMD31,
register 0xffff) is 0xffffc which is well within it. I will remove this
check in the next version.

>> +static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
>> +					   struct ipq5210_ahb_mdio *priv)
>> +{
>> +	unsigned int count = 0;
>> +	int addr = -ENODEV;
>> +
>> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
>> +		addr = of_mdio_parse_addr(dev, child);
>> +		if (addr < 0)
>> +			return addr;
>> +		count++;
>> +	}
>> +
>> +	if (!count)
>> +		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
>> +
>> +	if (count > 1)
>> +		return dev_err_probe(dev, -EINVAL,
>> +				     "only one PHY node is supported\n");
>> +
>> +	priv->phy_addr = addr;
> 
> The binding says only 0 is allowed. There should be a check that addr
> is actually 0. And since only 0 is allowed, you don't need to store it
> in priv.
> 

Agreed. I will add a check so that probe fails if the PHY node is not at
address 0, and drop phy_addr from priv.

>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct ipq5210_ahb_mdio *priv;
>> +	struct reset_control *rst;
>> +	struct resource *res;
>> +	struct mii_bus *bus;
>> +	struct clk *clk;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
>> +	if (!bus)
>> +		return -ENOMEM;
>> +
>> +	priv = bus->priv;
>> +
>> +	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>> +	if (IS_ERR(priv->base))
>> +		return PTR_ERR(priv->base);
>> +
>> +	priv->size = resource_size(res);
> 
> You know how big the window should be. So validate it here, return
> -EINVAL if it is not the expected size, and then you can simplify read
> and write.
> 
> 	Andrew

I will validate the window size (2MB) in probe and return -EINVAL if it
does not match. That also lets me drop the size field from priv and
simplify the read and write paths.

Thanks for the review.

