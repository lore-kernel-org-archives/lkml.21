Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226929;
	b=T8rHoP8ye+NggeT+AOY47KCQR1da7uWEUQUsWLcqUTFxWKiBQX/l+RaNcUx67cpV2ZbB
	 8AX6wrDI0Py3dCSu7AylcvJiKXxg8Z+DcHFL8MFidDb0JpQEZ+vED6DFkMGbyICwpy4jO
	 wSxia6egOCwFuQ4WkS0YxdopFKhZbsVjMsesl3brV3znC9Xn9v7jdMIOQ28YRicaA2na+
	 giqTOFgfsNYA41y4HeEMfxrRxWjZJ2GjQD2AE6kqkZwQEe/dKl7AAjgyZHjNNcfSJJ3WD
	 aRU5DQD3F7Nxf2tblD5y/oUyV2FEwHxG3wBDXLOeGEMbcRqTn26mDtr/jEELwnl9jnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
	b=mIu9rtTuroBB56F4RtlrAxjnCeMiiM3wrKI6Gbx+ciO7CxDeGtv61ahJQVYG6N+ZHJJa
	 0DsialJWALFyZ9eKeG0JGFAjmPknOgWWvIhBgL5dSf5yGQQy1QsLjiNAPEkqdY3bWU9Vm
	 1kRgkDT/4CkRNBZuyjQ2t4+txcDBtFxInrX510k9d8z1Xx2EJTukDmVARFmp4Ju58YuMc
	 NUujJ+bXwODGk/Qtxy4fdiWMcMth2xxzlkNFpcJI4653Zh4PZQ7Np8nM2c5le1HrfzbbG
	 4e8d2TGeXGZIx5MofVbNKwv+kibGeyUHGWdMnPzn85FPHzQaOwmCoxepJ6YXPEPXYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tn/GAVd4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616F7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tn/GAVd4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQLEI418671
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:55:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=; b=Tn/GAVd4pSpUOnTn
	3N46iZYYggCZrRqAWa3bh7HH88m4Hea7QvUYUpkYIlewMoKI6cxmibKcNkz6+f5v
	gK2VIA1hOSYbE+OgiDFNA3Gk+tTSXgIEPMQcM7pYKd91RqNsUUiyF+YoJHVDbJ04
	B2AV5YQstSkKUyBUyAax/cBlyelDtultmOHJY+1ypQQwaO81i2muY+MLgMVPqLge
	L/YDrQOiVWsOTWlxAs9luIGPjZeAd9Kiu/NlCvDeTGR3G7lA6vEo0FWaC+sDhyyR
	GREI4Yt8/VGfLKo1Tjd7ZgEl6rUfkMFbeVwOogsi/GU4QLipBQM5fzIMs53qLDjr
	sxhlPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a15pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:55:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso113287185a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226928; x=1796831728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=MfUEuEgCcnjZGby5DfT5KkxbZEp7a8kJJN7sQg7zxZSTm4q8lJ/Wjyu3oe9KH8CHPy
         jIf0GwP1gwynI59YxXPu0ceMkNA+laxNbouJ5Ln6f6F/KkBC0qo1XMgm53rSnGKlQRXN
         57HpgQntav0F4DQ6oDGUh7ieXCG84h/EIgGinjwEYY9I0MP4PYe3cS4QTf2D9JdVtrGg
         fIwrD1T+VOdIptyOO35FaKk4fVA7xgCmWbhOCxX7Cs4pQm8O6UVb/q7uXRDriQcg+ofz
         f7+pEar7j8Epp1/Lr9TKghY+UDgqdpUSTc8O1/XLraltTLt6JKtx5whRJMlIcf68+iQ3
         F9eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226928; x=1796831728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=Bjj6+X8hS0tn8hpIy37oWeW5JdYSuRsyrU12S4l1NMJqYSnqMgq/mRhRBBo9RcjE/2
         7MUsX2PnRIh3hcYW+yvdcncTfmm81dkg+Y/72WXlFNxEWAVipsYZhLtvHRAodyOwZcuH
         uDE0kj5e2ZxWUUqlIwSAlyNt/dD8kk9hwwkP4uMUVfkz24Hs5C2ca2jR+U2bo+mrwrB7
         aZSYXO9iF8ZtguVmWAzbndJgLBBRjIG/EwKiaTClCXPUNNe2z9WjVMQ6cfbDTdOI+NMK
         GCdaxdmp0flLwJF6XSn2ynWags6m9Ppv+tnNbrsfX/0+rWU4RcfE8m/AIkGSQ3q8UF0O
         2s2Q==
X-Gm-Message-State: APuU4Z/IoP0aSGi+08z0b+cEEvje374MTonpfbP+Riy2YTd0viZbH0en
	xbBNpDiUhMIL7CJKOZRDs2HAf8dvp21h3uKLlXISw0kXc1o/dMFUwDdQFyapFLqcb63Mvzq5c8J
	xfOzlyjZFf/ev1UY3cVuoqNWDt+ikXgML+jCwGyNVAn4+rik+L3cWum2De7hOhI+0po4=
X-Gm-Gg: AZFdTZeqm+9KDHWXR0EhHaxBsoxOn6ZAjhs+pFli+0ebaLphSRznOnM+9agOoTdfszK
	7zCfaYVQQTScUQMi57bvx+WKaJhEeI835GPhvLsR7iZ96GqyrGffZzuCeeuiHWCeenaK55ENaj4
	TPak0RAQPK3uSVuM1StsoMxN0sa9whFcsMFsdbMyzQvpaKkWDcVEiHQYjYWlnVCSCBmWg8LeQLh
	X22iKjY01KC+RpfZvMnVObM6UaSFAgiivQz1o9i0Fcd3o3mMdezEDo+d4GR9SwGhf8WR79o7XtR
	vnhxDJxiQoGjEpaIFlvp6tRP5xkG5fVv/cQMTTY2Sy0zhXgNr5qlAfPdchXo7SI0J40l6vKEI3F
	LK6eGxWCDD+Weaegf+0/K7uGuLwaWcJ7IIbDkBep2Y39OT+OTN0ZNDY09LN/Qb5vVuTbsow==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902146585a.3.1796226927501;
        Wed, 02 Dec 2026 07:55:27 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902141885a.3.1796226926870;
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1353725466b.64.2026.12.02.07.55.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Message-ID: <ac53ff36-1a22-4e2b-bd5a-9478eba57628@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:55:24 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: lemans: Add graph port placeholders
 for USB Type-C muxing
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261119181349.2017404-1-akash.kumar@oss.qualcomm.com>
 <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vpJxJ4fnf5d2y_GdmR9uWNUY9U_W4XZA
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b103f70 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=455xNs2XuH0_5goC6MwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX2g3bFg1s3ysd
 wPV7Xv0M8OapVak/4ADNYt3zSAsbA9lQZTyJFU28sk4tJQvZdsEz11a+wkJHJTXYgjrqpfY+q8K
 f9Q2YZOrvk3Jy6/JBsokE67FTV999rwp5l3AJpYC2A4sf1H8N/U6jMadj049Zs0iTYKdocVX5xg
 XhCL9zIico5/mhFSzAU6ZI/V28RgEhFZaMkORM991nUi1fJSjA/9xnA9UtmOrG3kcIOE6XmlOqS
 3hjcJrxcLhGlfDjFn4S/lubZH7ASyqwNe0LE0EOpQOW0NU2FMdg3SfSA2Qk8aOtbFUZJjH1kFYg
 vn2JZH58J4a9iA8iWJePFQGJyqv985B6YaCgsqaXW3PAzyssbiI8BcC1Jkla3erkYp1NOJfiVs/
 h4Ak3d/fCBPPolr0x/buPa/U5EkEKeiiLJGnFSN2Pjl9wcaXOX1MPz73yW9Hxk0jbS2UWcXXdJF
 +QfjMgTBIIDrF+LBIOA==
X-Proofpoint-GUID: vpJxJ4fnf5d2y_GdmR9uWNUY9U_W4XZA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX2T4KTvzguqzJ
 DjOeI1YBOneIA1nY5itmzRGsWPYzJcd4N4cJ0bzzDNWVYqBHIjlB2M6bkBvpxIchaAB9cEbyGp0
 TPh8/RQx4K5fm1H3ANhPeuv1ghKHOrg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add an OF graph "ports" node under usb_1 with HS and SS endpoint
> placeholders, and enable usb-role-switch, so board files can hook up
> a UCSI PD controller to drive Type-C role switching and SS/HS muxing.
> 
> Drop the fixed dr_mode = "host" override on usb_1 in the Draco SoM,
> since the port's mode will now be determined by the role switch
> instead of being pinned to host.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/lemans-draco-som.dtsi |  2 --
>  arch/arm64/boot/dts/qcom/lemans.dtsi          | 20 +++++++++++++++++++
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> index 1001b6b81c31..6861cccabb2f 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi

This is not even in the tree right now and should very much be
a separate change

Konrad
