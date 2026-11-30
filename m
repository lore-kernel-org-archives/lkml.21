Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032285;
	b=ULceHo4a9UQdVNEF9UKUD/NXlyCT8fIawK2v3qvJKV8msC3ohNshkjZAN6BPMcGXbmX3
	 /zsnG06cSfcusaYYHlAM+0t40M8dVahs/pn+EV+WDzTGLukWKCO6xqMeLHtAUdZU7Ap+l
	 6pVgBVROwVpFo6rrRCrmgt3Z0McrIPHnCNB0xJGGP5fib6K9FkhflRLffNicKU5qUzbmr
	 fRSskBNiVJHf9UlDts4PMBhu7aL/ju3datY/zXYE/trTWdmCSb3WrpnWicHRniNJ6sgee
	 DZGpJVrDiJPP5aQAkur55xaoc5t9YUBCi1Zgz3NzDEi1uyLrLJo82KNzfpLpKhBtFdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
	b=4vm+kiVN9VC+I8zPzKbk/U3i8Hpu/+vJ5niF+BEct+1MOT/ThTiQK2MTJxiDqL8uXBYY
	 krySLj/ot5Wxg3DqWPoMWi2DT4FGs4W+cFhRLH/vUXbjfbE+O0MOjmTTI1qZQpFzwrJcy
	 7OKLJHXqSTuCW5y10yoMWPhMe88UUnlsioTDVxIAVpwycnb0daHhbV9DVe3KGuNwJAF55
	 UgRNAk16aKqyXGG5BRi26AcV9BQMJvTueoqh3DB1STsBLHWtiQLwGlL7ABUkgFRA0DNAM
	 lWJzgvkZQ2G3I7TIHIlyaxXmgkTW7RLHUuATNbZAF9o3VKCeb6rLqGxcNQlfKOYhqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S7aj/qw9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE66606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE66606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7aj/qw9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6av1866210
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=aQE4kYizhQ/qPdf8
	vDBUYQHdKJu8D/ciuAACBQkyA/L5vf1DxX15RgKb3yyGC7fp694pvxabuZMXAO9J
	DuBUZiReeVl0zuDYLhy0UbjxI29qkRYMd3sq91dKGdll9wEvvnJwxQz+/kTSbKPy
	n1WzNnF8ZF15ePiLp4CrDacGr+hKq5NrKKiEIq5kgGrA6QtdefeK8ZtDKF/MhAdx
	+SO73VhMFpdm+/pmBzz6rIloTipm3edCUEbhtuT6RsAr9AW8UM8F/ZjSS/w0/5tX
	qQbMuBJ/PZPf9mIMB1gd6DNh//EZ7riLs2eCGEelp4/xgbg9OpqKbnnqcwk5012X
	Ycok5g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:23 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23361011cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032283; x=1796637083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=S7aj/qw9g0ScJW3qNBan4IJJWY/9yof6w2X4RKsdKaXl95Lfxnfvw1aCVM7LADSCGu
         ItBs6f2METZiiuYjfWhK1sk1Whjzc4XmzjMu7WGVanjI3y11DrvQ8NpOJ81uBXSu6fU2
         GMwPNuKjmjL+r4y/9I+3m/bn6+Q1WGP/xZATaGdjI3v9W+uj6hzviPRLmjx06JhXBF5W
         DWpeftqkgFXWC06iouno/4MyohK/OehZoSvCrTQZBlR+2AoNlK1r3J4bRDfoeiMP39m6
         Kvy2iqMZIuubze7KFxi+3J8K1svBXpMT61holPYxRRlpDhkTyt0gQFiwqOXEmJDlmrGz
         s2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032283; x=1796637083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=EN6Ex5ai/DyxP4xu83PopRsDDHxbhHGW3ZGatp1NS/EoQQlJhiJwT90Hr4DeLYMfia
         wN3B0+MP0b+TNyJ6330gM1Qa8HdYDWvL1SB8aR2gcgLbAL8EhspVZskahLmLWwi7gU4z
         tOLdS0skum/AQylmIGNF3Rc0xE+xYyMv/YXeaq0sQGrO4861pCtomWkINdq8TRJTfCg5
         ffrhcOeXECqJGt68+xEduXikoREwc0taMSNRFsEW/EN3FAG1vliNKgqKVskAAKr76Jjn
         l0rxz2dYPCdLBAxDLX9ZVJ9mQ8m9T6romDwArNhnbB48A7EXXHZAYAbQYyefIteyaSrv
         FdNw==
X-Forwarded-Encrypted: i=1; AL+hErESebb2Dlld0woAyHCiE9jyyD/HuI5oDOTCj6hTizRDCLpHmLco4yQA+ODc/mNMNZhA7/1hYtDnoEnG7x8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UQPG/9PIGnx6Pp0l3BmPv/fBZJmv5XAUpK+eB8Hr2ip0WGxJj
	RrhTqWuKrovLmN8IKLGLciCJ6cn/oWgJQzp0hZ3fo0h/XSpdMFQFvnilDxMRG4zYazlfQd95hYY
	xIE8li4MKWxeLEqKy6/5nff5D9VF/WUVwnERNTTEUdsQzQbyZwqllKCHFthS1Gnv+H+ve06JhdD
	U=
X-Gm-Gg: AZFdTZfYMHLrJXPfv1Mru4GtcF4aPxEcppuNAuabLU1LOYhMPXhVMtbiyhLXyu7S4H2
	OQURItGgNuhVAmqy07Be8WaqC22YtCN/YGV6nTlmCkxbzTl/lFkYroyx6AtPqnGMSkjsu1lwWew
	dxp9Bii5Q7bYIpliOn7zxp0gQGtS2Drn04lxcB7q4qH3Rn9gkmFls+SVRPiub1UuCm7cMbpxsza
	pewvpBIQwhi87j3v8JKreVkx1qBnE0LsazdHWEm+vlIchWZ0HwoP3w58YG6Q0XBWiM6HoOacA2V
	4a3fP6MCZ9G/c770/1/ryxsevcN9BHBd6iBo1nfqCGxsUbomnOG0i0t+L077voQI0TZnVZkOACP
	aIqOt3s1Ur3qvwSk/7hCh2vKksye86KhbO1Llnf9AkKGkiBWUsZ6RgK0wjCG4JAB9Pg8V3Xo=
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658461cf.3.1796032283057;
        Mon, 30 Nov 2026 01:51:23 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658261cf.3.1796032282655;
        Mon, 30 Nov 2026 01:51:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:21 -0800 (PST)
Message-ID: <5f304030-1904-4618-92e3-72bcd00167d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:19 +0100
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
Subject: Re: [PATCH RESEND v4 16/20] arm64: dts: qcom: kaanapali: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: w4770bL1DIQBKnjFmvAivmbEcPTvwSim
X-Proofpoint-GUID: w4770bL1DIQBKnjFmvAivmbEcPTvwSim
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d471b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ft5VuHfyEHqlg6qq-A0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzHJuU/9PhuSy
 fpSkk56749vubAUJYFAs8u8FVIf3Y5LQc9UPJhA5iaSWnwBbPFEjYr32uVPtnq6uxs7VFZKwU6h
 PEjPRRF5+o9PX2d3UNPlYwKlhDgGvM8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8w4om2+rhSF+
 GlU5pt8mq9+lA7I8TaO/Pw8EyF1kosUH1Gs6ZFkOUwoXWMXGFOC1mbPdsb3MeP+bJFBgDAixls9
 4eDK71ngHxIfL4fgzUx6gP84UZZYAwymDhyU4uiXaufuU+2T3jSMeMBkYY1oUB0GAhitOOl908p
 qSJ33BdgfBcqD3EZjLKoBgtU2PBYSDpkgJdttUapnZpG90UDxvLSR5J5sdguDSFJkwc7+tCfHLK
 1mzlo8lSaRnyuKO9QcaBy3Z3UJ6SH7Do/PSXPVqNwqWCuCYyzaQoSGnwg62qWWzHkt5nLezH3Ft
 hTlI4nGT+R2cjZFxN2RPRhGjJXxZAgAF+aLfLcT0z5x0QKHd9eBM39nlhGqVYMx6znpsFORTXT5
 bU92R7U4No+rNCgPTsk/vDYRwAIDLTQQHjd0dBQ3xLPWBW7YlDtyzZDYIa8UBuOYerD6gvSS7yo
 2hRV44de+PKW7tYUbkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
