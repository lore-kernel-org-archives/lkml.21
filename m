Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002769;
	b=v436zfJ725wl/SRYD4PmV86rT4MhZtYpwSxtWa5u8u2IfuPJkbvwZtXntyzyCgdRBAOk
	 FrPovPrKsaqBo+J5A9gYiekGWfi9snN1+m5P/f0BVDfJchfgb/CBYZIfcqUL81WtI0yH5
	 ntrwwaDvWR5z0hBZZJAj4uFsi38AfL2QVs2jGk2iiIHSE9LUfeqBHs62BS9ZHeNxpW2Q5
	 Je/xNiAYdpEaE5S5pItca+PQ40RFbiAVTOQ3wjm5SnYAq2xsdZBPDESr83+qHUjMOrnzd
	 fsGUPbt6/VrurDtNw+DSC7bRIhk4AkxiOBlRrduaqpnn6jm9QwE72xIjcig+mauSBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
	b=lHG3aiWHaResTxyHn4u5st9ulJugHrNHtYPS9z/wy8tmqVMnZCIxSSQqu56NbZvKpIDX
	 RmLfzVTXhOR6cqTjyY+HuXdixFYhyTE40fD0S12gnV6yWGbhANASg4TiTSgx6/DSHZXnt
	 eSZeVWCGUoa/ENh0fHeWDU9u29uOJnvJP1P1YYHBPdjum36kO9D88iVfhcmUf3JCW/7fw
	 wSh75aGC7IM9HmoGCQy8J0eoFAqKGtDZLdlI5dI7Z+dzjXgmQryx/Q7inBk2VF/SoRGH2
	 zHchCqP8sUnBgDMMad+s+762WTlxNnh5Fbry4uI7wpl1cu+pb3RhMRvzq1Itm79xYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDF8606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDF8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0k5WW3629891
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=; b=Dl+mM5HJT9Ut3MXb
	GD09EHEatgZ3ikqA2+P9l2H/Si0NIvRoUxoFj5SO9qMjaxCaCs2AQWhzYJNH3v27
	ohT5aLiDytU8M2flSqhaweTQaT8hCz29QA7tEXTsmQAPxtaQ5wXz9ktCJofOhjbw
	1XuMx3Edy7Nkg7CnfvmUGPVSG2dUBCIZZcsi2Gwz1G7OUw1uJAqc6VAntkkjwH7V
	aQvfVXw6mz3qjpLjCCvYJ3IPAz4Q3Xma3fjcwz+Rk/BOPpz4tiU3//gSMrnfZy7v
	WrPyolLgijRlpTb97kT8nNFcXylCnS3AkQtlwqheIVk7yCw2b0O2mwvpx5JoTXMI
	rLFzzQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jc1bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:39:27 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so6179541a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796002767; x=1796607567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=WajWBwG5xDG89ne1QXtP6JiEXpbl5VlBV5LmVEvP26ctaXWUHEKyycFAoFs2PjeWya
         R5j0+FbTzxBTju6yJYYFzNO8K75/F+ndDJCF3tD+s2Ol15tdT7C/m2jORSJVwLRuNxpM
         Km/UDkofiEW2FN2fHtc1UNh18v1pgi1SzxzquS+PVQe+1sy8M0U36cVrX6RbNSvkSlho
         dg/LhAHCCr/Fvbp4I24zqypPa+bjsVoPYGbTnoKPPPW9QEhctqMWIb3Th6drJsvO5WQv
         aZzXNiP5aAOcej7LtIv/qc+FBBZjUhMwSu+L/LGFcqYoLA3x+3mpWssfPo6fhyrmVMyI
         ZU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002767; x=1796607567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=Q6qznoRezdpYJXGuzN4OA+yWjrpEbZVMJ+f9TajXNiOg0ppJYgyjE05kp/gOaFSzOX
         IAZIILqzgiKgnvO+0+7C7P7zXUfIcgu6dknHPriZs7dqstBwBSIGnUnQs8qIhjSss4A9
         4TVo2oMABktavIDjE0crgePxAVf/MorYIUhrFeHDtSTwBXb5ypi0fbsxVtcmsF+K8qqd
         ekt+1D+hXNgWUhlAXqJXDLt3Y7+QGRb3zt+s+id4atJI5rJfBp8YUKlYX/AnIv4r0ne6
         AoK0iu56cxkhY2BSrmYKnXxInr156nh3zkaL7axyi0UdjHBOBJuUzRv/WV6DkwFrTobu
         ltWg==
X-Forwarded-Encrypted: i=1; AL+hErG7rdJwGkSMu/zpIIk5FEgsid/pjQ1Q5VIXYuSmzZzZwbedtxi4rIudKQG7+fSnBSkVfvem+uRJROycOiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HCPBQ2i3sEpqg5NsnmZs/qIUgFm+y2Tc2eMu6ZQCgwpZe9ElZ
	TNpJoXUcsGE9yY3R4/KbQQ4uv0+d9dGWITDb1iKuYVeJYb2lEAsNIu8F7dWj/9c4YewQkM10oWL
	VLW2s25Zj+mFt7sbP6IXiA5cPol1Yw4BFuYrfEinLiyde7rE4ULl2ZXdQo1L1zByB1gs=
X-Gm-Gg: AZFdTZfh6XLUltgjy3pywSl8shjCB7Lsn3T4jP8y/oBrkLxx2iJhsguERaYl4OabqTj
	KVf2COiomzJNFakNxXbXN/RQua6TbjsE4xer1kmDdOOx71g5a5e2esWYgU8A3Wg9k7SPunyO1xu
	Z0mdzp6hME3sppJ9RIwGCahFksz/lohwpxJeFymc6hoaV7O6DQlRGhCrp6Uub4zTEUijq2EJAF+
	oRenX/kiyanJZgKhqBnk9NsWOlZ97fvAmosVPGgdHF4KaiX2PMeQzHgZQn+isFIegva2l8/gZTs
	/p5ZqPewWfqyvpUduBdWAwGa30/eR0SqEByxhgJMIqmMht5AQJ3x5FpUwE1lDP9cgodw9hlSAhh
	kj0y3KZO9uSzmN3N/cI9tev70DYx18O/f7cvt/O4lDpmaF/sUpMWu8H2dCvzn3Tc8wrHu3opLFE
	9whSqOm1isdKJvNhH48NW/N1pPKbrh4qX+M3gx7zs=
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488617637.30.1796002766899;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488594637.30.1796002766399;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077babfsm16931007b3a.5.2026.11.29.17.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:39:25 -0800 (PST)
Message-ID: <baac9185-ee1d-4d40-9539-76b1d9e8897a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:39:14 +0800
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
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sm8750: describe the TNOC AMBA
 periphid
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127113158.932414-1-xiaqinghuan@mail.ustc.edu.cn>
 <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _vFGCYDhmKuJGCnTDSCktRW9Rn2_Edt_
X-Proofpoint-GUID: _vFGCYDhmKuJGCnTDSCktRW9Rn2_Edt_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfX/Xf+yJv4385l
 omfTERVi/e9RMZ+eZtNZeSoiiYYPbGqUba29arcZbTBfVPUt7bNrwUoy5H1DokAZzQY8//qPDGy
 HxWDYKnRPPxu4xXLL3rxiHHQwrAkMlpqdbc1AMgFHAKFlQZrzs7iBM79MmplV76KLhbfUJr4a2G
 mjaT0fFAWP6HAb1OHFZ9g8OENEdt/LoQ5yfght4wwMblLil2VvGZYU06ZC8K+kl3SI8LCIE07xS
 hOvj0VCO/QgUpCarpkPK4NpZ+LclI+Ms9padhWn+hLMj3yZVtYBASWfh+arXBeun+V6sxmMyd70
 LDOyfk55zv01x8r0XOgB/rCKHkIsyvEN0db1O3/CnhBJyNffSZyWExaUkFLFMAPqRuLyr5F7fPy
 YaZ2akJlldow3LNsZewPcS1Ay8JOvdHQtTZ/cC3PEyPWcPva1s4Trw1UYzcrmDNt4ugv24s7msF
 y+oT0Uvaf+t2M32CYEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfX07DYtXHgClMN
 v4C3wrJ2NHOjhJMme5SCUGdhcn5i+s8aVFeHBklq73gafWfAJNdcoq6TIRhlgv2U8eZgXeUcyze
 3e4aEDWGxeCap9ygjqqFqmpQALIv278=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0cd3cf cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=LjxTpYr74xhinXyhrQwA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300006

Hi Qianhui,

On 11/27/2026 9:23 PM, Qianhui Xu wrote:
> Hi Jie,
> 
> please drop my series above as a duplicate: your "[PATCH 0/4] Fix the
> TraceNoC probe issue on QCOM platform" (2026-11-18, series 1214623)
> already carries both changes I sent -- [1/4] relaxes the binding the same
> way, and [3/4] adds the very same periphid to sm8750.
> 
> The overlap, for anyone who does not want to diff it by hand:
> 
>    - 2/2 of my series: `tn@109ab000` in arch/arm64/boot/dts/qcom/sm8750.dtsi
>      gains `arm,primecell-periphid = <0x000f0c00>`; your 3/4 touches the
>      same node with the same value.
>    - 1/2 of my series: the `arm,primecell-periphid` allowance in
>      Documentation/devicetree/bindings/arm/coresight-tnoc.yaml; your 1/4
>      does the same.
> 
> Your series is clearly the better vehicle -- it covers kaanapali and
> glymur in the same pass, and it already has Abel's and Konrad's
> Reviewed-by tags.  Nothing in my copies is worth keeping.
> 

You're welcome to fix the issue. Thanks for your work on this.

Please don't hesitate to fix any issues you find in the future.

Thanks,
Jie

> One measurement you may want to fold into v2, or ignore if you already
> have it: on SM8750 hardware (Lenovo Legion Y700 Gen4, TB322FC, kernel
> 7.3.1) that TNOC instance is `tn@109ab000`, and before the property is
> present AMBA reports the device unbound; with
> `arm,primecell-periphid = <0x000f0c00>` the driver binds and all 28
> CoreSight AMBA devices on the board reach bound state (unbound count
> 28 -> 0).  That is a before/after comparison on one board, not a claim
> about your series.
> 
> Sorry for the noise, and thanks for the earlier work.
> 
> Best regards,
> Qianhui Xu
> 
> ---
> AI-assistance disclosure: this reply was drafted with an LLM coding
> assistant and reviewed and edited by me; the measurement quoted above is
> mine and reproducible; the decision to withdraw the series is mine.
> 

