Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300277;
	b=bzEw4WFyMeMRLKA4vJQlr/C3s/a5h3Z3KfN6Mpo6dphI2t0tAEcd4xhPxQUUWlszhc2X
	 +hhuhqguPB0sZxWAhewZ2C2N0euydD9YOgl6RMb0U2TXK0BTlCEDrrW8HpVVQvz7mW8Xw
	 z4uOzQH+hv9DCQchzn3ut/t8hA4q9pAxHtabCSz7bDCskgcLjlMPV3N42obqe0Yp72fKc
	 UKgkHh546T7yzhPXy7geGsiCkliXHdNrrcZhTzbGWU2q9MyRC3uYxwqKiSjw5dDGn+AZC
	 UyJizMKXzc2jSs6y08zMjlb55tBvavqlaZX5bF84ASHmWcpgtSwr8/JOKvj7GIl/H9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
	b=R62MZydPAgg9Me6/XRkmNkMYavERlrMbMj/daQYrcEFLx0wFGDH0ayOAtw/aJLaGxl+9
	 ++q6V0wzgWK0GJKftNE/y1Ero07MGuUJOvYFR+ekCU1pAfwEL74c4NqU5Zr9VEKK43AJL
	 zoXz6J54PJ6D544mcD/yzkdZhkjnA/Qe3r8wlF0p7TnU1cpHknUvBtlyI6JzW690+YFGK
	 OLaGvM6KyQfa8MXjaG3g/cEVvKSuqgacl/uaLuO9INxigYDuS9zGZ60Zkr1j7QBDFE+nz
	 UegSYNN/O6DGFQtYU9ctPNo14Ozi0SNl9SxKDgytaH2OIgrpQ9JbXJIiFaLbFwgicPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161C5606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFuNQ3964787
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=; b=Tq0IFeEBwOgJVQHI
	xnJ7MQeojgfOcdZHtoXgf7IUFxQuctqrIOk6WKjgFo9uKtGlPTbySXRCcGWOzEuJ
	GBlaeoAK9wzxnURyfLxrd1BnNcjYY5p4ZZPjKIjm1NgGwqOfd6dLQZUyjqHe4ody
	r+7YPKcHsTbRRaky7y3u5bWqYpivSrXNumZtx9OVk6dAIggYG9+xfCYZRwb/cdQa
	TuSo/9zdaEVSSLqSr/Qw7bni/Jao8QfT4Blb7kJdNVCpi3ULbIaPSlMpraZUj2P8
	i6q7ylKfQef3165+HFQpeWq2ufjkQXwBeI0bDxyJiR/xnJzb1ww00mJfiQeMBeie
	AOSFdQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hfgf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:17:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94993a54a73so158898585a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300275; x=1796905075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=hDYX0hetBSPvx59wR5sMIrFGfY1221nH/xLgNWLnobaifqZwZh/KDAiTZOcoqBMe3Y
         aeaiC+3oUmgDS3SA2/O8YH1FZsfpXSYyHA7QskaG+chkU3m+fWbrAZ+SrFsQaaQHOuMA
         0QUCKHsYaT/q9jLqZ/25gCvQB0bSGI2YSyR2e0LEaTcvsHfYXKbtjwXK9oxXZg78DoM/
         NyqNZR4F3TB+qJZm6YTolS7KUQfj5AcHLw7iSYA1tXQpG46WjL3uT+ULMuQKEr4nvtMc
         qknEEKtoCSvvrhXK0nmO1grclrfBK6NuNdXMp6ehhzzyBt/0t9GkgyBOmHMiwyFQTXEI
         /x3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300275; x=1796905075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=Fj8btAQhiCkJtzfkF2kGsnsoght1qNiqz335h2pZHEJ+973KzrbXKMg1mU92taryZz
         BuiBnI/0Q94B0Ybna6RVnUpQJYH36selEelwSR9+xY+R5LW4IIOpkuleIyguWHf17Nto
         32LcONLjBK6gddsC2OeSYY4dy1SoqbtMvAz05UZtq5RlULM7odywU2i9wJPfWdCsU5vv
         cPQe5Uu1RTnO71kPSh3pvnrtBEx+Fo+gG/FAC6a9Ui5hsEmF5ckW0jddYFSNEqkDQGBm
         DFOfm6KqaXlGlSJuw9WLZcZXrRTNsGRj7lt+RJTVTxN2WfX5sBMb7uqHL0nEw7e3gdco
         VYQA==
X-Forwarded-Encrypted: i=1; AL+hErHr1BXLTY+uagDz1evPlwvhW4drBXu53c0r84McFohiNC6I34obwN0NYm/mZOvq4Z3tHQB74qs76S+JgE0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FOeDzKZyXAPE4k6NDII7KXcthFu6m2G9qdej9ZDUKPwoSBUEo
	AYGvt0prS5dghREDGkbQdtav2F3Pce3xu1Uxlbohu4TVPlzvzET4Z+8bSWcRqQtukB14TUGqpCY
	PiF+gMY0nho6ugq5I8p2hXjQhVN/eJbH1gfPKB1EP3+elWBN+kUG0RYkXFpQl7j8avm0=
X-Gm-Gg: AZFdTZd90kxXpBJQDYMn8bNDwUG9dCHyku3W1K4CFHJa+fKrIN/2oJn2kF/rljzxgh5
	OmU6jf4UuCSPu2TFUNJT1PZZg96EVdVto+DsX0c+8yJSZj/gMYCY2Mn1ZDZ/lUT5yPEtdfvVPzK
	ZUvRVDjGgyVtnwLTMfHKYkl9FurqygSBw8AVsPKiXF8OBK+a5WQJZgdX0tMkrU5rliA547P5ZmM
	uD1IGWojOp9qMI7g4k/Qve26FZF9xjTD88MiMcSbVEQEXGcFG8TqjwcsuX4yI2vLx6RybNJ9DyH
	wsnCyFKw1h1qrnd0lCfJUUMs3xIo1C8JRqR8Y/3f0P748Eo8eeNTxEtJpIJGVR1+5/eHERAgga/
	N9Y263Bp3NUKLLyxwNJIkzryRPjPEWAZW1YfSgvZ5vBETFlGMZQDaFF64sGxKpx7xcCtSkg==
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204499585a.6.1796300274997;
        Thu, 03 Dec 2026 04:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204495985a.6.1796300274515;
        Thu, 03 Dec 2026 04:17:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm10377890a12.7.2026.12.03.04.17.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:53 -0800 (PST)
Message-ID: <3a979cf7-d86f-4d4a-acf0-31cd25ad5dee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:51 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115df3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=g0wsQrKs602r-7zcE-cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX8pOsjHNqOJ0d
 KDDL/olRBhI25gy22PyPxw2Q+kkW1UovaMBUf0d+sF7vhW5ucTdW6h9+terdrxXXuRPzrbtCwSd
 whINJqmfOKMCzX0TEZxzjIxzUHCkRs8aiJ1xBGXjT4xFRdMi7AzmKdMoUx3Kak3R58hsXLdM4VI
 qPZtvaexe69D0qzDbkqN2fjMbUXDMTNYXMg3/skEuWZibWObSbw5XvAxP4ALg9REMSUhEE8+lC6
 YJUXYWQ/2QOfOZZfMn1DpsCwa3tyjL/+y17JEVA0br43xcJBgaCvRjy5idAqMX3l7ejdzDP0aiV
 /EPVyPxQB2YjAoYU7drKrP19oG0QXDJF81U0/OWWTgHpNk1enk1jziySwq/6FVibC7yCeh2wPcQ
 BTg+qATUhZBohftAek50cAnXdxbT006LFreTo7VFdP/Ihn59xxBKJtAa2UFYq4X4/OwT60QPQE6
 fFqT+1RT1MLyJAEQa1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX02z8GYzf08d3
 IrxeCmqQecHS0Ofqa2RVPdAqel68BarpZSj5IawW4/PchJHvalWBJkaGRuzdBCvaF4jyyMJE2yz
 xD9El3EumeYd9el/L/KWgP8syDzORCg=
X-Proofpoint-ORIG-GUID: o-_FEhoe5LI_u_xKj0CRxj18T5H_-VMe
X-Proofpoint-GUID: o-_FEhoe5LI_u_xKj0CRxj18T5H_-VMe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
