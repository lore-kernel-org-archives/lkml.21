Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655161;
	b=00pwarkf0xTkYFgCPIgJF6/KQty7IeQuVeamuPvDFpcLdf8WhzRBhM3ioputqvFckSpq
	 j+XIzF6e2Uuh/DxAlqAyhAmylvnoomTR6L9z2P9iEu0X0rJYsgxVQdrW1CynWmEBxnets
	 Awn/OtW5id5FYOl93H7zSKmpoyzj4hGLEaAD3Dam3dzSJbz9dep0C09tBUVHdOfije6hl
	 EhAQMZv7Bk1cRS3jM0/rKfkqHSxkVroU/bSYIBLSlNog1em54/4gjSobil6s4gztXKCB9
	 vKlMYn5xXkjz4lSBDISBbfirWBER+LW/XZwHqwSzHLnUoTdqsdUQf1TwjyOLq75ufBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
	b=D4x5A/MydtMoFz4i99ry6FPWJJmr7CIjmMDIoluz2hs6FsjHn4KbcYKFJi4l8Segwmww
	 3Jd90Ws91voHmcXvtT0xoZWefvuUd/QcDYpjFZ1OBZaHdj3GJg414E7cmBVOD3m84YyvP
	 yI8wLkfXwM14Cg8FKmKzu6LtifS1r1fRqfX0iDV5L1jQum6aT0g3c619QEk84FNYk0+o1
	 SRUXkOJvsEWT88Qqyqj0nCB8A0STPfhEWaxd4wCCkop7X5w7WqIbduU3mxxS6grNUMws+
	 I2V1m4JmqcaNZlSEy41egE39qTp4JR62PxzGZlPnR7+L4FnyRs0uVCtSrXNkEzLmdsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/sCiWHq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckuKPLLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9D7606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9D7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/sCiWHq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckuKPLLH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jd1E3228357
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=; b=T/sCiWHqExRHfXti
	DDdFi2ainQpASSMkuk/rq7AUUhpe5iv/vnnU9cRh/SpLZUFBaNrCCjlCe/dWZqUD
	ZpJ+n0Men5rcrtIfv672ZwUVgNFHde/pb6uO7PoSSDyBnlcC3AuHjt/dSo8Ae4AT
	cEVD5YBKiD6EYpCGK2oXNOSxV5nQ9trWXwaddqhvldV/p/+3Zh7bmbpfewbocj3t
	B9NWh483HxZNi68UiAoVSYGXTwaRsh8i+fBnczZckMBF/EIeqtsTaDXckXrv0WU9
	9+izdqKeeI5tang9GOfBPPc+rMXiI1bFaXCAzTa8xS4ey1zd+A3XbZbD/Sv2+zm9
	FznhQQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g34b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306759eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655159; x=1798259959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=ckuKPLLHfyemxtBCT6hJy31Ffs+5iJIgPqtLpK3x27u34Jyo5yFAznqKxy5z+hTIW6
         m7aHx7FfAVGPa9ii5NfAAtdz4hjcu7yLPHtmrmhfXqxEUeMfHGAOyD5CTkjoWozzpvI7
         0dq1Nl1MsdcG1meLaHXO8Tkx8vIyuwLLzDQEZUZb4ig37mV3RCJlyHG7eMBoRrUpzrcg
         fy86VQjBgXDAyl9RghPalxvP8+Sq/9e46hDevWVg2ubORZlbk28CCrj7KpAK9PoS+lFC
         Eakpwghmf2X/f+HqDBVhdd3Rbaz9BtZiClyJHJCFB3bf6Kr2nkcHEkhF2VGFoGT3QRPb
         HsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655159; x=1798259959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=CD6kzVp25lzrhRYppU9AM3LD0PYTxaj5CvmMz86MluOnMZGWnfYX1Yh+jezv3VE2oc
         755CwWXTAZSKkGmx5Y67ASFJNDRpr3iMmaJSpoOELja+lpZnsvAgwcasS3hpLPRjjdz/
         n13eLxRK1whdNlgCWBDlxAtxt+//yIl1wWu2yb/iv9FohecwXznT7Jx5C2VImuvt/mrJ
         qEsUNI8DJKE+L6hDSKY4SDj4nXZxzV79nn4yh+ZT2jMHNa39xduh9uWypBG398zFbgxO
         mrltB81QJS/D432aNhO+hw7o5YLXMI+QtZrJbEI9ZXOKRDV99tQlExmPBY9wKPGEm4UR
         U+Mg==
X-Forwarded-Encrypted: i=1; AL+hErEOmUgDGl7H4l7zhy4MBe+iX28rbCwYLa9jHXq9v9ZWdIPM2+2b7hzgSVuJKxROdj/Ho/P0QOqShCvTb1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg2a5Zjw4yRGFT4oZrmmJS74qbjQzLW6tCrKcyuOoh5pVxhP7M
	UpgimXH/DW2JrlopwGUxjqkS5KBG0+fp25gK8+YEmHfer53Jc8M7orpzB7GzZOAeJtxYCnJXwp5
	sRIyiDGm3YNUjZSVfaeL3mGhDtG5+wi7sXUSkA7GOBwkxprid8falklSRm0LRW8H93vs=
X-Gm-Gg: AZFdTZc+NtRZqVSLUzhlqF0ROjwx8Y0xvXC2ga6Uk7tOZci2vYhWZiFxvOo2x2JfN+f
	8cs4rOd0YIIqAO7W+ezIR6altBnCuqZTHb7e7HJT1ZqGLsyOq2VJjSQeuNqLO/UXJ/eDhvY1WAY
	hccwzdJgKGwDl3j1wg9jzzFCOQsgLXJoXDjEHg4E0VpPk+2OAmI/OObPVUcrgWNE6UbwWR0LyYX
	1kcsSLzAk+YTVs3vK2V+kMwJQYz4oeiL+QmUGakhhG9dUb+2OWtLbCKmBWAZq4rbJtmTatKqkDh
	RH8VFp3Kkl+0EZa7qVMKMR4xoC+OkbYxxzZTq0m5OZ/RCJF7vOpR1+K/qwGB9k+MpLWc2bOQjw4
	BeqFw2M77foWACSiS4AgRhYq9gdVukQrzDH4I0BT1HWIdQI5p5eqSd9wkZrE79+ZKEjJtr1YisI
	mZjCYWtgfORpBxNcRwuuSutXyBmEWelaF96Gg6jww747pt/AfzdHws+hCTSIvn2MZPOPXV+X3ow
	9/EqVyqreh7Z0AT
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr991841eec.23.1797655159037;
        Fri, 18 Dec 2026 20:39:19 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr991785eec.23.1797655158494;
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:22 +0530
Subject: [PATCH v10 12/12] arm64: dts: qcom: ipq5210: Add random number
 generator node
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
Message-Id: <20261219-08-dts-v10-12-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: GGpOTFF90nJEcwtVQnYwKKb9lzQrxu5u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX8iB43Ifz2AQ0
 KSEd436aHyC7QcU9IJ1CmyIeMiVFd9MU8JxjpD9ET9dHjLZh3Pbc4BNtCpVTfCVJYaBfc5/M6kD
 fFn13S8r6lf/mlNg/kuaedz3Gx0kbEs=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a78 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XHihiHp7Beehtrn9I_oA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: GGpOTFF90nJEcwtVQnYwKKb9lzQrxu5u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX/vI5zpuHZUwR
 9lQH1Vc0Rc/yxoicrVQcTzPL9OSzyFVlWJEUvcXCkjiU4c7G1t8epvyasLu+xutZbP8bE2pp0/T
 8eG9hYmhv3dMRf+SEQLDX2wbOCzPGHzQiOYMpy2QN+s4coTiOpTmjdSPkBMlL0PVYOHQkBw3c09
 dH3fpP7CU02B4PtPLIA5nGg2yIgYT1MabjBmc4uboJO7FcW1tnvmAf7VcIjbI08UezK2A4Dh5xm
 AE9/CqsX3inwVcLgqmCs6m7kNPhmhrO8uGKgseIO0sKS+XdyN/PDAeusE5sUeZU8libVu+w7xjd
 caD7UP41rIUN4ye4vZzGTL33EFAYUPnQmi65kLeQvXZf7pReX8jxUNsdEdAvBhm04I1qaxmQlqQ
 UruBh3aqfX3Fera8lXxXMiG1L0zgMuGxfOe7Fcprg8yB/laYQyx9NgEdvnLzQaJSfywpTe+owgw
 FPpVK1FJlNEopT/RfzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add random generator node for the RNG block present in IPQ5210.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index f42a1487ab39..7edf67a36bcb 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -403,6 +403,13 @@ tsens: thermal-sensor@4a9000 {
 			#qcom,sensors = <5>;
 		};
 
+		rng: rng@4c3000 {
+			compatible = "qcom,ipq5210-trng", "qcom,trng";
+			reg = <0x0 0x004c3000 0x0 0x1000>;
+			clocks = <&gcc GCC_QRNG_AHB_CLK>;
+			clock-names = "core";
+		};
+
 		tlmm: pinctrl@1000000 {
 			compatible = "qcom,ipq5210-tlmm";
 			reg = <0x0 0x01000000 0x0 0x300000>;

-- 
2.34.1

