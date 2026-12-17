Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506907;
	b=lxB2ZhSxP3r0CHX9QWAc2MFzEpbeBCon6ksZJgyUa2JBafTOCTxoFMW7MJbhXRz0SDPr
	 TtQQDwKR+YbBQYTghF+Jeonvm18Vig8b0NMVApRRqVpTchlyF6VghGHBQt6dnw+NcPoVK
	 dha9BhOFuGH83okuTF2nEo3iGQ1GtfbDPxzdqqitKAY0g4+zRYpL8LkZTjk7iy3xqp7te
	 GWWU/DHe/eelb2GAKIiDCroSc+g31hS8Cz90MTQMIA1XwceDdgl/bWbTMRDrqb5JzsxLm
	 nGvDFUwFHz8HNCTB2+/jqSyO1CZmjYGeTRMANTVNSeqagKLUyexTZyL/cRa2h2LYQYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
	b=ZuQgeLaDWz0KBwe00iGn6JL48Pc5HibriKohD22eXHWzfObP/8A2jjJBS5kyBwsmeX2E
	 KMV1K+XV6mThzGe7P317uufHH5OZ08DDlgrd825vipYFjHZ6fREUYn7kkGlQIqYbaOGDy
	 XoIoDbw61Ht4sn79X2STAJInnek5kbQkQKjGgbECtpdDHHQCvWSyM9aJFIZC84fHribvF
	 jjp6AQ1dxqEYoI2GwhA37wHYljliLh2LIuWle+2zYb1xQPfdf3roKk5zGWJYkVfi6de6Z
	 8N4nwbzrLNTzpuznNQfMRmF7MJb/UtXvYUla51e6GRKoDRl4v/qRyvWS/ImFforgUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079B1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQkYE3289896
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=; b=nNkNcczFpKTFoXUr
	iRcu8kz/rvHY4dJ+ODUaoC7rNd7JDQ+TJH+zZTuko4aX7WsQFFcC/Sdp/xEj7kGz
	mQPBoBRIC/Q11jsX8PV/VL2BRVnL/5O1Y4bwmQyi0bKmQgRkbKFnLao0InT1lxVi
	qvdtcZIutoAsg6siYF9UVGgKe3qIh+kD6AlytK+ZTktoqnzj4oyaS0nKJjzpRgL5
	tMKUWW/mT3zvFPY1Hr9QbE4RDSAjB8KS4XQG4IN9DW2hAQCZXl1wOf/QW1T6oXXB
	Gu+fUEe7HiZuOMoTaePAvepYHCEYG0GH3VJZXuGaguN6tog4LQnjN2o03sKxU0PS
	QNe6cw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygy4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso19691385a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506904; x=1798111704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=PGmrprPS2wc0lIXSyniU1fOOdBCRKaMmh32SKAANBgt0GqUZXJ8QR/B1M64sC0Ld8V
         iDBi3AQUTKCy95VElK1s/LknZ/0Yb5ZvdWBgDzLuB0FvM6yP2gPXLcSTi52hJ8MSfSTA
         35cGQk1kF6rcLF3kwjniOWxbUYmJU/MOjqb2CrqdYm/mTGEZGGbAajTToOZcFWer8O8f
         ts6tesn9H2/16jr9FQYiBRVUb7RtZKSuttHp2dlP77OFBv54eOaHsnjhm7292NbdYitT
         Z84Ccn5E56gafVggbExLsZRs4bmCBvTZIftQ4nIhjJH7HUQpdqxgrGInQLzQZQSZ7igl
         ZCvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506904; x=1798111704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=D1IB2YnyFF7/UZgvQ8J7DhD01Dow00Qnc4XO/Dk7BS3PXGLalRUIlmG89q/t3e8mRO
         SWsUYJjfS7rS86x457l4jCAPE45v1HWcqdsFQXCDYZu4oXwnXe24HCeppEl+g1s6/xVe
         u+6+HJGO7M/Z8kwJjfMgkhK8BU4pP7zYIbV/6f5M79xTSg03yDj3dAwOfJecF8uWXAHK
         x5/lsXXAOqejRNVpSSR5garUk/1q39QX4dPnjD41oHc+bQVcPtQsKgopsTGenRdvkVf5
         yY1QM6vb+6bH/yqL7rzYlwloQWOIuWkoESaY1qnnd7LYgh7jrYJkIAaDv+2vUM0e5/4r
         5+zQ==
X-Forwarded-Encrypted: i=1; AL+hErEINu/9c3EFn93DdmZ6GHfw0DMObiJ80LUVlsvdKZXEcoInO8kx/FWca1TJPcGYAzRoiaIOAZaCprVIouw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDQLELHUI4x+6eeEA7K0KC/NAcQ2PkSnosglkztbC8U3I3IdM2
	RUq3dcwcgGSGYerVxhvvrjoBcDm5ehYm6O+G8VPnBnayLqzDBisemOpYxZeTcf6dBvtxRdhIBnV
	nssp35+VKGCKDiWWPkQ5l1ViDBkWJn9MXQlTfTVezNDLog36wlERBXpDYIZzVAkRyqCA=
X-Gm-Gg: AZFdTZc4yzGdb/439v7oYY8m452OIoA1mLKfIzqtTUVL9dXiJdF0TmctPcs29Sr5sPk
	vR9pSGIEtlNHNim2lCGe1EMI2hE1GipJkZ/kzjuCIeOgQnj0vDVJYedTErEc7XFwBYojbUxfLGP
	HfcTzfN7WkxuJMGuPA2kTo5/DfBOYXRDyA5CBeHFQ1bmUdAcIFGc0rWA4o+qaik7WVfHVjp+jQF
	BgVbSeNxO8vyqsBqrVio7imMUcBgXYjBf02gEoQNsuJOcLQnCKg/Emj+hRv9i5TXh5OmBaWMXrU
	eGHUPdFXneYnKHA98odh7tDNNIgzwWjd+BfC+KogWERf6frMSlWkrvu+xjQWHOOF/a1CNhWNBJ6
	wAl2Y0inMGJUK0Ytuijjrww30TaY6WPkmFByKeWq4xtTJ1UggJYR2HbReUlxzZrp+3MqPVfRA4z
	HmRNVF8g==
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212525285a.4.1797506904199;
        Thu, 17 Dec 2026 03:28:24 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212521385a.4.1797506903634;
        Thu, 17 Dec 2026 03:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2748405a12.9.2026.12.17.03.28.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:28:22 -0800 (PST)
Message-ID: <1b37d1b1-58fa-4c76-907a-2bec4fd14c80@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:28:19 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23c759 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=3wio-q1cJ1YwesTtRIkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX2FZsNDivERCO
 Q+XIyCCyZqzHaq79WpzWrfOggZBZgUxOmgvIswRB/WLWUURgwIDzeESn+WDgi70boY2R7pdYaJt
 JaHOABi81dlsnSV2BzaIHAjMtCB9tQU=
X-Proofpoint-ORIG-GUID: rqn8h1IffMwE6HQZDF3Jj8bpgF3vk8NP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX8w51RP9iFJJJ
 NSfriF+VFB3BiyZo1lls2Z0/gEE3Dek8FmlICszFQe7LpZNBMoZ1d4JEJkdlvf+ixD6nBXZxhGT
 w2ye0U1pYaezv9UKiNBW00d9CXHc0dJpUJp9IPgh4px21TgFkQAxp+efkR6U1BfC+tUgEwbzEqL
 F27O7g7SiV16PpfXlQrp2+zEuUtfByc+fai6RssM+IDv+DhXlS5Nb93Y72NKZIt7eKkQ8V97mZf
 /6Bde2gX453iurtrkSgA1WX9TZD2KsLhBV+aSC+TIYAWKKgHX2tKpiLsturHw53Y3JfYNDRHBnq
 VXOq6zw1JyqKBqd5kuYYbgqlfNcV9QnGXhkbPdVm0dvEamc1bs7ISiCC65jfmivMMiPopLIpgnE
 Ljq2LaGnRGCsgaQ930MliWARkW0Z3YWK3cCUkCHNpo5U5IdSd8pE79NhwX/YKbBPQWagb+v2Zo6
 m/hwv+ZnKBaZCtq/WJQ==
X-Proofpoint-GUID: rqn8h1IffMwE6HQZDF3Jj8bpgF3vk8NP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> With the NoC providers described but no consumer referencing them, the
> NoC bus clocks stay at their boot rates: nothing votes for DDR or
> config bandwidth, so masters such as MDSS or UFS run on whatever the
> bootloader left behind.
> 
> Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB and
> SDHC2.
> 
> The GPU and SDHC2 drivers get their paths through the OPP core, which
> ignores them unless the OPP table carries bandwidth. Add the peak
> bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
> OPP table with the vendor votes of its data path and the CX level the
> vendor GCC requires for each rate. Like the vendor kernel, SDHC2 votes
> no CPU to SDHC config path.
> 
> The data paths are voted in both RPM sets, as the masters keep running
> while the CPUs sleep; the CPU paths to the configuration slaves only
> while the CPUs are active.
> 
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This should be squashed with p5

QUPs need a vote
Venus is missing a MASTER_VENUS_VMEM -> SLAVE_VMEM path (vs downstream)
(but we don't have ocimem hooked up?)

Konrad
