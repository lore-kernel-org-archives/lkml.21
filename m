Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116688;
	b=IcQIARdj0H4+IlxbzqmeknjT2CF2fWpM+7dLqRqoJguC6YyfZ9cXisWUXQVmLLE/Zk33
	 8+xRDnfwlu6B0l8HKY99nR71gCw/9O7Bk7NB4POhpe0UzTdxoOPKldICjgwiSW6HZx7nJ
	 cJLkwfAStRIM/xGOwu7YnsADNiJNuAIRdIGMGmhMzWYtXxcpGKePqUB4zVFZCb1vrkDPf
	 ZmK5jlZk+LRuvuEQzwxHoC1RD0Sv/qTc3saqKKqf7WJaaHelJptG6O9xpRIovZoFskhA7
	 lP0a8KLFm/+tjY3glTgaSh1VWb39FVJSwOJm6tcJVFNBQbW7J5FslhEDGhMAvuAUR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
	b=rY5lKvpDVZHLED71cgyoNgo1Csba40tTyR2qCbUWHJDpZFhTWsyzg8qv39d+wM6VgyjM
	 Sn1XxiL6wV3ZRuJ39zWPQQRPLeS/lEO4kxZvpztDhih5+1kCJ6rkqKeotX1nUwQgOxCG4
	 aBxArKE6SCW6EI02BZXzL5o6YQDJ2zCcYpCw2BKNelVIIJp2h3y3znfbA9odVokaodEQl
	 DW05feFSNPVje9PoGcJVmXBl7V1Qwy0HnEfrCaEAG2L91JYfZBY8hTJvf9uCBMq74K+8J
	 JeNSHhwtVYCsef6DDnuw2CWK7lpdgrabRcnoYHyhYailz1W2UvlMZegit1UtaY7UyVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2BD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157TJ13936118
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4
	LMFJSOO4=; b=B4CTNWkFyI6dM8LISduBdbTGlK1+YZ6ZhJTqig5eSK6a/1GChWq
	ApnY3D8cWTF6+w9bg97Qt2DaQJVqutij9rPiQ74c75EIO3zH/6bX+VxVQtcG1FH5
	C+Hq2d7oEcslIKetgzenTEK04Vx+OpJBQZgna5TgOPiA8ivtPvYiAKWEGjl2OKSd
	0Q8xzgd3R++i2SlOc5dPiOVCfLcIVohxrt1e4pyocWssGShwrcKdMOalGliyg+nS
	x5nM1ixeqjCOLjQH7KWZjwvSVnXNc7XOhLLOYLkVgw+lncrNkwfMTsk/Bx/tg0z/
	nCgbKxZwMPirvX9VCh1lab1KiE1DpcdNn1A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0yx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:18:07 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso2546652b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116687; x=1796721487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=DuRC9fJVLtXXxy1H6OsoHnRDDK4Pe/FigVHdkkLdcimcuSYU3I13N0zGuwPyNP99UZ
         3rok0pv3izzsHe+Gq+osKvnFTikwtVzFeTubfM3G693O+zX48/POg1NcWD4+sdMC/Dbk
         QEQKd6HtIVVPJpGTpD4B7rCti6vEZYWwtzddgUaQ3M46p6OvHNzVu9PNZj9tb1CfBm8D
         S6hGqWUk2P2mh8mNcnYnimeish8XuHjpWNIhBli8Bpvbanz4iWnb7Yes3VvaQplGVDN1
         kTDOSlf9C0XyL0TWZ9qlN3SL8iX98WMpBigOMO4EPDSp0QcDKyNBMzjoXlcNPF5xhQMN
         R5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116687; x=1796721487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=tD7oX4O+1twcSklKeBuQA09vJNoxebcetzDWNY+1LCWi9gVrP62LnVPw1TT3hWb3yA
         HBcJhobHcPSMO1mWp47Ou4RPfyFdlIV3lnXttAFVulFTOYpkppDgOJ9AS/8gsEcLUh8K
         VAL+DmISLpVrqZK91foWV7kTWy9WgNf6D629vpbb8tpRMop3i92zsVCIm4j5CBdAtcjw
         pfcCrHXNw2pHjt2iew2nuFdvN/7LQbwRW7Jb48qtN0FqN/w1CFImOhJEKN+GrAe21q3d
         +lr44Ga9KWPS4dsCTk+rEwwjULawjjo17ADV0LnoJ8ZIaiuo8ucT1bJrih29+54LxV1u
         nNEw==
X-Forwarded-Encrypted: i=1; AL+hErHaIL0A67fW4LXHn34sFXbmjBalDZEqqVyoNlPNiy6LZAoTzr0JjTMLqF6y4xs4USmQRjOaQuLVb2zOSzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3h9MRNtclq8qArADvn6VN3PxT+qUTrVAuTdHJg64uWEVuFj8U
	Un3K3SbJfjho2joVuZ2NMXlnjdG/9ixhxeBzK7yJHQV9UruC1mIbM3Zs1j8Nd69IJImikBw8WHK
	lklNE159anXnYgoNk6VI5dC7BKg/AMGtt2zhPd0bTsez025w1Q8gNoZsg3cw0W4G5nx0=
X-Gm-Gg: AZFdTZcBCTnDNQfP0p3iZBqGGDtjCKBRQiUyVn8Xw8KndAg9yRuyoDZTJa9EFSeT/oi
	Fr3H8i651Q2aYlqSb0lln1nJnB2zu/wL5EU7ua6ZY5SE7aAVm+uGzGlRS8SuePXIzo2XjAQPeqk
	KiwNNfE+Vgiqhky88y4MuNMzxzZ3LoX0qOnAjK/f1FtEhPJtPaU0zSsFeaFtJyIwX0nVaeNmVKK
	AHQj81ISfsxyCR1bjCXv+d5F61aHDXpoA57MKE3Z+zsXJo5XvXhCxJBG0pkgP/t9iJ0E8Qlugp8
	dbNXK8SPMevIqrk6XxMgGO72bpYYGNF1VHYhSrHrr7Ejnv1DjHJ7IMwmyZ1tUfEWSRFdO0EL36L
	uu25wT+7EfOH6C1kkSohKWuWk2y+a5mLy46IIW7I/3LdM6eSu0+8lxVudwWSHl0jPa/QskyEMxs
	Y1C6YkMbq48/6Z5Bk36I7BXT6/iYIJAmTu
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433268b3a.6.1796116686926;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433254b3a.6.1796116686518;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:24 +0800
Message-ID: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: i3YMbu3t1qiP-Dd1icjnDw33f9PYHjiz
X-Proofpoint-GUID: i3YMbu3t1qiP-Dd1icjnDw33f9PYHjiz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX5x5kzgFi7OmJ
 b1NRKNHv3ULdUurEGrTDvm5/cyTOm3LS3maOrNQXZGf8pAlJ+oXgqdR9UHPdNK6b1zSxHwkrR8o
 VYDrRtM2kKOZjoOyffHmjuo5KgtaITs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXwKDYHp0wxblF
 B0eGHMF+UeEusD5DoqbR9xRHxMIE6W9xdgD488hJ9rMqITWnBTtohrzvzzHOrLRcFikdROifcTv
 aovBZf/YX25QiYXiqDDZhwmxBlkm5otT9I9P1O9MHfgoGj8KyK37Dv1eqx5fbfC+xYt0X1MTtBz
 DZ694Fj3DNjuIQT2JAnF9dvqj6MlJXBACdV3Gft7SLmOhvcjjIoeKOLNUmMOIZvg0l4DAXLKGCU
 DmqpkIEJ0Yarrnlb8xHfDfoqYlbY3NBw1VnpqjYbZxS9Z4wiJsdSOYpqI9jUaVqo2O6FbLCFAzg
 PMe7PN76zrNSWeao2t9MC410TiTzVkEhXDDxcK1fZhhOfv0YbK0kDORA9qm2X2fGuboIOdZrige
 2mnPbr6yJB9g6r9nl1W7rHDL9Z83lHErDlVAg18OV0IIQWc9/0jmQHGyHKyvC4iIzXNqQJuOn0C
 v0N6rTPCKo3QF71PwMA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e90cf cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010036

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 4 files changed, 270 insertions(+)

-- 
2.43.0

