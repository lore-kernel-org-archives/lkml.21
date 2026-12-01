Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099016;
	b=3ItrjCwsz9BFchTIJukZd+MCeKNsTMoM4qGu9P2KUT1iQY0xwAMv8NNt1DPVcQ52Mhve
	 KxL47ZyulgTL/O6YyshcKCO1+02ChJCSCPf3rk35c7m9h4d31msUQaWpFyNtixvzn0sfP
	 G0pW3sWDSR0o8Wqh5n0hn6XIlPWLZM5yCE66WYt4NYmNCkeLB1sigVp5J1ZXoXlJiBhEf
	 bq9l7ugheTlej7zNAnfbFIvmPcCy4if2KElEDRlPu94IJuNb6Chj2cJwBDDlzvpvSlRas
	 LSBm+bRf65GtXmqOKQqWs0bVPUNoZVBch8zjnhMYk7KnSyz08IlbE/KAtHDDo1Qqtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
	b=rmdzhZKVlIbROjsbEjz+IRdL9v78GQVIrZvGkN9GF1HDBa9s7Bbfyo+QIJb69vPETdrf
	 QnpUDuTU2paOPvsIscz561ogBJfKgYDazipC7MXKytg9IDhvCrpLDQ+OXpW4fhNBvuEg2
	 6WxmL7D/B9LsGBGu7tkMJzHY/mwGvxWvhSigM2CRc/MtOuEzcP86rOmO8aus6/82QnKyr
	 dO0VjuJYIA82Kd+wH6ebwfebCIOaMC/QCms3Ysm1YCX+H5Kch3MTJE9n5IADkuypUBNsb
	 QoqJbVoBIHqx36ct21GOIiX59RQvD61y3r/ezb5FGaEsc5YwtHjfQH/6928XWm+x09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nbZdCQAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPy83lwb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BAE606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BAE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nbZdCQAD;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPy83lwb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kp73644287
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 04:23:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=; b=nbZdCQADtC4mmkRC
	3ccF0B5/PO6KuBZwee7RQiPkJGkgoKD51FyQvDGcLk3XqkAbbVAOsqlx/y/zFpyt
	nJUdJlBLtPd1Xee0bWWhOS3UoUl9cZt4uer3DIaP6E19oDRe1OAhMdaKcB5gRwJq
	qrxNZLWkctEdOeu4/FcHOv3X/qW+jbd4YelN097BlNlKZPSxkzDY/taoEpmuGVSk
	M1HmTQnaBr7pVVTBXfmrxAvePEGYXeQSPrMs5k/TAhbP7Gr4qaai3xr2QWjvx2g4
	pxHV9t0H9ZKfsfqkGMd+2QbQCI99Agc9AN4z2Hx0LdgBgSQyZvz+pK1xIEOp46ln
	J7FDSQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udbjs0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:23:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3312925a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796099014; x=1796703814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=FPy83lwb6BdgloBpfXx790Op8Tu82gzm2d4PTLafessQNxHhXwgBaMmeIaWZPwir+b
         ufdSkU2OvK/OZeGeqdpihxPBh9WFg0k14yBiY6p0KDhzahMc6afP/oKH/I//oRrbtJwc
         +qj8WQC1tRYoChCgYE5FgZ+ecy4xzdeJWhkoZHFduhOmyck8RfmvzqDfM8olVVLr2sme
         1wgJLnc7YEI9W8y/Os2CYAoME6NM4ptCdYsLlOjK/S3cjFzLGEFds90zl9eVXAeSwcJj
         79JjTVGuscax5+shyqdMKN+Q2YGA+4knyGto/W1zAjJV1Te4RhM+6LdGGa6d/i5SRDwo
         Iieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099014; x=1796703814;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d1Phx/900O2E8aQf660fCkQJWeh0rT/mv9kci4mJqE=;
        b=rd31nwlVZcerbPZcWlN2n4+0Rfw05rRZoE0BYCV5MmnlILw7jQG80WG0N4pgDMcL8/
         vdN1v6qeeLTxWNZ2Mje0viUX1tmnUg1tyH6UgmRlT/HJkV55kSFz6Ch6wiBh/uaJPAIO
         GuL4rRpgB2yyeBY8hyD6d+JBOEmeRxd6kDGQknaCNVmoSoqWRBJN17CYC+4lRBniuadj
         b5wJpEWX7hCYX9bh49d2vKjIrJWF61TFZr+Sd0A41aq7YVybwtdUTTx5TryMiHvy7EYj
         Hwysi7Aj4q2KWmpFPmB81mSRmzqMhuN/oz9mVEvJJGk4U8EGHT7Jo7xvdpCVm3Fu2Ycu
         R7kw==
X-Forwarded-Encrypted: i=1; AL+hErGHjfEY2OXosAu4AAyKpe7s8DSxQpgdmhJralmNOilJITUnyk2SkA+pmMHdDG3CXZceQcC+2MLnOOK1lvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A28MMF7o8IH7dwImuxqttRX41yxSKeNNSLGhYv79TV0lOL131
	sj29QBywjZdYaXehkjxOws26AO2YJZJTmRlYEasqboaiBjTsl3DDbcewqNvGfzJ/Fn3DMs0j1Ou
	65GobSxIOAbnpcAliAUG301bfkZmFnr0fwDmydmswdNK3cJGUtEhZCdAgGJjxnk9qGGk=
X-Gm-Gg: AZFdTZeXtP+WSUDFThu4tewGITKoiw05mW0+k/6HwhsqW9rn7/1Rig/T/p7h/gCaC2F
	IrByzJpjFSBr3lf2oemvUpdsEVZACgtxV/IaoZJ0CBRYJea51cCQOt/f2kyAClHCq5pQsIMnJKD
	fHXghQxHiLQD6QmagOCxQHISpVGRrpJx8Ck+O1WojiPFBwQbw9cPsyUUnLr9F1efPA+odxehx2O
	bGbHfGYMlnhNASQ7ydPyZZwOvrn43LQP5h1Yhpk78Q2gJjM/OaQNp+tTLFzlVu/gkvyB0jE/NOg
	mKbTqBdiU/H0mmCXufM3o1Yfyb0MzDs7drWsVugPjLeM8q2/hwq0o203jnbqhAIg5IIrV4dmFtW
	lPUuEUAASLUBGgZFUWxnmxVICcOCSH0V4fqG7fpJ0cWviWR9aC4e3T53VADUKTRTx0S3qjcBkKM
	c30XtWROuJJPjZnLWXOx/f3loYbDR04v9Vlsl3vLOXZdLf
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207577a91.35.1796099013945;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr34207543a91.35.1796099013462;
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:4166:bb69:f86a:b5e8? ([2403:6200:8872:d30d:4166:bb69:f86a:b5e8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm24510906a91.0.2026.11.30.20.23.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:23:33 -0800 (PST)
Message-ID: <4dca2612-b841-49d8-929e-1c76aa46ad15@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 05:23:24 +0100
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
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
To: netdev-bot+sashiko@kernel.org
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
        woojung.huh@microchip.com, UNGLinuxDriver@microchip.com,
        jensemil.schulzostergaard@microchip.com, ansuelsmth@gmail.com,
        arinc.unal@arinc9.com, Landen.Chao@mediatek.com, dqfext@gmail.com,
        sean.wang@mediatek.com, daniel@makrotopia.org, marex@denx.de,
        john@phrozen.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com>
 <179545031306.3135.11482802242328622537@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfX2eBE1hqLHVrp
 QjGuNZtDoCC1SZsz3yKx07R0tKTI+zK/3ezNS+8SNgjM0GZ6tXSzmPHtGv1Eocsc8jmnNvv3x/q
 Hvsd84BqblaBQMZPOWNNQqOM+WyvBag=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e4bc6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=yC-0_ovQAAAA:8 a=Pnk15Aihtki_9u04L6cA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNyBTYWx0ZWRfX21kR6YMYWhhv
 ++b9qFMsclxMpEN+YvO7wLzPL/++vbAD1ulLhq7pO+Xo6/41qTLscqXafP42OdcbPQJtvkSISug
 twi8exstyy4yeHYyBpIxbOxupCOic5+L759iEGvy1vlUlMQKw377gqcHxhtIcry2TwJ+eNdw9T6
 S0IEtkjfndBcKaASy8Ym3qnN5mVf/3R0KubigTQQ63kdA/fqBYzRzO5dXmdqD7LIst3v9w/BBqE
 zqlb3IXg1awlOZZ/e5aw41Vl3ke9SyPbWGKrG0FuLf5ItJv0yudwE315CKS8HgspBhDPDFfLCMW
 aTHB7sj2GLvEjjFUcJu/aEa1lFiOtqW9rDGgR8f36AAxCKF2H6U2syEu2xhjH2lvU2SDaaCks7V
 1TjQliOp+vuJ6h+0kj8+JfzRIe00pYZP/mCUwXtzl/7Ac18ztODlXYtrioiacb+odd8oMYuUnDg
 ryZL54abUUkAG0wCbKA==
X-Proofpoint-GUID: TS0hub72XWwrOVTNPb_041BOsJ0HAYT-
X-Proofpoint-ORIG-GUID: TS0hub72XWwrOVTNPb_041BOsJ0HAYT-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010017

On 23/11/2026 17:11, netdev-bot+sashiko@kernel.org wrote:
>>  
>>          $ref: dsa-port.yaml#
>>  
>>          properties:
>> +          reg:
>> +            maximum: 6
> 
> [Severity: High]
> Was renesas,rzn1-a5psw.yaml left out of this conversion on purpose? It
> looks like it has the same problem the commit message describes. It
> references dsa.yaml ports, its ethernet-ports node uses
> additionalProperties: true, and its port pattern still limits the unit
> address:
> 
> Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml:

This is fixed by Lad's patch:
https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/

> 
> allOf:
>   - $ref: dsa.yaml#/$defs/ethernet-ports
> ...
>   ethernet-ports:
>     type: object
>     additionalProperties: true
>     patternProperties:
>       "^(ethernet-)?port@[0-4]$":
> 
> Under a renesas,rzn1-a5psw switch, a node such as port@5 or port@7 does
> not match this pattern. It does match the generic
> "^(ethernet-)?port@[0-9a-f]+$" pattern in dsa.yaml, so only the generic
> dsa-port.yaml checks apply and it passes validation. This hardware only
> has ports 0-4 (4 ports plus 1 CPU port).
> 
> Would the same change used here for qca8k.yaml work for that file too,
> i.e. "^(ethernet-)?port@" plus reg: maximum: 4?
> 
> nxp,netc-switch.yaml has a weaker form of the same gap:
> 
>   ethernet-ports:
>     type: object
>     patternProperties:
>       "^ethernet-port@[0-9a-f]$":
>         type: object
>         $ref: dsa-port.yaml#
> 
> A node named port@1 (no ethernet- prefix) or ethernet-port@10 does not
> match this pattern. Instead it matches the
> '^(ethernet-)?port@[0-9a-f]+$' pattern in ethernet-switch.yaml, which is
> reached through $ref: dsa.yaml# and only applies type: object.
> 
> Such a node skips the NETC port schema, including dsa-port.yaml and its
> unevaluatedProperties: false, and passes without a warning.
> 
> Should this patch cover nxp,netc-switch.yaml as well?

As Rob explained, that requires a bit more effort than this simple cleanup.


Best regards,
Krzysztof
