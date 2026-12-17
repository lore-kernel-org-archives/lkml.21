Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503356;
	b=o9GYbSqKs+p4vOxKt0Vaqen2mbn2J4E8nym4GP/MpU6eRenLaS8epSot2vnU9cCF0+vD
	 bXrg78DylYcJgUK/7TgedQGIP5jUIu2ik1mP5FrYL/OVVsdMPk+rlETj+0Gm02SsU6yGr
	 /NntPYJDaV3xonx1j1FQVa6B0mnw4oCCGVz/LyJnlKehAUYRyhLlE5A7EaO0CTjtkZ6Cg
	 nRmbsOslNCGRWbope7bpLzCkjdBHP4RioZ6aGDxub2I0Wz1oxZ4QRlyclSmzefJTLhy1e
	 WvDoCKK2B5DlUR9BgYxlYKwuWOu/ZEA872poAFO50k164Be1UCKfGIzeu6qIPWQythA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
	b=bz/2kW7ndTr1Khy7QRtMxNMnw9Kjgv/iPphLVkykwRs4c62zD6DAeziU+jXEhYS04pgr
	 M8EuNM6j5TJ6tNOeR4VkY8nYzNxNssMQnjUNMj83zMpJKcHXNF+t24VoUTDIJ//4jo/Jm
	 eUwiCbqgFkQI0VcEZU6qMNplIp85ySg1xEEeydhtz+p2+fyinVo8K4H5uKUShL9JSTQqQ
	 gHAI/VA3hVlOwGSePxe3EbpsBbyz78Pc1Yfn4MvdtmnSPVQMkP09/zAQXaNoNaWChlby7
	 p65VWy4JQz7xC7By67AUkCVMZxUHDhpvdg+9v7VdbFW7djlQoFP+yp4tGyA99GYFw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA5C606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA5C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cBP94128271
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:29:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=; b=WCfQFsBY4bpTyx5X
	UpJCDNuYe1z3W8Yu/z3jHUUgpH1nUjSrBsAzSzLTjrNM5l00xmYqCG5+ORcgLY2W
	QZszTytBnKuYsLd0NaK8H2YSJxLTQAZGXC5+Q5CF7cvZoEtK6EkCjYwAg3ivokF7
	g8qQG+CmSf7HU3Lu9A/xtFg0gBhHe9uSeGKJoICE3ADKeHigLUoCTG7yGKOzQDMK
	gtbEIsUCNWIMwOtbNdELDdx63yh4CLHrHM1uvaJIy5TIbBq8EwhpKvaHKfIPP5Lg
	EvnK2wmPqRHkA/yf4PwoCBBLL36VJHg5Nwn6ah62gskGdPBeOTVc1GGHKFycpUFh
	3XbCOA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rq39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:29:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b04f29e19so7882685a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503354; x=1798108154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=ZuzxVCiQdUbwRyiHAJbWXpO5RrkaA8x0J1rGFVIR44ofaPtBvDXqBIC+YwxvA/je2x
         8C86g9HEfHiMHo6PkqqB4AX4Z4QadV9nK8L6jhESiJHvVzmSe7b3fzoJiEoAklcAytCA
         AqpIxnoNLa2NdAZ9CuxIHXtlRCtIcJl5AD3P6WhgF8Livw9NC5qGy3ctZYq7Wn+P3c98
         CCQOKaMAofa9CJYC9u8BGPWJxXXuyEI+Rf4hBVjBeAsfWyw8U+TsO+cv4t89N4zKbiJr
         IiesnTD63vwgoMSn4NAY2jar+dTQJXf4LyXyLyzUVkUY8V59rWGYaD4GY4O46GJCM8rH
         B0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503354; x=1798108154;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=laIa2Fd0dbEPuYQ/rXaOE6IB7RBPwThA2KpzHl/iGz9lSyvMUS4NwfetfQBEfvbUMI
         sJZD5+rd5ii+y/v19i/6LOLDdQgKQbBmT0InyjLqP5fhfQWcSNAmGN21GIIyZ/SkO+Ow
         cq0BpakOZtcv0njEZa/eqMTKsWzPJmMPXyBWuNNWbF9D/opJt4wjbOkgaCV4wC/EItz7
         T4sO8+gaSysRsNETIOhswC/XxKNNegj+iNMvWlq33Jg/xgjK8x6MAO4RfAaUPvwk8EOd
         vSqQv+H4UlFpbjqVNwpc/SwOgttaj8SOKzaa9fSMWnMOTjBz4haWjYn9gku0DX8087W3
         p9+A==
X-Forwarded-Encrypted: i=1; AL+hErEOTfSkz2FgEzFN7oDsCgiej+tuwINPOGCZ38Vpb429BvuU19dv3774Z+pYEEf48ad1HnAPWGHgjfet4QQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUxycxsylw5Ysno9ib2vrPIZlA/DzwMCSDSByEAIWAP8PsFd3u
	V1AqMCZgQiBQ979w6dTTMwZ4wAMryRfwPBdUvocxiuh1RTDeXOA3P6Fsr9RyBlKPodJm6dJ9ksJ
	K7klDGaYOF47i6zOLUYZLd7itSUhXBUpGD9m7afokmbqg2Xzq6HGBCmuPu9MvRo1tLq5BO2+U1L
	0=
X-Gm-Gg: AZFdTZe14SqsZvdM9yTpuoKQOgUBqA+I8AR/Zx9TM78qWRJd6foP52MAx7lQY4FCh7n
	svK+4/UgW24kIwlX+HZWR9740LCHmeM8aQijMHianaZC929mx5Iy9shUs1pgFdOXMQHIzTzfQpz
	xbHnnZkqmbJkXDTPLTrsNzGrQFL94yV5PlFeOrPEM1Aj5fSRxEp8UXAvXf4+ssAOuKv3Q7CEEtJ
	hiumlK0C9Frw02DN+/mRvgbjDMmv7sF/xtygfvDjoaIrEM6okpLoeBOSIBFVeUV5hnuWcKe5jO1
	yfGzLMF8aA+FfnPTw9i1vOzFxnMOsi+07xoXYWpm0g102/UJL+l1KpU1/IIuSaDg9Kj9uaOwkyh
	M40gSKjHPP+GIHK999i6oMWsJpQNMfLDtq02ZxxsGImAnjI/gQslcmEPqztNUmiGn9f57/W0rp7
	JqhFuzLQ==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231393685a.0.1797503354098;
        Thu, 17 Dec 2026 02:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231390385a.0.1797503353504;
        Thu, 17 Dec 2026 02:29:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm157833566b.84.2026.12.17.02.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:29:12 -0800 (PST)
Message-ID: <fec59e63-46bd-4849-bccb-5482f0712f7b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:29:10 +0100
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
To: Robert IJtsma <robertijtsma@gmail.com>, Alex Elder <elder@ieee.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
 <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
 <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9DGTK5Y5dNdD45f90Xb7ES0L-SC-nMv9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX2r/TNe7YHenW
 +2tXLWzt0Fm4dsVMykb9FVyXl8G/jf5zZMElXHKd25iiv0YWQWG6VT2YeKj13XNO7Lmkzti8SA+
 Xslv2k0/5Od19LWI8ZFviSTaCFIXHks=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b97a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=9oEiekKaXYlpaCkM1FwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX9qetRUhZ7h66
 JwuHQB34BN6D2Bcho4PRnRPjwDBFlH1wh6KOuqu62N7E6IGPnNmagVwp3FXWhM0OVgH2k797pHj
 62FfWN3eA3BQeZvlq1+VcotkRsJNi8Y7RdjbYuGu+/o8llnilJaZdhhAsT67ZnjdtZmEiyTBRl4
 aSER4PVj+1qnrEbwq+2dIv+R/efQyTZiRpRBnAAfNFwtLcDsGSCNDxHg71Dy8LD8zYZismioRco
 4FQkGkiwFFmZ3GtLrY0EKv+x69ykU5bFjh09DOhgFytqcZVWZvA+4DznQwLzEj5GhUbDy4pB4O6
 xEmVma8iHp0y/cuNkd+6F+cDNZa+zBziyRIbccMLXPrnePHOf80jm2RGTkHS4Nz6yJvWZbNV/re
 jhdeF2UfKT/o/mTG9YOXPTRkbQNrfPByMed8cXzr+5kRc3tWCAdR8J9EFi+uX7cTdPBhyWWrzuh
 CFMsOpaCm6a9UV436Og==
X-Proofpoint-GUID: 9DGTK5Y5dNdD45f90Xb7ES0L-SC-nMv9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

On 12/14/26 11:00 PM, Robert IJtsma wrote:
> On 12/7/26 8:51 AM, Alex Elder wrote:
>> Shouldn't both of those regions be carved out of the adsp_mem region somehow?
> 
> Hi Alex,
> 
> I don't have a Primus board, so I can't tell how its ADSP firmware
> uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
> there either, it looks more like Primus' adsp_mem is simply too large
> than that the ADSP really uses those regions.
> 
> On the policy question, I don't know of a written rule; keeping the
> regions defined so nothing else ends up there is the usual reasoning,
> as you say. So unless Konrad prefers otherwise, I'll leave
> sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
> sc8180x.dtsi.

ADSP should be at 0x8be0_0000, 26 MiB long

Konrad
