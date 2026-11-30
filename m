Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029301;
	b=GsC6fJX/9m7YKlRCy8QgY/D7KBi1pxi+27StsUu7SlqP5TxupdvErVYU7zwRh5/HFQa/
	 /myRGNF+Ohagwdso2St+AnSG1lK76j5HTzxNZTiTi8qttWYw5SHzL8dx05HOKSgmoblSN
	 aL6bsHZZWVxKjdmO57QgiCZ8p8d2rL4CrFNser7ElpH/wqkRsH02q01T5wrX5NBucGBsi
	 Q4K/NUpHehH+M+I6yUVRgqm5ZMstaJ/1FFrUsDenfKjGoCgyrcew/3avfyQCzH+WyEfdZ
	 pT4iHRiH7peHy6ub6p/Q703Ob2jR2khgJ4WDXERrvTNjtg9zDWsONdP17AlywKoyW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
	b=cGkEtOhi3dKt/0e74xRFyPKDSobbZrYZ6ReQfRTRW56vGTDi+jqsbMvEagadQ8iu8e3/
	 ONJ3zlfXfFdHPP9TgXZbL/R/B+8CMZuZfhRc8IXBYGzBhNgpIdly65SoWgy1ymBCt+uOs
	 kdkYHofdcSPJDScO6EfR4SCOPjLxn9MX3eT8FqkwuY40jPZ8+RERV5EwGCt+lYT9Q4BWV
	 ulR6oQNkviH1O8EgYkmGwNvLRZWQIG6yiws6tf0rnorU6rN8U5cgKWYvy6U4UuygtWMg2
	 ZoMbphJSQkKJRxiz44nM69B6miljOYk78jUKF53dTiO1+uM7WKyoPMwkOztyS6K6lLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E137606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E137606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GQMk3992482
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=; b=puxJ9W4n60+RmDp2
	RD97Ti/OZW0vFsizxgoPg4uSOqtH0fWiZJBa6fuT8mHocP0DExx37YLjA9K4BWU/
	u6moH+igRCWNJOhXanhv0S3X6ospNNBbzBqOAnb6vHP5oemsf/W9sMoktLxRHF47
	TV61Q92BLU8rHVGXfPNGOd2wn0cLt8LBzABkNWVhZkKxWDCG0zz/8JKPzjA+rXL9
	8vuyIrhB6VIGGBPiqdxcFKwkmoYzZIemMKXCsatrD3m9zQ2ahfy2A5ACbI426TiO
	DD8lLASyeEaQ32DWu6z2k/i8DXxIqZXrg1Mbmpctzt/Yt82WC3RtMm/KHgXFQsjy
	3N7tEA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s8wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so338893137.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029299; x=1796634099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=IqDOohlry1OFDf/ZqfdpPpShSQMzFaHiOzgyoe4pUR1aZAzRWna5jqzhfhrGbizN3R
         Sj+ySeDaaWVDkxsjljbymSA2Gb2ZaBqm/rR6ORX9aW/v9wT/C0NLmS5/jrIWQNmIRoW/
         /eEM53W0dlh5NR2/tp2npMM57RC351LK5lkfUT9txB8wCVc+SET/EHh/rzC6KapnqvVI
         CnGQdFM+F7Q0vCwh12+ZBXSDoZEG72gD2aJMwkYl1hFGNXlUgq3ZaABwK0rejEe7L3s+
         9KVSmPrfWikeQerXHdJlmsmjT2gAKuhbGH46FcAQEBx0dHHI71fHryrMWado1h98COAA
         MQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029299; x=1796634099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=KzUACis1JgN0IrEW+FiJaUZM15Y10keb3jbfi4SMVgg55yIuYsMAfeJqHIaesXOfcR
         K+vsnPGCV3viCxexHXab1xLqjk0xXzdLxKyINyNk9oKBqULkVpn4/Bhko/3skRnV7GQy
         MF04jTmWaAyfXyf/7Uorb2rVi+PwOhw8+15NkvFvWu2yKN8UR/gTYrlhyOGRJZwGp3qJ
         zLrxzYJkDn5spoBndtk1C6IdnwcHZEodYTe4Mh/jAvc8aUIsjb4JI9DknbQBjNuWQDJJ
         vBw3plEj74ozq/FaRczziQxTJ8xZ74l3OS5Q4JlXPrg91RXR6oneDtQYehVNWPXI9tRn
         0Lfw==
X-Forwarded-Encrypted: i=1; AL+hErE7ZOwuLzBNV3ZdQ39D09Uynn/p3rgC7TW5DYi15Ve7ulYfM+CTgESpi7vSC1DtuWqXAkNKi0caK5yz2XU=@vger.kernel.org
X-Gm-Message-State: APuU4Z91iW526cNF1Axm69gtpaJwDciuUAsHOQQoQ3qfAhmgoj+9TYfB
	6OSdMy5HAH9w8NB4NLojL1LZ7lO/4M9eUcNxuLAvh6qjk+VPaF9TjK5Tb12c4xvFrj1P92Z5dsY
	GQyTAXKZUsrmpzb1GYK7W0bg4SFWLypb5gzlLvXlORxvWgDufc88cM8Dly/kT4MwjuwA=
X-Gm-Gg: AZFdTZfZhys+lxErOKn7oizk5TblEVZD3P2zFKi8VWNl7m2HnnRiu3b47fqhxrKCQVk
	PJbdOM5rIb2Bh3XKTAkbf1eFiuvnHn5rQqPOghHp279TcCxUL590avkjdIZFGPbJggcZANyWqWW
	63FEBRLSpg4BbQi47bNrb28Z0o1sMpxIevQopM9BiBgUtBXPN7km4vaFh1bjHIgLy9YMAmFYmRU
	OvsZemAnx2JraLF1y8c68y4Y1cyxgsQHLyTlem6BZfo2mDYZ7NQBnncX5Mjf0XOjBzMvRlVezVx
	obDniDF18+WZ+Jjq66vyh+Nbsg/6fQnoE81Dc4NSxwRFYcnl0LInH+81L7v1C7CM/H8yXJG2LvU
	ublMPmyiSY1cZjBilWASrQnytm+BAm6N46gCcit6iwp3S9wjdRJeOR37ZsjvdWL3w3eGyMg4=
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966120e0c.5.1796029298771;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966081e0c.5.1796029298366;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1120806866b.62.2026.11.30.01.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:01:37 -0800 (PST)
Message-ID: <60784dc0-fbd5-4f76-8b6d-d80fe5bd1a9f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:01:34 +0100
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
Subject: Re: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, stable@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d3b74 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ijiOvS2nfZC2uq_SahAA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 648_TDaFOrOM2xlaSnvuD3jf9ZiqKJh3
X-Proofpoint-GUID: 648_TDaFOrOM2xlaSnvuD3jf9ZiqKJh3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX0Eg6lcvwXZXK
 RhtZdMh0bgQE/hu55Lx6Li+Wua+OBADoG8YM0c6s1I4qf+T4DJRwpx7mQPxPHh4PiS9lsBMrQWy
 ETSYpzcceApbaxX/eZN5RUkxm/8PFzdJEOFGZA9d4z84QbwYVGrYZkR7wXE4oXGTSdnVosF1MxX
 GgAV163sj5B9B1hf3cK8a5oaQ6PK8g/IO1lwkgNygJYouSp7yHX0p7wXB6gPKkQq6Qyc3fk+NtS
 /Ob4Y6kR+PVlGkwmXW+RqNDGdHLwKPmawNsQGlPE0itLZfSkIVicbqKT1vefrP0EiDx1rfDzAiE
 o9wDUWWhHBtz7WBTNM7xBVnmPyg6hG74u66c9mPv2OFhoc0rn/+pj6mjfIEJ9nFIa/ReH57L2Xo
 Ba2mDLitmJRDtFIVBqI1MIWQAvnMRnrAeUTcLjbvr97e2fJubI3kmIxcd8E+orpJIXqTntLfJg9
 SeM5xdhI5Kr1HTtfu+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXwRBlcFOJjdeN
 JND1hMKt8Q4qsoo1jLaFD+vEwtRmZim/v3R/BGXVOKMv47u7PhBRsWAHTSjhd1wyEfE/2QLfohM
 b2loZy/NMnUSCTluLZLfRAimiiQvqqc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS

6.12 is 2 years old by now, the driver might not have changed
much, but the kernel around it has. Please test against
linux-next/master

Konrad
