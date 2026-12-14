Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242464;
	b=NiNe2ZoCmil1pEQwKbaXUwnq7AOO5z+146uN2ziD2chjXQXX4NM4Tdc2Y5xT8+sFcL2m
	 S7SFNrXD0uqmj2ZssxZVUyUp5cCG4dGy/7+Im1l/csoYLnG2RbZn71Q5spuvYBE6htiRr
	 I4BAvJoYtjZcBI+P+PdOr9JuSAnCf7U0duwY9KP3OGJc7Gd6o+ey+yxhWwzV9nRq9f0tt
	 B48TRL9Foo7BMt+KpGgtmCZ2+2+M+Y6HhD6rj4N+lRNeFtBNoGWXYgUa1ganN/kktlAzF
	 nLubR+3/bl9onv0yCPfqnelVOTP5cCB0wDuVzZyW8LkR2CdaSgHO83I+EpcaytnN9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
	b=iO/3mZ8mz1e+G5bQM0NVYDi37+My0UqLEQFjpHP6/oLtckWaQfb3fnhrrtFZmyJjDTJx
	 35Z19SWu74ITq1z6HZbcqwj2Dfk4bWRNHy3l5Q7/+7jiMUz8B9R8mEcVVx3bQW37iHiw7
	 Qwo/MO9cz7vGd2v3HEFa7u16oi1SXia49vBDZ/Ry9004beZxcJTaI4oPRhvxiwIVfEy7C
	 q+3KZ/nVeXmPrOGWNMqvIlO2sOG6s8C4FFqDHURoQ9cIUfQkRZLlmSvC0wDox7AzL/h5+
	 vhasfufF+Eaqtmy2JKnhcFVBoAuxBTZHX9vc3i1Y+AmkQXJ1iQ/j59rFfirdntU33AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8FE606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8FE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9v7421405025
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=; b=PwcBoU2GkgTrOy54
	ApJlhCknAtqHZAs7SEV6o2aFLnW2NqZHEdThowYaAcQ9JH8ReeLzaGO+wLUDSCDO
	OBQk0qlXMth9FryaaQy3kgKnNbyYT8pb3GnraFpsAdSB9pZFKhlzLA0rlCf0I6Zw
	xrDxACcwj0ZER+VbiuQq4NmFiwU9B406fvHbzHlzAbAon/cDaDbbprtMX+CEkkTV
	YIXCjRXlv0QBimp6uCt8tEGtka8x0yEl9ZbEQM7g0uIpPu323t5iysUyBWH7WPE1
	2EQ0UHL7856xPOw8eP8yipPunutzVH/t1i6RQvirYkioqdxT075fttKqibM65TfA
	jLBf7w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9880kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:01:02 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2476036a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242462; x=1797847262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=Rc82wVlojb4MZFWtRezXsF0qHuFqQX34V3Ukk1v5rezzk1s9+Rirj4Swgb1jUWyEjF
         vF9oXlNrQiAR0LT9jsojWJxYshaVoISJp9h3wHoPEU7S1uNbf/49aAZxmclxVeQB/umq
         zAmZO+C0SnDVMYRn395HJVesgc8Vf0MUXR9zSt1zz8gtRMUqrGfDFgEwlbdhPFegLtYA
         T2DZMKpLQNe0160QG8A+7Ln6rnTd62ZaRvJxCiYfdtE90s4ykL7iaJqSe8C82m9lVYyS
         Vv6j2jQhVAVKYUc0NP/K7LtzPxSj6J/XpW3lOTukLnhD1hTgcPVz93IpAOVcARsi60lB
         qR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242462; x=1797847262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=OaNMGb84U0YfFw8StDPC8t/eGuf3xqvPV0L5kIFEm5eLQ7af8wBsf8tTSxisCUwLgb
         H5SSfSsicqPjYEpbIP3ILlNOw6Z+TUBrSYgGj46zp9A1uTp6TsqFVCIGQ3yJeSB2iNoo
         k3GNr1DYygjSk9lI0AeW4OPsIkeaxmJ9cfOyUO5t4DAlGzLXMsw/pRupyiBSVPS/f1OE
         UY8xlJyHePT8v7QDZaIZTwoI3/IVqeZ1vp7/vYHo/EcfYc0ZHM327YeZV9gMG1Zd6LFW
         RfPSDikPE2wekoKyDNndrD0ZUdS1t4IUB4FErhFmyVVU2UbjQxDVNoFVFMzTqnIcdNJg
         Fqig==
X-Forwarded-Encrypted: i=1; AL+hErFmqPLxJZb4PaIb+XscTr7OtZUj6qbS7UBBJzw3u53F39yPQQwx8Iy7CWKCpI8K06ZMQKm64vDUXPT6kLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDX+ZU2ihKwSJ2XGMO0ePeeoLNLSOj3J3RXVUPf9EFWHzaYM64
	UnqdthA9Ed4goBishzNBJgsSBg+Tf3LzBhJR+IEZUlcbSqU0/zIIDBB7DSqquE4TnWgfz/LYJhp
	bbVAWZE61W27I/TQIC/VfqGHIcEUqXupX9kYiPRQDjNPOWdGiL49KUGxgkzaU9fvWgsU=
X-Gm-Gg: AZFdTZfQ6ZkgzpqPSDWXaO5oVLc4MZQ8UuaAHTLldg3TeukhCU4AYGh1kvBPFiZ6kVr
	xyo1JOBuSEt5f2/gtjDlkXJK9jDociKk3dPNGn9DejCnSAGGWw2rU9MPnq7/pouf/7Ez6b35cDO
	hkjVCLak7exQbOQQHzNfjxrbB26f8ldTJWFsDGORhNEFZB8Wk8hOXSEmJZAZXByFN/JEXd5S1t7
	Zou4u73M7p7MD4oc9LPkLhxkYKD7OyyN+KyvTxscYYSySGCBDFHXptVAgbbbyKhBJaKaNwC6TmZ
	H6uEwrtaAeVxqzUTQcU6X/7DUNOhHv6Q6+S6tQAWcSW/njLV6GsOkowTMSdckh1U7xTCiQ9Ytwi
	gPNFanhlqwugOcsfiBXknVuIpAgSawSVb7qtRqP2TSjDDvQJFNiRwBbKkl0Zg6AKu/9HmrOAkP4
	iIj2Ua
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271810a91.30.1797242462166;
        Mon, 14 Dec 2026 02:01:02 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271777a91.30.1797242461693;
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm16470570a91.15.2026.12.14.02.00.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Message-ID: <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:30:55 +0530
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
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
To: Krzysztof Kozlowski <krzk@kernel.org>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fbe5e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OJd_BdblyHRd_-GIpY0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: p13NK72UjJb-jnNR0FG46MjgJ_mCsOE8
X-Proofpoint-ORIG-GUID: p13NK72UjJb-jnNR0FG46MjgJ_mCsOE8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXwbvMemEzLyC1
 vDO57EsRRVV4WtJzHtAujti8vp8AFvahXhvML/VjqItgpoot+OVYixoToWmV7xW6511Rdxjgb6N
 pesJtej34nqO0NEwbydpuzuRwkr2i+LUB4L3GFFB6d3dI4Gg+0Q3+xvmaUM5Y2zYrybb6QRwwX9
 eNGIUeU8oTBuinFxdOSRnVpVQokdLbXDzfAD4lvSO2rJBYZvBz5ZgRRVoIsO7BOJ3DFmGHDDRuJ
 5FvoKbKpKELhnm2ppJEe3of0Jb01NmeUtWrL9XJfNEu0FzeMYwNhrOmVaXLyIjxP1M4p7dNN3+a
 fx09dQOqiTcfpE89bHUm9pl5Rw+JF3kYkB9vKw27fEAuEYBcNhE0aB8y7Ihn11UpkvOTzpYkfam
 /Nd8Es9pNiTCSWg9munSW7kQVBr6UDJiH6e7v/fnP1Zt7fzQpQRY7Ec/Iv7IwMhwiGvdaIoJfON
 HEOYBiEi5XOz/ZjBP6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXz9Ue07HX0qfS
 W/kgD2enUqzeK7CxVSMq69L7+relz6X5S2a/SAbdhSLmSe86ozgf4O5qdWkP7t8zV1tatrf2VrD
 S2ETwirEMCpZPdqitCEUPH2yGnnwds0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039



On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> On 05/11/2026 11:19, Monish Chunara wrote:
>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
>> using a device tree overlay.
> 
> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> the board, not pluggable.
> 
> This looks like pushing downstream overlay approach to upstream.

Agree, memory is not pluggable, but selectable on this particular EVK.
The board design allows enabling the sdio lines to be routed to either 
of them based on the DIP switch position. 

Hence, the selection is required at run time to enable corresponding 
media. Since the host controller (and hence its address space) are shared,
eMMC specific properties are added via a separate overlay.

Regards,
Monish
