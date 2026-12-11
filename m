Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992609;
	b=aWCsZS7FLUGJxf5277xn1OX90V20KaMjGY1DaLEcXzySI8vM5Rcn8nzmFyFM6d9atfce
	 yS39kf2sYVncM6Fysaru3m3ae/53vwi8iYaS0qFY07XRSyn4OxRE+OB9rVRRLmVOt2+9i
	 lUa1QluJDWmCy1NCcS7cDNEQL/5beq5Gl8XeKle9XshcmBDzjfaYPyqMwX2JHnjPA2wgK
	 q3dHgDv9hJ0XU/hP85ZYRH+RuEU9SBBjMGWcBxB28JEoFMRbeGmY4kkPowW/cxzsbKyns
	 CB4m5yOmDtH6iOIFSR8ZlrCcc4E/WBDRx1dkjmGETu9iJenxtOVyzuXpy8K22LfFuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
	b=Dz1ReMXmTPrRXHRv3QBvrcNB2d2xpc148dGGtFfhV/e/Hg+n1+dJanTuLexbXYu4mcvq
	 /pfdLcYITGwPjTPavWiuOmxK4CYMIu0PE1ergf04LMrs4hSlrgS6VZPc+pErMC8XtP+gw
	 kSR+as551MoynLMK5Feqdm40J+yMmzzLLRSTEhW7Gq9zMp4HIUpLr+vRERFvJ43ZtJpTm
	 mj2UbkFhwKK3smW3YQ4ulnqOGKLN11kZamjSHqHQfujg4ROJzUppSyDnrjE6IFG6tfdBe
	 4aGXil1PdabCni+Mfcvkis7t95TsO9C3e/V/fWLL0rHHzqTxUSmGrWJ8JQWb0GVPL9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BCB60A3808
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BCB60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYBp2019707
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uabm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so13377755ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=gqwJsU4rXv3Mz5CqCeWUSGPxT4QdKmAySLw50d0oKet4fj7iqeOsXzoUJJLZ655xvM
         ULQ7qYRl7baTRjVnEKFMUnJNZEE2hCMgGUr1dZ+cC6YyOgn/WoU7S/3gJ3qwtnCUqdb1
         r9LuLDeLxIjwWjvUSbCGffGW5ll/TqLk2y8FvpG32okJb2h9yR7v9ylZKj9ONMmcoO7X
         dXVb1tFR4iCFzfc83dIsphHwZ5JOFtA18tg64HJl/2a4ZiZtn+0pyiLFLy5eP6GFJVk8
         TUS4zYbpyPlzOxZckH2bcpd7g1MIvoOzEnV7LITB8Zd8L4m6xvfI5hzWXSVC5bIT4PTl
         2U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=DYhwq5o27WDYVWUmwltiNmYcM+M0IZ6rJkQK1Jgw+kmxYR0bbMfBpLF7cDDtvHg74y
         M8W3FezUL07Pl0ZMCDKF2Q+kqMbZr9pXJcsmGvG3yQCsg45xQcSEY/xHB/5fXvP/PMKc
         /0WrKTU9LRs8UMKPkLE5QmTl+DS6bq+eIq0UiVEg+M/6V9aOSepHOeXgfnZPnqSMzS3X
         bOwRTklObhCdKDs5SRmAspEhlTkp/GWZfcQgYgx7U7JVUs24Dh5Dsb48UIZMKVQk0dWh
         AWfzwe9ZP2gGPHYrjEzs5P303kJihRtODYlUATxYjC9KXrvXoMS1MnNoovkE6Chsup9e
         vXLg==
X-Forwarded-Encrypted: i=1; AL+hErEPj4iwUfjtn+em66yWQai7yz5jpLwvfjh4A6wUW/+Bl+nhB+EdvvU5YbGHlRFiSS6KWkDkKRVg/+bBDOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiOKghI29ROXei78+59pTRCARz70camDgO0k0JwqdWnNhlZnDl
	89vu5BwJMObN5XHFlXtIsVARzfURyv1jTg+J12PlPdBQlm896GpgfVLgJDfStCZ1xBJ7hyjn8Jz
	EslAqcD2VZQp078l/KJtbvv4sXxy2CyBVjjh88Lq4SCClIi3xLNWc4Fj1J48D7Mey1dE=
X-Gm-Gg: AZFdTZdpS9209+2q0vNfR5LLsqxWpdM72WN8Q5BBc1W/efuoXX5hYYAJloBFthhBLpT
	0iBuJ46GC+bI/VLbmxWas323DYia+TrfGGhECzrc1i1RoS5aIY0wQAuNZahuxS7lOAWKKUDGODI
	vlh70+doYNUf/zKJyXc3qrsQN15UyFb4vEsnftTmpakVlETP8SBfhIF9aKFYd8+v8KTKqS9nsKM
	svx9nTbaFn6DbW3dkzB0Pb16DEize5okMzf9+EKGdrAPYRqd60dUxLpdyIvlCQSWODUhQCwn9Zf
	usj89ikStlB00F3PSNG8aOAOCAR5jlU5av2tWYsPfrpjs3i5oh6rv5UyglBSirKWMq1SLH04SUZ
	JjFyPugvTRmacgEtSH59KvSj4BmFAz3xTuBO2cUUHoOZLOzLCypBrBJQzvLSHeHKlqX7DjB2RQp
	JXYVKE
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959805ad.7.1796992605188;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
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
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5VCcMSG0C0xG
 90PgaQ2jibyKGritttx+0QFgC6AzAfdwjF0+iH64MHVBRAl0UhqD/ox4OBLOP38PmnquETKjZfG
 t5ljyTvyFgiE20sqPfZ5SSY7K7nWAI1glXTX/aDHk6K/Vqx+9Z126MOdp1XgAoWZ/pvcyj4HGYc
 GdMTyAXLaJNMo3ARwlLshjWK4NXOnUwCY5sHVprCUHGSBpPf/233QqFemsiPHrcyeCm0a45SIj7
 83Er6VSUmu7BhL5qXVxDRSB1Kl12PrUc/6SemyO2Dh7SAn5/lTVPXo7eio6Ic4Gr/Y+ybqPJQwe
 q9kN7Y8VTvx8hZVapqQqT0y1zXgVHtK/u1KFVMx65oy42nwEf0Vw336GI+kDEofQGgrosFeuFSu
 n5F2Xs63Z5WRyof3myRQZUTwIgQB6t2gEaDJSD6J7i9LK5fQDIdIawpe3pGdWKymA1V2/bx4rRK
 P04+VWG+vsrs19JHPCg==
X-Proofpoint-GUID: 1u9Ejkhf1BoJOJr_lxgL6XK0TUHdBLl0
X-Proofpoint-ORIG-GUID: 1u9Ejkhf1BoJOJr_lxgL6XK0TUHdBLl0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5v/lAD7OXcPB
 86zLNW7GCwIXPyBjTjyDX9xt/05jo2PgQRplMI2Us7dSKjsQdUXAsg+0yTPzgA2OiwimWQmnlLB
 KC4ScpevwLFXHGNxVyC8k4txDRGr7ZU=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1

