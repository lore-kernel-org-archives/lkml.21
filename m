Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646419;
	b=DyeT+h7psoQSQ3HgMFvKzlceVeONcXGDsuUVmxojjXjju430FX4PszyGcoxz1ZfyJ7lI
	 lv61qKaVsqXKdFYbh/XYhXbed+1+rqW6IEDier/o6WEeG3ttF/ran3FjlleQlPCwc+qKz
	 oP4CcbfHVXx+bQgERUKSZYBLxBDHZkULtlw3VeJ6OrZddQsLYr46ythxJbF7bW6MgpnLX
	 0sd94clnTtGV1vhFJZW7Z5Fj913uln/sY7uRJGUmEWI9RtOUGH5C9s2EfiakCjXZ6tjQR
	 bbgkbOZR31eL7lmyRn1y5YD6GwAUwP67SeCoH0kBwDFm5KogyR6B3foDpMU9Nzs4n/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
	b=0vuYiDhqsGer5UBemZAtf58IJNm+4JQMTMMBHxGh+z8VnckrzNax6j0RNtEUug/mAexB
	 s4zhlk8L8o3N6ZTeRXYsKXf/ZjwWev1p1aBrKmgbqUt5bhwBbKCPD0eyEGeG0/9bYjO5P
	 76hMgjPUQb0TB1NXU6I3fm+nFX2+hI6jOwfBPaBgIi6rfzpc7MVWovblpoc/9E0JKjETY
	 qHKN9K9ZznK/gqBCL2yI4vcrLQUoYphSFZeS7h9uL39tHSMbWsKB7774dJH9QD+QREV9X
	 GMrMqlcj67NvQ/8DjS4Z/j+LKI8Ry/eQIeIDopNWqunp18TJXpgfu/pXbeLz5f2J9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA46606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA46606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcIy6m2k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVJOI5tu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APriF1527419
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=; b=FcIy6m2kQM7DTU12
	MilUGcaYnRYq12jKBrybe2qA5VeHSgHXyMFd7fWRenc+TfwMcq1mbiNiX/FdVQCZ
	QhXF0Vnd9yS+RVM+NSQnF0tfZpPSxkr/LOHENyF+5bvpUudya3JmgBmQsEysfJVU
	tdtExjIpvmdxYHZG+78b7ZDGOC05D8mQ7q92QS2zVkxAgWDIIk5TDd0t94YGBQgm
	5lTFzspr0W0z1ZAqPILrMugp/QVgYhAUX7bUUNrL6Ael676LYtVm7v4i5QFVOoyJ
	QPQgmeC+NlCQdWWIMfKq/TAPcL2O1XID56Xw5JYbthCpMBJqP9v81cKKCDFZVLQe
	R0cZkw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgfyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:26:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso5628101cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646417; x=1797251217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=kVJOI5tuKby/u/XB8yW3JYaGnSl8exHvMMJL/GQlW2zDiZJJYHXdLHgqZ8gWs2ebyC
         q3bBBUjcpBdwkptJGGy8CUiGfVLshgI93PUvZPpQsNahOT0kKeRm84zlGzv3/kD91i2m
         8OtUEcS6id0r4qD+e3TUE+t1cWNUCslxtzddDhtT58fXMdrgIfL157uaoz3GXa5hweyr
         frZ70X8tFErDKcpnfBWyacZO0PqPumpkR5Czi2Q8QQRD1vpWJQmMChwyC9T5TPmqaaQ1
         DjepmHrlLXI7qcuoGszkiZjNpjklxdCuohNgpJStTLiHKgkiW41YRCW5lvTNrmRpSpWT
         wDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646417; x=1797251217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SC6bdLzA5HkHL3/6mI76mg7wYyuGCvT0hcg4FJQZh+g=;
        b=GoaXxDDZZFLpX7EIMgxtTBP2SZCE7NUEMRAKabGw2KAFljnDdfc2xTrQTvdj5Y1Uwu
         FIlAp2pQozBXWXh4PrcB7W89/T6NCy5ll40j/4i0lsXLvTMdCE1j0PN4kwDkQvWHilMV
         0NNEQMNeJWs2x7S5P6gm2FTX2Y0qjLYmtQn1+iEZM4HI24HLiGtoWgYpIOzPPR9gw8TI
         XaCpRewhfZCNAZJ/kf7xzDzzy8EhG6us/vBwYdmr5BAaZs1/r2La3h0G6lAUbV+LLdZE
         QRC/p9WogLGwzDxklun2culFJwcntVCMcLp9vZ+2vTRnVDakyOtXOH8/XB7zOTYS/Yg2
         K2zg==
X-Forwarded-Encrypted: i=1; AL+hErF/FeVY97O+yx8wyM3tNquJ2EbS7CYV4ageYu6YcgcfTBFaPDhvWdZdK64UU58so/nCT6pftcQsR9nFkf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cLXiucxQW4OM5HRa3Z/HXWNvZj+7fid9FF4hL/IZZC/LA1wIn
	nlkzbcypOvPJMeZBUNZ0XFgAIlMHGxt/pNk0OoxmjqgXADbUrEwxAYpfIqwlH/4l8LHs5LHNCWo
	O58y3QU5lth0LMNRgMUj/rHB6k2aBxv0zVqk1J98V7J3/kJQFENtoimKnzX/hcjIC4A8=
X-Gm-Gg: AZFdTZeubAVwdlBA1EBksdtjg7ezZbFwaZvC92TdL+SPnP/IiPEe9ZhuJZEtQXaa/d1
	mdUfLNoYGFXn1vLPniDx26fm/dkk9CMi1zlvSF1peWaQVzM5sqja8O1oN6Zg+dRlVaMSBJUftMQ
	l7pVETC82+b8IrxgPoiQ8UPRcUJGJ0wXxlecOn7+t2xwt1U3YuS6jIw1h5eI/NIA0/4B+8NuSdN
	rtlsPbVaepHbe8YF7J4b6X+UIlj04Y/ihvzkxjPLPkpAh/5Z/15BWFeK7sbvzu2VWw9Tfe6cGM0
	4qhpAhKDNJkXyWOT7KeMPnH40zZZsQfi7Itli9UoVbLTnNGJAG4OomDFSEPbw5FJ98fBYB0NBed
	PQYk9BjuZyYKReXXr9ph65783Q1vPqEbFg6XFIHKH5I5K/IBPufkM7u2I6dPEXssunugkiA==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104327291cf.2.1796646417021;
        Mon, 07 Dec 2026 04:26:57 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr104326881cf.2.1796646416324;
        Mon, 07 Dec 2026 04:26:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38049esm423491366b.19.2026.12.07.04.26.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:26:55 -0800 (PST)
Message-ID: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:26:53 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX5RwfbXM8TWUc
 opwoQjlrXSZSB19vFFGwp4WdHGWGoQ/MFs4SmBqfeDdgmWc0N9FJtH9/0LODgfFyfk5dDNymR5x
 ey6Txo0ySVeu4ZIUX8nF6U+VNVnyaHY=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16a612 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=IakulQSASaPAG_WkO5QA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: sA4Qvh-PGLOUhIKeXJCeW4O4qWqYyNWG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX5zWgjFOroCWx
 4KnkSXaGA9NK/cI5qZk5tpYtQl4GNhmsH/Iye2k7As3PWUO7QshQnxUTDfmi3NySNYVaMHH6Fgb
 E3O8BGw5ofBaPT6bldStxmAFnOkK8cNzzcbPzYbFmjzlLlVx5qrFZ7yCGK11H9Dc/N0fNLS/Wet
 7QD0WpLUzUhAcgBkPNbBgAboZzIUDHxrd3KkzUHaWg3TfCa7owIXjGcUYWr3V5zN2riHkSAOdKU
 yAIOlWcEYNZNYSU0qTbp96PtgpIwnM4r26W+Y2aQrY4N0NAE7HqM/1uvjz/1sjoCTDPzuGIaey/
 cNpAlILJPdBzPQUiNhZor8yGYlAIkJN4u8zyaocB/q3OrJS4UJswTfK3lJ8IEFU56K36fJmNbCG
 tkX91R+e20nBNLLYhKwC1aHP2sqVngknGBjajfKfHlLdKmuQu4nQGWJ/1FLiT0tr3NWM7Oe8Crc
 uha6CiOVagmS5dJMW7g==
X-Proofpoint-GUID: sA4Qvh-PGLOUhIKeXJCeW4O4qWqYyNWG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070039

On 12/6/26 8:30 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) node and default ipa_fw_mem
> reserved-memory region (0x98700000, 64 KiB) to sc8180x.dtsi with its
> register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states,
> qcom,gsi-loader, and IMEM sram reference.
> 
> Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> (matching the existing gpu_mem deletion).

Why though?

In parallel, I found that the GPU mem region should be the same too
(i.e. undeleted)

Konrad
