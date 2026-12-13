Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148528;
	b=Tojqb7tTcCEM1TWa0JMyrwN40PU9VLY37KFVbGGrA8KHQ9h+YG8tXQUGtGkeeptZtSd8
	 C49GuZGE7Uwio8qQ+g9onq8KegTI6PidWVW/4JB1TnBxo/hYYtAS/VCZ+PNAGZtkfFnvC
	 tst2Ha6rr62ncfupgdkPky7Q4hRssDj+jnRfIkbVPIB4DNyMCJPZubDqBp1CbztKq6XyB
	 3FZMieL++PBNwJPGviO68eboctICLFOvnEFd3Q91GfAFfS/Bw/s3yRDC5kQ/U1mzVIZWj
	 NwaKn/vZ1QBr8ubcTTa5y7XoPYADA+KHjYYXxQTKzEPKCUNQd59mZjI4kUBwFT0S1kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
	b=bxP4hAOylIntOZy87SqbAG/Jmn2DxWBweprRB2VxWZ2jA+p/rUUouM9xjqX6NfGag5Rj
	 VRz1R25WMFyEhmsxWNvW01vRVV6jA3yKWO228RiFWrolRmoNy40ma/Sdloo24XVVn1KkW
	 86tDbWfF5er2QIHc7j+vacPWymOCDq4u20WnC60cYjv7yvAiEGds7de32zTEZ9wIgYVht
	 w7UOJdthRYmfKR8JC+aniXgTBe6BIRFWJFvqGbSAWN6Qr80QcFmcWTUXSmPyOopBIqMxI
	 Unsx3atUoM0MdRms2tcOXxsexi1js7zhNq/eknivTrGZFF6IorgByieGEzP2zuvec8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QMJRST/S";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3D0606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3D0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMJRST/S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaadI4138333
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Pf7zCzNZ+mn
	SfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=; b=QMJRST/SfkoauqDAeBmkk33A1tu
	HSSjpu3mA8oRkm30f1yaGeiWO40XuT9WkdFZJSXmxa9LJRwLPBpcstKkxrtTlSJ/
	fRtDfKGwCQ1W+YapUoLVSam1wR+NKQsWUyx5B7bYgwZdTbkecp8UJpDeKncmI2Um
	PbUbh8Uq/HeXqkgbpmiT+DEBf2RsLb5hHvLG3cQoSdcOStmheZBHUW5/XT63kDRD
	D8fJUSNAiSvelIeGEl2RB+ydq3UvF1ck0FJAFZwaBS4aoqZJHK89dl5WyAs9Muf5
	VjpOotiij2tQiSloGlOeg0O+4bPHycNpW1NW1II+pka0jN00vx+iRLejHkg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj327u5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3187402eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148527; x=1797753327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=ZYJ4GxVX8WMNPeeLM+9y6j9LYjdr+z0eEfHF4xK9o6DP5+tJV1E6ptXHAJofX/igQq
         fUjPL7w0uYLH+hDjivqKNFtBNGN8wytAbThVyuR+fmGpqK8nW78gfvkAnHqV5TiTupid
         DzWYrvOECzraJ0+2t60n32Kr/+895ZRVVexx1pI4aWdnRl936cHu6K/E/9kypr5ckIXH
         i+sy7PjzoBvoU39xK72veI96jWKpEUCXxmCBOeBvvZ41K62sPs3uapT2iJuuapdYt0z6
         hBrgXlfFZWEcEFFCU2Sf5dVT2YewT5qq6tbBg2J3xNPV3W8qrhZSn0PY2/D6W0BNe4xy
         sU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148527; x=1797753327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=L4i9av5QyLVSH8jHy3qzd4296gVrwBK/5t+X7k8I2plp5Fw8DV3/yqoGLAQmG1W2+D
         VPB4Tsw6zVOR/0gL3LONYwT2try3YB2gx8PDUerbnCqMpvdbfDgNRVJ5/agR+5d+95E3
         eF4YS1V2N+JWaptr5QPm65ZOcoV0gQR/SfTw1SAq6tS2kT8kbUqXAL1p7yijmbSdYu1I
         qOQ30JNbaRabDVizBiNQNTrnAV2VTs57uGFKvLMKdrnNw3TvX0KABvkAckfnYSOic/jZ
         gXmDTrU02Vc2tPovH4X5JnMgXjSSqRdkv5WyxLXzJKkpphxzK65W4wGxeErrqe46nenE
         l7hw==
X-Forwarded-Encrypted: i=1; AL+hErGp3BakFbeZ/WafmWAIBOF9JAwxvpkCFwRUZcvVdnRlnie55TcGm1cvu5FZAc5/+fcEo2gx2Aa93oLfls4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGJsacT0j7zeUnyMhN0RRRVARImkXH29cavvthg9ywaG4LzLpi
	JpRltUH1vKYuQBOE5sssRytieZzQXLzOzH2lj+en9BUe8+k/rCXj/coEIrvldPuuWhcp2h2cDAs
	0gekkR4nzssIh4RYGwhXo+kVAR5CBFJYYckFsAKM6v6hF5QmPFuHWoXuMqZgyT6A53LU=
X-Gm-Gg: AZFdTZda7ihzK5h3GZqzeNEz2bvK4li/pY+xadbr+LrK/wM5t1DkTsyMApMPjtJwnyM
	ppWO/QGQL7PB750CtmS3pqQS5k1gUFX7PWuoM/lJ3fBjnrHEUwhnJG3sM5t35MsyKNggIlx+eIi
	AxogzgLH6igwlyCi2txiw7OhDImrwDSw1mAX97o0+nY8qhQnugueCcHMtJqbfe9HFPlNIJOMAg5
	o6gTnjzHkIQ5rmUO6yEHLTe4MRQXanbrilftsL3++1VOyrmm3iBgtxfG2ggeBpTa4IULHgXUL18
	OwGcppATnyLuOh5XWSns/kWy7WxrXo4iT5emRIXsANn5ehcnwuxvjJpKSBn9ocNXVuCyi7Q+pWL
	F9ee7Q6q9v2l2ELd+UA5HpdxkCt1St/pB8Wv+1/CBHXHFGYnPPNjjcwmENjmfWlsLDXX/UC9o3N
	1mWVS+nQbkSHu0w8RkZERuf5FXyT7LnkA3JlSjC1AEh4Q=
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968407eec.26.1797148526755;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968373eec.26.1797148526180;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:25 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:33 +0800
Message-ID: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: UqnQdxv_y1gTxADeUhyV7f5xgBe9uj6o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2Re/ghvJt7VX
 qFRMjGhbtStsDWy9ewi0XGPsTWNU0ar8no5ynJiTXInRC/QRbkMqZg1765e6e7MdWHpxIUlo0JD
 GVcBmtrglhUyBB1wk8mqsBhiTX+B830tvh+XDafoI0o6/NS6W9ZOmssy62jGybxL+YKyQQeaN8l
 ff/I70v2T1GLvoKgEzqkZvSTwu7T0u+sUwogSfF+XrvBRDt/z4Hcg0f3Ry1Ji0aA3OCHLnj0Hde
 Lawj7xh41imaW1+6qXm7WbDemXv8+MdKBQqWF68t61zoCSkt1CRLHjnkoH8RLeqhaB1cINDnpRx
 sFJBONn7CFd73ow0Qxb62grkvjg80AGDcM7Uzo+ycnr/BVhokuGNtLPDHzgRWtD/c3UTsU3HmpM
 YorLNFmFrbsUo2VTonA/X5hJefmcl8Y+PCzS83YJhzeWVBzzuRqZx6yCZTu++fZ1wTeP6pgS0tq
 HUIz1+MXox5zne4PCbw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e4f6f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5QTCfVU0W+x/
 6IEz6AuFtzlD10+LPQaLuZi3sidAdDhCvkIRamgQHN6JWWzgApr1b2tjbMFD9T1MGZ77RPU1tmu
 BQjfugLCkcg72MEb673CPVD30gI4jPc=
X-Proofpoint-ORIG-GUID: UqnQdxv_y1gTxADeUhyV7f5xgBe9uj6o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 7a2ca5698140..56c8a154fabe 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4917,33 +4917,33 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x11ab 0x0420>,
 							 <&apps_smmu 0x118b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x11ac 0x0420>,
 							 <&apps_smmu 0x118c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x11ad 0x0420>,
 							 <&apps_smmu 0x118d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x11ae 0x0420>,
 							 <&apps_smmu 0x118e 0x0420>;
 						dma-coherent;
-- 
2.43.0

