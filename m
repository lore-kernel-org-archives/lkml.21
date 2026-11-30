Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037316;
	b=gMJdfxfmWlmHr+dn+QD1iJmQu8jEo7WWiq4+gq3rAHvPevVykuVO9y8x5uie6meI8Ilo
	 HC55Fh+UfO8hfrRvHDfcR0pLQn0BICNm/J+6IHJgN9rizwCcMLnj6mbL71+3cdp5qXgd6
	 kEPdpDwY5W8RgX/iAcBi4/hf4uPSJggoCdL9Y9zZr06Zff7SFrt7Zt8qFCwQaYyv5pZeA
	 wRn1dHdeyFafRzvQPiozn7xUADDRMZTPZZ2n1R3bDpG9bW/ZF/zkZLonww9f4I87bGBxu
	 cuEGcB7VkQGwHfWZB8wX66FrLnW/Mqg4M3t4EmFJkYeNsQAlSVqEUPh/R+pcTVVSk0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
	b=sorGGa2p0aexkVQqOS6hOWTJ21kbQCKi3+y9QsqYyyLt3ZtIp3l4WGJjNEa3sF1xQDjJ
	 IcVdjORpS0h5acsfBvi0D5W0/ig7HDec1S+PvCLBZkKQT+dUl8aSpuR2eyLEKbldyv+Yi
	 ib+76kXo5RQfxHcgSWChkfim1b/pJUnf72Upcsl6oTOzAhCYSLLxR5wM3JK91Kbkxrp0V
	 Fah7CxGCxwIPm4mZ2mTR/F0g9WwNf/D7gAcrKL5iS9/6KZ5NniTH3DPimBvECCHmvLN2t
	 mrg36sc2xjUTCVYCo4HZfQhepsarNkH/Pe6D64USD3sn+ono5DfDSYvuDpa2upp6OFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B51F606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B51F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4hXE3431628
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=; b=XIbqvYX4T9ygyMye
	QKx/mrJoblTowJEgjIlU2DBauj/U70Q8K8hSvFUe1a5e+HEonCvqIPsO/exIz/tG
	1BdKSRhoLHZkMxZXm8W+OT4SolfyUBWNWSbQ2MSunkp2SaAyYCsY1RiyfHG7lGo9
	9dIBP7TuOV4U/9p6g85vtIfIIQQCMQostwSrE7iWC3eIRAIowupmtjvzuJVUJYfd
	r5LueCliry94O4lGY2IO2Xe0G4HAXVGHeqaR4tW3jCMwY6ggqMLdlg1xkS4AECgo
	WM8zYfxeoaTWPcAXKfVlLoeqhaBmBOTUmGWt0QclZbiFkPDo6bw4pQCqwNfYo0Bz
	smcqxw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyg19a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:15:15 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so342074137.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037314; x=1796642114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=WwqIqjcll7XGXZsk3U0YYoD3Au/3Y4PbqcMXHv6yNqnU0+iIwGyVkyiV2XPoIHN7wz
         j5nDdmO+VjWRFdPvQMLH3kyaAxJhvg+V5+GFl0S9IcV35yLARPj801Ax/MJFEv/LlbOO
         SLnOdpjfIa0HNPmGb52qwvNOy42dU48scF0F/A7VAOdk1KXG95TaNtGTmUj9xgP0nX7L
         3ShyMAnrhF5Yt4VB7r2ZSNDsasKv5QkMS5tuTzpaXRs0fDEzxGLoPA3Ca6umgLPQvigS
         p61KMv0+zsTdVMEWFB8JUS0fAVFQKlYJ97jCHBZKVRd+JxazD8ca3vjrvSAdoX9XS/jB
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037314; x=1796642114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=kZB0L8KTtsu1NKXV8N1J+rW6qm6ad7RUhUKz0dNNKzT4kGKi8Dk0fDsXest73qwyBb
         rKZI6em8ILbJNUX6fwvPj4v9ZzXjrdGLEm5L8yaqe7c7jvRj/U+QumERygVck5gha/CJ
         gE6EglsawEzS6FcI48Y5hR57NKlg01V3INmNIE5/MJLg7+Ykpl1jthlKj+2nI1Q7o4jG
         mpvEW21ACVakPDGT1t7AP525ATz4keoKtiPPvZlXoSGpxlOWQnBH2xQHHUDowqGDU/Yb
         rHukx0ieGBLzQEgFCidoS7f5YGILoDCrup36ito30kgrvVuyUJ8bxqNOsSXSOYV71Xit
         n7Ig==
X-Forwarded-Encrypted: i=1; AL+hErGwxUmyCLioTFqhRXUs60yh8P9RntTDtK9mvUvjhgGZU0ZWbXeDEI7jOGMfYzQjfVpvfEnzJWxKRhFValA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H3SI5IIVzkLqtjtHR8VrTk0zrJ5H2kmvGeIRkibQ25E7jxngh
	AmlaGD1geAHU/UEc2ZGEDDEbWlo+EIaQFqJMvL0z1fGsUtdAMbP/BZMAcUav+4d6cfmlXlWGU3m
	YYj4ImXw6XJvnOQL5+zkWbQQ2wWkO83bfx2XqLtlerZiaMDDeWIzzQ7Tw2qfdHir7r0s=
X-Gm-Gg: AZFdTZf5U9dIDL+2zDMAAgp4ZMdP2X3APJUXtrHhmyC9EBLoIzO+EFo0eWuEEyix0Kj
	FzE6zJZ449zGlNWC7hhXdyuZ1EImnBuZhy5UwEV3OLBWkofNuQ3MfoyvKsvxqy36nNhrXST+rTb
	8rWvt1VyA9gzGOGUNGZnqisHBc/iizI9cKNp3wsSOgoKSq6ivCdNkHsTxtAEUXsM1wR27l/mPV5
	hPgoXF4AQwdBPOdx3ErbotnIggME6rz5x1LLQsg57HbSp/yOOr1vTlsjOUkyq0ikK48hwQ14ntf
	GlflbjfMydHKQ4KFZCZtvKamCrhU3ZEMK35aaUe2kKpeoVYC2ZykrdyT0mvF62220PGgN+oDHHe
	kaw8yzCLrmJ0+Zuj77Btm2Qfr1cgg697Fm2JJ6zeZQhtXlVK1mQnhV0t3lRy4Gakg3Ed6m+8=
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982456e0c.1.1796037314246;
        Mon, 30 Nov 2026 03:15:14 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982439e0c.1.1796037313782;
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42easm1139115566b.60.2026.11.30.03.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Message-ID: <9b728dd9-d20d-47b2-bac8-491c90e1e8d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:15:10 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: Fix potential repeated removal of
 shared debugfs root
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX3QFbtVmZeakO
 2vQjV8X3URUeNAlDnJlrjnJasdUHcHLmVc3SNFLYNlZn4f+5FRwx6ppICNMcP3OEma/sYM0U+vu
 COxBjGduz07nvolxgaNFtanwU7ijiINEo6lO+hlgJBJh/yISicjqNEtxL4Dlzsv8pwlfD1dTiUn
 tK2viLb99ebzA6m2rMn9qLN7awDtU26OMn1+IhiNtBaCJvmoutaYlZSyrxErDLN17tSTGFtbs7u
 9qkduW7rUiLZKi3yTOBmRngRjKs44PIBQom1DwKbevf45lVXkak+3fM8o1BbwTGzOgnOBxR2XcJ
 g7Z6uMpp3C1BufXCTXBNby4lk8PVggcCpUtNRCMimGuhR405gWE2b+/CPmHkH4ey9nm8YhNQwY3
 7RupKqxuMitup/XU3uxIYuEiU6kK7ZThenAJeCAhTBSKRMBwQGWFWmocC2vGxMjTfK1ByB7jwkP
 8gBzcLbhXgnbOjV4AQA==
X-Proofpoint-ORIG-GUID: bwuOdF4mNdpSY9cd10ZCvmNnGlJM-wOS
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d5ac3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AFDIIiyOeM0HI59_YTIA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX6LnY72z5og3U
 KQW09C6huUJtzF7d3nkL+xWW7UWDGpIxBotoLY3dUxmw82aTMaiVmGRBYJpL4QIV9NZ73B8JABb
 4LaEu4W7m2mXWKYqBs8bACoMJ32A06s=
X-Proofpoint-GUID: bwuOdF4mNdpSY9cd10ZCvmNnGlJM-wOS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300043

On 11/20/26 6:35 PM, Guangshuo Li wrote:
> Each TSENS instance stores the same debugfs root and removes it during
> teardown. Removing one instance therefore removes the files of its
> peers, and subsequent removal operates on the same root again.
> 
> Own the root at driver initialization and exit. Each instance only
> removes its own directory, leaving the shared root to the driver.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7c938f4837ab ("drivers: thermal: tsens: Add debugfs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
