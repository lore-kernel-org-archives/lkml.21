Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857382;
	b=dvo+Ec/VYmaRU7BB+ZbjdPRpS7pmZwdI+YVEJQHh5cw7OS+GH0Qyk1AnTmLZEVYFz1ty
	 8ADChNJW7RNXKaaD7cQjrt7AiDhPLxQNgDGe/+m4GTCXaqB4XC4zx5jq6uaAR+uV0DZVd
	 u15aHws3RzXGJR/z28Bc/9RYbMFUpYEhN3qqZ08ip3/jCX7gTJ45fhXos+YBpl1Sis8b9
	 hmeVL2JP7ol9/nCSUGttFt/VdQ/tpGRzwreFhv6+IOkNJdKDWG3em+P2WVmPUOGDLsEu9
	 YdinN36v3cwz+rjy60R1Rz3y+uB2w7+PRynzr9AGebrtk1ijm+iWnKCYHwgm5wWLbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
	b=d1FpO4/BBerqQ/eCswP9kbuWOTrk3lQsoOUb5ZIrt9Mxl+pLgpVXtH/OOYxRLSZOVhBZ
	 K/P3J5RNrSWVvC7+qp3xczZ/x5czPF8ooHVoPgrZicWHs2GAIocFNhSiw6TcJBCtyo6F2
	 MODd3ikMTsOxGhQURFHVHN+ZLrh5sN65q9raf7k45WQA5GloMPp+h/R8NyAY/WkjORtRI
	 1IsZf6rZGFVWzIdnc1QbzAPOyGACVBKg0yhnHqSrds18iFLn1mG8/Ajbv2sNrRfJrS8di
	 HeyPkVeXGf0q0C+YfTZ4Qhh41boEfpNLAVNZE58VRgyz+PKP6lIJUJiODVYiobThMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpXaUjtQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43525606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43525606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpXaUjtQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV61I3464423
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=; b=Boh5QTz7RDwlFeLQ
	citeTzQDmInJakhaeyCJiMX/mPhyP5VfZXF23XtZhguELqmcf06/FwYK2yimAIRl
	433wFR6Q79r6aXvsEinv/zXDn8ro3iCjT4OKbz9AVopBl4IyxRQ2512TjgVMM95n
	nj+n1qh8tjC7FJGD7sevi3kFQkdHZV0pVCMfg2r6lBbli/e9GzgFdmqwvYh8pYBA
	dFEqwKLjqwfJTEBm7ThQ2UPlypM75xTKQgJmcsaYXfbg4qq3Ag4/tOtb1OzswwHq
	d0kTocXoRk0570RufCPG4h3TOW0gJxU0j5am9RjaJEvpNUw3eomlbLm5j8YcZK+Z
	Z9xfNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyga2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso7570571cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857381; x=1798462181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=YpXaUjtQ9KqZy6xYaAv0xRp35kpdlLBA/TiMyHPO818tsQ/o+eIn+CXWEbB//rAimR
         o0d7yMZ0hV7r6jo4RinVHtPaQu6UmWrSwOwXjzc5i/+WTSkVgciTrmpqDsYTIyzzbL/G
         cBU9ygYooy6cpqScp1imjaCcBvnYtE0ASF2grZf0ZDa4M/vvLYBndMdg9/bIEO94GzMV
         e3xzQmPyOKJeK71HyNHGOdbdrWzaZAplDjgyxXb4uBQuv5SuyChW6AhpBOmyYj5bS3U7
         g29UYslSKZ4Pm9HWclVt53SpSz4n13EsJRgTnTgbVdHBp5aEr3QaH1/f8I3AY8ZpoGcQ
         +BWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857381; x=1798462181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=TJyFjrHlGyG1gJhIHLj66mYybs4YPi6PxCa1rA747IaZDMbETHSJueNxLvUArQWOJh
         7saTC6/LV5cswXnTz5MelunTsKsF7auGnn6Uk2mOa5M4JefRThUlFK0o9KDJN1NWIp62
         hYlpD75N9I/oVV5Ww6Vn47a2N4oWxLqVcMqK1IZ/9n5AC7Kgqgsi8MoEqt67zNUuTWcE
         ngwlF6bo2MdLOliaaYMSolnec5o1b9+uL5O4iCtHTce1xDAGqE9zG405rxsYQT0Bxm7W
         /6rbRMBlGULMGk8HfBOYmd6FOuTUJeNakHgRb/+jDQgFiuhUO0F1PdHSAgoGt9AfZ4hC
         05YA==
X-Forwarded-Encrypted: i=1; AL+hErGtAFZcL/itdqlXyyqlYJbn1xs2ioAaj8w1DWxLXdiwkTyD5GzfZhEF7UQkkTfiW6fwpB1mIK3YRkqb6HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmRqFHR4gv/HR6rdIQS5ki7C4YWlb6S6w0v9MytozxrpaklK2Y
	x4L+pqEakk7sCEb5iCi4pGCxWYYBCUEmdnYI+v9rxpdj7/8m4lV7cp0740HKjjjuAIH4/WzEuKq
	pNoQdw+JVifN+Zy3VO5kVeQufuhXT44OHU5pdpeUmFJwJ8uZTQ5U+gdHBzWcRYxqocmM=
X-Gm-Gg: AZFdTZcUV66aWL28M+CQ6snxuLURMXXiluXX+0RQtPUnsTdj2R/pRqlhLLd9XO3AnfG
	R8PH6tyq5NDiuIiA5zHOAN41lgV1Bls6DNNP5WraSji7/K4pJuICWdZckXZCsn+6McMAw7v1nqU
	lBODgioam0DW49W19vsF7/HzJWlLEXg3B4eYmY3+KZOAVvs3Se88H1/kzxEP7qZTA9Baj6oob9Q
	ztq6Vfd1Be8Pd8ol7fFvo9twdY1lWLWObwA8Xh0dpORsKxS/vhzM6Ym3JjrfVyd5KoJwhTj0uo1
	GGE0DThtxH47JC+sZ5fpzTkvL3F1pWGUM/XEKcJf9O+EcFUihWsx5YmJNXQLk4hlCruN+4ENE4e
	7wgT9qn2W8ZPL617WYMP9ZNsB+xSdLkdH3GQoKgGhFeq/jLAXCqTHSIWcW/6Nzqv/Oe/MTexeVR
	wDCGXfgw==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038251cf.0.1797857380518;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038011cf.0.1797857380085;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm173538166b.14.2026.12.21.04.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:39 -0800 (PST)
Message-ID: <0802662c-92d2-46e7-b3ab-81a76d0479bf@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:37 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable Iris
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4woRmLPtkvLk
 BeWtjUnoNDp80ivXkT8Vw+EtAoiE0bPimHo1JkXdyLX0cP0JKP7V6h6SkuF0c4GjBjGdznVdF3n
 +7o3RYDUFAUVV7NJ/KywluR5KN9PWXQ=
X-Proofpoint-GUID: BQ_50pyDYLVUcAv26piS5sjeFvpGrNxj
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b292065 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=bsogVcIeFkDkBoqyzkYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0Qk95bCJrWE9
 XgqGsxmEKzJQJccCmfbmdV/Z7fWezuih4UAJQTrc6wznHwIKQYrbpcfqda/OfTVT6qirK78C2Xu
 /m44Vj5gwahK8Ng5KX5/cmuCzlSp132fQVfyLBHOp/TbratvQtfYrLxn5zR5JaNx2p1B+a83D46
 9hldYD6hMWuG+krmVJIDXFvjYK2d0fTCkGdWhMHhLYJe5DhlUYL+h7sz81xIHisQAByJ0lOMQqg
 7AzkrWwe+ymiiUF4Hkn6oEgic+lySXFqnUvncMbtN/giy+xXqRcAdRprK+kaU8uGtfo6FIXpnR+
 vLg+6r6bSlcyDDyjYe7yUNU+0aEgxgCtF0Bb5bgTWNssjo0s5ngp+I3dDCmC2TMr1yHa6vfw2LO
 +V1gKeF0iZ5fvdmZF6yux7pNeZUzUgUQtb7AvbW6w93vOusUvhjnav1sGBbZvl28fF9rWL1Pmzm
 S6tFUIPnLO/ogOEp0OQ==
X-Proofpoint-ORIG-GUID: BQ_50pyDYLVUcAv26piS5sjeFvpGrNxj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the Iris video codec and specify the Sony firmware image for
> the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
> at 0x9bb00000, so the SM8550 memory layout needs no changes.
> 
> OpenAI Codex helped port the DTS changes and draft this message.
> 
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
