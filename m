Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424196;
	b=Qf5JKIXNN8vhUwJLqTia3tdMVUzOAQFq4uMkPkOAlD2o+wv3tpJxIu0doQQvhp8pSz08
	 BznOJixx1R3RXrMTOvHaM6SShAe5vuksYp3iZDFgpPQMR+OhlzFzYINP1KVv/gfdM8N84
	 Nx9GkVuUY1QH1dz/fwdiD189GDIQaP3mjXnm3rzk73IHf88nk5U064h2GUUDY7cWgekf/
	 ue11Nzi7BtBooqhgCwELiIyVtBkEjyg6S5V3ObaIL5XAYEx4yctxEjZ9zAl5jeLhSx761
	 YTmShONikMRJoIE8MW8vISaXldeG0+GbKuWrLsA9Ya3Bz4YKNQXf6NHrZW+Xbu7Bksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
	b=Jg4fwhV1WRF9fho+9kpivtfs0wkk8mPLu3t6ftKgZTXMSNG34OT47TstGNDXBUlFDIAA
	 h4Jpf1oMdA7LkKx6vP2LHuzQQVo1X5WxX/pgw3GgIsQ5ArpziXzpTewPPpovIpkWVc1o8
	 n3KUjHGBxgDmM/3ubbXYmKIIQsOfpydsvKR/KWqvxW8+ItEbiNwLWNSfEfCQ7waPG+PKI
	 2AMnF6hv2Ca9tzVM+gSJ1Ubb2VSN6LCRv/kGfksgT6IPHMOV0babRLx85bI0k2LskxzXZ
	 gbh2KBttDqa0vtx1q3Gzb2kNiTvf62B7R5wvZ5UrqTmtbhCvmUofbkKCxrJf413Smmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B738606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B738606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGa6089101
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=; b=bG2gUHV1ITMf9zU3
	vwcM88VHzQFY7SSVo7EKQd041fEB16kHRaE31YL8EONo0hI05iwJMJ9sxKPTz0dv
	2v3/fMH7x9MZ4mYWOAGsQ+oqjpgo0oVb7pfkCjMaxkK/HlaRi2L50AieaDIt6RCi
	bt7PEQulBKn9mU75v23ZLJca8WBh4/Feg+Vqv4MTW/7b6HFr01yMLsVOJXlbyEVC
	Twmi6sPrbRF4hxk6L7WgNgZj42+RIXrSXrldGWB+QI+ZS/fpgYECbEZzjdep+D7J
	TvRzo0hnddsEoxOoROHmRblGv8EX6H7NSz8quEkS/VwWtOhnXacp0EnPCzaVZH4u
	L87rDw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2me6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so1445601cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424194; x=1798028994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=DhchVZ31SRt8FVIREwDzE6siY/y5QbUyIBRkDtIr6pd/fQvbjMh1CzdWwQFJnsXrAd
         jpP9lhpoYlI3N9NkgHYB7xw0/VIlMH6H5vH1F/zWJ10yriH7nrfILUbJq4pCQbFy8Sg9
         S173k47sZquJ4Khsa/SLSoEcHtvmMqYqBM9v5xEWZQtwv+8wcdz85S1i+aQ8+7bhmCvu
         LDPAXb6YunLlEVUsGDDCYHGFubScCu9AJmU+zDGZRscuY9x829QQ2ftgl0S+5FNdtLgT
         SEAygCWMdKSybgIiPqYI9pwe/JrecI3XQhP0N8Fryhcxt8PxKZ9xnwVfKsxBaCAi/hrW
         ArFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424194; x=1798028994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=ZAVeXiq3PHJsFFnfOj4RAx0UsxXvWTYTMkKseHSHODUzDWaaBd35bCXrcaX+T2AvHW
         r2fQ1Vc7UIfzhyyBnJuwxEsG4koNwaEo3KvmzCaArlpTTX/nduHgCj3Vlud91QooBfPB
         XW2YR6OGzpyw8naczRwmcjsE36gZ+vbx2QVTxh6Oq2NUK/YVdY2ASvBKgSErGv/KLAJv
         vxpj49BQT/f5bXb4fxi04zSFW5T7YYWS5IJSkdVkYKbttCMpmgUx4ZEcyNCR+0BhhSbU
         ff/LiN5U45gsYoEfkhRxsRuY4TlS7M9iZrU+DsuRBORPLBO4Cm0/myivNEUnPttyVqZl
         uZrA==
X-Forwarded-Encrypted: i=1; AL+hErHA8ZsBF5UOKyfn60rzXLMulJ4y5g4+gc7TImlxafJXqJO5agGVJtdzrnzyECZK1glmiSb7UEklx94Ek80=@vger.kernel.org
X-Gm-Message-State: AB4q+uHujJjGIfNyxIEF+WpRHhiZLKXVB6kA9P5D0WJ/vjn6O1NjW1ca
	zXRq1ommeUH2fZ8XteFsU+1qYzLgOGcHchu9LC1PGpvCdAMbWs6MqVEas3dP9AeedQg8L/cCSuM
	tWSKJFjm73MZc6bJtc9R9IP3XfnI0PaORKG9NtccbvEqE66WhEo9862+vXPTfw8QJNsI=
X-Gm-Gg: AZFdTZeVMOVkm0CBwQmgU+D/ACLdD9j2DuT/Hejd6NX1gUuf4Y/pnZfVCp/yawWsynI
	MpJV63MEHmD2fte0Vyg4AwsLjaAI5D7uI9Lxacxry6E2MkXZe5XLbd2d1an0tGodgrIE0JAhZGo
	2ETmKAmAjdBRHCNJ4bU5wYwfkF/eYIiZMizibOa89S3NSiUyvVtCgzcVfM3qUPlyWr4A4qgcwjw
	MfP6tuqfz+a1kIp1CeFhMg1AHbneb8g2P4PnogO7X2+uJlySc/qym1wqq/RCwIby67f+wWrwZZo
	FIrKpGFMmEEWB/a8iCDqnsROrlV5baJat4bgxckFtRnzJ9R/L1iQlcJT79JHWUHrH5ACaNVeEwl
	DvX5QUTUyNd1nroLstyz1z8TLK0ta3i6z34ejWtlc+XypOisIpAAuwVK8oOTpM+1BdzyPwZoT2V
	/sfzq4Gg==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681591cf.3.1797424193635;
        Wed, 16 Dec 2026 04:29:53 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681041cf.3.1797424192957;
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm50196566b.51.2026.12.16.04.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Message-ID: <a063cbb6-59f9-47e6-8510-cca5a5185ea2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:29:49 +0100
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
Subject: Re: [PATCH v2 3/7] arm64: dts: qcom: Add Purwa IdeaCentre Mini
 01Q8X10
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b228442 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=ppc-KcD4Xwl-UDOlg3sA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: o23znHsOekLQEd_h_XWKxoD5HpRtlk76
X-Proofpoint-GUID: o23znHsOekLQEd_h_XWKxoD5HpRtlk76
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/C6tzQfeNjj6
 9Vm+4HVQtkYqhGO4IiL3mf+G7MYL8Tk+LjonDQWkHQJujohaAfp8r5g343Dqc7wdy/zXmet47mc
 03e35WV0zF4AdcBRpbqybJXH/9bkPgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0i6euCtGIN6k
 excfLrprvhmi7ZIzU4ck+teX0a+egNFfDt0SD82q59nlIGI/POQ0EEeTLNSgH6WzwN6YCNNyNoS
 BumUk5JmYWe3/K6dIerbkayaYXHZBi36tcEbiTnQCFmhpRohcbqwNyiaKbC2/CIxWo+PI9Y/JBd
 OALpu8yt74n0k6T6gI3IhDMCmHZqih6zs0mqagI3z6AzPNZQtxAnMNSC2ZYOOZbj+KatEJ39o7W
 S7qZ+rdCQ8oQNcNmP3uQKedl8iqJiOMC3ABn5bsnpU50OvX4at38lAIs9TX7QH33DATBaAOXeRX
 ui7+AIjDjzasvxdWeBnOLNRN0l3pnQUYjUGW0vosul69HJQd/nrDuV6ZsvL3xdE/rQbV2mHIQjw
 dhzkrWJAwM/RdvhNsnw0Fzg2UjMAQqqxSm+mEoh6fMkfp2y3A9uINIJDTc/v2F3Wfoo35VDjO3B
 S03FvLMATL/MeMdfMlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Add the Purwa SKU of the Lenovo IdeaCentre Mini 01Q8X10. The chassis is
> described by the common x1-lenovo-ideacentre-mini-01q8x10.dtsi; this
> file supplies the Purwa SoC include, firmware paths, and removes the
> PMC8380_6 nodes (including its thermal zone and die temperature ADC
> channel) that are absent on this board.
> 
> Also build the EL2 variant of the DTB, as is done for the Purwa IoT EVK.
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
