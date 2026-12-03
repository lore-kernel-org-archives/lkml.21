Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306491;
	b=ioZftRJFBoVQ3q3u3+J0halVMhHhCSQ6mv0RIK8EVuKoeI5PYBmsJ2jNDqNSze+zG+es
	 R4itL2EmFRaLxhpwJxSdXIM8W8lVE9TH1Cn/55nSH8T0fYGGDAsjMrFu9JZcxgnnSaJ+Q
	 Y2VOk4B8TYpwGi3ttBR5uTN8ppNVtwqB1kfxGVmAoD7p1eeNyHYaa6kw+6ULHjDecIkML
	 q/0EVpLwpba6mU6DP5qWTcxsPssW7iFoFeIZLSGPetKf2/pDaIdUwe/kmEksFUjtO99Qr
	 zAYpohT3noQ6atFl5O05jWRXWuM3m7NUAzYnqmEVp9mj9S3yGOqKDoDJF6HxRIYlWLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
	b=FDBMKk7bDHwcv6HnKe9J1vhDUvbMLl4m75LVyAG//TQLAYT19xtBDlqsDJmbDxpDIJnD
	 30oBpG46O/123nVhLM7MWTcYEMbeGDw8ddFUaujIJHSy30ok8NpCkmd4+aSwP3J9pKvMj
	 BQmYaft7XeiiI6TgQxpcJdLrXx0Uv3eZh/qH/hZ0O0gubF8FQm+rL62KVCpfRBUjKqOog
	 L4V/zemOvmKTQ9FG3LrkTwgkPhP6f2CBIiGRQQnk/Fun24wQtEGWDsjOPlLwxu/Kzb7ve
	 dsQMqkuoi1Y91qr/Nd/U5fJRrX3+bUvaZlkwbs0faOqdPJ9lbvmaSTAqYPHPohTTqWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFADg6YD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98818606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98818606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFADg6YD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmX39679063
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=; b=Gbv1vSTIbuw8qbzk
	K2tLwHJGm0PiyBKp2gTl73fqrbWULSxVQ7vmytRrT4GUOdcKJVY4Shck3kAuwdjQ
	PEq7Oz8b3r+LsE+mUNjH8bUZd1TAhnfPbA7DbBdZ4paYtKEOQeFCmqVa7L/NBVIQ
	v8pyXjh75R/gjpBwFdzj63qFvR7Nxjym+P9jSUHom8Oeo2d1MCJjCC9CvRIMwKkk
	/5Dtd06n9/bC27sD/LYALs4ZghUxAmicYFCktPcOTlYjD4C8abt6KlyfxQBM9QtW
	vvKltzo4wc1VEnknFuJRh178Ybr4lNGWTqNDYAakc7CXR9p0oRP+NNDfBGODRd15
	sI0QfQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrxk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:01:28 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c97957d83bso582458e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306488; x=1796911288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=bFADg6YDsgYmnQrva0R/T7h5cR44ziQvvMLO/gsAS3+oAYyzwHEvWfPQhVjJN5+CdI
         b172KuGF2kzVvcs8BuI+PXZWngvaxNdefnIS35MGSx5+t+xsXbqUGzDf9VAwvUHUo9Kb
         Irny325fCB/h6mam8OmXHZNqO3qEAfTr5T3+gCUuA2PFD7d27KaymtJ3GngGVr7PmEJ/
         7vqY5dwPljN5/cpNr6y4C2n0z81icOvE+QL55+xAWgnH5K0J57uac4J8UCC6MkwH4yeN
         JLIzTYp488sDxa/cHJasqgKtjcSg/kPbZrGYWhPvkQASHfDSC+gqSrRsg4DFNtxYnfi6
         5FsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306488; x=1796911288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=Xleul0fsvllGItg6PZUAQnrWYl5LjEWBbAiQ3ZOlvyLAUv+Rd2c5bKgNHrFqJlVC5P
         8LLkNBlKdeMzdKRrKtkVcb0QBzGS5GLnTQ2W43qGP6I+EvLEeXugX1PcxgtclIBcu6zl
         BWBLrUkunFwUqyigKDJDzmtcu6HdsyFqRTOBq4m2q5dtvk9wNZnLCx02rRDkTe1UmN2u
         xkMRfm4msdnFd/u3F2HpsF0BG5yB6dcXbMym5cLH82CFgfOoRLskPTbnpi/lQoZCoIt9
         YgB1PgyaihVnbBAwn31ixuUBbPI7ehSzBjNox7xjyE8MSL6jPLYb5jv0ctNjeo5aaTp5
         hPKw==
X-Forwarded-Encrypted: i=1; AL+hErHQyVHfOIWGjYNFHU5X0OUo/wdzGzAmtsle7l7q2MnbjS1vrABDFoz2LZ6TnQModl6GLDZlq3gEVDWJfJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3BtzxxTY1AtPNeIozstofyTz3lR+57xEaqTaA+0tKSwtgRHkQ
	wHAMKVnZkgzfgOAAfdHyjVkpkfsmA5S2i+RYUC1gC7gFfftlyiEzUwpS1+fPH+r4aeJzBDRflvq
	MhaOe4DGqBsrx9jEv2XCp/y+H2o4+JDhMq7HXrd6xJMJd9UXetLydbq15HfCKhlDog8Y=
X-Gm-Gg: AZFdTZfWjfxa1KTpdOwPtobB0k1IcBB9j+quUkWHoD8iu3LoNLTmkFsR4f3yyrYEhbz
	0U3ueOR68yK8IdA7qWcskAycnrWjok/63TdXZK7oOwHnCz28LHL8Yo+ahAXFFW2rN8HnaRIxyyK
	sW4XgbbcO/5tgMNLsHYZ7edg3P0dlGM/irIytK3iPnBoWOBbrH1lecPsnid85lUK+NjrCZnGtXk
	bTE9HpnDNhWIqqt6NSFBzSEZtdR4ACmGAOeyclycsIPSNLSQuhuJ9YaV2mbQ+FRqLJXiLKfTPWA
	dDlGdnT3LtF8L4iKBUi/hAm93dUW6Fa+x7fDDZsDJxgjYLxM4RWnHYo8fUmgIB+Fvx1/JiK4Iu1
	70+e2usxgarcvhgJIAIcdi7lj+i6QxCZAPV4w2YN7Bra5JMjNc1hDwrD12+kgVx97fbWefg==
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044354e0c.4.1796306487759;
        Thu, 03 Dec 2026 06:01:27 -0800 (PST)
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044060e0c.4.1796306485770;
        Thu, 03 Dec 2026 06:01:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1455528566b.42.2026.12.03.06.01.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:01:24 -0800 (PST)
Message-ID: <8c669378-4e3b-47dd-bcf5-131c919073c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:23 +0100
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
Subject: Re: [PATCH v9 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CKi2-RGYNljBwtXokTST8mS-wGg_goYs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX0EunAnh2ZW5N
 CLTbvHjK2e552ZwczicR+5T3BO1htAsFkaQae+q8oChRio15ZtR17X67lLOidhTuO9Pd8GdXos+
 ZBkEIoektAetswieAUjdFn7Sfo1EG9M=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117638 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DJU33EJn8T1rwcb3WisA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/qEOt28yXYF8
 8kxtrYQip+MQcbAzOCeaBhIbWzYB6OoUUQTGcY1cYmEbfJ02sWyWFXELBU8A0N8ILSkYAZYOTyX
 188JoxZCvKoS99wTARw7BC6KK6hpy1FHkVyMEfnPtHgQac+gqniCGszXpqEY9VY5aGBoR4q76Xi
 Dz39+UaQGUMwkkCNfNS568CVYZ//RP6jmmXD/xoMZr+RAjiIZjkpZ/saGF0MneJF9+p8w0erIWp
 YRt9X7FQn+NVdLfoYxKTPuSOQPC+lIdnUA1gx4S5G8yHnuu7UMBFOy/fQHHt0lQIDWVr/csiRkC
 kqhiPqFjbq8X0IIwrK5mfczlpxRQrL1iNIlR6lHrk3pYN/FVxICR1tJlQ7XKL8Dushx3oeQhMIw
 CiNeJQ/PnTLzwPckG+xMPmzKJMDPH4uDIHvy3Hi8QAR60sowlYZCX4IdldM9/g25yRyXsnwSLHG
 69DcsyGe/b1SBs/C4dg==
X-Proofpoint-GUID: CKi2-RGYNljBwtXokTST8mS-wGg_goYs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
