Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455005;
	b=UOh2cQow6eLCaNr9ql3Qx3Oj0zJjC1SxX4f7lt2t+NbVkkKwFOYxgcBU30U8PSXdFQjR
	 7Rrf7Zfwe1fjCIfKQyc6ftC7CrdvOPiJS7xJiKIWrLQP4OYgddsoh5a5HDFy05YkvshLX
	 AA0ZcaiHGMLDZU7NslZfD6MkW91D3IJgCjwZpxm1+IOhLWDIN0/6QWa4KWSBxjYLKj4uC
	 XIIJzTFCY1oU5MULbreAiOVBveH8esVXwxSINnKuywd16ci5g2B1m3NVIuFInIV/mdjjW
	 AOeuCN/rIFpL2WVPSHjh4HBsS8HVPKj5riNcc4G2PXSTUGje++sRdUSmH8Y/AJKFInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
	b=cvHmhQWx6EGeUPWYeLhcdNzhglrUmJmiGUUe9g0AYUwNuyoYr+EhIK7ejCjdc7+tUEoB
	 G57VqaYzwEDUerm967AmSSqQodu48K3KsqV/+8v0ciZcQaET2OvBRA/hAupbAJktj9pNq
	 N57ACHh64HxNQdnbaDKaIkfsir4Ogrlp7O7Arsf1JEmoT6VEHBn7KEHvdbgAl09u0kmeJ
	 1ybx2JEDozlUUjr6UrGuyiypBJ3rUQ33mll8bnoL3/d7Z2qmIBMYomQfquomrONQqdtxN
	 SaansdEyTU6ga6vJxU2ujkHsB5LoJjLsjWAGTf11dF1aNnzBGcOyO9woIyJMotIVWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F30606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pN4x571565
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=; b=K9TMOqkFbKNRHNUg
	dX17pEkKo411rZf4sxBHsPc+x1dmPaWE3CK5AjYcyMl5GZwMaIHmyMq2OkBtIkrL
	68Z4ZjqRwaXeGPTpjqvMgpPXGyvU+5OzpoExSUuU4Fys52syOWrM7AC2yOXQthUd
	zbNFWPUrmUkN+d8jdmiKtro5b6Af5El/8ZgueTvf/ImHB2qGmaINEPEcYIvkSR5X
	L4oTnoe97/MHE6vHlGwjClmXyl+OtwNCqaKPaYyy0DdhCCyJo3b1LLc1OBb7eb90
	HAKKrSfkniaFMa4JBv3sdg+YngoHDhuv3yXFcIcfEtlmYvd1WXcFT6pj4nrcARYc
	iHqfAQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjvsns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f712ccdbd2so41570195ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455003; x=1799059803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=CoILMKzeLcw7HtkGZRVivMoJies1xzqSeNGDDYT8DRWyw+5amZsjFWo/eaYfo9Kyzv
         1MqKVlDcvZpIi79SzBxt6LPluyEiLhwq0j3t1ByUs0JhN/L65aCrIDj8qYIoTbidRicx
         BOTZ4cVrwxHPwVAMV30wKeq6R2LuzNZ7AjrMeE2kxIlbTB33Uw4dhRsKPLd4/Nzi/VdQ
         c9myRr9UGzKKwQm6cxF+7uJgZiRU2wMv4JLynkKg4/Ybu2UM/D5/zZuE4+6Jtk3jRxuz
         SY2MQp/iDabA0CgspXiDNxFJoIHzvzdBJGLlL1iukAGb3dV94qoh17UE6KllIEQcE+it
         NhSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455003; x=1799059803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=0LhqpOD1isTxqcPi4pes784PJKaGNsGy4Bm1BzgBo3t4xsDHt9NCID/0RKXXI1bnKX
         OmYz75iWEbNdswMrJj6/N6CGHgaxgVQRsHdObngHQw3WWOuTHhlRmS7paB+C8vbL05h6
         3/++hy/Utx3Y2qZdtbaQUuPdpZKuxK/kf5bMVfACeAR0J6TdM3JANJ+IoYbPx3/57y5q
         66W1QKrJub5R6b5Qn3vO3OWTSQRN6SiKw6CuCuXJVbiA5yja7jTcPDZkRqrz9+FSMYeW
         uVJTb7C0a7MOJ5irUq4rtVMChyLnyx2A4G+hDuKfKs5avfBFP0VaumZh9tUQHDVenCVG
         HDRw==
X-Forwarded-Encrypted: i=1; AL+hErHddYHGpvVaHzuz3nHlkhLsyHRKAmXJ+XeqTodtNePgof9yNg2CfeIDFOTuCazU/MBkxKG4MhbrDucwC20=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgQ7FZ8Z+bAHQqj4ZpYGl4RNJQARS1Qaqst/kiD8RSrf5yxhf8
	IBesPA68QlKEUwJAbKAT7+qa/3D8sd38UOBNto/jqe8f9qrsfKteS44q9IzgDDHMFYK790pCHB4
	zcvGHaWk0XgBGxQAf7yMdBMBb5Jhs1c1CnxGYKN9XvJahe4CyNF2+1wSRWkKv2OLYgs8=
X-Gm-Gg: AZFdTZcsLeETjQcebiQSxcjXtryn+JOX44QfYLCp13nfmNm70mcVKy1OvNECQXBPdKQ
	MUrTxwJmJkYAu2+gMS267jc7yBcVmTCwGbrhxKaMdmRUpAZuqh7rpIKZ543v55UNeDcK9+vhvwy
	cOPi4Df5IV/RlPPDU/3UepN/KZe8jLWfftKcXA4os8x2V8lBAsiJyUBDgJ1TMHOxQXWPiOE5bAM
	l6wOBHlRhCe9PtiJoqiJ/Nl2rT7Kv1O6ux775K6a4TmTeeUaxu0lXd27InCOys+UZHCQhISMLcM
	TRiiul7quGzOCBUsCeoZjMK21rXdXwRJNtnOKiv+ZnSXo5BVTSB1e+5Cg5VOe7Fi7Dt8TzpAwfZ
	3RATKcQ/T8yJ7cDc0hDKOuDy/ynSxlNUi2CigXXHKWqykp2P9vNfVuqYVeciGjYzW/vHRJGaMSx
	GJGBPlp3M=
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646475ad.24.1798455003123;
        Mon, 28 Dec 2026 02:50:03 -0800 (PST)
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646175ad.24.1798455002469;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm168412895ad.40.2026.12.28.02.49.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <50ee76f8-76a2-4a5f-898f-438cea2aada1@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:19:57 +0530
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
Subject: Re: [PATCH v2 2/3] pinctrl: qcom: Add qcs615 lpass lpi pinctrl driver
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-3-karthik.s@oss.qualcomm.com>
 <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX2rxfCQ2Gg7wt
 ZREQ359AH+KQ5ccgXp96mmbNTe5fF76Wtx3ZyJku6Psa6jl1k5ds2btJDqatSzm/AMaXdHvUsLv
 mSsoAy6kNEm7kl0HvZiGS+ZyDXoGsT0=
X-Proofpoint-ORIG-GUID: SJX6WIdgrnCnQiRko9vqJXVkqJLMwzPG
X-Proofpoint-GUID: SJX6WIdgrnCnQiRko9vqJXVkqJLMwzPG
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b323edb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=b6kyUEhZgIY0Ic9KEfIA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX7rA4vzQf/L/u
 GRGBitk2FQ9lcn/gfCo2fnFnm5LIIYsPEEJY+wTTMbJa7DzqooCnfETJBhC7eh7B4I1SS+11HsH
 GvCfnAShEIuYZaunSDXjYA/Kg1cbpLdcSM93jO/iJqRsUxKWDViqgY1fo//XZbArIw8C0oBJj6X
 /mFJPdRY1iGpKJfr2w5gPQZLBx8o4gGlGuh0woqrJuM0qHTBIBsuqtAd5fSwPEuH1wUdU48hegk
 ZLhZXx66q4CSArd2GkWG1a6pUM4PUknv6x+F3Zjf704ajuWkCEPByDDcXERCaPy12iiyGjxnj1R
 iyAtDn6MNZ5fnWB009f5PdxTgXIZZfboOuxBBld2u5mIMJ0HA21zqVN8KZVanxGVL/+hXSH+emo
 KQTEiZX7OxYweYNyuOJLsx8SlxRAJklCndD0HDW+hQxDKmuDN8clhTzZVFz07EIggYfF63/gjGb
 kd3DokQPTBvSImJmcEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041



On 11/17/2026 3:44 PM, Krzysztof Kozlowski wrote:
>> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
>> index 707067b9251f..abe7155f209f 100644
>> --- a/drivers/pinctrl/qcom/Kconfig
>> +++ b/drivers/pinctrl/qcom/Kconfig
>> @@ -72,6 +72,16 @@ config PINCTRL_HAWI_LPASS_LPI
>>   	  (Low Power Island) found on the Qualcomm Technologies Inc Hawi
>>   	  platform.
>>   
>> +config PINCTRL_QCS615_LPASS_LPI
> Why breaking the alphabetical order? It's not really difficult to spot
> the next entry after this one.

Sure, will fix order.

Thanks and regards,
Karthik S
