Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228714;
	b=bYQ7p8b3AhFyoPQHprKdh5bLpwJe0zuRKloa75hj1qJQ+ilx2aXMlfrn34AoLour4QTY
	 ohPTuRqrhiqehoNRlry2kNTbCuglsjhSXASJOLgqXgIFELsE45rH4PnxygtXrayyRBuhv
	 yZvEuIdLvrAdY8hE7i3MphWbEjITAar7eoCk3KwDeTqSQrDr996dewIKGOnXaeMhUOqgf
	 IP2i3uaMjA/CbyYJtamFekaVF+MhC+aRWsrP99QYGUJ4GU3Lbx1h5TVO5q32fNTxmd84Q
	 nV77X8VnRe9vMpUd1Z+i9141P/NWm36gkxXcgdLJ1WtSTRZvo8Cuo17IHAEBRlb857g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
	b=l5VJSkx0/zsLfHKwc8/A0wfFD0y/LQkpzLNS1L55FMNWXJc9lJHJuziQMQSL/O4+hsqw
	 MpdRZOgzYCh3Kqb+RzSywKgscIrxoXytCCCMOK5lMqf0i8V5HUVcpkdg5I0GVKUjoU2PZ
	 lbMhcZIbFBQQSn9quhF6RNDLjIkVbcw0mWs/wbu94XUnaU/iKU5ig3Mz6jmqRFGME0U5y
	 3qaojOV10doOR67wbGG/UVB80XckRJJxi/QsxhkMB6QcP2xuA4OWr0JnZZTJa4Xkp9Gyf
	 shT4gnmovLU5g4CnJ7/ZbzogGtBFUHQd8NtEUl8Lu1C+o1fmGBbXErfhGZ1/2EJgXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciQkhYil;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CAF606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciQkhYil
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQS56419127
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 16:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=; b=AKOJDTJ8/Tvy3R+L
	q3zdm4alq/wZ/j6zvFUF/NH5XfmsCEimZT8ik7+ueSRpqSLnub0QcJGJNsvOTC5l
	wAtouX1GdjUS/T4c2F7ug6+6UCsQyOPwpeyj8Wbg5QEemb3nHjEyOF2145lwoymt
	/Hl+KelckYY4gWN5/XHyjwWy9WUpDarLmIxye9Q8LUnWbaz5v26a7FSijqovvtw2
	0uZ3flOVL+byjlv8/EO22cc1jlf8ApKH7Lijo6A4Pv7rQVIT9pkJtg0oGatB9mtZ
	vKjz7umUmeoURme+xLEX/yKeBtxH5U9UisOtntSlQvhvU5Pkv2zzJmViUBsm1w6z
	VNPm6g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a19kx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:25:13 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0099faf4fso30923e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228712; x=1796833512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=ciQkhYilOJWc/hEksfsTcmqf9Q1XHtP3Q/1/X3akNndO0pPfjxw9JbObLrWYryhz4Z
         9SneUYrdFLk8lEppiit4wjrX03jNuro0Hd7Zm0JE4iPLDyw9lTq4y4b96B31SAZzLMtG
         leFsFZlf2TkuVWLm278pwdhzonSbFp/5W+qVFHU5eIuubixIEmdAE1Sae01KNmDk4ikX
         vYi8mSPMoyZ0t2xg2BZfgxuNxbxggxQF0Kii0E5JyzccJStx9RiQEM8A0bSC65wpFeb3
         rDxOzQEsQUMK/oaZiZ7URpmu4aruXKG85rPE7h6RTQ4eIqTU0mKTIgkMBSj7SxlU+Av+
         PtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228712; x=1796833512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=ev+KpjUWtqjGrKPWus+sbovM6UvZiSakNbISvLW7iYPRy594ZPP337eirWmL0aU83W
         4QnDTi2FKawv0vePUL10kmxIwWq+QZRJsgAuIurh4HNn0CM2VM5I8jIzM4TvinNfOHfh
         eJK3oEAWLT5vzpTZzuUvZej2+ITTyMayzUg6JUzhk7tq9kHe4DtLDrpjZ/lgIonzz06T
         J0jCmdgdUShpWBf75uOiRi7Dg/Sp5LY2bq3g/jNHbMNutTkVrU06MRTVRFEawXnetwkt
         PGyv6IaWpLzKm5cknuibeL/hhwKduEJdkBi9yeTA6IGwKTjXNePZ8Ucd25zKazkzMXYo
         EYzw==
X-Forwarded-Encrypted: i=1; AL+hErHNxjvlljgfkyuP+bqTpqBBLoovynst6f9GLVgQGpLntLyXjF32q4jPH6uDPa4+gt/S5/w6rtMZqLE6FXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yBz1r3bL/VjVR2PKMbD4+W/9dBJmylQX1yUtZ7iaQHsk2/S+Z
	SJfIKHz42DGSQC+Io6F88VERrJZuNq8PxpKvSTfG9PpOV927o7que0tWBglXIwYM37ZZ5jKHrZP
	iEMwiZnm6reah6QNK7C5aUWWAL7LYlYIDUhJWcdObo+15LbdJ8jWLbsPSU3HKJDClz4o=
X-Gm-Gg: AZFdTZePmFcUltXY/g5iYuvcpe0KdAOox8ZktMQHLHornAWIvFLiq0M5W37y7VUDfnw
	tlTtUAhZB7W8NPiaOfffz17uye3K1Yz0eo+gCPeo68WIRm/DPcIFVNbW0Pe6LQCvgayfevhpWq1
	CYHKedTyjhuY+iKSkQFuWIHtbcEJmfrK334cMKuTk78rd/9K+Hk4NjLwzl5QjKy7iCL0w29C3F1
	ueCF97h7STOLHO6ds0s7EqfUfR6OgY4vhkaJQGSUkRXKzBoHKafQAYJtYBJpd/JcPS+EC2syN7L
	crC4ITcExKGBgxZbqyO2+LmazetI1y4HqkQaw5oK4OSXgDrXKliBkELN2X563W3d0USc3QmMGD4
	nfvdBli+YhmWFrxHFSP7UywykfLZSm40Qy2EXIwo19C77fWJ/W5oQXWIolLXrJUGWGJky0g==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544091e0c.2.1796228712549;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544041e0c.2.1796228712110;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1358014866b.35.2026.12.02.08.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:25:11 -0800 (PST)
Message-ID: <1b0e5b60-7490-4118-88f4-acb1f7b65732@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:25:09 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: msm8916-samsung-j5: Add
 proximity sensor
To: Christoph Rudorff <chris@rudorff.com>, Linus Walleij <linusw@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
 <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RAxJJ_tF1sDdut7pBFaPphdsp6IOUvZP
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b104669 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=qfT2Yf8mAAAA:8 a=EUspDBNiAAAA:8 a=2qrD7GC35twE_FXrOnEA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=nKa2voRIl820JbUdVH2x:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX4iLLwZITFOUD
 gLdke22tTnfZaBv5pECPorXzYBCOukHq8ltnRmL5qmgdHgWyBK8l7gkKS22xya5eftFh04cJfqj
 4PGF/u6eRQgEdnXtgSWw4OVgpVgRlaKSqlKtfMBE0W+3WYxIR84Iecrok7FQNBZ1FGRMT2kMnI1
 1Ok2gZHTfzVYkzEtyy2hMn3FIDJVbVYgJhNLypcSA5dKXuGuSfv7LasOouEFbk0DntRsk1RFuaY
 sNPMkZBDhF/6wWEJmeuaF7pgs0bWr8X6dBTFsqtmysM2Zq3tf3WRkDKtWWjFJ+JZ9XiDDwfC313
 YIoi+BsxgLkxJiA7k09B+UjAKFchx7jh+W48mLmFCIebfmW3Zkkxokj/lbpkdWp1bF5+hhsH5pk
 rgH5f0aAZRZa3T3HZjpg+wzDO3Rz6aG/urZuyS4pwguB66TliGV9PgVtGxWzIZxPwhzJrAl70gH
 ZlcdglTmgSuCRe8s0sw==
X-Proofpoint-GUID: RAxJJ_tF1sDdut7pBFaPphdsp6IOUvZP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX/mdB3q7vQFHG
 r4jIkBjdnK9Vz6q4Vp58twL9oqxTKSktyeKb4kyHr2dDaXaqENM2+45NzurozIirvT3F9BN9gUU
 8MOWgW0YRSYaWeyeHbJTdIsr351QdjU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 10:33 AM, Christoph Rudorff wrote:
> J5 got a gp2ap002 sensor, add it and it's supplies to the device tree
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Christoph Rudorff <chris@rudorff.com>
> ---
> v4: moved declarations from j5-common to j5
> ---

Still doesn't quite answer if this sensor is used on more than
J5 specifically (and not on all the common variants) but someone
with those devices can always move this to common afterwards

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
