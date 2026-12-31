Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720819;
	b=27EuFh7PoGSB9qWAsIIBoiLkeB+SJnLA26G9PHOYyiwTHFLSU/x2hKCEwH47aOTpfNH9
	 bCALZExZdykQet9GBpJj8tzoR6fg5Yg+XR1HX2RpVkFWkIp/WDhPeHIPxWJz81RmsKM4M
	 ONlHqz1amRUHl0R2M9PbMmKo3auDXotX58xHgAneT1XVCJeZSIFGLvyZJfMNxTdwOKSOR
	 7wkOVe5IdY/pZ4ZGCEZxl5jjNdsPQRVkdYBI/7DCRCR/gkNi7YWH8/BiE4uhty+S+Yex0
	 SYrntJYorPC19bTwS9iEo7P67su42rkiJKqwewsRAaTDPJNvLqZV4Ibk2MOXeGO7t7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
	b=ULNbQzqjIAN5d2L7XN5kCws2GNvffsOrPiEDVRGZmbFMCu3aOaHUfthvyRNZSJh0LwY0
	 3ArM8RzQ2yWiAm9ZcCoeACxbFB/+v1eiUp3TeuxBFIYZwbvnEzUqG7RYSWG7oDdFRZM0X
	 5inTtI7XIlzhQHX+0vC7roX2TFJd00QhMepE8JE3AtMPkYfIqcrlBkTvBFWlviVlTRc83
	 osj27GArEsVXP/MWHMcJAzFcs/VUcbDUddFjZgB9tF/1kfTa/izOqt8pJh5vK/3P9+SVG
	 2J7zBevBz5LTVq3WHctf+ZAehPs2MmxmKoPc0Wj0fRVaEAunu3YcNyvydFMl55xwNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jP9WsA/p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75F5606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75F5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jP9WsA/p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBseV71082943
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=; b=YTL24Z+tJI00h/A1
	14dAzKgEf7QwuALB0y+oHAw6MkJDeyUYIa5AQpoXVOetqDvwO2LxIp3m65q6jmUu
	EuI727dZvrbCygIuIc2QPYSqx7X7xRp1sFC0PiWVsxvnpWAyEhdQkU168ymR79M3
	n63RXsZZ3DYmmEvXkPj6qOiXF/lYaOT1nH+lqbOaWD4s0HPav+NVnTsiyFtTkerp
	ze6oDsSO45jjF1dnWUoqDzTPHQkN7potoMI+inniPzHLk4iLEzm7mDfe2AHyi0ac
	n3hiJ6uyQkbxK+2BaTt6lm/F8Efs/lXChiEhJPi7HszaxXZHDTqEgXOd8Gv7BgK1
	tNXR6g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf02j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:40:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso8659179a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720817; x=1799325617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=jP9WsA/pc7zmuKEdnQsnwpZd7pBhReXFxUm+bwVobGgh4E9tjza7+6HpV+lKjmAUiz
         Eb//Ega0ECq6QBHeHEREfTKdRbMymx5bAzduZRSLjulTAu3CCrSAHSxSYBVrlWn2xESV
         IetDyJrplV6dROCmZILxp8NFNnhbI9uKdO9NtTzaMkzqjs9N1ZQvkp/hG8o9itXHiWlL
         7ntXpSYYBehC0yMX4dilBy6OTiDtZpYQDbNSzVosK6eJpbg6R6zxUcupCH3Mkb3X0BRO
         rBTJgIFln/cPEm7ust+CJ0zCup4keMogRbdrZsoMJPL6WazqRM9FwbURVf7V0HEEffNN
         IN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720817; x=1799325617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=z0O2flXnDOFJcTEnNTtm4NBindqCdySX2UblpNuFBt70Z7rmjKUEnwGWwNH9l/stbb
         CPC3Lr63ghW9ztZZvEqs6ko1hNlxpL3OJtnatRamm62L9D7kc2m9PzKMifQS7ATGmIJM
         u3s1z+iE9qBOsyj3g+rneQy/b0lhZnmniYDKJlOuQEYNNZbrPR9uMXjS0QFfGcKmBib4
         XIwqIi/d++XsqaOXqgmvVIRPP6eHJOFnsGVVn2bKXkxCskuXWpzDy/KuDFFnfddqo8H3
         lA4Sl4k2SgtUx8+L/rEKtByIJUM5EsRdxKmIjQL6KzZ38oLLmNzGP4KeR9uawUfHHSiQ
         ExRg==
X-Forwarded-Encrypted: i=1; AL+hErHhC3BlwFbZO1AkEv8uVx3b2osS9zkECWOTsdviNWyxmPxVTQtZueqNAF34Xq4pyIx8lh0f3ppq2DDaBsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE//ulLTpIVzW3168zqQ0DIfp0FJ3zEYqvmTyszFjgPx/wEl7AZ
	vCrChGgushvrLTpkNbvbErzITbFCoSFp/Tnkmn2Ladw0eNzOWmiYQTDDqyJ4CZ5+TDw4tIt5Wv6
	Fr6qVSn/22ai1LHn6NXJio+yvjvnudsKVcyJkpTYezap058pvrm8+KvIb+czL51IBqEc=
X-Gm-Gg: AZFdTZe76fCljlsTIBwZD8qQoh49+wo8z2BIs+PEOieJnKS/43msdzHb+Q6IXG1PBUY
	ZkIPJK9iOELdypaUCBCFWnFysPkPjwJY0zL2g8ySreoS6aIK5xuZeSsBjwl070VAftpszydMhSz
	za70anBFhUDjMdaf7wBnUYvNuNyJ5S6sXtHJtLJIR9G1Ju80fVJnbF/BnExfz1WFnWncGN5UzXf
	9kjqadrtijcbZ58OMf8Ck3UNR706alIG5L/9fcbW8fJlNNnAQ0PbERc8hBVQLiOxtX3P2nb1MM6
	gU+JGdijanoRyF9J/khHSpR7QnzYQhSr/Kyvh1Ss7uxEcaO+lsBUXIkhCCc1nk3Up4QXm3zAlQb
	5FXyBqDToLSk8V7rOFBX19Uu2eqT/ZaDWtwe6u4HriDLcgPLk5MTPn6ckJ/iFM2IJ0sJgmd9178
	cZNIpyYSfWvfc8oN/wGZBjGtxXp7YP/fOWmYwBrVQklZxQSnGEcYjaaJlcKGNCb430BfwEdg==
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392977a91.43.1798720816566;
        Thu, 31 Dec 2026 04:40:16 -0800 (PST)
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392960a91.43.1798720815955;
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm58170726a91.14.2026.12.31.04.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Message-ID: <dd093fbc-f307-484d-aded-93d0997c9d52@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:09:54 +0530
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
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
 <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: apEXSR9hKo_01mjmU14m_0-sodiOAL6n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX/gYlrbUQsVjd
 SgOtYdfTnt8C4Yk6seTGcoVNln7geZ6QrbJK/iPwxzaJXjuVR9auRP72Gz4Oz0pGcyLERbHhCzA
 wfstdWv5Bc0WZqGblw/albv4fp/Xfh+2UoB/RWrs22Iy6sXyJTngaIK3Uwhg4KIkhJY8cJmfHLq
 UiSykRqgN3YkXq3MtHt9YJ3q/HkyHfpmClyU+FbZYDajCsY5vKHAPwbBpVGXWl61Xb2ZQdfUtMe
 tF7TtyOVfwLSA9KPP2qXYJohVY9ILl60MMSoDsE1r3uepDB0Oqy/Kg+zPmcEIe1J920nuykqSz1
 NBA0kXBAMAQGj/n0hxwR0Duv06417eH0F4mhwc2aCiY+vLXXzpjLOYWTDNNB4QvlHoJLMwjBIu+
 KJIlCLdkZ08I66o7e0ZiFHC+l3yxcEFlpbdRVtDO8xs2FI+95hh7zFZc2DeyYWRoV8CzHrzYkvP
 z6V+uQFltqwQYHJSGRA==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b364d31 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=P-IC7800AAAA:8 a=h44Fa-ZMq6ln_qMONWQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: apEXSR9hKo_01mjmU14m_0-sodiOAL6n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX0WfsEjXPBbd+
 Boe7gct6jOViE20rNyMOXFRXbk7+KcBKz8If9VQ8oKSKOdZZ028XyBFqMyGcP4pfHMTF1nNJVht
 OzJcCT1qJbT/FpreZktkrrXd5tBaTfQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310050



On 12/31/2026 3:58 PM, Krzysztof Kozlowski wrote:
> A nit, subject: drop second/last, redundant "bindings". The
> "dt-bindings" prefix is already stating that these are bindings.
> See also:
> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23
> 
> This looks like a syscon, so why this can't go to standard syscon
> bindings?
> 
> But OTOH doorbell sounds like mailbox, not syscon.
> 

Thanks for the review.

Agreed, this is a one-bit-per-channel doorbell register,
same as the existing qcom,sdm845-apss-shared mailbox
family (qcom,apcs-kpss-global.yaml), not a generic syscon.

Best regards,
Ram Sargar

