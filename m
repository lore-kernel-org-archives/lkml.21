Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332803;
	b=ne/K2A0GclB1Fc35rbRqUFaGyQYL12Ag3A3PvCVLzejT8sJGJ5VIPkhMYEd6dHfQ36Pa
	 olj+nD742zbV1j4fBG91WL5xbnVAlqWKEgicgp5SKEswshVoKn0N6i8umrR43Mfv7RKbH
	 CvOiIfZoly56k0uaL6futsKfMxFSVqCot1E8RDXr7c3ZpNVz15YxAEnsQq0jNkeKYVRiR
	 u1xCpC/ELRx3t+Ncj4aaCy5nUB83SdqADBIpy2QDOG2UkLxgJWk1zt5MPIRV+iGKWjlRh
	 USYLrbl5Wjkc+541KHiSLIleELJ4C5T3WtBfONN+8fM8Gdyyw2Q52ORuQhiYb6ARtgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
	b=sGNKXM0dgrgObHN4mdCFyaOc73AFxepqo67xNG63bf6BmOtCeAGcBpHXx0Y8/huZdZ7I
	 HreXRRQD6dD1krk7JGGSBrFgD7iKGR0OmkSmYOEAE2tPE0iF8O/zdJalNuR23ulrA8O8q
	 WF8EGUO2+fAbc09ABT3WieC6msFCmVv3APXHMnzPC7aybMAbvwTH4QaOrO5TaB8wG+fuA
	 6LGUswVQpuT2ayLTUU9kEEBV5vhGLB3te/tPmaELHWQJidiBbfCx6PAhb6/uBMXzoKwB3
	 ZQjOuaequcZmx8vKv1tpo57o586yXtYmzClQYIUqJUFCNcaC2EUxEMgec58h617WX7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn7Yyzsb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D838606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D838606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn7Yyzsb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U3n12434000
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=; b=cR7ZzYnYTKDbC4ZP
	sfCk8S8t39kthjYqGNzr4fl3uOjtj7+S22sVDCLeBLfJKPSlvqMPu4pV6wkjkeNm
	tiajTav5tuie9+5y/s7P3e9X+Oz5LjNbPFkI/Ze1hKchBDLb9mSC+04fApHqFgy/
	d0TnbtUu87wAZuQhD/Pucl0EmQGqeIVJBahPYgwMcpF3G4L67cgEOQTnNvHhK+jg
	HGrD//n4WwqlUskEughrDZdqncT7CfalN9HM7GN1/Lyn/U5LYf7PnYBGzi45WTU1
	mIbDpa+odF8gtKxx+m9f3oPR3c/XEl4hd9Qvt81PKe+5ClOaeqkIykYtS8+5/W24
	NognNw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e107s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:06:42 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02539bed9so14502e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332802; x=1797937602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=Yn7Yyzsbd647TwVdtmjegrHKWhuCz1JYwDSSkq6K3XrEB6DReYM959/eEF9EQGQeQk
         qnzyx5Cq8bhSOMrxnsKQqo4gC+9I8lQA0SuSEfyoyHVvkeJ3rps0wUDK3XKCV3wxBQwB
         I7i9WvCjimkju6KxetxPI37ZhhnoVPZR6rLV1g5W9DyxdDda4YYpxypEleN5GuxxsDuN
         yIuDLtO1kn17mwzEpkWYOHZoCKqZwtMJhSAVY2dkXOdVxLxojQ9t2TPWg2FVwza85uEK
         UcL88vehsKWxePisUUett9c31OTcpnv/0iqL5c9Hih04L1fzO6NOg6xZA3zbnV8/O2y3
         Y8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332802; x=1797937602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
        b=yYGqD9fhjALnfPf0XfnQprfy9F10Z5GqGlnAXS0vdSVMFqgB/NRQudFsTNjTWiT87C
         D9uyPBF3nCtlh5XhHunZBXSlnNNAw+I6Hab9WO+rGcU+GbGHT78B2pYokQtJqrbxP39P
         8b9i8VUsuL1Z9yY8aL4v7mpwf/ExTVz2+I+IlDsEariD3mEUrTQJJl707nHssvkoLeQT
         dJNN48ablBi76V/va+pGpF2Hl5pgfwjA6Uj7SZO+nrD3EjBQc+QsLmsD+n5emSQ1NUOW
         a46vvXAKIW01Z+e7FnwKomHZjz/kwpKHzU73Xw9VghMbizmzw82S5OFoDFUpdcXkAIcQ
         FikQ==
X-Forwarded-Encrypted: i=1; AL+hErE01oYN1uWCDhrfdGBUl0AyJ4JxzMCvWqIcBTTouYkL0y1INcE5AH2saYTsmtYOzJq9EpLrcj1I3sBL+Ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHapRzM9aU0p0nE4P5YRl+5vpPmWKkXhaBUqTK20DAcvBxGQzCM
	iqGjykS9br2tt3+oiQAiXSS4idQxtS1I1crPnrqMWz2ygNFp+3fFgL82ndmIWu/p7doNPK6fTzg
	GGbuVr9iHholF2R6/JEVweatqNe/jkMsTd9OuJvZbsUiPElqcYipOV3TkcTtYLOZpebo=
X-Gm-Gg: AZFdTZd62lQY6yfoNBfwgC4iMK89r4ut7Nc2Vu3aqJuZ05SIK2Y/ONjwp4M63FZ53/t
	ivQ98yP6BKdveH0xsihZnFxLAIFKsJoPNxi+YRxRTznufFfI4tOMCxqfT7eNTDLMB3kONPADXNT
	i4JUNjqYTpcOoBlHXKV5k/gsAxoTPjg2XSuKrkfAD00A6THoKQa3s0DAii5CfJrGCoHXj9Fo094
	PAnfOv6QyxlWTVy2aYqm2k82EUo/8CZRV7/wA6PDj7X7sTiw0dJAYN+g6G1V5vGMbjmo0rkUAHr
	L8OOaCB9QKZtrvwXvtMGl7N51tsL/0r6sSO3uDMsMvyrxvc1tIgu4N1Giz/RxYJDodL8/bHWNgA
	0Sw8MzfsWTTJPVYeVpkOSMB8pQ6qJJ3tCp4oBkdTfe6nuvviRAh1TQZ6vopRcafuPgBBnGgQ=
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712284e0c.5.1797332801540;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1a17b3b70mr712258e0c.5.1797332801014;
        Tue, 15 Dec 2026 03:06:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm46768066b.49.2026.12.15.03.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:06:40 -0800 (PST)
Message-ID: <0efd9e47-2573-4d3b-a8a6-d111eeddab53@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:06:36 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org,
        robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
        mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
        simona@ffwll.ch
References: <20261213102549.870390-1-admin@mswin.me>
 <20261213102549.870390-3-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213102549.870390-3-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX0XoK+CY+TxYv
 LHJfxuFhEDjfX1THYgSL4dRs19D9CWFGQRDRuKHjbvcLvFLCHtwHCLsNbG0qt19KPZt3SW7/KGd
 CGbAVbtazVAcxsBytYXa3KUK8iVb3aQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211f42 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ib7fw8dQ3y1x-VwMORYA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: R3UO2HrMlhQAGnggUY14R_016ugpnEUq
X-Proofpoint-GUID: R3UO2HrMlhQAGnggUY14R_016ugpnEUq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXzj1B3hxLGvZe
 OJN44YnQltqeG9UG09qFw9rqvQhBoUt1ZmWVSlNJ1q05qw2QcIWqUnGv/Pd6CeJfar/YowozU8Q
 Ak6L+etAWWwazLfzspI6/jFbefkkd0RYnKvZJ1RVFMXs51LWiVCfLWfSsXTd7NzzzSbLItEHna5
 6zkcYbYqAugxZcs4CgS/V94Ppvhv3auRB9oVZGJPMhIGLYRQSZERrEotYCna6Drp9H9Lo1Ju7Fu
 Yg0McKXn3O0i2h3iwPRH/MZQIvWZboNP4lHPLPKAGfFXXZhzfLTbQjqSjmZ8zpMHObkBb7vyxLh
 KdVxVwODDrXrTds54WMxpwRnOPkqex00rvkFFPepkn02AhytyunR6DUxCPbA/A6MzTbOHcyQh89
 SjG+HDRV6VONdJhTfwOhYzvyNWILZIan9zPeu8rXv/piT3U9AQ2W7IhrxCE8Qp0Y56LquIBZn/B
 9esbBNjyD7BqB24tsFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

On 12/13/26 11:25 AM, Roman Linev wrote:
> The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
> qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
> PHY driver. The downstream SDMshrike description identifies both
> blocks at these addresses as v4.0.
> 
> On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
> the CRTC was active, but the panel displayed noise. Selecting the
> existing SM8150 v4.0 configuration for both PHYs restored readable
> 1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.
> 
> Use the v4.0 compatible on both instances. Leave enablement, supplies
> and the panel description to the board.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.

Please rewrite the commit message, starting with imperatively
stating that the DSI PHY version on SC8180X is v4.0 and then
follow from there.

Move the AI notice under the --- line so it doesn't get pulled
into the git log

Konrad
