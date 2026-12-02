Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225215;
	b=z9Gg+qITTONL/5oCfqxWmPAfxFeaJshIINAJ17Phd466Jw5PCxO6zaxDlY3ipIrVPYoD
	 3rytkeSICb6S1aRA/JlAl2EMSNI054SUpm3O22ErUM4im9tQcv4ZUQjqHXD7T6WdlzvVS
	 WW6DXVkw1a8coS34m9MfZzu2B8hhOhmAcc2FETy+BlQcePjR5OeT32AVhbl5e2+TlUd9b
	 DgaU5GzTONAdOp1M4lspSqdo9pR15SpPsAFARkehCc4LGSiIqg1HMBjUQDEqTexKAcU4J
	 FlkgBQ7kp8MrFbN98Vp+qQ+O+8ULPKiD7wJBRKujIN3TCjNz1jkpw+fSthF4sIM6s/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
	b=DzvOMJHsKYE7RYtZpwZPmDMDoxPE58KxV4Ww1hXBZvNkfSgkjf/Ek8z8TC35xu4fCIsN
	 b5SkcecUo0ZX+84F+y62kwnD7pQA8Ueqy6V/qQehWsd2RgQuhUsGVDHv+ysiy51wYPx34
	 aOsXBwn12OnBcLEL7cxOdWX6QTVpt3r1LvNGJ8Ye0mb3pdQnag22eHpEkYGLgaBCF5nV3
	 sxuHrHxOy9mM0O6N3UodUtkzN+bPOVH2c3iiI4FMdAXbUFZh7DST7RfffrfvuV3ffA410
	 Sbjft4ypyVfqwt05809iQ/fzKyYIice+RP79nbxMuVeV9Qd35hkUIudPrUh5hXEZoMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED6E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQSt7419127
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=; b=EzXM0Vdi0y8wM/4x
	a20zJNkmCSQAQu/Au4o5KbYKePcxeUtAqtagGD+sycIzsEDgW+HOYMWn6pkpGeyK
	1Vb7FCS/BNuRNYxLMCCcTBrQN2d8z57pa/2o+2sGd7uI/Oa4BqVf3oc4Kni/gk6x
	VuBcMf4LQbJqGEyo7ma3vLarPxLfVk7aUeNNweMADJ64c+61aiibEmHK2R6gfSZD
	mLNS/lj+n158tb8nqGCzwRCKvyFqJH6067WMV7HYcXsiR7vEDq+DYOGKZ5wHDfCN
	dpTicLydxw9pvlzECbrlxjSKfVfYQAe0oV3T3SsdneUmnjLq48P2875SW3STC39+
	rMnzWg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a11nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:26:53 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso7584730a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225213; x=1796830013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=TheINbPyb0jetEdzC8hBzhWkvDWUzd14q9hBRVZOHzBrYJuV6Go6q4ryGoRLraCEuO
         +zWa8tmpZmZ2h8ibaZHfB4cwO+qlG8VEbw/BOkC8AjIZBdF6ML82YvywVBW6VKXPGyRC
         Wr5Vro6yNEBcoo/oF/W+GHtPufTM/5qCudOS6gA8G31Sr84tOIZ9kjUzc5OA3ww9jf81
         mNoZuZE6uju9LrkS4Hc30yHNlYqM7QmpygeUa1LH+arPi1i8Hh+cgSS0of5DgmF6ukeP
         NWMTyanxA9yLLBdoS1gx2OJwCZG2MWs/pQD/56Subc4yOz3cPoH99IbwBdwO0I+Vbb7a
         Pffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225213; x=1796830013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=UAr4fPitUrWLik5DsNMPNs61hidR5Mo+e2EWU5OL3n0GuO1rvdEz9RVMEWAK1GpCaq
         DnF1mCnCevwgXH1dM+ySw2L9umUwyd+AHny37XSudS6LMkYjaxwqY+LQ+ebAi6RBL7KB
         MdnBGH/jAcnNJ1hFv653PNaBinEe7t3yXKrhBZvNPcTehdKwRWM7dRP7MzKBQdUtmF2Y
         ELHA8ee83JDkRf218jvK9g/ex5eH9yBBQa5/MH8ZNR1funRlviTWQXRtMUhPntyDzOW9
         +0T6goAR9N03mbBctfAdh+1fBIpvG7OBiXadJCZ766grw3e8Ma082VbU7H1oZSXw2jwt
         1XzA==
X-Forwarded-Encrypted: i=1; AL+hErF2Qer3/pS8ZOUGkjFsaSFvD30UWIQQnC02SXuP3ModxhtiBFxe2wNjkcnQxmwqskmWmj2Wgks8NWUmiZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KhSA/GaW6UFGsSmB4M7ik08zYi+eVNKT4ALeEEaOrAMke2uoS
	Iuk8vugRa3ZwwGfLmaxfOm7HO9M6X68uWBzYiuxnLVxcr3dKM0+iu8EXR0/MH4E8gDBZOpylvd+
	xz4jSq/aVW5YPmL3W42y3F26/tggFXBdsIuRPuf0PwTRIHwXO25S3j/MBB7wl/XMujyY=
X-Gm-Gg: AZFdTZf+rKM748umSZHeeV4lVhG9fDGjyjP0R0Rw4pI19cLAysNWWSqI0Ot90mv/2Yl
	Qs1wrEppuX5yJV/cJCtG59USF0eHQBcTbhn06+plE9ntu6fgYq6cXrzJ5E6SeKnogtn5HGKVDS2
	Jh+zWlLfidnxAcoYV4ZUECDlL4C9pVbw/8LviQg2YHZBBG+mvw5+3n/JGGSXKbIxYPhN5fLR8xy
	Q3P85yHIS2svipshZgcKbwpUf1npwalkQ1smXMvP8uqbdL4kS4vCLG79EPbdF0fNuzNR1wuKeVx
	YxdSZl05mFP+dobi6NRFmUCuzCHENx8TPlLfwn7+1gXUfKq8sjygEhn0/cq1xK96KcWiP9lbDp7
	0EDLFlR7YwusqvbwMY79aAwj295oTfO8OOohmm0fcvMWbcD2ouuKpEcbxDT9M0XrrmtkAGQ==
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920368637.51.1796225213031;
        Wed, 02 Dec 2026 07:26:53 -0800 (PST)
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920340637.51.1796225212571;
        Wed, 02 Dec 2026 07:26:52 -0800 (PST)
Received: from [192.168.1.7] ([171.76.84.208])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1978238b3a.46.2026.12.02.07.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:26:51 -0800 (PST)
Message-ID: <f95e068b-5399-48c1-8f49-ba78a81638b3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:56:45 +0530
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Y9z543astERf6DPnrOOGIrcEx15NnYS8
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1038bd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=OyzArudPuOgJlSNyNVsO4g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=l1NJMO6dMT_wKzPAuRQA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX7/tCyP313oCO
 h279Q4XL29d12yoFiQ0NzcsBPvpzJ/knnWW4SB3gd5zh7tM9jMwsgBK/6mu2Ea91yQPtAFZB2uG
 pYeliNiio1zZVjUhtwpnlnFBDjFgqD0ffEqrPkccFKNj0gmrE9upSvUjw4Lw5/7FDdVmq13Avkf
 FNtic0D2AVLuV2eSm9Sas1wvFqHjFzFbw6h3zPYvu8Ymh7gtCZord6uTtbwV/2AIu92VyAfdgkG
 CGpfVj+d2/c1pmyuiRzxl5MVIowYdauPLXtDfWmBoFYCGJ5K5+qshx5wWNbDJBgHNLNlnQRGhr/
 SXaG/tHTBKFyjsawBtpqsgszSk28C70L7QL2mDqSvLS/EZJJR44ml+RcQydG8vUaXUNkxNNIRHz
 xTOuJlsWsDyACrwAKsCd4wLQjB3qa+K4NP7EL6Ixpvg7vsinef9axm0TV2oE38Am2fFI91V+Gb9
 KBi/gecBsd/lSPF+T6A==
X-Proofpoint-GUID: Y9z543astERf6DPnrOOGIrcEx15NnYS8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX9EMD/yv8MNpE
 hQDIP6R3grDwuDKMdtblb4SRmdhEAcwgG2i0fg7zDJIMCUfZjsLCK9fqN8PJprDZltEfHW0zAK1
 2vB/jfWT21sAHo9pL85FOvfV6AK9zik=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061



On 12/2/2026 5:07 PM, Konrad Dybcio wrote:
> On 11/26/26 8:13 AM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
> 
> Sashiko has some lifetime concerns
> 
> Konrad

Hi Konrad,

Thanks for pointing this out.

As noted in my v3 replies, some of these lifetime and error handling
gaps predate this series, and the secondary image support exposes the
same paths. I have addressed the issues specifically introduced by this
series, including the authentication failure unwind and coredump segment
registration.

We will address all remaining Sashiko findings in separate follow-up
patches, covering firmware cleanup, shutdown error propagation, and
decrypt shutdown polling.

-- 
Best Regards,
Anvesh

