Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835550;
	b=ZDzKRLiIeuMpuH62a49QsZEeJfxjT7hL5xYS1nMNV0ljWO8VhwfziL+DNOF5QsPUYtX/
	 C/mNKWz2pXd7F4/3TcJ84Cj58N6uB7pKQTh27SbdH2RDWwbmUc/lkFfRAXMbR1RP1sjy7
	 rfs/UwJImbrqLRiAn3Vpjsa8N74TzC2DpV0p/BA5o6pv6d6qD+G00qEmc6SntHrwUScpt
	 Avf1kyN6hNDtNxfWA6KRyk7Lbe9ZfGNFVQkw+NH+YD6gwylOx9rIlR9jL00e6AISAn5Un
	 ohLN0UcLQobO2I4puDeuooMngSq56vh7vbsGHoZXHn3/rBdE0y7R0IJTIwJcZMkRwDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
	b=PgdWsdKBY0COk9CBGv6r5BirzL9SzlUwYxbM41SLp/S5q5ycWpWNZQUK2VYQvhZf+S6T
	 OZi6HARePFkXDsjK2qFGXQA95es1wJJYsXtzT+vuixz5eMZ6kiO/tTqqv4tvFzl3IcUgB
	 Etahjy7DplBqL0AP1LR4Fvb45/Y6c/2z56bnvuPJlgfA6X578YPmSJkPwR0/PFz+prI7f
	 j+kg/QfVrkipyvxJGUf+HkCNx66XBxDwBAki45b9IUCkjtvuypKV0OhEUdvvIhcN2yCCw
	 zEE+N+++t3UJmd/6Ykh9Acubm8fHy2g3A2M6cNeqka8q82MvrShsFGrAwjGTBwqPurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E906B606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E906B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL627YD3319084
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=; b=ZQBvmWR8wosB/axV
	Y8AvwmZsdcIJADtZzT7B4bwL4gjrCtz52mSHgM8YKzUXc5fzYkG60feEghugcDRB
	tOOsFebmmzbqjMsGEPfJmv26OxxRmNxU06uuBuTGqACaZvVOm2s17Un6dPhdhZ2k
	aPsPBm4CtAGP0e/99N/D/RqI0vayxKdMJg/r6BA7EDsbcamBs/5aGA7QU6WiGl5K
	iIrLuc25r6+ZxrSqR5SuSAA4SY428jOst9cQsp2sZlC4+bYC9p1hdJiqi/qnUm3i
	DSnZeavD0NyCTOfKFa8M4j1X/EZdyHl7OS0Dn+ZGroomJ7nMgPnIMZ3jez/JZ3+4
	xZ4RMw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r4fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so5111881eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835548; x=1798440348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=i0KuxJbxFMv1obAJsfPpp++yrWwboHHyoWTRmHQP6rcKtNoonVEY+80SgOedcgyY/g
         Xz6D+uxfAjAxYTpFQ+T0Dmfw/lFyq6PdNV5IUMmKYe9en1+Zr29b/Cs4oKv1+CCLPURz
         r+VhsN3l4kKHUX6wlCfHb37cDqOuguonq4spwjSpifDgtT6u0mWlNylQbE62PQBqtGB0
         8OUaGGtnyKymhi1MBXcyi5Q0wHt/zYcz7B97Fb/1tlF7qxAzIpSHI81sstZqcIH/11Wp
         rDmkyxuefpmp/T+IFiZJ6tRwNU8IeCfmhSjmWqmVteMyAvXFC9V1+OxcI1Nb8quiBxpu
         wduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835548; x=1798440348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=N4tlIiif4CWfpvFkJ6xCrHIh+JgF94aprGokJrpWn0C6ao6lprgeYCecto+EyfHepl
         z9693DSPdcPnnxdK4cR5mRkfu/xLIpxIuXjlglWt/daJwrQgLD+WnzMH+g0m61fYCK0X
         p6SMUqQ2FrBgpRKoV7nRw/qw94WH8GS47E2Pt29PPpdDn+P9WBk/cp+tVzLCpSioOjFT
         B7r+FeIxz6abvYw7uAoNz18/UovPWKYSpBMPBR1Nbsx2EKNTnH16wnA7Ibq+YU23PBpR
         xJjMTiNi+Grq4Zmw1pBWsGelfEkuWJMnMOlzV1Zz9WHWI4KSUVPg3GT3OmU3tMfh1csi
         29Bw==
X-Gm-Message-State: AB4q+uFCClPlHHAIzNc8DHNDv/GVBfqj2b+VLS5rxvXv/T5jrse32uZ2
	9QK10qegpyub3/oOha9KKUydVD1zVLyi1827qxue37PoTnhTwdSd76M7lrSaob1mBOFtwkL1Rf8
	OBoE7bwNHtKiCkG5DoRwTHcwRqLYIJ+YevOP+4YvyBR4EJWS+TQibkg67hz5ExFoddLg=
X-Gm-Gg: AZFdTZeg4JluH6slFYEt3YXeqloQu4i2M0V0huP2e72AQnudMzbZFq9dM8TgXsZo/XK
	0sRgcgKbM8TiistKCmk4sVlsSOymiUmD+JfQq2InUfSyJyNNm0QWDF4E3DrI+I5klHqav+MbLic
	QfYNErMny5lH160O3iBwWFB0F9nYZ5Umcl/PhN0esuhdhIoRTGEmkFhivqNI050xeTXCKJJ6+rO
	c+b9guUrNqRQsT3w6Q101XM8MQv9fNZMuMe0MfXqwynwLpaKApTBkGXdrqXVR1ir3LoPPS6iEMD
	1hVQQyhT0w609i4Xjimsm6Pp2gIzDSl6dz8jUx6BmbkL3pxyHm0OFnfgAkygx8tuZ3EuDrUa4RD
	PRw6o1iOhR2dXlNEmPZK8CXecDexh/TxqLsYOgMu2HHE19KaXV7/zQM4PZIVNSeOxbvyorKWn9F
	mgZBGVhoYhFMSRjzTBJ02lMPHWQEOR7Z6heeqn3qZFod7wjlHsfi4kbGUYpl7iOY0czr5+FBACN
	qtlMFkAy4SgP0JUfA==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800661eec.3.1797835547880;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800636eec.3.1797835547383;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261221-icc-v4-1-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXyQ1jAnZU6QTm
 snUVRsGJfbjCCKKSJC/jEjeR3RzRUmFivps/uMZ4oFI/hkjfNh/MOe4lGQcUQUe9eby9MLUAU8g
 UzPRZ+WNY2VS+jf1MIVcZv9jDQiwGEI=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28cb1c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: l7e8ICx51KB6ta3hYV7LHbhHB6TQtMne
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXytixzcdow8CS
 uwK0bUE5o5Khpn369Qh+7CHuCqGa7QfkuKP8YMGDFlOKP7d2f6PVvlAzw2mMGYq3PFVlzJJjjyK
 3yvdnFu4emTqzYhfXEohg7OK1goYOOZLg6KYQU458u4ympPKLEV5ifucaypO93WTUlrfXmjRu9M
 JMSuK/Wk+y7oMtdXM0wEU9fWc8OUkUb6FGM4YuupO2YQmSueaQotyz7Vg4ImjjvlbGrIiGPk0KY
 i3gKYVuzdCihu7zyuzrY0aPzDsjhCoSAPdqod0TEePz746I8JE7cNiKdu5K2pI4O1ZgBqfUUXIo
 fcn3wHOImAjpJHejsSWoCXEYYY6Z/OJYyDCrh0M7bvfaxD015N0Y/QBz+97b/u7WEdqa7vNkTW4
 Qh7GJRIOs52TWQ9XQTLT4iwwr6tpNuJ9nxMYgV/RVBkmgdUSohkSZUIBTS+kYijJVoHffblB19s
 81EAV4EXgB8+6pP52OQ==
X-Proofpoint-GUID: l7e8ICx51KB6ta3hYV7LHbhHB6TQtMne
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

