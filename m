Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313212;
	b=KvG9bxweFeivAWru4gIRO3vAO8pokydsKSjeTObjOY7s/l/whB3iGva6c51Gk+a6gI0E
	 ASbBFDuXyIMEAHHXzX1mfeGPCyfh2tKsH1zzAA+FnRhhjluUOygYLhwB7RHHV0x/BSqyy
	 0zIxE1JL38Cq9NmBDpHNlH7hXUkFZEo4OkJ/HRFuDMEfL/Vz5aPtF9+Jyiga2DVhfOxMp
	 M11HqIhIhKLcIzDCkrAHwGBgHXjuDbbCltws4Fg19wSVpjhNRuVb5baT8CbOYFoDG1fWA
	 OmSCOBNIPpL6zxmZPKCl6kCvbE+adYxfelC553h/evOj1U5xNG25B22B0DjCpCQh27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
	b=QbuALpiedHvpDUqhBqU1Vo5I8dexVwF1TIxUbLMt/PiSdQ8dPS0dsDf5MX8UAh/RhIlS
	 Va2OAxZWHwsr6L97SzTGXNhGlgrj6gjVMbgiOiHrrTlr4/YQ65arvsE6P55Cf+Xc7CRjt
	 EL9hML8/80CtietoNOPxnl7gcJIIVUuJEvjTSUxL3IwoCcevLLdtsKdFPWPPX1KTfq8yT
	 ZiIxg4URAAO7OPDZzyDdR7tYFJHwdHAybgG2Y8P8h0PmlRDE+cT3NUnOjslOUt7kJ+EQi
	 VbXfU/M1y8PuoyRd2BACHZu6SejBnkFmmy29I5sRc9nMhjmqWKDDsfPl+XVaq+o02uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pb57xrkv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B47606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B47606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djvs+Hpt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pb57xrkv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmMtx531627
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 15:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=; b=Djvs+Hptm7zmkv+m
	UH/obgu2+xOwkDwcILwr/N6z55/OTUr4r5NlS6bnSm4HRiG2vMfWKhkgqYyeOqNh
	QeeEF3LoUfmO8p0T9GfuUMS8THkcGS84EAnD/4GZo9urlGHeSBiG2s7stu2MDLSt
	JJgP21EH9vSQO00VXXiFB8rO9M1vcZ7ElS57+X6HqZhHTPpFEm5YDtuYQRxX/uqH
	XGRymeDR1xOYkLfBJd4ZzJ82XEXL02vvNJwXHXjqbq7InRWzI/Ce24RyMsG0pIV/
	WfcGzkorrppviTqxpfVAkyhNfOe6DIpmIb8b1YL5I5X/dQQ/6g/jb2STN2tytjfd
	vvZhRg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jcet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:53:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so11345266a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313210; x=1796918010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=Pb57xrkvm2tfOdMwBPTopJ6uE3pm3wBwXjzH/qRba+NvR0T4eDGEUANzgSj19clMFh
         DnovzB1zQ9tPNr/Zzrb/KOU/u//ABicnusKC2MC7/zQBJim7VdqS+Lgif8rnuk5DLzD/
         AfdgUqr6lJgd8szkZT8Rl21d1ZbNndSSoq/fktesi8Ly2EebrhrlhO/tXLPtHUD9sjTo
         OiRBLCOIaCYGBiF9XW2rK1+foV60tEE7W8kXfy35Nrw8PNE9RTgoqbxMG6bUt0lEvzVF
         7U2YuQVNNY+VyvIGV1pzxphD9dFbKX2dNBkoTBdMlQiCYVp2pEMEltIq9EQnRySeC5s1
         Zk7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313210; x=1796918010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBZTgzDJaGge4BDfqIMdPputLdci23crcC3IpWFMMQ4=;
        b=vndUlQOdZH8gvG7/Ylkv6rIArboVHbCWcPSz3WP3vEar1liRMNOpaUx7zMQ4CWVnp/
         781Zk7jMydVrKKBID5F3STBO6aGfbaNgiVJEr8opUNBBN0ZdgNFqQYIfNH+Mg25Yii/K
         WAngQUjmdZ6AyBTQ/X1x0nZTpClWtWfQg/m6QHnWNfnENwuBYNRJSMKGr1gn0IqMKa9w
         wZlEAGCd3hojKQ4mQE75FHpciryAOi+TwCYn+LPeyiAeXRGxbtfTKjS1qKUqbSuKoyB4
         dBqbdnU3T/PCkqw12RoXq9G9ug4mtJ4UnqGbmyAN254iv1v9Ph7l4DaKJ23Le4N9AxnQ
         OVdA==
X-Forwarded-Encrypted: i=1; AL+hErE7zKaHi52SThdgpYYk5cmalKdIWtpSjAp3GLg4GMa1TDRGhheuaIpizwsloSVNWc+pl0XBmK1hxbmf9gM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yWdK8ww2Ix0MgKGba8mKZ+cAvzYAecPtlFigZKpu1Uwxzjbr+
	Tr39zjSzj9renZsq2OxjzfIZysK0vWXwVCMdx54R2kG7/prssttVH1zvLWZ0WdX/pFfsemiQgIB
	312QerGWHI0HO7K3ixUnk+3gVkWOzsyBq/JzODg8RImTtAB/NPvvic6m89o+swwX4Y1Y=
X-Gm-Gg: AZFdTZeCI2uEleHw27xuKeLmaHjSEKYweYebUd0BJ9ult4pQlJwFBuSG6+LtIkSfuc+
	Mj+fVNCudseR/tKf5HfA3hF3YdSPwJU2WTkmuRzl0pvxx2EP67xafAzM8xrkF8EE3MHcC/EVvEf
	xLeE4qkAZGqyhv8nDwcx2WTBe2HDWfOM/5uQf9Cha82vd12H8hVyONFLOLTmWBDp/Gc789o+4jx
	iqqbeRXhRzfYSAIxxAFwLEJtQDVStMxNAKFc4a2on9BG73LheH77zPdwECpn7Dz33JgHnFH9Frh
	8db8JqBMH+NqXlYkV5cly03OnR7ow1PnAWdRGkWJlprYm7KvSPUj5obm61IOgSoiGzpLwjljwrB
	c2/XUMdKOVUoXnaqaILexEGeAx9GtxRdSeBk8N7X8KF2dyYBFwOmdU3n8DEjaaXLu6HkY2h2rKm
	0Ng+pHvA8=
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402395a91.20.1796313209497;
        Thu, 03 Dec 2026 07:53:29 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b41c8d4881mr40402363a91.20.1796313208961;
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm4964895a91.7.2026.12.03.07.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:28 -0800 (PST)
Message-ID: <9a78a041-69a7-4917-a0a3-c48d331c8238@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:18 +0530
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
Subject: Re: [PATCH v5 2/7] regulator: pm8008: Add PM8010 support
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-2-5626ba17c0fb@oss.qualcomm.com>
 <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311831.838304.7206356885620187961.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11907a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=D_Yxfhp8BLTQ2vxkIHMA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX/unp1duHPeaO
 BTRlqcgCU+DfHVFT3P9TK3LPeb8838CHDYXFTWTnAZwXeedhwKUTALx7oAPJQaesO7h+ZKsnj8v
 cQj6A3yWKO6O4MLXhGUwYF2hsxD+UF532DQRtbMFzCgRrd1VtZDaobQcaprVbDORaP2kGn5eqVq
 kbxoWztXVZc1ytpSxNe2VFxs6pcJWMlG+DNOgL/q54yXwXHOAcO9B9hEAWOaKRqsgUvo1YrOMRa
 MAi+sQpp1c5Q1ydZeMllpil7GTuG7CGdBQaejFbC/TQ91Pkwhb62KWcaJ4MlLu2NlAAt/P7GpCA
 WaztJmjUFczpyLlDXzhf4ffC6JKlo59DRm3scKC1pMd9j1m9aO+jGd1VCB1zQwaS4r2oJnftiy1
 gUYNvKjsMK8g4ILBsSmpE8msX9qZCHWbyTYejaUwg+BIsQ7pj5Nudf5AjLwlw4H0IHGAQoA7a+U
 WDTXG7rmqqFGaji0qhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXzQVUcmV0m8Cv
 0h5DGj4T0Fg00XNzrt+6eTLQzyBYYQNiZAohGVh7l99axI+jc+QwXBOmiy8850pvVotN7P1oO8e
 RTF6CXhe7aFa6itd/86yFofzbl8Dr1w=
X-Proofpoint-ORIG-GUID: vaBuewCeAr3lOiJDVkjJEgmBw9rMrZ-p
X-Proofpoint-GUID: vaBuewCeAr3lOiJDVkjJEgmBw9rMrZ-p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> PM8010 is effectively the next generation of PM8008.
>>
>> Like PM8008, PM8010 also has 7 LDOs under it which are used to power
>> camera sensors. The PM8010 LDO are of different types from the PM8008
>> ones and have different voltage dropout values. PM8010 LDOs do not have
>> a voltage step rate configuration register.
>>
>> Add the necessary changes to support PM8010 LDOs.
> 
>> @@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
>>  		desc->owner = THIS_MODULE;
>>  
>>  		desc->linear_ranges = data->voltage_range;
>> -		desc->n_linear_ranges = 1;
>> -		desc->uV_step = desc->linear_ranges[0].step;
> 
> I'm not seeing this uV_step configuration replaced anywere, don't we
> need it for PM8008 which still uses regulator_get_linear_step()?

I don't think PM8008 uses regulator_get_linear_step() anywhere. This change
was needed because pm8010_pldo_lv_ranges has 3 different voltage ranges with
different step sizes, so having a fixed uV_step would be wrong for it.

And considering other places using uV_step, we have changed the .list_voltage
callback from regulator_list_voltage_linear() to regulator_list_voltage_linear_range()
now, so uV_step should not be needed there too.

Thanks,
Jishnu


> 

