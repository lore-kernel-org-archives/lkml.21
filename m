Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805635;
	b=CzY2vyF5u/kJKPwVUqEW7xU6rCymTBRin7/jY2Vq2dTxvvGjDLPvgM1t+UVHoB2E5ItK
	 PjZ6sgiOVUbvzX+zF0l+81pq1sx+uSPQ/euZqNLn8D63NGv0p8c+ByvSKX2osjyw1Jkg7
	 GaxISvgDbq6BRLlaId4tDl9Jedq/h+rN6Z/rrbx32b80vG1cdj2s0BegWSQW56zTYRUGj
	 l4z4WOsD0qQN+BXqBzcCsphC3pE1EfpTNySgaqKB/i3O6LxdaGTuzHTJjxZyE/wrNge2C
	 S6VRkW+v8OFlXjcY8wzv2xpYblCqLi835uYaTsqQ5xN0f1hvjSMy5uZXrUCobhgcdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
	b=JUeG2ZvF36iXA2ReA5oweZ1c+b/CJKFIHrxJp0tkWI9Dhq0vEmbki3ff3oYZHdWrPY4F
	 ZAodgUjyoj7ujLPBPwfbdE83t+chAVT6Tegj25BUofMTqUg2k2hVJC0S8M8xS828AFnl3
	 RNBAri7nxt2gkypm8SlKiNV6L62RbzW8GWwTvEmXQUHJy09LNMieIOifrNQsypOQx8Gt2
	 uhSZKkv7gETzMe1p1NvPc1AO70ZYKtN4Q4LnpJWDzTN+kY2muMdzA21V3hU0y03AjBWc/
	 hkLvdjTD9eQBBsNrP4ctgDHFGA+r3a9DdSCnFZPc2US01Fd1CIHKN07B9Fn4IMxWV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C0A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aHSD1011826
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:40:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5+J9NyRBidYAzriZaP5HZL
	ScLAi8Ust+GKqXHJumuJQ=; b=gsks0mCmGaYZ8UUN65wJksWutFBx2f4ZAwJMpR
	Nj1PoRGf60/PjNQpep8Sk08700L/3rE4GywJ3hMW/9Y2wy8TaE1Nw5Hspl6BMmfL
	Lt+I5TmUQAKrNIdb9CSCuIx4qYp9GRBDPHmNqzOLrLFnrrBK+QQLC3lrWIV9Ds2t
	ZV4iOOx/PJ92n8kSd3DFO4P/nIzrcJ6qDvlnDUX5+YeMkLxKG3/bE8sh6QQYW/AV
	IJBGDCN4hThf3+5DqZHdBpdY7PtYVB+vGEZrsVgPczOZpa/HSU2DOQViPB3WPVAy
	zA46wJRQwBb53Kx9a4v08yPz2bpiR4DLBf1/ksNqv85xFKJA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresafsp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:40:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so4270295ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805633; x=1797410433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=GZBur+cwXyXWb6X3fD+W6lUWclWXNYK63uiIyEJIHD7rgPMG15KG4B9wp8jrPtpn8+
         xMxz1fa6Bj0j29TpPjGPzzU0DkYGa5mcfeKXPoaPKO/6llwao380n4Rt38CSEdXp9iWm
         ZhhK9TX9CauJ6j/dqT9pg6T5hWFOBMRr94t3e5t3EFxTFL/CsQgfRBluFcWY9M3nOi9E
         qaanAHyXcNIqIuSkpEYyFl2O/doX+6DQBQes40CnO1pFn+MR6WSwDQi5GklkCXydXmOW
         ZAm10L1YK3S+H3tOGUk1vbZWJkQ6tclcUlEH2zQC6NtnUvsPtIg+q0gKxebcgBMyKHfR
         yfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805633; x=1797410433;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=COGlmmYmjjgmenZnSTV5W/Ufe3JzBzX5+yTTJUgsHx492891isztxNFWxuLcYdJjBD
         Y99FrPgofpM/4h3zNd4wHdSJze0aMTcVXSimxAyjq1vkFPa5A2PUZDpnlG79wBRC2UFt
         QhOfbKNOMdD8C89pFniTj/coNHEWehsYmDESgDqjOZVy6cru0RRXE6HWhc+/8/mMHeDL
         sDR9cV4THrAWCddTO/qc6CMTj9auVfL0wDE54IJz0QeR4QpiRk8d/zWpQVVr+hTQNcpG
         R3V0ENWe3Yzv/+tDp4b4+PrzZkhXXvIzR4mC8ZJsIsgSvencjbdEkFEl8gScpLmu/o5x
         m3LA==
X-Forwarded-Encrypted: i=1; AL+hErHdRVYjoyxFY5BWwPdPKuJ147zjTL99Utb0BnFdzOhjXXmZdBIqwseM/rds+1xbU/TTeW8W7pyUsdXQQsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5XEbxld4Kp0XrR+FLo6PHCAPCxvq+RlxT/c4YaxF9D1/e6ZeJ
	4zsUNgpjYZQHCbYSMR/4sa4A+I0nJhO12KkiFOpMcwx4ANEEnX31iejOtYy5abKTiFuHL95ygFy
	SxejNZXcuiY6JsYzrQAmE/RFGBN1wb8VWsOHJNueuNFFFDi+WLxZqwYv22kdQY01tVbY=
X-Gm-Gg: AZFdTZePwo4ZpuQY1nQAK5ckwWyM1cjFmGyYLDzgiiLE7/FEfJaw2GJfSAZqfvwfvuf
	CmuZzVomjNUPesbM3PP8jX+uaQ61I97Vecnjxo+2SEoEO7nU5X75YiAuDby9Iv3skorZoYBNToE
	MT4EdWI4niYY8+vTXk6IvaxIwv5+wG2eUVV6dyVp33UEc1oDcwlfnllgGxlCSIG7gd/mri5wSpc
	SI+k+8JKr/Fa3jWPO9MUam8Ca8rDrGvebD1hLCSqMADvTWd6cq4mr/iBHTnDaF3T+MTfdoBMVq9
	T0cSP/4nVDxEXLOiCbfqQTENk6/eXEIS1pUWEh3NGAJvp1MIPA//OSCm2mlAKRk9hXBMsZwrDvz
	1WrLSv30NxHPe7ZwBvhmOCwuxDOjrpgkvQhvAhhf2qxbZWncKwcCNuC6FxVNFnySooOGlWlQ8gd
	AgEDZ5jYxI00MgXgySmqpZB6MlppvTEb2W
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917405ad.15.1796805633348;
        Wed, 09 Dec 2026 00:40:33 -0800 (PST)
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917275ad.15.1796805632892;
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v5 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Wed,  9 Dec 2026 16:40:13 +0800
Message-ID: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX+lO9eNKVFcXO
 9vAFhqAWpBUqKxWrrG2jtzTXSIgWpfXn1K6l9NKdRhaewDZq8tjENUZHYmIyFg1f5npRz25DQ4H
 kMVYGklZlhE2fx722lQIGyapCmghxcI=
X-Proofpoint-ORIG-GUID: R4L4Un3OydtWD5VRNE7B-2LhEciUdU3W
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191401 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX/R95OMy9u+Lb
 2KmO7HxkqNlSc8tOmLTC/pezkmgQFG2EJlIfTveAOmn42xJhZ8lkt4RBi6cip/jSktmEmenIbjH
 6lcNKu3nIc5jYZjMaFwNresk8k74j4CVRRC/10wFY5HzYNd/DzYrZ8RLskyj8oVr4CIdvIQ5phn
 P1rfgvO7YHkotezjThrLuelWLthACjq+/bei3pBFd2FsjBp9oJJyfBlUNHGzXC7FpV+l8708O/+
 rmT3lH9GF3hFcW/Uxpa2fbLqNJbuPYx3sJ4qTwrQn1cLz6rOSwAXdHwWFVlTqekhmeYXaHRaM9Z
 QIsULKmj+yVQJYoulc9gyLin4HqNgOyRktY5cPgfibZ0ecx/Xz9IxqUjeYOVrvHpc86WEGUhsxZ
 KEJtQfX4U5ncl+TAk0YSby2k3k/ZUuaQLFOsqr6wbDIaTlUoKdRiapJwOjH6jcnaTDN0sQTO6VC
 dWm2ootSAqcETHq0wAQ==
X-Proofpoint-GUID: R4L4Un3OydtWD5VRNE7B-2LhEciUdU3W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

