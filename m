Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242341;
	b=bc+cfCfFh3dOOlrSAnEpMzxHxB5kg9HF39/E6bQzASznW6ISPAE3igh4iaxA2xpz7OWC
	 yYWnLgS8i3FErLHo9eXZvxAaOwzFiV5fSwazocRKItv9d9EPEPplBxOrbipvpF7uXd0ml
	 34E9h/1aG4Dcb0iz2XaL39Z7lPGYP2uSgbrFaKvPfMbXQBvss5RHIWFa0GlfrES/+aeD2
	 3gN/EhQslcj9mNXLscHHLdO1IuTnRTyQNSAUbyCUZfCmQNaQymtJLUGWXtAp30BLY1qtI
	 pFQHcAmnmNbOOzk7O4qeFSfOt7lM4yXtodgxPJlGzlcKO/kwCLNyyr6fU7oywu3wvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
	b=pYK30Tv5wGaDm717avHQ9DfCQPQJN5TJ7hQWc52KfTb0x70iLmRsYpApSuFLi9/ziEj1
	 9tIj9m/4Wc4bcdp5umBPFKjBrokSQGtiGPDDuc7LQkMUszKMOqdmhHS0fN/0t16TWayjX
	 uyUBti3xZhGyoTcfZ3uA/DqQ+sM3b1YURq0RBH3TFgVcuYV9jAsmmlpvjb70zHOpDP6V+
	 d+kUelrJ/lRkv74glva9pTaPIw6EaOePDjn4tcZbFNsX/lfRYSKcnCU6eR/vD+x7sBFyM
	 dAPWp19iD5ZxmhfTEmzNNtTx7XH7cu8gdbONRFSTfMY4HMet059KJuhVafixFGzKBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3F0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BZX91569090
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=; b=LBALFhhn2e3DjVkL
	2rov/8rtC2J4Zecm40crAsNKY7Uut+8QixggKOpddua1l1SjbwzunuZ8jXq099KG
	g8awKTvBaI68dE9yP2DuQMd3woaHvlyGOfMQgoo67gJjUVpGEpmACmoJ7+uO5GDf
	vFHjj82hYYc9Yk86uU+HkWkrYP63DrBWbvxAeFIma2DtmRMQhgc5iLv3XzhkTIOg
	gZyv87hE8u6jW0cMuhb0tg2kkNmBcyzYODQWVUlXyTV1tmrwG1J466tbPcqP2vhs
	gjVluehICA+Zu1CpyS3m64leaYauyTODsZYXFPvw/z/WMrUcB+Ylt91I3HJjRRuJ
	Q2wABg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0e1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9703441cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242339; x=1797847139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=BIwckOnswpr4asgAEyf/RbZ2v+aryZkbVIptkn83lbAB33ccHZsrQyCfTghYY+CVAO
         4wdTd8x/EnHcGb9XMfl5qT1NM1oFhOvHl0TGGSUOLdf2JmueRmPulzaMyuicZtEDJ2EF
         5Yrzr2+Tp7MHWuAvZkd3DI0tx5jPjF7qhr52Zn2znb0/BTDVRC0jGqqLlCTfKtMJYoEE
         qwDeplEVG45wGiddkotEPKmnE8ffsAiOImRLTzMFJbUnjJB3JLC0MKgV63VGhOqq8iZc
         GEoK4RQA1QZ30g88jjPfnrh/e+Li+wkrTBqZe06QAiNETA+LzSlUiuyG69IwQKr1fCWd
         Vl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242339; x=1797847139;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=0CwUnP3WsjwoYsP7VMtsTRsEK2i1Q0lzRZPx+HXF1DygMYeSZJyTl/5Gh0YC2U0cK5
         LLa5rRhtoLMxIQ+0Pds/PiBoMN0OFe8Y4fqd8zLdxaZXjjcKfPhoLzfwE0wGl9KItmv3
         AubgT2vC3qpnVfmsMbkFfZfgDVh8ASLz9R88D4WzuIvvXKob/N/U5uZVUMXvecOkNSZ+
         uVVZVCIAEQ8Sh86bTO9+MXU1Bu6xSXFS0YDa2whuwwFYNnUn2IdbH+5yb+SBnKj7x+4T
         rkZhyMr9IWgWZL0BO05t3bD2HL7XYSa4A5bb2uAVC+APDRrdpzASCox6GT4hxJ9IxmWY
         0ptA==
X-Forwarded-Encrypted: i=1; AL+hErFKV6M/APC7Q4OMdpV3kMMuhgK3gRw4V8XVJps+NQa0SBzuxPS3Zqswq6gM0l/WAfFmp9n/vJOkq1l1DZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gSvd+vOLWF+T9Yqk0GDoD4FmqrFUYcQaOayqpWrixT40ehyD+
	wP2HINb1ccDBWiccE7tSr0DYNRL+FrMlWjSqp0bkONHF2pSG0LNMHMP4bnrj2O0YYnptg2Dwx10
	Ra18GDkDwoShl1k4usfbQDFJ3O60MAgI/FyjegARTvCWQ8lt2Cbjq5RI9GtLGiYbJi+E=
X-Gm-Gg: AZFdTZc5FCVYK4rizrTsRqQszGyyqtmuNsQkxohrs2+3Z8O9VV5Ln4H6MwFjHU7QJI3
	88UZTk1TmPu/3k/iouzmZaeRy60XUPU7v1mnklOnVMeklcyj+04yqoTJvc5lW6gsiBWNEQVamAf
	D3PT05YG+0HQ7mX3Bx6nLyfOTmswFz/4BRjeZiknIoCRjtoIYCq8FzYbJZKa9/Fu9W8/HnCid8c
	IDgewDFY/ymW430+07x7OGwWgLH7F2RqUHDaHBrsRPeV2067ZbESiy8CpJuHbwtMgD7TPpjeWku
	A+R8O2gaf2QZzmdx2mhdVainRgvJ6ht6NeEJuZcAXt9nXAfY4WoX+DPwVF1ZI/FwK3oDzUneucC
	4iXUHeoOmaq+Z8WsWjjkqmcWfTcCzBkN+DlomALicc+ohfNLCyXkDlgkM/k0JyrKO8N4g3PI=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524471cf.2.1797242339144;
        Mon, 14 Dec 2026 01:58:59 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524231cf.2.1797242338572;
        Mon, 14 Dec 2026 01:58:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178b06fsm158505666b.16.2026.12.14.01.58.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:57 -0800 (PST)
Message-ID: <0b56497b-64d6-44bb-a739-9939ee75f8e7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:58:56 +0100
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
Subject: Re: [PATCH 0/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6TJdne699cDmsDGGRsACGlKJtjxMvJ8I
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbde4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=e-Z8dJKQpeDxRt6LrD4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 6TJdne699cDmsDGGRsACGlKJtjxMvJ8I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX/evoAx1KWccH
 xiRaQ8KY93ZK+EyoiXqlWSCZVTFD7uiiXvIDIhVMQl88rl68dXdUeO9jUqTCb4S8rl+BAn05lEf
 PS7I4OEO2FG5H2Ma24Qz31tuAv4+qJVtXLaCCyVpAl1EcVFHnll44e7bsTPKbU0XoiLzN2M8vcy
 NoaInLVsxnGwYCAJMA9FMNCvbrcfIZOdwhiYAzIMbJDogGR/FsSFq+cbqYvpPEFmqHYI+bRp2q8
 y75eFkQSQ9dyxREVzzvPEdTDXVaTJ2ysS3qstnsug9fgkKfamsV1Kg39CcUTg4cnFryjnrlqCgU
 +sPRdRa1ZQPiwqDrxps7dTSH0F6hIxeu/dVBHKgNAkDNVanBmsb3Fgw8uz3q1H0lT7bl2pGSC+n
 He9KluV9qi2xL0zqMNJ1BK5uf9pEdLKwYm2XXlbVF+Cmbx31MAkmW1yViwCfKmXpJ4t/An5OBmO
 CeNVynelvLieoT8DwDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX5r9yz5h2fCM2
 HT/RdyO5qleHBcYdsXAj+j/1MmlEEoa3kRx5eXnYm7QFuIWF1NJRpD/DxgLkd7HSD2tSj+bHAj3
 38e46qFX/evCjYx4D30CCV49TZ1NMgg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add the RPMh Network-On-Chip interconnect binding and provider driver for
> the Qualcomm Camano SoC (e.g. SM7550).
> 
> The binding example uses the GCC header from the Camano clock series.
> 
> Tested on the OnePlus Nord CE 4.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
> Aditya Choudhury (2):
>       dt-bindings: interconnect: document the RPMh Network-On-Chip Interconnect in Qualcomm Camano SoC
>       interconnect: qcom: Add Camano interconnect provider driver
> 
>  .../bindings/interconnect/qcom,camano-rpmh.yaml    |  136 ++
>  drivers/interconnect/qcom/Kconfig                  |   11 +
>  drivers/interconnect/qcom/Makefile                 |    2 +
>  drivers/interconnect/qcom/camano.c                 | 1860 ++++++++++++++++++++
>  .../dt-bindings/interconnect/qcom,camano-rpmh.h    |  143 ++
>  5 files changed, 2152 insertions(+)
> ---
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983
> change-id: 20261214-camano-icc-917a4835fde4
> prerequisite-message-id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
> prerequisite-patch-id: 6b773a8c720213a48612200afca8e92bc2a54f45
> prerequisite-patch-id: e269bd21662f9796ef2d3efb5e2ddd69fc9e4d8a
> prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
> prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
> prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89

None of these are required for this series to be applied, claiming
fake dependencies will delay the process

Konrad
