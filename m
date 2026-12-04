Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383892;
	b=LcugcIaOUid52koFTTxW/CH0njLlL0IJwZqougu+Ow9f+cUVWb1Uafhs7dG5Zfbr5YaP
	 ZLkFQlDNSgQuieGwZDRT656tiZtTraL9OBMO7tuU7CYaeh9c+v5cl5p6kAga+Y9/6eG7f
	 Q5SGaI8v7GxPuBFobSkd/dT/yg8XZy2WUJ4Pmg1JC5JrdFyeM+bP0ziNqGQ1OxaktVyLu
	 kc+2vvllUg+Ct1KuP+U+KLKlDN2bS3gTA+i6E/WdSuyjszWsg83LYkn8xuYusZ2pFMTA3
	 aCpqhw/ZShLF61x19qEIzeesjoykg8JiGKhcWXXsLiSiAC1piIe3D6P6b/d37DfQTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=hlst/pcgbttQ/X67q2GWKLml33NdlT0CAiyHcyUutBW1jC/xcseH5d5tlzVc8UoY31JZ
	 7/FYO6l5yGjJq/uuMHJ60vnetv9/sEkQ94UdoyCgETkjYEgdu2N80IwA7afgvmaIQXoJr
	 K/0p53Qusg5DAQ8bg35yku6JEV4npyTCQSeKMXvzW5rhMXeOPKS/zJcPyGelix+SDHxmU
	 sVV5KShmSpnuL95uUyeHM8FDYnvrvdFe3ru9Y1kRnT3LzoDc4iG5FmcAmLrAgbFBAHnN9
	 n8l4JhhAsS0JZfob28C+lnlxm04oS5wXZD4FAeeYjahcyqcV0NQJU3wfbSIsbpaXKEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OJXD/nsR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5C9606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5C9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJXD/nsR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIGFw2861815
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94967c6d4f4so83811885a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=OJXD/nsRcGdb/vmCprThfey6zzlZ3KXaeX1FAFYDjOWtph3jG1t7tyl5qV9tJFFrq4
         H1SlkYlhSoZEAv+uHI5HV4+nuoilteYDpNr5pUOYzwU95BCTT0iHvsaYG0g8tEKu2o+h
         VdqZTZFgU5IZEgYgS4wnDkxY0KT0/bCbmZXnWPpWNXTf/UcnCB+wkQ7yuoYBmwshIfvM
         w36UhdH/Dgi/DZt+Ba1M2iMc3qdVpWAHzCkHWLXsJctuxI5cdX2igJsW1aatiAf2pQXh
         PqhImfJvPYUxF7FNcVrgmKTwI8tBQLEDQtlGNEoGznvqSKE+8p4pR8VgLtXqzu7Ed0XY
         OopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=in6MsVGCXoCooWIuHg7peMhSa4TqvkCCDT9DnGNeJ6V589MlAZhj/J3rNvWDu5amxK
         TTj6aq+OcNmLpw1ZfDQ8aTm6oWwmirr8xXhfpX5nJnlwD3CMWZ8tT81RdbC6sD3NcbeY
         pXKjdh1ZTdCBYqi9VBcRgUkw1lp/G1dMbrGYJwovSVLHp6fR3LL1QLVd8+SPkx2P3wgh
         56DYcBzu3fzQFK3RP0YeEAgZR0skiWjODKEXcTTrdmHPUmmxeQnVytedXWuElcZ66oMe
         dgPsOyECdpvj8l+rVbdpbxGOXR7aQrwsSsrO3yx8neL5fBWqecd9UPfIERuzU29StLUY
         LLEw==
X-Forwarded-Encrypted: i=1; AL+hErHwfydOvsllSFdZrPYLhaTZzNl82SA0DwZNlwI1SsKUuPitr1S/L7wJM3+48IQy+WK28dIvG1qBdsEjdfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+twJ9LUGrR/1PQ6g/iv+PasYXejkYI3vxS7puQ85OeCCVK05Y7
	HsdhidUKdhcbNRmZ8Wujr+wYDR1/HNZejoUtRzA5PZLDloLLES/PFcGybXZTxWV/kg57m3cooz5
	LHRTQ9YpjTf1Wlpz44GTfDfga1GYWOdrT9hRX3usvI/HTj0KUlJ+jt4sxEVy3BrunXi8=
X-Gm-Gg: AZFdTZfCuroGq8GdWxOeAP/g1dppAGarieSJcu/AUwlfX3iOba599cz4g0kLDmB8z/H
	62iDUchKSo3iqVIMyZEgu736V2Sa5SyriXKRu/YKHQf2uwC/8biUgujMG3tCPuU8YbIhBdQ8m2u
	b5nm3flBbNR9gWka24w0RJ0hqRL/ge4ZZAw7x/U3I+m2zv7fbeXeoGZfiBLapQ+JPq64HrAz9TX
	luISGCfPrq+4jdnG6taXZpKWyHeTDCRZ76iv7bAM8yUmykF0m5BTqHIpDggc5PuYq3ImI07YBHQ
	OtR8UyQYvd3/uPCA8p2MLGDpaAoKrCkcYYasKff1caQL08n8ehlMJRlhEWTDg4LY1CLdIvvNAQE
	cORF4GhsFzaKOE/deJxwx2/frNcGHO5F336V29yyaYJh7OEGiJVhgsFkKvdkp1e1P
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236280285a.7.1796383890087;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX63mVJGZMog8j
 dUn2yFI+JmWoY6ib2aYHFgUPp1Kko7bOlCJ0f1cTXHl25U6KiteIMAPw3L5AqUoUMk65AqoHxIp
 GLwmKDuPHvA/uH6/hhEXY4Yz7KYuOZw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX56+TcwcY8/a6
 xsSFf89Z2HYcH0GxlrQrSJ+Nii1N5qDa7YRauxMqJqT82xNQtl/jVHLHTcWB3zVFzo/zpkhHpUo
 QaxCIrpWAaPqUM4LkdxG4dDzoFtC74ORkSVTM9gKYblCDAwhgsSt1e0Eh5ZQkjpgNfqPT7IOZn9
 6gu3DLU19k2Z8V9GIpplmlySMELAnIy1QIMXufEFzVmFot4H7eJP45X1pXhHoxDTD3yia9wppUy
 PR2/ZuNMgH1l7zxfrY4fxr7L0oEh8oT+CkF4PBmSyKMRw6i1jSV+uJ3jsw9A0W9fdSfj7onKw4Q
 7DFJqwbIyso8ejz191QmpBNJHlZRNFM7Ojy5Myzfn7Hy4FYvoZV8YSy0nqFuETivVvm1YbI2aNU
 hV3lCU/79vreQPJZL7dScLImb1SEbRIeTR/AsdQt3zGTgXGIy4PxV4WaRZEeEdjYcSf6sSIJSgG
 dkk8zdzaj8VT5cxF0bg==
X-Proofpoint-GUID: owmrSHlUPjJ4gUyXkEE9O7uG2sUBmfRc
X-Proofpoint-ORIG-GUID: owmrSHlUPjJ4gUyXkEE9O7uG2sUBmfRc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

