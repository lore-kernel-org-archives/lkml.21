Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423981;
	b=bWsYoJm10HLItcBh4PKfAXD7+qIl9IDPPgzer8eTxc+boboJv3VEHOiw5Hr7YJmd0fTJ
	 d+hE0fBk2IhxJzELzqmXmk6C1olZ26wY6UhF1dpMjq6CbbXfD4taSsMFVep2c4QhCVXgh
	 NfyHmy5iYfTF2L5Hxbt/79Z6LTMa2TraPQAjSEBTAyvLDUI+v8EI1BdJzOwUqg6ozXtaN
	 Qe+e+AwiMOGQFT3S7AJdhwIBMY8eixHhKso3e6xDHdXUl5VBg+5LaNeEd0ycAMeYfwJzf
	 21XIIMOnz8DKIpwwwGVpvN1+Y1C1ceBLBGZ7nB1RRZToRFUvWGiic7WW1zqfFoKRPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
	b=OBPelgntpmv0SUwj3/PJuBYZgBQEpZYK6iC+NbGqSMVnwGn6T+D19/F/et6TkQXgOGN5
	 rx6YVQR2p1gGudxIKFDqVWwcpv3V2WMNJIRorlISUlWKQbKx8oRJU3KOX85+rbVK8GI5V
	 e5RLYyT4bFbtBMchmaeCDSOGuPKE3DMPGU2NhlBPuYhi6j4C5yo4AJgWF2saTfORp9sAS
	 RUE8ZurU13Bczr83YYhEIRwMHgDhn2y4wwKq/NclcNafP1tCpDPldZKwzn8//65GgTNw0
	 7GpFik/Kn5F+iTdJSuPzAbMoDRn2gP0SZtMztCr7O7vpi+jOWF1hKVmBmrThKlQG11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0CC606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Nu1449747
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=; b=FFqVuLPvOxZSJQHe
	ww6YiXp1uR2hRHXkrM1nnUGybhYiTVoHgkdskH3mhep8S2FNpO1SBtWCRqMMeRDg
	fK0ZxWeuQ6A3ooO9Cf2A4RD9mdu706SOPVHkXz0hSQMKMvQ8NfQP/mNpk1IjZNCr
	/E6faInnHKtIV7lRuuZgQoyggeC07WgRb7ZPeM22b9PuLCsG02IK8KkcsIgLxBa9
	/o9R5NvQBuxaQfVOsWjgG8LD/92yXgn9KlnbS5yhEAJCcxGVAxd+aCaJw7txoFyF
	TRlVj7IyPwecydEhTXfhntq/lcoF6Z7F6gH574a7itw1NcjUWCvYbPDC/tvWSurX
	BePGJg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70avg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2605610a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423979; x=1798028779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=MMTVd8wXmKnlu+pJZuDVni4GwSExa4FyuGFuPNz+SQyBreD1NSWymz/yFhN8S6A8HS
         NIYSh4CPIVj4uP87W9lGSV8QJJ8Yt280ytyYObcbVGhSJjjHeGd6ppcAimbYzfp8CDy7
         EdhQVU1ZpdCE/Y9L1leIBmhd5mPOIR9OZB8bQ6gixOVzb1GmCAohhDzdwI/aJ3XHkjs0
         bze5t6Fp8nJvhzQbMPg1O2xYlK0ZxU7VDIZyh2C6Q5/R6zOwDB5vbUfi+YGrk58ymCr3
         i0+SsFFl70Ypu3BcEzlBKSuEH608tn70lZyV3iYKVt7TBEedMtr/8cF3kVXu/ISgV6JH
         hXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423979; x=1798028779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=AJRid49iP4S4wvGKABd8oOogjKTY3bA7rYcRkwKS/Nmgp/Fgno05gYfmmNDK20QyYu
         4w+t8wFvWHdt2S4+ZtneqW4+QwZhGK5+cAZ0aNJQ1gXbeOKUMT7s+iPwALLVFpwkC4Cq
         uNut1SHSrFjgenrxqyqaGvCZiD82JBfW5iSjennTtJNq9LyhuMrPFXGQkbbjQ/i1KL+a
         NlCUD+4GY6PtyfNNxobInKzAghBUr6N4jT5uQUQ0EFZlNgDPrZT5xrhg3yTYp5O6xyt3
         64jdDsD5ze/LUvIWvwp/wxrq+m2SefbGuY5AzqqZOxAypfUX4oT9pmSGL+se0l+HY1+j
         cSOA==
X-Forwarded-Encrypted: i=1; AL+hErFZBaswyCrNkdcdaUI72F2YR9LlvomDaB9kVuPC4Xcwnygmta0vo1Ojv81NoawtxZEmyVQyHRUE8DWiXEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkvz5Ya9Vi31Kwh2ahMrhuKALNBd3Zi0p3me1q6/UjVw6+8tSM
	u5eOIjD6C4mE8YS96RUa2GneQ34tP8jG3WMDMOP6g5NOpLV9fbOglPlj3CTKbqx/Gxgma58gjYK
	H8hCQdniHFl0SKwbgQxxgUxjMMgWrQeUXm3m2Pn57HwxjWbIp+jgv4TvG+7ghPP6uVvE=
X-Gm-Gg: AZFdTZcBbiaX5uxUS+uv6bsFUbXi+PWS7OA3Z+GyGcLOFV/7n3zMafVubkNG0g45FOc
	UrZ+ruUeu+fUUPjOB8vptqkgQ070A/TkwmbUmYTElEt4DoS4SLy1z1fcnghCzl5RP545673wJHH
	BbVJ6Mhn7mzJtjJg1GuYkveZn5sj+JKei7tKL2tmlpU7EkcFF86Wip6RMycf5qrYdM46MlwYsIf
	/4UczwBBpfGOR5mwH28TiYMIqdmzZSl6qZ4OK7A2FjnQsWbRLh1Pli5ZkxvvRbKSqhP/55q8mhO
	fBUBD8Z89VxrsGZQAfPvPOGkxsKaP56o027XmXjASQg2M+ULHJ/YVFjiRBeCgSDNN7peLAidEaZ
	D4JeriEk0r8KLqkYFUnCaw8bgJsjzjWISja/nmqwMut/bv1VZW94Y59q8H6jXfA+zvQUOo4CVu+
	eKPOgrbdz+1dH4evI=
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521519a91.44.1797423978818;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521492a91.44.1797423978322;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:17 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:40 +0530
Subject: [PATCH v3 05/10] arm64: defconfig: Enable Qualcomm TSC driver
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2ASsXjOQmb1t
 iLFNTbndUypOmEvb9L6fVjz5gp+hmkzTePmieRJLpjoKNS8NLmRGYm66UtkEJaTvw8Z0hTAnGvF
 cu/tF6EE2uNP+wqsRH7yYp4UhR8uz3Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX9JkT1nKGyy9F
 qxi/Xp4w6QbT8HiRVVnkjRUGypJTgs0VZW4Wv6osLhg1aq155+2O2uqNJFLZd1MLxmNaxQA8Ti7
 ZfZn9VQ98K+E6tOqb3pIHl0GHVukbAd+VMFiwO8FHzij29U07x0J9FgwSjRKAM1tOJZs72hjWvB
 XWF7j2wJsrfKh3KYa4+dBWxY8KebX7eFi3++IB71AzwMXduPDagzRMOpzITRSlQNrI2W7XDoWAn
 ExK9qQs3b/m1YbZNf4WH5k9VwcLAgVmJZf0n9K2X9MkeH/hBe4dCdwX/P3FjFi+/EbRwo6btw2N
 kUBCFetH5r3j2v3LlBlbMR1dXDbrdgLveKPXq78MrfrkXlqo2CA7zKfvJZeYeFKAM9g1JDADTcz
 Y2aT/JPFH5A31lfOx/A3vYhZynl1K21NsSCqDojMkObFb2lAzD6HFJFsTkkGrtTYHPVE7YKW/An
 ZZDf3syg2Mu5KEgvrPQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22836b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwNPhHur-d9dQeroUnUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Da7fWR3kO9zBG9ZqLRCNRFYcmmiBEQtl
X-Proofpoint-GUID: Da7fWR3kO9zBG9ZqLRCNRFYcmmiBEQtl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Enable PTP_QCOM_TSC as a module to support the Timestamp Counter (TSC)
synchronization functionality on Qualcomm Lemans, Monaco and QDU1000
platforms.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..28a9dfde1a68 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -691,6 +691,7 @@ CONFIG_SPI_SPIDEV=m
 CONFIG_SPMI=y
 CONFIG_SPMI_APPLE=m
 CONFIG_SPMI_MTK_PMIF=m
+CONFIG_PTP_QCOM_TSC=m
 CONFIG_PINCTRL_APPLE_GPIO=m
 CONFIG_PINCTRL_DA9062=m
 CONFIG_PINCTRL_MAX77620=y

-- 
2.34.1

