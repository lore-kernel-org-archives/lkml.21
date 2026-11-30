Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038671;
	b=GE23d0sbeF8pq1wwZtOkgYiL13xqQQEiwrqFAX8UvSCszgIaHDObgdyiW6v8EaXiYDDV
	 sa74jBuOO9vzrZE0jALMn1LoFycbRJjmgjbSFm0UaK7TwQw0cklWdGFWmVb34delBw7Nw
	 hiMtuJJlmsBotyi2KDD+oxj3RuW4NjzTO4KQ1FZHjzBpHsbchAyUqmSj8ceO4ZnHUMx1C
	 WqJHf49C7KzfAwISfbbBAN/M6nplang/8w1uWNPLzcrlA9zIpuoPwXZm9IsS3EV67t2Wv
	 JMA9rEAn3HACAzIgkrg/HypLNnoiG0Dx5x27XwQk/RjibVCqAJswugH8H2uBVzkw0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
	b=K2jknkjVCjP6KEk1yHRZBWIPAtzjMf+tI+Bs7hq6aQIp4C1naI4aAVvzKGN17UiHvT2x
	 CHKeg/HRRtQGY2NEhAcAEZyyirV4AiXgeO40ZRRa+mD14yD2GwOx2V7MfY6t7aE399u8D
	 UC95xJDQv35t6gwPwH046xcUI70IEgDeCfwp5stMGopoY5od48SZ9A8nqj3jGyx6v6fm5
	 argYijHSmE7ymf2N1/AlhEvIOwKEESHk1J3y5BY4yGLX6q4n5pjIFvouz9wnAW3cIULUz
	 CneSMZl/f0g6Z+F3/WOFYVekRLcQiHIfljRoo6F/joqj/pf4qRWY5BbtE0Q8mzqM+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362D7606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V3Nx2004166
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=; b=a19+Rx8KRCnoZ5gQ
	6AHsOnhRi+0Az3e8/BmfXNv+lRAD8pT+pvX+W6MqgDNlAAly1eb8I9NHOf51koZl
	eJCOEknzIzKKkt+BoKLgpQLlp1OYciHp+fchvWSsoFmhsuUbSQXudIBjsGtDTbvq
	e6XiML+zz6gq4DfL8i7LsuRryKZ6KLddTph4oRWLdOi9HkUKtp513UFtBXcIjZHL
	LkkDcinbkBl7ZKH7VIeM/MPwy5yh+YrFwWVRxdryJkFdl3kz/a1cDPBgdUDkTihw
	xKwXz+TwI86T35Lt4v15vC6jLFyI9vP8v3hWs6UAvx59KE7SG3Yw+w+EqCSlcX5Q
	xQyCxA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h4v5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so93334585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038670; x=1796643470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=TPAVXBBGn457LKydbIs2E7jVY1boRRzrI+J4AFkCUAPc351OEm3tJBw9MI3VMusM1K
         yXecnyAAfF3Co9OPLVnjXEr5oufHusLI1ivBQVIwlu5ipl8BPsJ/YxsFu9w9X2zqgwCL
         bFh9ctf8/5mo1HXm5W9Ojp8jujvyzRPzyR8jX6uu4TLWhRkwqWJJclAM7zT3/57FZfxy
         eXdeoI9zlr3Qy/2MgIJIDmM+3j/up5QSxJSxOkdGbzVtRDMSPaSoTA9CFhlxHsZEbw6U
         PCxl1XRIp+U/Gz7ZXzkWyUFFBeTol4IgTvc0PzD5PqSHRfXTDNJPoIRRFzK/EVwGHfbI
         dzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038670; x=1796643470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=sLIIO1Gm4P4p4cre6SKegDy7sZjhHferGBwIuf/WtuuFumqoNcH5CIgXJy3yV51bU6
         tRKFreuLjowrymHV6UvfS4glgo4dXxQQ0ehWvKpVyJayc4PLqstmG+OEk1F551ejCair
         pIpkka54O2TsXNOBzTABNwSlhbZwDlN6CM7KVzsHxFux4twn86YDrUDuwTZkmV1hbBbp
         vWVXZkUcKoKpY+fAPSzw6SKnrFT37g8kzSe3hVD8QnoghzjxWFFHyENFmkBCZO2I6Zwd
         P7/yohJSfCoWYO/f0QKNHeLJlh3jpB0ziK8lfAdJU+yXB19xFerhIiwzEjgxRTHhZh31
         75lw==
X-Gm-Message-State: APuU4Z9Xq0kSaQJIb/g89wIEDO9N+xftvM7us7vNahzosj4k15wKTVrd
	osUCMMc59rRXdmhYk9nMBicaCamjOayR5e2o0CQbSk53bUygydJukl5XIYd6D3Gw5TDlFb0pkcP
	HDxbtFxNFbdCMApsZOix/vJSMxOpIO5D5gNsIIG7qzEwoE0eReg3dRae25wzC/ckre4Y=
X-Gm-Gg: AZFdTZelbbE1Rf1K+1jqOc70C5DjS+tQDRKlhHhyLm2CME7RBWxEf4ZsltZCPxy4MKe
	Lm3UR3VqSn/fPJ1k/dIPEbfrfpx0c2hOin+xDQ3asNwpBUQ1aMJJIR4vnxQlPq38xVbHmqNWEeO
	LTzAcvp/Ckz1nGW5HF7SdKFcL9LvP54jRBQ0ScJwnT6O05mGFqnGSnD6ZyGIY8H2yqt1VXWO1we
	FbQ9eBATRDFrBPUsuBZZqonBdeK8GdspJCgFOM52HdaAuomUubjhAG7A9kgRnblrD8KUsNTh95N
	1vvdenBdqMhjWdGtyjYG5cQ5FwtxjQK8eYU7Oj8Y29md498tXxGyGpMI6s6L67KPqAizLwfVpjD
	mbNyF3qPnjMsJLGSODMtbTfaV78vMyYGq+CimXBF7apFhrT84SDpYho8yFSuFfLpDITgHi7U=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521104785a.3.1796038669626;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521100685a.3.1796038669030;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm508622066b.14.2026.11.30.03.37.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:37:48 -0800 (PST)
Message-ID: <18365fe3-d442-43f4-847c-6b8a24ff1ebc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:37:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: lemans-draco-evk: Wire up CYPD6129
 USB Type-C ports
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261119181349.2017404-1-akash.kumar@oss.qualcomm.com>
 <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ljEX1wXO8Dai2e-C3aLXCAIxL6OpDosS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfXybrHPbktgYMp
 OxQ3D0YuuM6/zl6B7hCaWVgPIhmnOF844/2PQnxO9tzKFgW+dREtWoSpc98nXEuNsKJfzlm0roj
 RoXRByHSqI+9zIZyhxlxF4xcIdnwT+4=
X-Proofpoint-GUID: ljEX1wXO8Dai2e-C3aLXCAIxL6OpDosS
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d600e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AZDBgoECcVDTfTEhCL8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX18mQ3cCS2iTN
 u2H0G/ry67/e3mgXjgZG8mIlascHcUyE5zRbMB6te3PrIIcIZcioQXoZjWG+lxCkQ33BktI0u3T
 7RKTQP53XS7E8GH1B8JxTOJiPYUemHxP1/f374cDINo3Aa00UjlQze3cB5V1/e1vQ8lwCB9sgjB
 3C/mt1hi+uUhO3NcPVXcjJ39PEw0PLdfiULh20P5wKM0k1XX0pe7iuA5Nlgl6qDlcAryHOZpxqF
 OwjF60iUBLRFxOnPzYQoMDSfv+9pofFOCezgmjEWD5o19ZfUIltb5/SW+Uip3es6SSsh0j9eOwO
 mDbVllXXA9pANsnBUx+3mnaGd0f1zW5RKGIOaSfQsS3d3bMQFVeoiNSblS169HtzcCpt8hDfdcQ
 ZfNT//B/S9dQQQ4dGD45DQpOiNbz7oAjhbOoODLETO2vNq6YJgth6SF2zcB9zAw80cmoW7zrr/1
 N/bfy8tFmGnno/wbYkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add the CYPD6129 UCSI PD controller, reached through a PCA9546 I2C
> mux on i2c11, for the two USB Type-C connectors on the Draco EVK
> carrier board. Hook up its OF graph connectors to the usb_1 HS/SS
> endpoints to drive Type-C role switching and SuperSpeed/HS muxing.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

This patch depends on another patch which depends on another patch..

What are we supposed to do with it?

Konrad
