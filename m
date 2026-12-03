Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304863;
	b=Qpk7S0zlhAAT6TWIvFCxZyehbTvdMZi+GnPU6YTQRwkl05axxT7y+aJpCwGnezXhkhf/
	 t47JXp+WyJE+pepV5qXBAdn2g5pfaHc51Vh7P/LJn06J2YN5VtsvfdHdkgeFAnRYFPAX3
	 AaHlE9rHF4s/siTPMNKjqZvhhcbMxpR4W2LE+YwX67gUuaCe6mEDnY1zH4KCpvI1LC9t5
	 nvNhIKAx1nJBwD7UbFaS2ZA+8PZs1eoS4QN0OK4RfhAwHgpJnvjCCXsegCp4/8XitQmZm
	 qZ4A8bPHrnNELd/Va2xOluVZMPHin1sZY8MD1oFYg3rCxWqD3pArRgKR9EeHWchkVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
	b=K3SgeG/dpjpQdnDbtBXRGKNlNTPchjS2yYPd9R5JYlkF3y0yo1hprrUqOLWWxUc4LQzq
	 qecZNBqb7ZRGW4rqNylS9WF0VIff3koQQHiMIv3Ch+bHVEWTHRFlWpAXmazlLBY2ircH8
	 A9ZOdCwCNAET8ferDCJ6O3ElAvnfbbUi3CIx4X1vySVLH08FukQXmHbqMjiqexhRtGVA6
	 u5QQfTDjWsnNckCnOQUXlcqBEgXvFBZigLuCrhNl6zLSccwYg7dfyere49Bvxa5gfjVHU
	 AjEkgnXUvJCSB/UEsWPoU33+NJEuVxR+fpYPexypwXprqx3XtbltFQvmKldIbtvtKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44FE606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGW8E3485578
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=; b=Cz0n2dKb8Epjlw86
	lRgvYhNM5V6Ywt4GV9lGwK8VHIrGWl522z3p4p0FpvC3Mw2h6qxEJ01yGVVlbvvT
	IbXY3sJ3QGoSa9Uvn6dSLlgNYPg2hOi6SVrd5wVez9WOdJg+EBu/t62IrwTQUU8j
	ALMeS3i9ep2V5zvkvtdrOAfDpuKUUNH8KkAqsVJIFz3HSn3+vnll1PXs921OW4Jq
	i0Vy5Hp8gjEleU6IGj7cB8EdTkOztJnTS155EQtBPdT41TM/AcfhmqWl0V6JQtqY
	kx4qWXMKiG5n/keXRP4rkZJ4Z4ElY6XZu23VZJnwaTxfSuAbXhM4P5h1Y9pBrZyD
	JOJ6EA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41p2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:34:22 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecba171914so782866e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304861; x=1796909661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=ghpgF99uS2W4o43kQI4qyeS7lgan7GbTZEKac/7AFlKhQFS+OGw1lIeMKJM+drFN1M
         216gVPNVlNFpscCs3N1epIaGJIXgVB63PtQZmd7lSsP+TH6fAoZMOocCW2mOpKpGA9sq
         GW2FCA68dtKntc3uZC8K2UDOPfsQlCynCMY8cNFvssCjjaqwBBGM27EIfFMgzyUcxWrm
         eX5P4UZKqGDpSQYaFAgpn5T+gwsOsRZD39pUJ1JbRAgU4w41cSHaLvzBkduLVICCOzxz
         I75jMt/OKwVIkr0ux5QeAo6hxb8zKarzSM1+O0X7J/tRYDnt7qq6bhanN3A7QoE4zNs4
         ZnNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304861; x=1796909661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=bEUZyNEhYPmwfpXNHKSMipPO5QJZ+2dxW2IKrsC4s7H4CsOCtCJ+sZB7rbQX1PKfIj
         8zCWypsHxWu6wXMF/er7/FDH7IiQPjPof0jvlTzBmd4Wn9AhBgYWr9m3xGI/UEaKsnBT
         jTzHt6xa2vFwjUBdVY7kr5SrdEnJIrcZQB7AdkUgocVhV+nqj/6BGXiqMoqwTuPpyi85
         Iux8xC8rsm/ja7fJShzPzE+RIc7YqdcMe3gzqccjyPPvpZ3EP7drT3r8RcZEIEWRh24x
         58juRDD+kpDbBwUPNNabvZLTC/8Spa+s0qS7Xgg0/FVh3MByvHYVWXainCYVMGYKe5YM
         jhJQ==
X-Forwarded-Encrypted: i=1; AL+hErEnkKyeTo12vfBBgD/RqpZzhaa7QK4Yashv7Gzw/Ahbbges+QOFP64b78QQ3fxhsm5p90B8uKB+AE6cf/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zywmg8TkfN6sgy+zLKPbhynDoqD5fTCmuqh+D7+sRptze/zVv
	MQTAhDJYYPf/F+p7JGFsO0ccw7Sb5HOfYKrHnZ97Mxf3ZTPckijQ8hZC4xTwxICkCSU/bVdDhUv
	AbwSkPe7uyizJSIo1x8kjWFEgORdLWB5rmc9rVbFG3DJRnQxZo9WL5FPhZA5JRoDBZ0w=
X-Gm-Gg: AZFdTZdcZrQA2348x7wr1FlVWc6iKKrfWsAOsAymX895JZ5O4kfKeg1J1V8S3nOLr7U
	ophBaa8+WaJgzT9VfW/Br4KpXLtO1rYnFHq2jFqlLCNGa8ZQPhvEyT+mM45K8A+VWt7tGq7aEzD
	j+U0A5Pxz80BQgmZzMRGGr9c4uS+VBnRkTkLLMx69+QfvLTunCyYIKG8A4s7jhznaKsddytG0tt
	qdyJrDiqR4W90cgEyDleWMK0xdw/zvE0BWFhqDIaMjroLjDzGEYO8aDDCxR1HB7jQVZQGiCEKeC
	MzAKgSrov/QKKb7dho7iESrhkyFM2XrYdRB1J3TRn/aqjgVOofpsFbq5zP09k01o+mYMe8/ggir
	Gq/+gpvb6SpF7HI30DHA3mXJGYIFuehgbfdoynMQzcDUA51wG/O5KHvUKFDpFqAS4Yleyow==
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854564e0c.5.1796304860933;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854535e0c.5.1796304860386;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1466751666b.8.2026.12.03.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:19 -0800 (PST)
Message-ID: <0cd78822-ff7c-4e87-8c30-aa7cccb97f82@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:17 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm6150l: add LCDB regulators
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116fde cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=nQxHGQTa9ctLxP4efbIA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX8Mv7hdNWo5d+
 KJ5qfiDHMOZ4evs/CltpEkgZqfdMEvN0YaNMSwWWDiZ1ZFlg8GPbdw8Tsm5QGsQcQ0YcRj8AR2t
 LwRy1l0MIy/dH15ZOfokLiqsmGSZ5EAeBUBA1BbBs8BkWciKntUkwuZzL59e5eEcasOCmNb6ttj
 7m8U5UU2iNF4Y0ixLO/Sso1JE3Le7aHC18MtPHja24NDjbKVDJ/A02ITDEuFHBjXGwk/JRJXJCL
 CbSKd5IBn17fnw2/hynqO/X3iwiVqIRMoGzXLNgWOAFbfg5L77TDe5iwc7QoIgKIIAXfbD7kGz/
 8l10ZHsUL2SXHZsW9NuHEy/I998pZPM2EN/fVHbkfoGdL01aiBM5K5HVk5UiGPDfn8/xbF29Rcj
 OnCSUQNRW3uMOhvPQnMhjgOHqBT3Z/yLgcnNa9mTVMJPbgPpd+35vmThtvDkE3m28VeOIMX9sIX
 E0LLr5kMGlPKHoBVpJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX31MB5pDnUX9f
 XBfpriYx6PDFeO12oGgH85T5LWprE2AG9wbvUHakautYWcecXyA7iSs1z91CS0PDy2YgiX8dBhI
 4iyzWqGAJoBuzDc+xeCpWI9uFTKE7OA=
X-Proofpoint-GUID: KapGgTOf_L7-GTTzVlGzFPM5Zamt3wPg
X-Proofpoint-ORIG-GUID: KapGgTOf_L7-GTTzVlGzFPM5Zamt3wPg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Describe the LCDB block providing the LCD bias rails. Leave empty
> regulator nodes, forcing board files to provide correct voltage.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
