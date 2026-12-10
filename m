Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871866;
	b=QXiHggHvwI9yymJaoJBNsBq2hkFcTCaF5zS4bn6wq2ymuyAGa1/lMjOrkAsRsyKEmv0d
	 B+SQ+8egNvDyRa6qpGrITS3LCzgcvDKYR1wetIVf8/H9SXEPHO1uUVwzYPFHt0HZv92sm
	 I4ajnjRhE8U4uAirg+Tc8lt+96IuNl5Qv1VLwVbXEEmFghc2BrrMdpBJwsC/xlqE7w6M/
	 adlL3GEtq2CuOcPX9CZsEJrCYqJ1uS3G20rB5wKrKhFDC2OQrkZecIXMC4JBocOU0Ln1b
	 1YcI8LPgQat9QOKuFiDgiZcznTKiXYRdf+KWt5BXbSBVlz97UvYUTHIsmPNXc8s6dVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
	b=e9a3w3szLQubvta1GG1A6znIkcKh0RvdTnButnLHGAMf3t3Nz3FkAk2hKRfG3WQ8rIIS
	 A+cs8SXW0VdVnYWNdZQcYbH1143bmDA3Zo89K4UGGBFO/d/mHlBAMoMFsPtITeakIK7aM
	 NKhboFjO1hPs0iPP4XuIftwp4gqz7bzXFIlisOH3WqSTqirl8UEDmAnugjGsOWQjmq/PQ
	 n5Ws+9ja4yxheruBxwE3A6ay33pRW56d8Wgd+Mw8tZyTMZVymgZqEVp5/6SnhC4AaHnTc
	 C5k6bR3s1wwAaovNNJmn/upVzQv+GVJfTzEQbHq7VenpBccUFIC6gfL35k7t/KNX17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09819606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09819606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JCQoE931598
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IbnlXab9AVj
	CGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=; b=YDLLF44ZLIbLnkFQWb+Z/o0Hugi
	jK2PsAiM2ElREczRmBroMqokSLeGsBDnJe9qalfx7OvIhO5Oyzxtkz7/tpSCScl6
	SDcVbDbBr/+FeO4ptZilaFsRs6uk6zErssPZMVX4ts41MMujhLFVvWHnPa2OP0fA
	I5O7k86ehoZKB/cGwKCugAI9xD3H1Blins9/14shsGrSCVaP/kvn3aFzYX44nrnJ
	Og6r9IHT49VQeGpzPC0fguvSs5UP8mY9BvN1/bOM7jPIhdnbf+c7rJkUEhFH5FcA
	3tmiT6ceqNEnyCS6BCaKvUGXZBT/0zIrLEXCa+/zW/aoLcPamhB8FenzdUg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrauvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:04:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38751f8cc15so2901983eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871864; x=1797476664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=X8UGjXWtVguMQenDuGJEQPGVsmtuO0BXRtzqWOdxEx+Z60ct4Ngv3veU6URn0YQY5l
         jF+G/a5Rcf5w+IQZIsRbrONSB56EvY1I5PQTQgg/ABkrqOUA2bWR1eHhDNByOqfWpkKp
         +26iURDUHXXn5ieN/vvG0Pnzcequ8lOjLTjGxg5uzaW7wbpvzUla45WbNLHJZ0F1nseC
         Bc7ON3PGhD3FfQzvusKOiBr/6mH56asmLtkFKwl52zH1/2PiPXwRCXRUqiBQwSFOz1rT
         juOTkCpjBartIFJnkBl0irjVMM2dfn0Wq8KBTAZ02LY0W1/0+JTcGMMoxsGfnXCBxZin
         mwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871864; x=1797476664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=dSb4VTz9S3VdHl0iPkRe+t8RRJr3dC7c22XdrXKkm3yZiOJlDhMsgoagQQtUEvzB6o
         j/dmQRxlSJDgXy8YRO3HDHk3/hCKwKu8X1RvY2sGha+1gF1dWdU1vpCykhKdJwKY7rx/
         1K3NQgfet9To3pNyCymE+LIFHHBJcNsBo7Bl7nlKdT7wrPYiVTZSenPc7xS1/u3P5Oht
         dU7xkNWcc/Zt9rb/ja4BlN7Nm5x7ucRC24KRvRXxXXimfS7Z6g67m1hvsMrmZGwdkenb
         nuq5Wz0wiSSQpV4n+XCmifR7mWAZg88Lzqec3T0YTXf0i6qrRDLWbgHDbjyBP7jiJACh
         qDug==
X-Forwarded-Encrypted: i=1; AL+hErHJ9YcD04cQCHWueCtwumKnAzK1fiAoVQ+xXhILGV43Qb3KmEG/Koc+u6ebB18I+EV4UFyiL2iNERTQOro=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHSR039HaewKuglRsYMclU+Ocw4OSIAfhA88Z4xsTsP+6eUDN7
	AyA0emfSQOmCf4SeZ4GHZiUQxftb82/lZ9muHhi43b47OFxiVv9hgnO/P+GLcrpKXvKXwby8mUK
	+bUBQp4+39Ej3VhalRAaFZDkjfdIxwyM5zjbEhLJS3VxS8KoDorQkHjsnUuFnE3PaXuc=
X-Gm-Gg: AZFdTZdSsVYFgMPlRpocpaPInn3caiN3Tz8+ZQfik4Q3j0OVENjnFeDilMyb7laZMs4
	G2xu0EUTcOx99NLEEb8eII+LqYrlVmDW4y8NqLvuecUh3NSa5vmmJUdvq2YWGh5+0zMY1DJV8Y+
	Ob2pZrNz0HJjsDa/SKl8Klzph4aNjcSefGxWD6uLyvApQEU+G3KOyxXGVUdELUyvpAnkRIN31Of
	1I47zN4+K2zy0N1DfvtyIfqUfzuSTsIpQ7m7UK60d+1hDl7EVVQEkqodWsdRwzC6wORhtXa9s6A
	OL47zQazpmVpvycj+xD5mo4Tw2b3QI/M07Dh+Fo2g3QXKv15F9w26XnEBhBg68NUgN0STjVdvsG
	JQaYrXrirBH2hf1ZfcFeCftTWA4hPwCHorIYynQ2REQZf32Gf2algRKKsDIYCPIi6quIrjtIfKQ
	d0iEKba53AlZBOIuRfVfhSegu7iwgYFEdQ
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615459eec.14.1796871864080;
        Wed, 09 Dec 2026 19:04:24 -0800 (PST)
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615439eec.14.1796871863549;
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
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
Subject: [PATCH v2 2/2] soc: qcom: socinfo: Add SoC ID for IQ10800MD
Date: Thu, 10 Dec 2026 11:03:58 +0800
Message-ID: <20261210030358.754233-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: MxDtNDP-9uvuZFEmBTBupo2irJZgKZq9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX2wXq7MnFhUIB
 FXS/cGl3VONVsKYup3Dbb3ThNxF1gSN+PDHwFuE1dMFGVGWbt2PaZPvLnJt89rtsZxUE7qy1TtI
 cEJ/S7FDrawY0Yy07O/RLrRNrXoNMjc=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a16b8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=8O4kevt_fm7_7EvLlBkA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: MxDtNDP-9uvuZFEmBTBupo2irJZgKZq9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXyJswAxYkLtap
 GxWWGTSErlgqOGFSa/om7XEPIIL+vEs3IiCRDZIGn8cqOVhgMtPJQFqWL7xlK2vBeIxuFcEti27
 IBvFE1l7/2T+RGbIj0tV/7hF+AJxKI0tGmZXepvrKdpIGgXZ1JvlpSvfE6q6oKZzrdCFCoVdis3
 EszneT4zlF8Y+WKIe8WWKTLSHErLIdqcJ32zPkjWkkYH7h2YDUAWPzQy4ovhAOFW5ybkuqyGTck
 pxGowsVe44j+Rf2nMjZ40tQQzxQoYHpJpslkN2aM6q8//JOqiKyTHc+7rzgu4dCXci9baa7XLw0
 Kcxdco7671mthe+icgIZ6xkX5zmb8BVCH6tUCK0oHWON8eXPJElQIWvJ2sPnIJC2XrZkHy8L6se
 zwhFYoF2ZZ65oTdjr8S4R7dVC7mcAQR2pYsk4FaReKiXiTjV1HVxVu7rJ/47CKISSHUzw3S7wVs
 jBa02aprcVVj3MJgiBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011

Add SoC ID for IQ10800MD, the Dragonwing Robotics SKU of the Qualcomm
Nord (NordAU) SoC used on the IQ10 RRD board.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 37e6964639cf..f3c689905d65 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -586,6 +586,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(IPQ9630) },
 	{ qcom_board_id(IPQ9640) },
 	{ qcom_board_id(IPQ9670) },
+	{ qcom_board_id(IQ10800MD) },
 	{ qcom_board_id(QCF3211) },
 	{ qcom_board_id(IPQ5211) },
 };
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 764eac66c74a..d1dbf2bf4ba9 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -203,6 +203,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_IPQ9630			779
 #define QCOM_ID_IPQ9640			780
 #define QCOM_ID_IPQ9670			781
+#define QCOM_ID_IQ10800MD		798
 #define QCOM_ID_QCF3211			801
 #define QCOM_ID_IPQ5211			802
 
-- 
2.43.0

