Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334292;
	b=SJYvyauNhunf2dorx0ZmzHfrlcZPcNzV1a70AO26vK+n8Y7Z5Hhp7MEQbkulBEOFoDhk
	 K2CZfPhCE7LlJ1hmyKre13c3K1SmfUOzmagRwECreZ1iUAUN8QkDQY0fAEy2I0OEBjW/n
	 c9wK045yjE7Osg7jpYuz7ZfxOr81cxXUlptxPzskE3NGog0wJDqJdJM6a9YLedBYEpxoL
	 dbYk5G0U5TOlgXDeoZDKKidpbHRZwq3sEsMeCmjmWBGqjULpU7E1C2iv2JVQGCSq8Lfrm
	 YTN4z6Q4SyzX7Ax8zeEz0z25boEnLhBpDuxANZh/gebSRYgOdcHL0oF5EzA3WOwu7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
	b=g8wXgJQkW3wcuUJqF4pMZmXG4cDIX3g/Oi+FLeaC6C1EVZQw77dV2Lll/1D6zBO3XhDh
	 89PZNH9TXeGAYH/Jl9tjnol8wCxD6DwWpy3GWFC5P40CdHIg5nQj2voGnqYsGr29KZSRp
	 oXYezdStg12dxOR/Eb42zLAuEJO5Vf9ZjTdPyjQWCPAtgGb7yP9dh5vNW0fS9UbD1wt7L
	 X99Jc3POWFPxWczQyeAFjf6x8F67t1yakXBJaM54OgohjDi+KL4WJHMGA3ruKhOkhYY7x
	 fLpWB20guyjWy3667tkFlneZqNW8460fJol3ASNwr61L8ZGwPKwRRpOoKIrG0yYyd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F28606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xGab3215680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=; b=HKeYzAfQ0mlyncRu
	oBhxsW98ZW0KQ43HlrPLhff2Ctm3M4souOrBg0zFjv3YT8BZPKgUMAcPCil/4X1B
	MgaKJVabY90lQZ7N8h9mV6A6MWCeVKdsKFuOAf21ZHttG4V9TViSmBvejba6q9+3
	l3Vwa52+rMs+axLpxWXHgzjEkMNMRmcvCPoT4SU9BVNBAr1om2d1hW04woew7vIy
	+ojxbDbWLe1DXgpaVhmkDl96erNledNe//39Mtwh+NL7NZKeEsSoRLKENAjDlcdY
	1i/+rtQgSrY7VjaXYND/bJFHHDFAYdkWzSHKMLBNQioj7eSegSm4DQqd5NeDyOfg
	v9+GfA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu21p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c5352d1eso11449137.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334289; x=1797939089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=IlnrLQtpRLXfMQMpAah9z75aej/SMTEmLgTwGkYs4RDkYqZN6aQapZbiihbR52JUSm
         2ltCzVIvOGkG9xJQ5M9DbpVGtAuV7qvgMwMnYlmgZU6EZt9RJqlbojQFAWtl1xITeXho
         06mzQC3/qqVqg1Pd16OhdQs3rVBw6gLjILUWgfgKC78G3EcS3X1ojIKDTX9+EbFYIwzO
         DvafWfley5aob7BDIhH2jc/mwqeiOA8w3DV+4NS/BgRKMG8BL/IF9FhnkA6BNKHINVsN
         DK0Og+7AoFOkGnYgz0zU/5oCaVpi6J83/ttbUJA5M8UsoahsQ1ArAtzxgG8weRFo2kq8
         fZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334289; x=1797939089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=sRRhrXdbnnerz5cPuTMHORL5KhGfYmRec4GLczxtHJyaPJ6hHfoMNVKYf289BpdnWH
         kOvi6+yHT9IKhI9GTfx0GtveTc1NrQAK5SzuLabSnhwMczc3rf8mXQy8t8csOcBZ4Uul
         +nc1xwXg00de4Z6jKM3s3E06io59hfxtsLw6UO1gtcwrW5fRtDIqJecrhA2teSoHkbGk
         RDThjzMmm3rrawqhuFTgPDFuobVZe0/2dnVvBvT+lROAF3vQApjgoIOW6Il6AN2lsowO
         beVja1+q+LCtdEOE6iNMghWVmLL46dpvqLD+8aU1VK6D1dUcDCXPhi9bwk1ZeH5HW+pE
         HuTg==
X-Forwarded-Encrypted: i=1; AL+hErGPLqw9J2Jut7HwPOAyEoh4vJ+ggXw1mbZtO4OViNnrxZrPU+Ah9yMF2s5Ms2QVMLcCecYhuZVPc75MlKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/tXuIW7RgvhQRAhRQXqON0zXNMAEN2eSkYEbB3/lLEikaVOh1
	dCpvibunXY/NuY9p5Q7ptHRjoaGu8qwAOYafWMKpsN11Nk3bRzKLZV8ZYY6rUQXNq8EQj02wQdG
	45xWauA6BwstLk2AqlTPbxaceoEzDinoap4XXJsRETxc4AkXU2oJxCS/g2DH+5tJsexY=
X-Gm-Gg: AZFdTZcSUtPr/ms1ssM5vnjIixP0QwZDKp9FeLOaGnBT25PAc1x3pfGQVap1qvNv+Lp
	D6ZcM1SXkxupKVAPGcWkPD5/AQ26dRdSb0i/C3XAsaD77WVCRG6IIfiSh4BxlWOTDq0k6AXeG/6
	MrUX3ThDIuncdiCgdA/wyjh7GvHAdJPK1rNtIUUHl100UkLiVkNwfdN7/54A14srtHNjO5ElktQ
	0OemFZFXA5bqSJ+hc2fNKwloRJ46Comz4VMPTNW4WacB0svg58TaA9sK5OcRvbK9G5gWTBdZvp3
	AqU3cfrLKs4apzQhQxnaAWfqsNvWZKkvKnoZZpbD3A7vh8h5q+lQRUKU583/bfobywDzvPNlxcH
	WZFdX6lpwlXg2frXZ/KPv642wG4YE+H38LVOHC+y2OZCe4B+ssksKbcITKZUeg1ZCvRFqXRQ=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410399137.2.1797334289107;
        Tue, 15 Dec 2026 03:31:29 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410358137.2.1797334288593;
        Tue, 15 Dec 2026 03:31:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm562220a12.17.2026.12.15.03.31.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:31:27 -0800 (PST)
Message-ID: <47347d5a-4b91-4f4f-a0cf-3563c4326a05@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:31:24 +0100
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
Subject: Re: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org
References: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXySXnSdU1UbHs
 Uj3sc5blzloE2AzUEi+OlP/ZNuJfRhjg+LLWVmUJJYbJMxhDqvz0FbCZ3rmiAclzctRYCtGsqbd
 ll0BkVTuqd0+E0n/UKPARHfggqel2TU=
X-Proofpoint-ORIG-GUID: YgZ1n9eVFQ0CcQL03556IO-v08-sd1XE
X-Proofpoint-GUID: YgZ1n9eVFQ0CcQL03556IO-v08-sd1XE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX3SVGBl3K9Z2y
 JHEXra1MXF72icU3x5w7NSnnZBQK+6AsxkYlyyKfbUSxfuJyJxQE1Yx9qfQ59U01ctSPZrHX36t
 OwGFRHBuDp9npUcnH6//fHghoxHPjAznXKSkpoxpUi9XFklOnf7j3/WufVKH51xf9BA3GLgcw5m
 OWPCBJ2KIee9I5PkIRk3thgScK92OHLs+8W+3pbIwsrjqNNF00DpGjIa2l7eSFkovjKA7oVJ+Rs
 DFNajIGswQxXkSGgQLbFP02NSuQBPK9MHC79IQ09n8e5lq+nK9W6McdGRnyOXRIoPY80JCYs6sF
 dzQtM9YIHBF5XLGAH8gkMhAVVSrKAwUv35aFFDlaedrLcP38HhPbFo2hzEJZcohqlrXFSgsxYvl
 tL5XxWYOLmr5o0YCbtDrN5xT72jcMMNm4ko55eSvEVJJaWNiz6CzQWURc1+94JdF2fN8BIk7n0S
 oukdl2IpxzSvR7K4+Ew==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b212512 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=03F27Ke5zbcmhi08f5gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045

On 12/15/26 12:20 PM, Praveen Talari wrote:
> The GENI serial driver reports various transfer failures such as M_CMD
> abort/cancel timeouts, DMA TX/RX FSM reset timeouts, RX FIFO write
> errors, illegal command interrupts, and DMA parity errors. However,
> diagnosing the root cause of these failures is difficult as the hardware
> state is not captured when the error occurs.
> 
> Add trace_geni_se_regs() calls at critical serial error handling paths to
> automatically capture GENI serial engine debug registers when failures
> are detected. This includes M_CMD abort/cancel timeouts, DMA TX/RX FSM
> reset timeouts, unexpected zero-byte RX DMA completions, RX FIFO write
> errors, illegal command interrupt status, and RX DMA parity errors.
> 
> Also improve error logging by reporting failures when M_CMD abort and
> DMA FSM reset polling times out.
> 
> Dumping the SE debug registers at the time of failure provides additional
> hardware context and significantly improves post-mortem analysis of
> serial transfer issues without affecting normal operation.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
