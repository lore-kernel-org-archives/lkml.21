Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019709;
	b=f0lGOY1qjFjyvdKxoey9D+XMs3av3wpizG10yGV0wmNxPNFfi5oWszhM1l4O40yIzf0a
	 Qaq7AOU7IKvc51dIYoBExVjogzR/PWbB3t07zaPEqC4QS0U68lvMjvRvjrE3IjYvPQCX+
	 OcyX2XbN9nVrBIFoJ2nmd97JnOiNxaOUDp/WO77nacnnfpHto2SNwXWOz0hoTb/Ux1klj
	 kkv5MUfoqsBvPeepu8sUSJKqoO1f4PLnPCBYgfyXlO1I1Wwuxd0xubhDyQJL8c9cKR6Ji
	 UYEVbOP7pBBbNW2Pf5t39Q+X2fyzWYgMp232mw/KEEdgsG3Y6nJ39oK7EgNWJRVqXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
	b=JItcNaoaaZbjRYVLmZTg7gQTfpqm+Ssc7TZymBtBj325j6PCfHxFh+YN8QeD6IU1+pmj
	 pDIWV4hiSG1/f3MEcEIf9shtmN35ZurTm85srsHjiFbxPAv3byR+2FhCuUA1zXSHJXkEp
	 4lTkc4HJFr8FadXnXwlbcL4h/EjprIH8zYCfPljdIkxewQvfPdYEg1XWgwdRQGYgNnGVb
	 cS5BG81papPYgjOuwup1enbX8L2qNI4jVYp3ZPDuOt1l0Nlyte0+wGrkr+vKKgJ6Gp779
	 DkL1xwt31YAVvHFRZNzy5I9LxRtME3izkZRpqNpurWQQNKJVDJSFKC6AiQKTItDpSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUWRaH+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/82YWvE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73589606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73589606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUWRaH+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/82YWvE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhjP787212
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=; b=gUWRaH+Y0QSCvQwh
	NZMk7Yl1ExQx9yFE1FNmz5bhcsM8haZ53+dOUopmaZ63yP5xMgHp5fS2B3PBc8/k
	c8v/Yy521xuKozeQWa4iaRsltPplbjmHSsmdGxqnX97WBFdE4dLjFLRjgB9oMPw+
	LOOS4eSdODuGr8uyFJLCTQZeJq0qwS0Fz/SXLy5srK5lJPxA11/nKiObJ7l56NVi
	yqMhpnGTHVwfoZ82YVGX0fTdhuwZFJkxi2WO/EBACTfuVHR10faXUNUrx6SfeiHc
	b3KxOplqmNsqWfD7w7Jev8rhBI2rlAEN4BML497xWqgylzzJvmDcWrv2ZrNUNFHe
	rui6oA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89crqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:21:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so9891903eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019708; x=1796624508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
        b=b/82YWvEQUVWqNXm52Sg5ZTA1+T3mXj0LReQxiPljAO9hXlb474LH1l5+s2rGi8mYt
         DRnfwZSsnncQjWfHBSlPeArEPis5jmYOMVyqG/WQBil7fOb38/ynSzBf1pZbjB4BInrS
         A9TxTPKhBO+Lagm7VWkPv2AuUH3dZHCaqhI7YhKFcvBsegqZksQo3lYgTJPzqJdMLo7d
         SBiRMWP+2Qb24g2MC7wORfT+OWucnhLLwCZ8KfdonU4JCp3OYhbDUUelnXaDYE8VZPnP
         MCWzAFwMey6VWbCh0UZUqTtcKYsHGCfrdwLpb5C+DhtQMlll4q6MSxqfvzfwc+X4IhEJ
         toxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019708; x=1796624508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
        b=mfMBob++7A2JchPLPJX1AsgegFB6rWpFjzlFqlkvDiRxZvAnhIUvAt8jE5SWigRKYG
         WcHz2l8ugTApfIjMVTPduFXBKKmNLgnSQeLSJmdWg2JAiXcws095uMWJOh6EivqzJyMb
         dcJ3Y2gcyixR8n57gmoeTYalsNAotK2DsP3KN8nKAcDlue7CMAY36rHXkOHulQq7oIYn
         yk9nr2b27FlFOpComUisYtyt84beQPPQulcgeaK+SOGq0DSaGyfU4emQWV0VbCkMqiCN
         G5nwH8di739YHR5AAQgzO/tZvEvZWToyQjGQ9xPrZS5C17MMlh0xnRT7cbh3Ecp8+V/5
         q0zg==
X-Forwarded-Encrypted: i=1; AL+hErG9qHw+tC61iS4sTrPzD2dsbxM81q4IfNwJ3Le22HJAnpl5zWzzX2dzZRedtMlepeYEfgwSPBxqpp6Pg6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Heh7nmLFbQfCksbjFX9yOfHzRfPW57MZSQ/ybyHhriZL5oJxC
	M2P190oqk8G1aXAgI906l0G2E07fzFUH1TLaupYK28oYn5ZhT0Om9jKYO8pk9OHj6oCVuCue7hg
	n7UcthXInnfrLYDZMYP6ThOlANRnxNwTmUyrWAP0Jt0jHpjx8whtDq84wNSjbXs4+cyw=
X-Gm-Gg: AZFdTZcXmGXJQFqGGHkitRYg0q+43Cm5dO3YdAF+wiLObhUMqEM0RILY9c17GDIWQIQ
	IxwRhFn0lWmd2OnCbZuXy8ZLpI5dLYTQedP++Pw4bOqc8COf7ZIaSCSBUUiX5RtPoJf6JMdx5oF
	+ItTx/xloFy//fZjQpPtDNw7WCEQj78ypXq7FSKy0xeHPX95zJJZuDOWikoiRmm2aTXnrEVvZ4p
	peAEaB1I0KQQFDoMwZN4w/A3zOnhowWzeMpEdrcPHGEBvNdXkRSLqMS2kozKchiTFzH5IHvDiJq
	3c5q+di/DMJ5W7211/aolHXBGUC5dwo8rh53A1UaISY4FNzsC4yzhjQMz6oLMVJMsShVoMYiyqg
	PlJxc7E0Mcxb90bmZsoW6S56Huyr/ewNllu6WrO9t48CeV6IIYHzh3FJ6kd82PQqYaYNnBVguNU
	Y6K3w=
X-Received: by 2002:a05:693c:880b:20b0:386:b025:1e1e with SMTP id 5a478bee46e88-386b02522d2mr23834252eec.16.1796019707497;
        Sun, 29 Nov 2026 22:21:47 -0800 (PST)
X-Received: by 2002:a05:693c:880b:20b0:386:b025:1e1e with SMTP id 5a478bee46e88-386b02522d2mr23834233eec.16.1796019707019;
        Sun, 29 Nov 2026 22:21:47 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm61226059eec.0.2026.11.29.22.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:21:46 -0800 (PST)
Message-ID: <329ba191-eb00-4eb2-89bc-2597fbe5a4d5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:51:41 +0530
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
Subject: Re: [PATCH] soc: qcom: smd-rpm: Avoid out-of-bounds write on empty
 error message
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1I8vOG5453PcLxYRKwxGtiZoVodHimIs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX4UNe2LM9HVUz
 tV/9/0VbSNvomWAurLrEfuo2LGB9JJ6I4Q0TAD6hS4RFgdEdTVZomdl0TrR7B2h+l+WhDSOct48
 YQzzNOJkRJiGsefCqjT6nPf5afSHpp8=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d15fc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=qZvRZ_UZ7Q259eoSVJIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX9bGzJeg7wylh
 UTAQ3RV9no5N5qCyHeb7hLPc7pbYH3vrFgSlcgRcT1BPMwneP6g4Z30yvg1rMDk7Z27X5xtm8+S
 jRR1RZAT2zzCCitLfDIsSyNqzHdGfyf0RpkGgYF8+PApvUGqYpI+7oRoFr2F89+LVYSUvn4sk82
 fSPn+tumRVcNUCLLn7BviS1n/tdGeoOekdqhReJeU9mjocQVlZTZIFhpoFopQWs7pNK58rK0fug
 cMp2GZeKvYx5Xls9kjREFgYkjWNtIGDFE64f8aSbbI2bQWfo6BNm6D+h7ZtKAJmFCRFQ9W+YUis
 2skU0jxsZbOrrGE+f4Vp4UJpsdH4Jk+MBRlkBtGKrseMomR4q14402qXYLhyNUT7NksOfbQHlxP
 9UlbuHsXjb3D3mGL+5nA7An0OGJDZMwAcvAA2gbg+McZZtZItIDOHhkfQpWtSf296ty/HwrgDSE
 xu21TR/OtQak0mVqLnQ==
X-Proofpoint-GUID: 1I8vOG5453PcLxYRKwxGtiZoVodHimIs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300025



On 18-11-2026 18:19, Sneh Mankad wrote:
> For an error response the RPM driver copies the error string from IO
> memory into a fixed size stack buffer and NUL terminates it at
> msgbuf[len - 1].
>
> The copy length is derived from the message length advertised by the
> RPM firmware, so a message that carries no payload leaves len at zero
> and the NUL termination writes one byte before the buffer.
>
> Treat such a message as an error without inspecting its payload.
>
> Fixes: 936f14cf4e67 ("soc: qcom: Driver for the Qualcomm RPM over SMD")
> Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik

