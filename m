Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028750;
	b=jttPaQvAyGPmW3/FaSQDuAW3YBfaKxg8ZGsVUvXSbFGWp7nVPzZKE5edEP5w7ShiulEa
	 94BVB6udEnjtSDlF1Xg++/mAon9PwNtZp7fm7PWA5Uke1+7ZJZxk0ZTVgue4m5QXNTbrv
	 BBJXLfr3GGztWYBbTjUoIZbpACR2aX5LB9RKGZTB1Jl1mPNPO5SYqf4mcmKGw0JWevCg2
	 9ceZ9Pb8yQOOAnQrRBRB5GeEBI29VseoIHw8pS/qnFFmtf0yZ1NB3Gd3pgsFo+dFLuTJ4
	 ic+Jz9V1UYfzjrbwhXYJ3VsTNmsAh8piJuOI/8iV5pMlBruymUEtMcObcXn+UKbmmOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
	b=2cKKkEBic7mvl84hToGnyFHnICiG9xZ9V1EkNV31SxlZIb2Mm2whzps54dkEg7L6DDli
	 i7J0rmrN30oklOABX9MKMzF9xfswHXHvuJVFq+2empcKGBke1NzcnN+tpRwXbuZ0CPBre
	 ehoQlff0Fr4KvG2oRizL2tuji3/mYky0SIAsNB2w3cD5csgllZqWeITT7ds1/BGl22TsY
	 Z4AopqOeIbCDhF1ZQL/v5EZ8Il8cRwS/jOZC1cmczqEx/ULG7ita0z+qMfzcYseREhhjn
	 QQQC/SWFIguXTFdl6Zhw9DO3N5Jv4uN1kXLnDRtn4XZKUsWYWq7wouWWjZMI/uv65FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e95lmbAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaBXObgN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFFA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e95lmbAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaBXObgN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7Dm77265348
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:52:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=; b=e95lmbAutaGwTpn8
	SfZuDLbMnUXrTVFYF5835xEG/ZysXAN/rtyfbd9yLSL7Xin3jWzuoAJnuNqx6nju
	VV5sSv5LRj5V5fT5+61sYz10gQ8ERhRCJ8mWXrcr4ihhmaZn4kNDDiG9vgpSwYpd
	oFVyX02XU8rsoVVkNIqYX8+MWkJtsX4IlvZ8RkoRSC2dot/dKDwN5xr7TIetwQTd
	6RBI/mnAa1TT8MoSzf6QVwNBUy9jrhd6i65mvwxr/aRSk34Zm9FYiHBvC/TU6iUK
	G3JaDoSFIDFHxmB/a45VPuVIRCPEJ/Y3UBzh8ICjOA+d6Xnmjf9+pyRVUhTdGHyZ
	RWA1IA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgcfn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:52:28 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so6912293a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028748; x=1796633548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
        b=ZaBXObgNIDWIwq68YW3G/klEcJz9TkFqILvmUKOdAWxW0CpbTGzD4641OtjXoA+tfY
         Df7p3HBjfQrvqFz9C9r3K4O5aqEsP8dCBvXP6mKWIq1UHgyzhaWYJWJufRn+Dz7wNXjv
         hrZuCEzvTMsILBlOydq49Bssm8NIwDnsDA1W3u8x4QE0bhglMHYaYHYMa/m7vGEiBt5v
         EqPQtjyUu7sgkF3nv4GcKzMtr+DdXkZwrdBgwc2M9EKJ59DQZUlT7fO1HuByPhADJQ3O
         sF5MU1sMUN1jKRR0BjYvMFNYLCqyizJFk++nMljnCdnrnWZDEynWr6U4Dm01iKSUMJjb
         ztmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028748; x=1796633548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
        b=EWVPkU4gotjIjV87dbvb7CTiA/PqEkpoHnxubcd/jEaHhfzhSQ809dEzZMW6f4qoxs
         H4f2YTvd4GncwclUOQ35zGj1qgNZ1HnSSeNRHJrTJMfydhgQ+GwXu6smeuTHL3c1x/S4
         LIqiAGrUxD5zboYnfM5r3LYdNh5qCJ/ZlqqXKdI/FNYgITYpW+f16zY8L5cPH9/Gcvu4
         Kv+6mre4kwL9HzHbw55kksSNYYvKhvxMmpTLvxt3JowPyxuRrtqq07aZUH4NgqqaQjcs
         fLb+O1cz29s0IoDyq9L3w0U92z9TNnbMIz05Mfqu+i6UuNKTMU/v9A8By+d6Xw9hvn7f
         GeUA==
X-Forwarded-Encrypted: i=1; AL+hErGWblj/DURGOcNcBX7QfxYl7ZH+luS3zKbwnLafF/wKZBILTTx3BKMKTmqabnxbU/OY3Mq+YLPWPCSNybs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VtbD6sfwiKNAUDAuM/EGEmnJYvoa9aF411tMLyJkONx8q3hbo
	53UTx/GvBdZo+hz1jOlXaPxrMXhg3FZ1D/FxkQAGEptXM384jnCdyBb2JkkpTLf+KgQsaTMC+Bp
	bTzraRZe7VAKtqgaRYjaGkkR1KSisxLih/vD087OD3U1ed6ffwyqp0p7ipNvjFL106Ns=
X-Gm-Gg: AZFdTZfVrGQLkjPl7bMKPOoHB5lQAZ4r/BYEPxO8stJMlB8loKOr0FXX+yAYAFrjPbd
	l3d3NRafBpHAtNZ4nBVpavjdF6fyGBuHfRWcLXtALEFlI57p/Iei77JouSQ0lMXn3gPpyOrZShw
	RVX/x/1C7ys1h3vkQa/tHjcjdslU+hUK5RncI7OayjDo9RByvXQSwIfHG6BsxiL424MhMT7oNF5
	jUyivA38D57jfcmeUY+avU4XHOoQKx6hs+UaGfuJz0vB2f3HZnXOvMFhYt9kmM3BeZHLKas3S67
	BJ2z8vNTSidecK4VH5dMcnxt8GE57BFIGWeaezkAA7q5Dqn0J/ICM2E+n/Y9Ek/UYws8iBNTid3
	RayPhFA0x4ucGFZb892yJ4mOhO9AdEsWYA9fUyLsqFZpDe3JeRI9g9E19e1adpGd8+MoKO9HbpQ
	+bvFgzQGCgaf1VMoVF4V8A+gUIzXlcpG9/gK4pwqOC3M04qbHDrw4ciKYhlHTtTW6PEzPEwC4Fb
	+Y=
X-Received: by 2002:a05:6372:a708:b0:3ee:acc6:1c2c with SMTP id adf61e73a8af0-4014d55f847mr27526382637.74.1796028748214;
        Mon, 30 Nov 2026 00:52:28 -0800 (PST)
X-Received: by 2002:a05:6372:a708:b0:3ee:acc6:1c2c with SMTP id adf61e73a8af0-4014d55f847mr27526371637.74.1796028747774;
        Mon, 30 Nov 2026 00:52:27 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm15751052a12.29.2026.11.30.00.52.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:52:27 -0800 (PST)
Message-ID: <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:22:23 +0530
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
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface Laptop
 8th Edition compatible
To: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX9qXmGIJPIoTS
 lYewDH1zO0F6ncCq1169ctCwlK9WKm1BLFdVgManOLPO4TeRrQGfy8twr70SLlgER78oTjgOvJ6
 yB96f3nzS0djU1IY1sfwyHkXnHP9A5+c+mttdZd4UbjSx439FbdR32bg6uH/yOf+wvXShsQDNK/
 W+Wi2jH68KcOxAiQZ9Y4Rwy9DlNWuu6ggKEABLgor4E4oMDBH0frkvmDagYzC4p13eZHN+qapr7
 FSq+v1gi4zK9iFVjJ//pGAFMPRbksirBUfaDycSQG4NGNOO1FI8xumjk1SUu6sYVeV/AaukZO+z
 E37URgggt58UGuHVTrl6c+8xMR4lxUY7TF6b+U5aYa/GxAyBDdqaRCKQnbqfvDYGK7ZXRtOB5Pm
 KcoVfm4Hou+kTf4MhZFQ+Y2f2NMcOi+MIjLkPsjecpDUiGRtRwYC2fAVL6n6audpE38e0RWtnq5
 ewVLIIAG/rhN9wJXQOA==
X-Proofpoint-ORIG-GUID: Q7FonoSg5wGSSgW28SnOdAbRYKCJGBxg
X-Proofpoint-GUID: Q7FonoSg5wGSSgW28SnOdAbRYKCJGBxg
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d394c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gMf99rEotrNtwX7NT9cA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6ZVKMuuqCoox
 EqWDJvTtCH9+2gxFLgS00IKbxaX5AidUn/2ILPwBlv/qUkIOunm09G02QH1CLt2huhycsMg1TCa
 VTJ9hmf5vLvk8SKOj1UzEcw8RN2jIYQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035


Hi Maximilian, Hans, Ilpo,

A gentle ping on this patch. It only fixes the compatible string, so the 
SAM client devices (keyboard, fan, platform profile) are registered on 
the Surface Laptop 8th Edition (13.8"). The board does not work without 
it, as the DT compatible was renamed to microsoft,surface-laptop-8-13p8 
during review.

Please let me know if anything is needed from my side.

Thanks,
Gopikrishna
