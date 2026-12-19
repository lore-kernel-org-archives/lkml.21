Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679708;
	b=4JxtJy4fSsRRhXaMwsg3N0LnJnFfIend0Azolo31zuD8jDSP1ALI7TkYXNzEZo08wogS
	 1/BQPpAKZWRQ7dzVXvvcw3L7HjrfSe2CQ+kb2dMtGNfaw3z3wU1u21tmxVdCCe+cWsrIi
	 JLIZZhirKe+SQeanPcn9vAZ+zHZexdXNTuXzzGQaFaxSK4TGx4BnXj0FOVpohVX4bH8kA
	 RtX83UNFrpq2jGpOIClmzMeGV3IIxiYSBmyAIvUUB1CBUVPNPRxsPXVqtcb6X9BqyP9qz
	 Lf72hoZtttr2dd6URmrfHlTYon22bIwqz8dstFXtk15wq/kiJkUndUHD4h5YWnDLmow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
	b=K41DbNnx4bIihbL8oOuwapPa1By2K3e6vwtTiAo8opqJfPiiozORjgg68+v/g9HPpg70
	 lrsPwr08VGOcgk42i/qF5Z6KQWF/JKRd3P6rq/RQ2Kf+01qoWyeYSB7Q4eQzgWMb7V+K/
	 /SgP6i/hWZkBlMQPSDqV9AtAaBTNaKR9EEOR94G5bHT6HJYVPiiu9SKHszH+2xHQfYMsq
	 S1MmJ1A7WL6kmo2ISm8MMV0tlWmevMkRohjiLa0dl42+JBUSyHAWYBrV9OoGwWafl2HDL
	 RHDP/cwQdodfO0l/QiHpE8op2NwWdaabMdGgsLZLw+CXEBl40x9W5KaRXtBVUqTuHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ma92/27V";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE33606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE33606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma92/27V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tnKW3004136
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=; b=Ma92/27V3T47MIwB
	qR3gZAU2jCBjbg1HrglRpCKpQUG+7lZJ9BqAhRlD4JOIn/2sQjn/f3ti1UU2frnX
	it5BsxqJZLZCR5e+PurZdat+r7u5xIa3bS19/8uZUCcazCI3VK4g2sghrsTQktPZ
	rqA28FCn3MYz1j0oaU+raKjFv7ttETJTQbnakgqxFWy0fAv7y0huDr55Q7b1eENX
	M9Vzyf4dZtQHyA/u54kvrWXI5VJk4g6bEBt0vHck11ez7/HXBOy7fLpDKbKqgfdI
	nQq/7RU6C/u1wAOb+yG42hgtufsICrvVh7nbNEnC27NtKZaeYII6zIW4Ls3C3jfw
	iUz/hQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rk30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so5173341cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679706; x=1798284506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=cUuKUpmGRld+gx+hYGklGJHgj4apiBYBQfz4gpOM0ySORjJ/nCgr5JRDD53Y/zzox0
         yNSuxnCRmRY69xXrCqoquthfjgWGDh4/9Jsm0L0dXLegQrMymC/6GZrGXpbV9Tq3jqjN
         carwmbNsf7yhqhfRww98Dj2fCuQL+3k+H2uqJhpXRMy8p3ShpljrMlRbufAo9VlRlW6F
         tptdG1us/4zgqTfExSEBXuDNB6DRbPj5evUfY8GmmKivBAlpS5JL1hkaRYVnExbZ0EnD
         YI6bvyx6W+NSEjZBaWK5KPjr+V4nPS4dHGLkRWALrsmkI+tkRv/k2bAVccyRXLnVT6mp
         JwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679706; x=1798284506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=MhM2ERTxFrOcCfajzy41YYvYoCap1uCp9xDxxTEh9NwupyrLXyZ4uyDk7jagexHLRf
         +6MlE3bQZa+LATqbw9EL36TEWgDZfNHb7HOf9J6QOGfhyLRb196vaq0EVKqkYUOVM1Fx
         KlsUqcAOYkwkr5jOPcLWj7j828ieyFmxqASgS2vwRdrTjy9YukpAhdkGGME/71gMLiUU
         1+4SAUJ25upx3+OGLXygSiXABb+9zCLkFfqOr+WNaYhRVL3crN9/iGbAtTZOD58PRcAp
         YMI8PWI3qXJ+AoQoV85Ks78Sq6fX/8IdN4Ld4lN90ELB+c1drY+fSLUu4QZ3bbkX6JXI
         nJeg==
X-Forwarded-Encrypted: i=1; AL+hErGidYOgN6MMHhVktAfishlfZO8jf4OGI/ogr6C47QpXbB/2wh32vbgwbH2ybwhhjfswRWnKef6btOXZesI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+NwE6rU6RsXk3WffCAcfAnHMxurZbUw0ijxoPu4GYhC/L9L0o
	t9r4yxBNt0qZhKjBki+rvti4HAyzir0w9gHJn1MaOq8kceHgELs/zPihAZJjA6QwNf2BEsmOgSB
	8RLwiVWjfhAah5PYVVZ8zWhN5mGVsHSCWxcG6XnoJrP8+42Veb2LECgp49PI42ubzucg=
X-Gm-Gg: AZFdTZfvfR27hqf/INpHelqCHO+DqR0RBWSfNzaaKcAlhgWTn++vGwsuxivKU1H76Qu
	/f1WkRuArsgzGnZMW9qKM4acF7bZKdg5qmLogNK9MpF3LXx9lSHVvgCyeJS4hgsZ5+JxCPgXu4e
	k/i4jWjNebasEzs+b2BGnhZ0jDIc+9hKfOZYdrdGGXUN1UQQffDIy+si6mHXdrgs46uokw70N9s
	oM/s1sfnhjHOnAlnJwM4un+9HQk29WUp0+2r55bfPxT5IaDzaqcmFsVwOF/hDbcFwLHZSRZuGrd
	TTvDBj73z8EcDFH+dMaYxZJT9GyYk692KQlMHeC60b8f9HB67/2OIlqBLHdrKlGzBSoQ9efMEnF
	w/vFDp7Y2OuBlWbCENc0gHcSnLJh3JLsrVsJp6qEeE4g8KSTEneLiSPLqnoGZSG75cHXk9NR672
	FkJRg+Xg==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465431cf.3.1797679706066;
        Sat, 19 Dec 2026 03:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465041cf.3.1797679705537;
        Sat, 19 Dec 2026 03:28:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm33612566b.81.2026.12.19.03.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:28:23 -0800 (PST)
Message-ID: <e16b5512-6016-4d13-8f60-a76539cd5423@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:28:21 +0100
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
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+STxECSAoFQn
 nb4WSajEniYBG3s/i6NrKhtLFFGG1t2r8X5NsVBWLVsyIUQqFoQVzJ64sV7dUEUztKzsb6Harsy
 yHTWCAXMSndzUl754Fk0V/QRTjfyb+A=
X-Proofpoint-GUID: OZEYkDMlup2exEClLL1We2CmuRfpq7ju
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX07cl9cWxVdzr
 xAnMaFvXC2csQqITxiL9PmbKnjMSv5KHpNxFdPVzN7CDoujz5xx/rAxIzycWJgIFVKIH0vOp89I
 59BtipLLs3GLi4BzIlZXqhh4qqe6/Lq13IVJeEBhkBfV5pNfCeu9rVVFFiWE8P77MmyijYGB/iV
 x3HTD83b9g9s/3ObUfCJyNylmlDtkCFdSZUEUKvx+Z67RwKBRJeK/c7lL0haP5luHfuJOCXgo2w
 RrUdvYFJ1IRgMoYT/jt0EScWFqB9W79Mzkfu0nOutY+hDQA+t55r3b+4ROf3slCC8k8bmsRu5Yf
 K4UfzvlDHcHiRmWdw7mMBcW29J7HNlC9F+9gUbQHE3siL2EMRWH4H/1reBxeN002Ohx5AzQq5Oq
 ZR0GHkh7vqol2TmHuAFFP2PWdp/nXCPej11jzkvW+D0duKRyajQVP34iPhicehxArP2qAqA1m5C
 ybEKhFzHryuuB+XFbyw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266a5b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=huH24_qh7wdzIttrZqgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: OZEYkDMlup2exEClLL1We2CmuRfpq7ju
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

[...]

> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
> +	pinctrl-names = "default";

This can (and should) now live in the SoC DTSI - the PPS pin is
fixed-function and there's only a single correct assignment for when
ethernet is enabled, so no board should diverge in my understanding,
whereas the PHY setup may differ (but it's now contained in the per-
device PHY subnode)

with that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

