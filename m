Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115756;
	b=WazXPgPJ5m0uulnrlaMelBPf8NbAz25h4C8rFX/fqe0HynuoeiSlTqZ20au11RzAlNuL
	 qTwI527V6QKYxr8qVr6j6xC4yzyXe1MnzsoOKlbWtVmRd+vtJuwoxkJZLzxhV8R/+co0i
	 pHnGINvjJXHl0UTVpB3PoCquNKWLBCUV0jVuJDbpTa2kErs7ziIwY42kwI88O8Jyd75Cr
	 iBbrDQOJgj0npZJPGk/e+Zr6mL1CuLAGNZFYYyBKoB5iNuUOBoF1LbmyoxRaNcyDRm6RO
	 p7shgsLnVPq4GR5wDEhCwrBoy1lcqRStMF8Un75fBJiipLQWIbOWBJVJm0SOF7uPlbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
	b=t3Iwcg3fMbv8/cV89joRbgXEmIq3mSndXgRwEUb7l3EdG79cHehROtdVhT1PwJugcwU3
	 F1ZGhF0Sr0Q5kYbPxTzQXpZHU8TMBKsR8dIIWIMkUTJutQ7aCdo00XobxOT3ES90CzXxY
	 guEdTUe7ZGAj9fVGPrr4jUzYdNFDL8cJ5sqL8bHa0qDzrboipZT/Vn+KGpLEWEu2AAjhN
	 m1hQh6bGrAV/EP316/ooKZqUPhiukIBsibfZmUcvfCtfdKZIRHdlnvVOPqdrFK/JsS3cP
	 4jOy/UNu/SuX7KPODP2RsKwuhvIaBLTlf6ihymTSFCItGjD6ONCaamVJ7Lex0Eg/xNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7356606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7356606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nYvF1232566
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodW
	NY6ihkbs=; b=MfasrCm4CPkLMGdHcyEUrVsocECkKGEV9cGL3lptfPt5FKnnGEf
	aYof7McbNuHcQsyGRDCwCqy397jGgJx5cfsvUEiSvnvUoA0Rc/U452eQBH1WnCP6
	QZlJLXbkCJaUFOTNlMDRfjpbk+x97RF2ZD6ilomLtFALt3voy416sS/ebNUgeCxw
	2m4vD2r7xbSDGiT7Ik2XydjB+9980XXXsc70m1Y5YwRf7CX2Amhs0sJQYZ55OF+y
	/mGNmC3J5WPNzBTEFU1R6O409uuyzYuM43DGkmOWmE/KJsfyIy67gEjivrh19SOA
	X/Ks35A6upiWlKedyEiL2TawHe7Vo4rSFSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadghp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:02:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so2684330a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115753; x=1796720553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=NIy7G+XSKqvK95uZhEGbS4Ay/fAMvJJgvQUvHMnWgftbgoGC9+JW75pWOY3+/vwcp+
         UZfLMN4KhCQG728RUHfbYCtOQiYdiWVLQNkSP0qJ6xLWTD0C7kYUEu6m/KfO5BAsO8T9
         xJNrYkUaKcwln1dxTc9o/sPg7aSgpWfafy2KJE8+e9LbXaOIji57JwCl2QVcA0pQB4Pm
         m5zIKGB9n0CVbzCbnkmtN7+B3GkJEeuk4Kp5gYOTBbKaFGeLC1q3gCoPQWBmlbGVct+c
         uGqOvo/4sMK3uW0AMawmQuH7x/zQW1KwPhPwdLnFfvRXmtJ65rMUwZMBCmO+Utgrr9Fo
         Xamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115753; x=1796720553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=2CGgUwlltEoPCmJ2Y2Sxb/ItLbKI0TIIxbmtCpwLrefumXgy2L5en/ncLmeoyaMl4R
         dq+fQI61EqOh/9yGMTgkZuv7Trs/lIgGKt6Ih+YJh6DU6zNONkMKDBGr3ff6Rqc07N30
         1i6CBQ1FWbsGkT6HlhUIiqAojdw3ChswCxrGTaeMjLPuiYDkOLiW79Sm+YmocdC62P8d
         RTwYQclrtJSRboU4YYh7s8TUfKJx4EcCa80HVXZi8wKu/mQhgZoIOH8eIVh1yOUO1Vx2
         00Q2sfFot4n02AnIF8aCOMjuIqy9NkWFtGX1hVH+qpGclevVjfapI2bHar2lzcpzt82G
         f3Pw==
X-Forwarded-Encrypted: i=1; AL+hErFHrTMW0onUityNnSzfpSb9FqhdDI+uFkCPJJV8dC4fxjUELFDNpciFTf5FIeKJ2K2f/IQE43cbptG4T7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IoFJ/3PMdGw7Dm466Bdjt56fRuxSXI3WBEjkxTZ/SwSxNhkRp
	gWkXzHLzuRMLWDzColK9GJi/eUK4+fdccmTvthjp0E/juTkvhMu1o/TCYt1AFr0yTsstsWok7Jr
	M2JKTtTXzW7uR/D612+CukIKpWSkXm2jJvGO7Vl5IRgF1OkDZMKbAqzWBqymPkz75MAw=
X-Gm-Gg: AZFdTZe2PVhbZbSQl5vQHE17tf61Wsihi/2fk2FGj/MjlQyXXqk5+KyuUArPK28rP7x
	8MlHqTGCCFlvhpCzv4lzweLlBuX/K1c/go+FA7oLCzG5rxZCkg+zDnohWHWFmCbgsrz4qLp1dv7
	hJku5cnCrNnjzkuI9KWI4uyo2AMChrAhxaeiwZiji7xHcodMSJY3cncx/u4LIDL+UNuXkVC3uv1
	k14vQhJK2JngRjiYNocMXkPPuPL2I0yDOmQl6wBXTYZ8GAf3XMXM8CzB+XBwAOa6rmZ8GpIlk5s
	iWhFUDDXcqXapRTxWQ57T21rYv1UcXEg0re1Iqi+lW81c9eTxnu/RymImzhdKRxgRb5nKm46uij
	eTZnLKXwuJNTqXIOhK67UWHeoJZs2gKjLAIWLpM6rE3VCMbaA7wngV7oBU/3qwkNSyzAE2obXGC
	HLZi41+tXfFhbOzFqJGbb3pca/ZA7YK6q3
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688545a91.20.1796115753277;
        Tue, 01 Dec 2026 01:02:33 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688523a91.20.1796115752825;
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d002a77sm19099763a12.16.2026.12.01.01.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
Date: Tue,  1 Dec 2026 17:02:19 +0800
Message-ID: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: FcAsu6Lchm6GRaPCUwzOO5vDEPnKicIk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX7BjIdElNFFMC
 gG7jJyV6TmagBmcazHhFC7ft9WJWCVk6hMEfevjOxfi0OHuwU3Ww9b1X9KYYIMTJ8cEVn2oYQ3O
 i877Jvgq7HONbjdMUr1K/AhtVbcZCj58a7QaTR6j6+SIqKU5xu+1dkJtyYWklJ3XHlKUitjj2Bf
 PIOsIwUwtegVGZdRsQJZU+3ALDOX34bU+dMH42sqf3+mpX0+SgGwBF60r1mUCqIz+UanwUUknnV
 3U9o11tlh6Ilcr6FT8UCh6wau3ldPBlQZtG0IFXPxEb3zG+tNnQofiemHtlZmaKgjJTPfHnYlUT
 k3KKhWUYt4Kh2/MXtPg4pngzXDBsiyAZk5UfHX+OdEpd+d1ZblFiY+cO3KRoy3S+BxqSMmtOdml
 Cj/zC9F/AgBFYy7LgZSNsNGD+TOY8kr76Ufm4wxUOteeI4lyINojphxEnr7Td9MFiKwhBO2vQcr
 +n5+gEmAYpsPfgC9aNA==
X-Proofpoint-ORIG-GUID: FcAsu6Lchm6GRaPCUwzOO5vDEPnKicIk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX/Pa8zA4jfMg5
 wlUunfnO0CwUJAn4qXE/vMblN4HEXoRwgvg2OlDiHOTCKiRzErS84MyVzhhRy0fY+sA6GA/Rsxk
 mSua4kyUIi1YUSmNgSpO8dIbM/9HXic=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e8d29 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=vKo5XRuFOrhUANs-OLgA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035

Nord has three ADSP instances. Add labels for adsp1 and adsp2.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6b6ad95d5cf4..6db0e95475db 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -33,6 +33,8 @@ properties:
   label:
     enum:
       - adsp
+      - adsp1
+      - adsp2
       - mdsp
       - sdsp
       - cdsp
-- 
2.43.0

