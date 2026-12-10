Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871861;
	b=WrfExo46o/li1ZkM99hAqj+LVedYGLf7dEKxi8gPvne5e7cQHgnXP0YX6PYnSslDiJRa
	 x6kC8E1XzYaKuJUFDSlDdUuGbl+88AiidKdFh+j15o0dvYT1pfYE+K09dBz6xXanhP7nZ
	 aDKCUPHPtcvHIL8PdmraeOoiGf/vjcK3SAD1soHnpAB/YXUHAbMbeWr+snLExgedMko6u
	 KEHjvg6igqVcOlgEjsqu0Twyjb50M2DjD8958hct3inp23n51FBaGLszfOQT852rDgWHL
	 Mcbe7l+5DnoRs0ExPelT3wq/2C/kXVjuuePv9wN1tI9rb6W/ho6FCkq7D0vCUxtjEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
	b=oSo2rUVp11XcChDvz77XtfgBRpLkEh2vkTvvjuTeVfPleakjYzdzeB4POcY3ReL4bXHw
	 3hXF6lJssUp7qA8dcjfd3glekEsYZIWeTyEUk2ekPCio2fID25YrEaNbNQ4xj4gxKHCr/
	 /Ix51f3Q7bYZFVsTsOaGaE1uPDb+5uZyLw6KgFQgChbX8jsn8TPPpk4Nhaf7LSHalLiTS
	 SHNiFhvRXIAFURlpjYK346Xk2zsHN64pg8PYy4g4FJq/E9Gn/jTOIJpI1qA5EounzSvHS
	 GXcoOWCR8HaL2p2QDKpctirKG0lzd5+oUmClV0L5AnfaYaHl/eN5tH1njc9/3XNkgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDEA606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDEA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LBIt2708186
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KgjeEn27b6O
	NNPe818MzH8cdwHA3lIoxsAHIalsa4pE=; b=galtO61C8vLMXMgampHjtatnt7u
	WSaxwANPZ4LGxKs3U98lba52MltU2npWHxdDYH/ESksTc8YNopOdHXjHY8jVrhjT
	iX2qpM2Jjo9VZXUcER/N0kNRmLo+ozYgcVMTzjyWUP/YRhrAeLh8wezm2WHFImaw
	835vBNasHYZ371eblO2Mau1HVzav9csm5cpdxeChgYvkotTMXG4UkNWvTiIidJm+
	OUMsYsfJVm13tt7LMeumiNMKKF14H1erRvf8CmbwyKOvr/so4ofsmdWtBFpeEoqe
	X1puu0zk3IbaRo2hM+/hsKMdgOKDj0U/W5t1mqw27j2RfwAvvrZ5Pn7nYlg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bnwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so1976710c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871860; x=1797476660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=MgGDeK7loaZSvAqNn9rEqxzfhrnJlpLQ8XCdylRnKTpP1OZKbBY3ItZBuDNyaNlZau
         hsseTd/matjVEeRk2U3fnTvEjA367bUkISyDgUqdWxHQbaJzgH8IeeeNwVltT1oZjc2d
         FUscnaoIylt0N4hHzL1TQJ0pzb+rLs8soGxmDFDx3ZoelkL2htBJHoD2ZbEguEpdLmpr
         X2W98/bVFDn7Ar4z3pHy/cvgS7C/XZ/iB3na3t2eIHdpF9bQggHkxHwn2HWrYj6bgew8
         sykOjDzonbAqhtA/vo+zCnEZGwE7qBgdQgEpChk2CaddSCL+X3bjbUx/3ZWP7Re+S4zr
         JayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871860; x=1797476660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=IsJ/ozfl7mx+M2c4XGIDd9B9c/Fhb6aE+IYwAHqxtfVUWkGqo2pwedCRUCXNvkrZtZ
         6f3SLAQvQqmfecaUJgrhkxnqMJG/PEVYT6IHqwhtez1TdV3BDJqKlt4TBYrsJX74EYcj
         BObHgJKD+2FfVTbptgaGhv6uOkeAtl+ohKQt4XKdlKY0xATB1ntQcy6qGYqmkhgfcYtd
         S4tz4j/hJEyjhymjUCXTWz6cuu3pDqhz//78X7CMfyQEHn7UniH4pIFijjluBAGBvX+D
         eeB6vikWGdpxDg+gfl6LOPwY2cX1j7CG5brkNUTceBiC/lmOK0fo1d2zgREdg5ZbPmM9
         Pg6A==
X-Forwarded-Encrypted: i=1; AL+hErHEGvOx3TwfgdWIWonipqoohKT2y4LjUpDp29zsvE1gprI4PliUhUboZLUT8vxmj2NxJLNQBCqodkydLbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JYLp9eI/fZUkTWTzetVKgWqUTxzbdHxO6Jrn3wTQhE//eE1hv
	LHtoi8upolF8D/ln1Awz9v6znG3eE1eKwVA2O3tUMRy/2im6IhDxpZoK+mbm2hVH0qVHfc7Ekz+
	vNWCWBptnV8hJsJVqJtChdbCN++xp71KUwReSzYlPx2Wt962wsvB2i0mTSExbC0si/hI=
X-Gm-Gg: AZFdTZcuEHms7UVwvLYr3ZNwoEKCRIWuHSAUfT4W79MiPMXaRMDPkkpDfwjaAg2uHgM
	69EXA/fZr50V98vmfT3m1nACgTurnkc8q4LoVsYuy23r0ef2+2NO6Wt6492udLh+wL9yOYf6tmt
	hE1fUa9KHoYCZE9k/40Z8PwV6thPv5Q99j3CJJUCmR4PTDN4P8cgOToOjwcJmKGR5Fpx3kY8D8t
	yC19oQ+c98iRc7Nnq8zY+l2K1wCFvGLpgNsO5J+hCEoEqoplPKg0EtLAbv0iQF91Mz0r79qKUj/
	tuTbQHHM/vdBmX2MvkQwETcV/ZMhqR5uueXLczZGko+ExzY80ggtBQsU14gQ0947o+moHFCpUqa
	QOFfqHCqTXuwpunKOtelUmhbmolE3gpmwluMXCXKQZnG4ZZpPnQxBqQnuJHCgND9dqQwfK9lFTS
	xXVonl9JUIM644NZEiaWLYrPlHLCtdZRlk
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424080c88.29.1796871859825;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424058c88.29.1796871859243;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
Date: Thu, 10 Dec 2026 11:03:57 +0800
Message-ID: <20261210030358.754233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: a0FoqTu9X28D1wGlE9LgUUEXIXYtnE_J
X-Proofpoint-ORIG-GUID: a0FoqTu9X28D1wGlE9LgUUEXIXYtnE_J
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a16b4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=7hvOKoLgy14yJmyOurQA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX8k+enfGu8arf
 iJdwPQdd2Lqo53HcByHiz7gix3bJxua6xBBCD4k6275FyXpQwhqHQn8/NRRKqeYeVBHrzENBxt0
 Md49l39pCSHcmizNZMOWiorro9cmY1w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXyoBecJHyUcBf
 35RvOfMMTs0pTt06AqaGIBk26s2tNWEZpzhT8gi2YgOVOkiojugnAdhHrOZq8oxGqq0GSCM5shs
 m1iMvaEZuGvCg5luAh/UIeTGIPEMmRdlexr8DHAb3Clzy7vKF13x+tF2GG39OU3IU1rL6BWe8O8
 turIRXEzM2oWep5n3AAdgr4cYlJ3xFbbWQx6+iJs+C7EYipWLmxC01a7KkVi0lgF5PGm3g1HVZ0
 tFF95YmvwiDzKZ50a6yVS5E5ees6eKZcl0qggZm5ISp3yR6Z/POo1w+ArGS0sYJQhTk4myZ3UWA
 B/Ge5vTMTrFGAcvnTAShIEB0RD5qsG4qHTKdeNxBMtWTgsojG/ubQbxRT2UXQVspKUHT+DKJ3Tn
 ckPD4H3wBYmb4hHaLh1I5hlx3ivVr6Q57HM4ASi+Dd/5jWKsxtDxSxWOuYjPvcEd7Lxul1rFZJM
 w7Fp9Zc7HJxnCmw7hxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011

SoC ID 690 was added as SA8797P, but per Qualcomm chip info that ID
belongs to the QAM8797P/QAM8397P Snapdragon Ride module SKUs of the
Nord (NordAU) SoC. SA8797P itself is the default chip info variant of
the family with ID 648. As a result, boards with these modules report
a misleading "SA8797P" as machine in /sys/devices/soc0.

Correct QCOM_ID_SA8797P to 648 and add QCOM_ID_QAM8797P for 690. As
ID 690 is shared by both QAM8797P and QAM8397P, name it "QAM8x97P" to
cover both.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 3 ++-
 include/linux/soc/qcom/socinfo.h | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..37e6964639cf 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SA8797P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
@@ -565,7 +566,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(QCS8275) },
 	{ qcom_board_id(QCS9075) },
 	{ qcom_board_id(QCS615) },
-	{ qcom_board_id(SA8797P) },
+	{ qcom_board_id_named(QAM8797P, "QAM8x97P") },
 	{ qcom_board_id(SM8975) },
 	{ qcom_board_id(CQ7790M) },
 	{ qcom_board_id(CQ7790S) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..764eac66c74a 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SA8797P			648
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657
@@ -182,7 +183,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_QCS8275			675
 #define QCOM_ID_QCS9075			676
 #define QCOM_ID_QCS615			680
-#define QCOM_ID_SA8797P			690
+#define QCOM_ID_QAM8797P		690
 #define QCOM_ID_SM8975			707
 #define QCOM_ID_CQ7790M			731
 #define QCOM_ID_CQ7790S			732
-- 
2.43.0

