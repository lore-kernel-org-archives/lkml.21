Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709941;
	b=m1gWnAdgUlItBC5Sjxv5xG7hkU0K1QV8IAjXChoZkb8fbOX8U9/TGX6K1vP8yPbrmsHV
	 Et1NKy0Ykby426zrUleoDJ14n5YjIzva4zqLftMR+QwncqNaX6n8VLf5uGAQr6YW3NqVJ
	 /ZoZtH1kXgp33VUyzdaCaVDT4Fn9lIO8Q+hIzwZk9ilxy7xHfqt/s2L70dqoKjU+RoylD
	 HkpfObD9ohn9z8IxDqcItnnLFRte3h55xAok55kG7EEOP/4ZRarQeEjY/V0oRMHDhmh53
	 kSs3lhrLwyBADfuKySkZ+efjP/JwMOMBQlz0rVLVX4SJdOgFez9RDMJnQGvLwfwLU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
	b=n7PCBjYMKujuoQ4a31caJGiUEv6NAu9e+UTwwoUxa2CvY4q7ICQjrCPcXnTfXI8iyCzU
	 yMyfjI6nzOo7EQw4vyEKP+BsKmM6b/ZLRtA2PEcpOsUSkLSYL+P2ZFvH8/n7MVDV14Q+d
	 VIJQM/yOa5/Y440y50PZ8zophjHhOYqPVgTqe8Y0kuaQmvsyEsvz6W0y6Gcp316d1u2Lo
	 ZbsGgJke6aNaHfCsfyXkKSNryrULNw4D7FwV8Hpulr4v9vyNwwQgQq16CjbQSgGgd/VbZ
	 iPH6zWFpfer8M+rrwDjcK8WR2UeFghSlVi4x7JvUxDs1ZylmLwTOpJf9qZsdTx+bw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C69606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C69606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VmKC1763661
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=; b=f6r9FL60c7sZezua
	6ZwH1IzFlAYjuDdXF3qNazOAPLiKGP0rt5OHiZsCsjTDRfkmx1RnImn5Rh5f93Et
	j+KRdtAsr2xmvHiNokSTMK5R7mJip+WZ1nTST4BrriwNfrjfDQxrlCCq0Nem1hdq
	S6nxyVv9lW2dgDEWoy3dXXlofp2Hd/PekWyuyFgEiyYiaIuhxJ9BV3W+QVoi8DOr
	5qt7SkQX6WMymIzn/IddUErNpTF3X7Pg57E3gbfc5x0gYRTr+dCY5q60mvdnq5dO
	EwWzlzBK3ppHh5LUWFdCrNFM4I8Ys8ia9p2G8JcXq0HzQwyDBkxK/KyDdJSBiX6j
	Elwh7w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh472-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7c862f4e7so43339435ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709939; x=1799314739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=Km9SxJHvZ5BHlKyZRaOrRXR6Db7ONISERZ2BW9PpnVlHmKI3y2zXRyzcYyda0gypYo
         RWmcKOSY+hEdj1y0DWvG4PMgKjbTxuuHpTSJHYla+NAWk0F2Sb58IciL/7mtZnvO4Y9g
         7UQMayThFgnum6dKtg6P+fh986iOWKMvZ32+GRIOUoxjKjfsa1c6vSzuTCBpfYgjI7MG
         EU3MHUYPlRFWZCzDnXBHJ4w3eET69J57bmMYJyf/Sy+EHHJLJU/vY2j2zSDdt+8cyTaI
         QtnZKdV4KmlCMU8/71PhynVI1jz+e6mKTWB4PiV3QkOl0pVR/SRmtc+jg3S//EZDBTw4
         c3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709939; x=1799314739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=jxPmUy054YsKKt1jW+AXA56JYU2F2dGIV58FICYxvUkv5u6wUa9NhirLbCaXf+J4oJ
         9BnQwcAULjPeJCtKWbss5ffc559cwHzwDmtmtSm3jg9il6q3vohagChvjGFNZVHT2mmy
         hZ+5nVTgj8pkkbRKqTY85cdoBIeSO7D/GTXRO4mqciKd4bivkmoBlvh7vheYiZfH4+7n
         SJH23J6hTqItDFQvooqY02+MGZokgrOpI/PnGQo6QLV8d2dytjEL9KopQBYEMJaOcuMr
         xsA3bdnUzOm4g8Ca9I0IVi24SPYZwLoMrKkeSyiRhtyJdybMINc8a8eNk+g+kZA68F4F
         gqUA==
X-Forwarded-Encrypted: i=1; AL+hErGFJZfZWl73QA7LbgEsJ8Lkl4gQihDGOgU2ZbIq2Hzu6dM0w8C8DY9WI5IaktBGnuj0yNxLHKu1i1L3pGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2WJ87kFfsmKyPUODHwG7zLtBgxmPRzW9PvrqmlaSz6ZnkvTir
	NQRtjSUPgNuIE2vQ8kDYxWeshS8BFCwU892JJJ7sLxaj3lEDSL6HLU9Atc7qRa9bbWSumn3/vZ1
	Vnw+JVZBHIFrmY91IvFSJqGkK+80hWwFXNyrUYuQRbz0/YZFG/ln7M5JJlD7CppnLxlY=
X-Gm-Gg: AZFdTZdWKryYWZ1MEhhm6F/ZeiT4ZsN0k65OtJYI/5gw+67lPPAkb2AE38EbpihhVVX
	vuhI9I47c1/Vkr0GzQqhAFn/xIn3wkfYbI8kIy/PFL0jV8qB4+bfhd7r5C3T2zw0V5FAlnh9SJa
	ZNqu3RoOlAc4HGYIz0o/rOcFNFTDufADclNiMXD5An0vlmyGOQ2bDT+fqq9K841qlFko/1JUY7U
	CQ4OdS5J69Ij1yiSU3iPkqpJ8LIoSoSyVvLLtrwcyt2RIzqMR1cXYMeh3GYRsgNGg3kKBh58Uyp
	+tW4XATEDiRjB3U/pUwHdxE3IjxiRBsrt2Tc51faWjxDFc5jTosqFJVFjey4CWlB+OSX5p/wIzU
	w2a4/u/sM+cPE4rPmvw4OBqOuZW7oYUgZcEeeN8/yT+/9AQT0NR9f71BZjSFjfaJQkTTbaMUJCG
	f42sI=
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684488a91.8.1798709939097;
        Thu, 31 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684460a91.8.1798709938465;
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:38 +0530
Subject: [PATCH v3 08/10] iio: adc: qcom-spmi-adc5-gen3: Remove Gen3
 virtual channel macros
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
Message-Id: <20261231-pmic5_gen4_adc-v3-8-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=Jl2m+axQ4qeIr5QhuC3w+W2HyNEwsn/BIkkk/jEDfvk=;
 b=tpAOogm2Uf9hwfjBncqeuthMUI2YtWc9ZkKZ7vqR9CoQNQISmiPkTDvrINZZNHHZuRwSE4UqH
 3/sdlMS5tyGDL8/yfZFg6IsI0S+8ZxACovRcLX3cWqnmen1Sx4NyCgN
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: 90aaxnQ8_hYOcZa5kWiJ1nj0iD_2an8U
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3622b3 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=YNQv7Wq190UJ8kr6mkwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXzEQd2U91+Oc1
 u/6akZ823mzkSnqzjNhVMyj0sr9tSeNgF6ceqYzf6aVf8w3G5eT0rmAE3CDCh9OvQyuvJL5pyMp
 kAz3nD56eOEwlMbEXs0YM4MWGHO+Snk=
X-Proofpoint-ORIG-GUID: 90aaxnQ8_hYOcZa5kWiJ1nj0iD_2an8U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXwJRGNRuNBKZr
 tE/0HFUsRu113nTOAOHNjgxmLN3H0y716t5TmyrGvB+uTNMCeYYzbT1ZkjlBFbkddxgP84SntkA
 AlNERihymFKGXwT0VWYGmjxkM7ckBov/mip8FuCQPxlwd4tCDQM0oWYqdVp3Nt65ksoBfy+fnHt
 jg63dKNAzK+HYgSKFs2x9iMAjmwslBzq9ZhnY/nDbnVtei1jM4jAh76wywIVhH4asBm7xTzI7wo
 vGGaek1EjdJEtypGgKdR6MZx5H5SX4P/rIY72cX/O50wH7ZrfoE8TFMYTcOs5IHsdxKeiijBQkI
 unEjxSGw15pSAzBOcA69alUGCQDaEqosdLlUtaM61CWJioKVt7ITf8cwmpqEv1t5z/ukjqg7wMo
 MLUGMnXaNzn0seMjkCLi6HfZ8vZXtpknTWftlzdCN7ETAeJS8vwDM+3NOJpf8x19mpruhgO+Th0
 YWzLAKCli1Mpn6Cpbiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Now that the Gen3 virtual channel macros have been replaced with Gen4
macros in both main IIO ADC driver and auxiliary ADC_TM driver, remove
the Gen3 macros as they are no longer used.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index d3f37d41e03b..ecfc6784a45a 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -40,7 +40,6 @@
 #define ADC5_GEN3_CONV_ERR_CLR_REQ		BIT(0)
 
 #define ADC5_GEN3_SID				0x4f
-#define ADC5_GEN3_SID_MASK			GENMASK(3, 0)
 #define ADC5_GEN4_SID_MASK			GENMASK(4, 0)
 #define ADC5_GEN4_BUS_INDEX_MASK		GENMASK(6, 5)
 
@@ -78,10 +77,6 @@
 #define ADC5_GEN3_CONV_REQ			0xe5
 #define ADC5_GEN3_CONV_REQ_REQ			BIT(0)
 
-#define ADC5_GEN3_VIRTUAL_SID_MASK		GENMASK(15, 8)
-#define ADC5_GEN3_CHANNEL_MASK			GENMASK(7, 0)
-#define ADC5_GEN3_V_CHAN(x)		\
-	(FIELD_PREP(ADC5_GEN3_VIRTUAL_SID_MASK, (x).sid) | (x).channel)
 #define ADC5_GEN4_V_CHAN_BUS_INDEX_MASK		GENMASK(14, 13)
 #define ADC5_GEN4_V_CHAN_SID_MASK		GENMASK(12, 8)
 #define ADC5_GEN4_V_CHAN_CHANNEL_MASK		GENMASK(7, 0)

-- 
2.43.0

