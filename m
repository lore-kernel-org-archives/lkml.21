Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811932;
	b=MOZw9ijawiOEozN5TJYE2f7/YIunrsotplcGRc0eYkO3ymCUBvk6f0iauFltmT8DtWAz
	 TSVi0PoQ6GceC8w8H87UOee47K2QnoY2NfnW3mKZcjZDPovUuUYrOl+jByt1EQOuhXDNt
	 E9jZXyf3nSpL1jF8PSJlSGdeM9KaRd+pLilmLOKxiggt2GaKwfS09+zwSwtYQcLbaP3RA
	 fOFJNRAb4FexZyZbjudeaCRUWPs7r6tl/+2GPf1dFPIHXW/0KHm2qHxshOecw4CFMnRN5
	 rtOFqmEbuIytBnRGPILVid36VrMy2u0judhBq9mCWSQR+jaBzf/Gv8v1HorrtVvp14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
	b=Bl2U20+fEQ/qFi2I8ylOZsy751v8aq35trWrD/YBc1ElyKCTyhI2fOaKYn5uABL2Raoo
	 y4uKdWdHvDCSskgJLylSYpywr4G9Lxax4bwlMsmLMsPvpLIutcY4MYoSJTZ+GbJ/gV0rJ
	 z2JmcZ4jAzraSEOLHfKWH2ZRTmvtJYIlfO7gce+eE53m6IlDqS3FeTtlF0XRvRZjHMXnZ
	 c/6WuiibePuNwb8X2YrTO2+CueBmViiOmW/9XCrr6kuwA7irk808Y1kOaPQ71JvgzI8Yq
	 HojJY1hms3ocKMEMAlKbxytMM7D3AdpkFvX91YUViMJXtBDzrCH98iLnLmX34FH6gvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fbKUByyw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412AA606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fbKUByyw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aU713334600
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=; b=fXFkkkoyAtJP4ZwW
	sEKl4reaXXk8KYt0OHQfeBVBwhVmFNZObnTZRLrAidXS9ZUWtYqTo+PA7rE+k6LF
	YBctDhV5Rx5mCGk5dUCyA6EOEZdX4ZHiLWyT9AYpe8+nvM6AG98nZNhf50ezbiVd
	piGpKNAOJREN+Ewoqt56ALlR5+UaN0AUb3lr3Mxu0pQMXBN14OJEg2vbL8x3w00L
	pP0WxKA6viVkVvyDjl6wpIEJhS1zcT+GN/nIf+XPhggaE1YV6eyOjzDU4Or96iqW
	wLGj2zOu1/GS14cc6u/Www07gPpJfDHoy49bGPuenUCM1VC/82jBJMHPBMBnokYp
	ToHXeQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22vvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:25:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso1788381cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811930; x=1797416730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=fbKUByywNYbtbJf6+1N+JsmJAi2B+RmKjy47hHKGoH08AuEPqffOthFeAIvmbxUNYb
         XhgNzwnxFN37fabrXuRGqIlRJkOfgElXsrrMa18vX8651Ayho2oYYWg1J5l2ESwtdzFF
         U7dd+SI0zJ8mTITRfRdG9zCIoQ5fvj6+6vlZBjyGX40f14fTRfhJ7o5jL6bXzv/JG193
         psVmWn9WetQ/FICvGzu0n8p4JzmX7qYhwb0X++ilxPHlQW3pFm5rZniCx386Rh800/vB
         RRSMWd1682bzz0IBiYR8P35rueetMQeKK6Id2WB8iFOT1jg228Y7it7VWXELf2Bmn4Zr
         Gg6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811930; x=1797416730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=bT8p7EXFYXDnNo2O7Exxys9hzEXbzAkJ+PAi2DWAThoUg6rdcVxNR+0bBZtWa/evuz
         tPzxP1ny+u076XtpDLuMGGoSDh7KItHhMxp3vUgsdEUJMJiu0TfkdOVbO+7N424RLFCc
         BNxhxVD06WIphagceEqI+5qrRwjAaFm83HLqZOJARhbje+kJzDUqu59psnOTgaFRavAL
         cmStcZgKEzeJXejxSUcoujrLPSYrzoXVoZPdAcubu6sG9uA3j8XMuKobmjgFgIVvJ7Be
         r3hUr7W7n5R73+tWAAv7iruMkvN5mQ6yL+t2OysQ3i0cl5qWePKFmDjL4YlU4UvJCK/a
         FqsA==
X-Forwarded-Encrypted: i=1; AL+hErHAubm/BR6KWT7yLzYiCIyc1/keTMkxir16IVPxBEnXLa7L57kaZ+BLZhMAoAkxPhQlNZZOAQ62mRmkcwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yO9qj7bdZhshdN7DmLvChq/xknxSo4q1Dx4wIyERJpVsYKaeo
	m6vN81DoIBmokc5lv2GyF6x4dzIXV/m02cz3h0guTn6qoLRtagLwq9NG6Cxuj6C3cjAuAUr77QN
	IhCX0V6UVdIqXyYLImnq1ndou/uVDNdNpLuiux5SCk1CduWveh+HeUTS6nNGKgERWHG0=
X-Gm-Gg: AZFdTZeqwUEQdKcQRC8puyuQyG6WsYbqrrMWy13gzS90CjtFwiBm04nJerRrdhPlJxf
	QkDcoE3jJliFRdcfaxbvFqhC6juQi7NFMkNKEWcyfW8XD0GfWUWdLhK3PXblk6X/7uSfV9NGhz/
	/ecAW1yhdZXzid761xTptZ/fFWG4kULspeoVIvTfhi0ZC4vLPQcgGlATmxdLD8JVtrXljGljOfc
	tBVbEzkesQwef6IYboD+PyxYFQBS1V/v/jc0g1wr8i+PYRBx7bow+/xIJ44EdiaSdF1obvuYtRp
	xxGqhOA27Ml7oPwRxrpdfOMhFYMXArCPXswY3E0IXtTUUlWfDUrk50If5LTA/exOtQbwOCTQ9XR
	Gv9jrmKwUmaHpifu1K+Bf0/PXY0l8rf7+OSX3GtnLIzQddHGgDJY53BB8kfc32+z32KxfRw==
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093751cf.2.1796811930375;
        Wed, 09 Dec 2026 02:25:30 -0800 (PST)
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093321cf.2.1796811929744;
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6666fa30sm608920a12.31.2026.12.09.02.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Message-ID: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:26 +0100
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Tsw430BAp-sxEe1Ftog7ipqey2IOHPFy
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b192c9b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=9ed7VC2hMDD-m8O9muMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Tsw430BAp-sxEe1Ftog7ipqey2IOHPFy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX2vhBIFkzLia1
 FNw887e0yfsSi4dROTg9Hb9HZMclkaujN7PbLog+EzIYx+iv/BDeu0UjIneFp7rn6md8FBZ3v98
 JLfkVFiPkgcY0qGxiDekviMpCwBeWIOHG2vYCtRlsm6o281+hl13u1i1sJv2j9QRAbuWcavJG5Q
 eEYk/y3sZ4mSWFw0nJorXwjpCMAIY/kNZPG8U9BPW7ieI2aUkVS5mshJOg0p4bUb5JAv+6/oYWR
 Y6LnP4NHW+fvIkkw84ZlC2SdE9xP5IKCOtPbiviTtJHSOwwBgGHHKSwW2mgE3vfig7rF7dA3C0K
 SrVvstTHQ1LeV69+p4Q5PgSmjgaqHfeS3q7+zVC7tXWdTK7IszIP8petkHc6PaW9WiX8AoJKSas
 57hyD2aEm3itKarLQ2KTMXNU7mbw68tMASDNv+Kcw0j+ibJmWUuGRRrIoExzuDtPkjszq8ANN6c
 g/hyCJuvorzYMvwjgzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXxsO2l43TXC0V
 o1VCBkNNCqsVsDN+kKIfULgbRZNmfPFlEelHbgoBEaiIqkE7oSyWzx9/JDu6ZZfRzECw7kmW1cL
 VQGt8f+zFcjP+2ZVEpaYZ+i+Rcgj2Nw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems.
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through powercap sysfs interfaces.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Sashiko has a number of comments

https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com

[...]
> +static void spel_system_pm_freeze(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static void spel_system_pm_restore(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static int spel_pm_freeze(struct device *dev)
> +{
> +	spel_system_pm_freeze(dev_get_drvdata(dev));

??? please don't create single-use functions 

But more importantly, you had a driver that was stuck in review
for a year, and you decided to increase the scope of it for no good
reason, only delaying it further.. I don't think we want hibernation
support until we get our feet under us

Konrad
