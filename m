Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941642;
	b=hvvGpU2w7ErNf8XKtvtqCHm8oEralEz8KaHLXWLex5GTLnRKCe2/x43bULxcZEntdfZw
	 N1rAJOJFIxJqM1wdPBfS9iJhE2MPZ/IhtvYhnLzZgxsOa2KLJci9TdE/S8sRZzgtNOfxX
	 70ZmIaiV/spS85kXO05dQO+vcy5HNPyNspPmsBaAUkoVlqwwz9MGstkQhK6i6kcJXPwPz
	 m6WkOCQDIbdJMZPs8a1LFoAfgoz8hMsZJK4Z0WUkb9eD1xO8i9BvmfUq0vr5AZbz7EaC+
	 SuN/73ePhMZFxROOZOrsFT/Uw+13Xja0oUaf1YOcTExiucgvV6w7OihTEG0+Q5ZlEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
	b=FPlSwk6dJ+W5ZmHiAb5phsOeGJ6vfY6EbHArsdYGAlHa2kkJtYpRthNy5gPiEmppr/NX
	 Db/Xm778Jw59JlnSmLnetEQk/JpDiocs9ix7eWZ7ihEwZrwDm1Hnieo8xeicpyooM1dpC
	 77jVybCu3pEWi9a/L0qq6wWQTevQUwt8CzU86IORbuMN0wxBSVuTtQN7GQxDSmj/weUmm
	 G3Pefzc11Wu+rJ7ujT7Q/wCVNlQwzEu5+UB29jLkEv3LZ9XGqYOoN4+BgeDTEUhH4Jsbs
	 ArN80sQwFG9Ld8gieQOZFObYZHGGITwRWqeU1Z+fxkuKIv1PAKr7Fudl+Ryb2DhS3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F6F606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B4cb1076109
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=; b=R+gegeAoA8XC6nLc
	jpxhQafsleAmcieoYrx8UkvG5ylwy/TJ3S6NO707GjG/x/GrlTik1m1XJGG+SKla
	Np7bhBXiApOuVGq4vZW8UPD0JCWlqRRD1FYhs9SnwwryZyDv55moxTJYLv1Op8lJ
	8r9tP3cRVeIyuskaQAtq5ERotqnRh7GZwTkCJxS+SbI4et+0nOto3VZ1Tg0RunmE
	Cl1mU/pbtUZgaUyyhGMmdSownhVE7xv/pDP6ZaSSp6NCuUccJ5HcXVaWB1DfCyb/
	yVe9pkB983rWNoefy+bveV70VcqDOXzTyThUxTJVdORAe78ZEjvSW4UooeUcWBYs
	LMH+5g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub716-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953fd87160fso115731085a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797941639; x=1798546439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=R42y17oK22Jx/wE4jnZ0f5/sSyMwo1tXLnbn0wS/ood7O5lYtK4WiFqdFUI2Ku14Fo
         JK6rTrYfFF0ocrsUiFO0IBozOxsE30DyV8CF70n2Eo1s3/uJDufYykO0li5fHRafMstl
         zRHM7VRR3gVsWWLhf2UKf8nUB8BN8DIkvghIKzIQFPTdOack93esdrkpaQkpIGNBiAWb
         hUIUUXw/OqKP0Y9Bn/Ox8h8os9YDLocqJitZ1KDMhUQF8hncrvlNQ1X2EcqMC/ED3LY2
         o8ICCGNEVvqvW0HUREJKZAfM2S4eMXiwVpOwnAcIFF89/R3IruDnC2tbt2vSV6MbQ4J2
         08zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941639; x=1798546439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=fpPbEZkifnJBzQrNLXb9ncjkvjhXVniqxl5/1PwKQVhigB3y34hfjkQnrhbzcyaEPX
         BPMfkNqIkia9DM3Br9uwrAxS8H3bZxlHyWcOg7rydVoCC2smXGd7vKPTdR/tU2kkYlux
         +XN/sVpwE17NNiGINuiqY619WMk594ZajZb6HY4dwkSh18LxZrzngbcfYq9EshZKZyGJ
         FII+KgHpbNMC2ug1wybKpjOwrtjU5qs2eIcFhNOrCt8rrVYCBifW8dW6FdnyWpT7sv6Z
         45ap1IZFdYrgZKL3N84edVFdn7YGcjDeiE4/A0bfwjPXic3p7+7EeizXFaVB4ShYUMAJ
         VywA==
X-Forwarded-Encrypted: i=1; AL+hErEgFqAoXZqNl49hz9QQQeXNq0dBcHDSs2pMgpsj9FnqYoU00r1XkdzyoZItr6FcReoyQnTyMTvjDG2mXyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPWDcX93u6zr80iCQF06aLd5GA3gtNWi755F7TRWMKIvAuMZKo
	Zg5YzvP7gYfgBsIaX+TIyPmt5PYlldhwsu3cZxb3n7EzPCj8iQOq5aEHRL7WJ77t7Hbnadoyy39
	OJ63shWRG0PtdnUMMHiT7xSoxc1Uhi703vztm4pNV38zPJ02Kgwf1ymR8pOZdpf+ZHDk=
X-Gm-Gg: AZFdTZdBCfF2uXzpJ3Ronxqskb3IsHHXNnua5zKrVVtkw9Ei45qEJIM/iMqiHcTYJnM
	3wkN6FSoYwMXbxeGNCCM/aiZhnoYcr8rr9LKJguJUN9TzJz7/EUHFG9eo1VQjYEZwJxrpuq5Oig
	X4Sv0QF9oRu/F8GY1tvX9yv15y57tCYhIYiKgsHH9NiT0lX8bW8av1fzZ1VNzdqBJHmCH8SB/Qb
	L+QbQ8TGrRbR7KZtEvfgF+gmLICNQ7rrosWVsp7zoYH63usLRFjqwvG7VVSrb9g1VeZV6opF1/W
	gUWDtnFgJgHDC20udKJE/iW8keHpGAN+Rn7IpW0DqXblJJW7mgwHFLnFu4r2GL+RR4X2DcEoI11
	Qa2h1GjWlJpVyJ7Zq7BE+MsMHNlimd00zm83h44zs30zTj6L9jxEu8tHnNz58RaZRO3fvMb7h1e
	+BYKCOkYyyx7RuUeE=
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225856585a.75.1797941639509;
        Tue, 22 Dec 2026 04:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225849185a.75.1797941638672;
        Tue, 22 Dec 2026 04:13:58 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm219596275e9.4.2026.12.22.04.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:13:57 -0800 (PST)
Message-ID: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:13:54 +0200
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JMmjSRii3DBwQFq3_KABy12XlrEBxORd
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a6988 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=iLfvnFTTotw6X-NzCrQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX4fpWDH6RmCNP
 EQbMyq5j/Hs2wE37TK9/0zpX6LMeCXjOswhRmkjonyI8f/rhRNZS+kE99fUsqeRkK4Qf1/98Lom
 p41JG93Xvv9w2yvfifoWPOW+WGBJUW0=
X-Proofpoint-GUID: JMmjSRii3DBwQFq3_KABy12XlrEBxORd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX4DR4c4O6o3uz
 VxX3QuR8zuOhUVYq4aGyD2A5ULZAeU6zvc+9JldACFV3jmIcpzLSFt3KdBeh4zD/CGyt/E0nEQF
 yR1hvmJO2mpgE2jH085i5BmQvmu276DW4b0hQTg63HL8i4RDamR49Oe5koYYaplF+EBYBcacCz0
 WPYaDaj8jmdAzn76eqBQmVrVL+iLCv/3RoT2NnzG3XBlT2Wfm8+y1LbptkaFr+LTQHVxt3yaCKG
 eCunYDnI81/nkrs9NWdG+741JxkzOem6SH8FAmuJ81oa1mXAqrArL03r7O0XFAKfL6ziQqTElMb
 gIf36A6K3SBb4XrlkmBiEck/F7+oEpYvwVC4m/YkBorMuDGjPDg0hCOvi9VXd0R+xOSvK8baj4t
 iEREJDaHDYPpk6Ujp4wqpVWC63lJR2rInwXUKuFXWEsgcFSy4qRO8WqXHfbO2DwYH3fAq9VitHb
 lnDXaAWMtlVgnZGjFbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220032

On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>> a different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
> 
> What is exactly the difference against other file in patch #1?
> 
> Best regards,
> Krzysztof

The schema differs only in the second power domain. SC7280 uses CX
for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

Best regards,
Atanas
