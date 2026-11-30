Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042236;
	b=zZNeEy9u9uxMXj9ABRFrUzZTkAGkMWgTdKQOHpCHxkdgZ1s4m1hVcDY1AYyRwIRFg/dd
	 KSaoK8/W2DwYZv4LNxwLUNoMyeURSdYZm+uNY7ggg83zGo9LyfE5Ortn9n8jwmbTv08Z6
	 uh4TXJsrqI5Rr5XgWniyVilIUR0e46MiCp2kS/j/5UwFvAJ+byNgFs5UuQ1aq5Lo4Xc8W
	 1MPwnKHOwec75nGBeKApK1suTEbxeIw7bBO5zkq5oVvsYqr42015E95Eh4LlKbxJTpkJO
	 sXOUAXUJ6Ye8GwH2fTPky2nplx6hs1/ZHwtFyqNKSsuaxCpszGPrh68Q/FmZeTXsw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
	b=Ua/Yb0GaBBPhx1rtvHP7d1bt13kbtcWNOVP4QfgVr3lQdBiA4Jx8FEVTbVUPQM7gRnOi
	 iiVFb1zpPnsjvLt7fU9Ry9U4vZ9m0J54x9g0g/LtI5f0Q+0PHvdVmwNsLHIZsCtUKFqHS
	 O8FMwOOsi62Bi9123RiTtrDQELerc1lIOs4Q/KLBD/Y4Ske7DYDxlOXg+/sdZ0Jfvpw+c
	 WpLKqwbScWxEaHZFXXU1wAEzg5zC6SZLOxCIvsXjAiG8+cQcJTliNdGYhydtzPTIndKgl
	 7ZIBczuWnfdx9db+ZSeEhFgF9CcZXvkbqW1mDTlvfp/S7XGBIde1jtuMXOcLyUw8Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0902606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0902606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VA7J367304
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=; b=R5CgdA0WZyOE09LJ
	Mup126kE+JsY2tVUsx1EGF02l6vp6AeN5c8SdDvzUgF/9dKtKnJ1O16Ng6ebCvkX
	MfTQ/obFfdOApM0Nv0VbRreKwPXaN7xmEl+VP1fiAOyO2bH6LdUr3oeVgduKdavH
	9UEiayQwHH6FaQ7phq2eXfBhO0fYM23qIqNB66tU+YRDb0wdzn7MurNiZUwdwjDr
	dlNQi+uwC+IIHEGiPRA99ScWyKNPzpKFnkhoBZfHXj9hmIkZk6KcA6HU/V+QOlA6
	Q3qK9NpzINvtRdbNuO5ZPaxvGswdX/i/q10hk/qq/NTOwZhrvYDUzTjjgsh7rOu2
	LX2cfw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t4dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ecf0967947so451514e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042234; x=1796647034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=RTFfWp0+boaLQ1CTkb8+UpMsm4MzcR4fuNVQqLw/7u1YtG/4fc/DczJDZWRgZhyQDQ
         Osa+Suukur8hAOFSCw9vraC5gBTzXzTTr4g5QkNzXqOF1v5vU4l0mCGY52dHH+3Qf2OB
         v5cLEfG1ehocS4JkSI46PMG1zfQQODgk4YKPDXb3giNzfLlG9tieW4XWttjIkV8F1DGx
         RfkpO25kg2jXdFfZNBtGL97CxbSFeY+7m8TG4trXyzwyZguz0tU/VSqlzYNUo8w8XzG+
         WxR/smujILIqINvB4HYiZI4NYlHy5uRjmdK1py4P3ez4mHjxIdMpRvF8grzG8FN5CF0U
         gOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042234; x=1796647034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=hBHV0SRUyvFHJNogBgIaMzJpCDw1X9XnMCbOVb+eJUEsn3qAAhFKq91AOhBqN+tRJx
         F/mvOKIx+z+eXbl4zlYt6nwcXD3XvPntrHoAmhe0UgzlVB/cdJ3QruNixyHUCjJNXfZh
         vb8dm9Qgp8tcykivg4EK4u89JkdZQ9dRtVanM+2hIu1Gn15/dZvQuvZqJpIQ2OdR3kCU
         4y2C4/pApBkW+SbGfAualcXaQQs16PIXmEz460rRUd1vjVg20dRbEZFLenxwDxmMqV2U
         X+oPFcEUBLFTrHzSab2UmyCIj/rIXBIdgnzcA9xzDyjZ6qVak0HiqA0HtkmOiVv+D+wG
         RdVA==
X-Forwarded-Encrypted: i=1; AL+hErH1mGXs9Ut+lFWeVHxNI1gFlUtiktsE9nVdQAe8oVFyT66fvQOmGpBMSZ+DUn/E0iwIs8Z2KYenN++rHzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VFyocfyWOFPdfEGqkM9MkvmIfnLuQkx51kzJJ45TLX/eWx97s
	J2xb2z0l0lEbTc0QK/N0Dxi3DDOJQGEWcWTnipVBCSQPMV827Zx2qAaptviBF6Z5aoNeXmvjAxJ
	jJMYIeMUdik+E5am9mBz54TkE9prKRZOUkjTSoomHONpUWbTpsUAHO6zrPTy3zLXEUeINezKcEf
	8=
X-Gm-Gg: AZFdTZe1gHqZA/aP++0EsCF42Hyh5abPkLeUXT3uDMmzAtnGSOrVyjKR17KBhADDKGg
	Q9dZ1P6Tl8oCIRvgnmRevx9jLHiY5RZHOOAuoszlm5U2cig8UYJ+47HZcDi7QK4Gbt8Klj/xBdb
	fBCGTYEl+Xs07Ngx+eYiDxn8IJwxokhD+9D1vpgJgCWQpikhnMQHr1eo5zpADpN9E3oYNKuFnT0
	uniDFe3pMeC8hFufW7khOOov9dxGh8Qim7GgZ3cNQ7Hf3LsYiCWcdRO93ILBD3nyJAMckfhwWsq
	YLJSHzWE1BNXxd2Jpq3JDpUqgYgIckaHK5oeTUVx5x+tOIH5u7QjQpQ+qwkDRMKYH+kxzrk3Xdf
	LCThbvM+DHhH+reV1l23sQktUNuGkoWlYjHGiVgduHokcO09ARe5U9kp75lNduVQ7TEz2rCQ=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362599e0c.3.1796042233824;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362529e0c.3.1796042233261;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419b7sm8213328e87.55.2026.11.30.04.37.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:12 -0800 (PST)
Message-ID: <de0ccfef-ccff-4a8a-83e3-a36822fc3d9a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:09 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d6dfa cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: sm5BnZVW2C9pVKdAvAOT-F0kcYPPXXk6
X-Proofpoint-GUID: sm5BnZVW2C9pVKdAvAOT-F0kcYPPXXk6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXy5aDold9XZ4e
 AUHkJRx8Ga2gimZrfMnHGdpsVKKTBy/r419bkgmgXb9ESaIE8SJyuJWron924cKnon6e5gk63Fv
 ysTgKAgGPcagFdcdhO4t7TyZd+X3h8xGfo8y/BaXqyTsVCkYEaY7Nf9uaVPDVXg6P6JVA9XsAgI
 E7huB0H20cFKwuMKV7td6Fjd9fYp7Qb8cbulGHnABKlIMCy85noommZ+lk4se1Rvz2YL4RZTbyY
 xEDTcWlzpCB3/UkMVRSQ9tmXfayAj4MsChb3eZgd/MgAQd9vPm2T5/ukB6YoukMy1Hs2ZB8KDb/
 73YKdA0HZxS36qmRx6HyL0Fp2ujY5ZRBFclVDiyfbbM4paOL0245G6fLhRlXeLbQ8TII3q+P34z
 ARO1dVuLWKiLdEyujr8Q55KmH6sha33HbHBK8rGkOs65JOhuqpeSiY35GqKsTg/WCBKwhQ52DA2
 kiGte5D7vSu8aIqjecw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXzdvBLT82yGcA
 d9cM1kLwo6VYRX+9Hx5monZhYUpvIEoXw8mr0v305KQfSOKhMZLiGNVxzM38hKS5iUgi7eWNV2E
 nIhSIIVWKQiX6xBP5veFCpA2T08Yy1I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose 
> registers sit in a separate region after the host controller
> registers. Describe this region in the sdhc node, along with matching
> reg-names, so the sdhci-msm driver can map it and enable command
> queuing support for eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.

These are two disjoint issues, which could be fixed together, if
the commit subject was 'add missing resources' rather than the very
specific current one.

Konrad
