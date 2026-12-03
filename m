Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316827;
	b=uAG8PEeub7Es9yCQyYt/jVCyhou5ZNRrgm+pWuuCzQE24J/l1PRWDsYgxXCDqEG4Ixd2
	 BFO39oKyqHJxoU6TAuKLdzAIK9lhZWYT2xDXiK5UZMJb/JDR5ZHb0W3O2XTZfZ61r1raZ
	 KbKdVobcjDPUvX+vRe/l0UaUL0Btm3URDN4fEyZTH3ziBE7WHPjTtqRPl3F3vK1HBBj4B
	 3o4gAue4vkcz+/lLuMeWcX/pQph2TqwHEMO1GkFun/LqVqST+TfZjY/bZ1kHqbLPMpnpX
	 /ueY+Wy8L/BuOsk+ORMa27HnibXptgbF9KvsIfTjWuAvhb4B8iAAvyMRwx6hqgnQgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
	b=RJuRBqdYOQTtzFNDYT6iP2jI/tkG/5ZXukw8EtYTexGerOQnf+VlxYBEOXVSlKXHFIKp
	 Cz2/9h6Sp+4SrIW6gmJE/9zAxrz5vclw26Ol52+RSosgYRcTyrid4OgyNNtjR6ohZDxUR
	 Ft+f8htYHsGdng6abaoTf00BFsSQZ00rsMZxbfXpCpUdqNVjhOVeeBkcb4i82qbnY9akj
	 HdAv55dyB8vLWxlmEFB82ItcTimANDnxuSGmeQB2J6hvIdgLePbJ+vo7CleLw/Lau+XtG
	 kNzfbODLK7CktnL/0qSjHm2y2GSJqLPiXkberA5gKZErpXm7z8eAxwkws/hD7VXZ7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K444wa4J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hN3N/HBK";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAC7606A692
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAC7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K444wa4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hN3N/HBK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmjW82625636
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=; b=K444wa4J1d868i/7
	QJlEGvp+7nKw817WrIdwmfuZhH2LiLpqvhq+ETtoRhVnnq5UAskxxhBwNLjSWTmY
	5Xol2C2D2ogkI12JLc6LRJKrs5goccc//Dp0BrziaF1HdIwygZJqyiXWMx05Ij9d
	ZYpITAiLzXZ6aTwDlV4cPCoITpntFZuwtM3YLZmYxMr2BY3MfNxPJwx+VLRe7vKL
	30jOd8GcVfBODlaRfLSHOsHRsmyFuQN3Srhn9/7Af90pRifj2JtndjW37Pe2QKXW
	QWQnPH92lfxT3jo+iAHcaSqlrLjLW3A0Z8kth1mjPh2pGus2Zw67aJh/GYq5DViR
	opUlIQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2ajqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so1965023985a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316824; x=1796921624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
        b=hN3N/HBKdrdRwBYd+rBQOMXZBvhSA2NMwu++iNJnSBazf1JcaFv9Xdylps0rtX45/U
         T2BtNUX95NwtBfjBAlrLjNUVMzsVpAlD1+KnL1tXIAA8ta7BmVF1wgmDi4GFsEpFKTuv
         Roj10D0X7E2HUE/875m/Rnj6cinA8N7BxW7JN7YA6QbC37dT0LkxeprRH6DIWZitwPSy
         VE8Rt6l273dd9YIvys1k0YPLaRZ5YQw4KyR7LGKttOyrNvif5sQDKmckS72bVaOCKAzt
         6WSY/qzI3o3B3FLjGcYttef10j8cqrhs4TaIysr4fTli/k5uiKbUn/06ZTp4Mrlo5hxL
         CN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316824; x=1796921624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
        b=utlppE+x9o8xoZrW/pOTF2Pek1HONeLEBupMkRi/OWTrxW7ThJ0z63FrsfNYZZVcEC
         X3KAyV8PW6yAflHTuSg32w8u+4tYepP38/5pDHeWV27dTHLhhEf45wqJBOoxkHu7TKUm
         swfa+so4n1pzPbMJyMlOQfHwcgfrsumsDhh7dEaIfaqGCXDyKyjKHIqk/Yj/keSSQY57
         HFqbtuDWJ0I/llUOcnELwRgXL5ul+U8mcHBaZjoGV17pOrjLMEpbnbsZFW9LIoO4mNhT
         j7hnXusw17+Hd14v/Tryy4FCPKEbASOJra71SgOy9Q532oGI9fAr+Mky7CF+JgOSGem1
         P1AQ==
X-Forwarded-Encrypted: i=1; AL+hErHD8B3BCE/9o8oIS4nYprBj6J9lz9z6KqzIU4YNehkPICF0PXIaUhZjzM45P37baYromqC/JuZeuC07XlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z98lxmX+3/8wfNtObO4I8xs4RSozF1ZHCNo1XBJnd4Iqo2aQF+o
	07ynsVCcXJoNAxODI/UOt5TjMDilGe0kShTm2yunAdmjPFMaGgye4k4fTA0JUGxBZKO47fvux+5
	HFbSFUjKLVz7Ixq5ajQ3MyVQCWQwXdqYGOdhnFOT9+hGO1Q3Meub4Wo65fX8ciMjBTus=
X-Gm-Gg: AZFdTZexwTFx0o3u2hKlGkzam/gXdCvsrwkwwvyv31wF6Ra4qkEtYrTmSRbDZUpdLkv
	tb1H3NfXN268t4d6v7c5+ZB6hs+L9Dubi8IDFnXieFNBJPkRJHQdoWjn82KfjiMLqsHbNmRzPXb
	ZNy7YjJPHhQ0HIdPvreOnZEudO5qmZe/1AQf8fSzMBg42bNoUQ32K+hyDt1Zox9IVUX8tojm+nu
	d2xGbcIijxtp6GNcQRk9QNR1/KRL6JfCWvbGdffxpTZjQ9cAogH6owP3wQImadPJOika38Gsle1
	W9RRmLymQbSu8h7dEDbL0TXjWFbpRjNsr3QHg2GYWehG4/8YuNsxKue0hhL9sbc0S8RLVZUKbPn
	oUiwWIF7cEixLfdQichlmLTEpxT6geWRp21UyhVm8x6IMK86v4feuhrA0+L7xCntCMM9T9TIG8r
	/QN2gVuYcCj8uDgRSaGiqmb2fqYt3BdCo5q8oI9GIAHdZ9TukAjwqeaSgmHm/0sqjyzu1Pvq2Cc
	9N1VYjC8lBkfM+UvbxrSV5ICjoT
X-Received: by 2002:a05:620a:29ce:b0:949:8bd1:15d with SMTP id af79cd13be357-949ba9b3e0bmr8691353585a.26.1796316824413;
        Thu, 03 Dec 2026 08:53:44 -0800 (PST)
X-Received: by 2002:a05:620a:29ce:b0:949:8bd1:15d with SMTP id af79cd13be357-949ba9b3e0bmr8691346485a.26.1796316823729;
        Thu, 03 Dec 2026 08:53:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:38 +0100
Subject: [PATCH v4 03/14] media: qcom: camss: csid-340: Report the hardware
 SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX57xUOaUG0amT
 P26V/di4TdFN7oASzN0rhKNaF4238Zv6Hh86Sc1PwkRQQiFwmtXG5HRbrDtE0u/tVcncv6RQufK
 L3T5mQtZFK6DVYUvErdUliDUuMLYStfF8URoe2eAzeAuCoB1PYPyweTOed9grLFUhayHDwLC8kl
 VeEVaUDtH8aSolbuk4uxiT0ywXeqzC62uXmvmVVmtbVPWkAPUqoYvlfA2d7DtNV1szHaPEE36fP
 MdEk45yMOUB/lEMgaZJgSnm5+H1Wt//KAuoX91pKAcWD4j6p+bPYl8tauuwzXKmEJDi79X0rZTa
 Wo5/LxshuYfx2jzlEToYkJHsEEvk6+a+km8Yjxbp8lhGLg43wl2XGBbLZlURzTVBpABeEohkquu
 tmHyYZDNVSxkxUm7PlkHoOphEDLExQPBdQ9dit65QUTYXbITvpBbXnOS34RokMMzLQ74mWjB9hM
 SWATyrGQAKKledwSvCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX839csEbU0Ndk
 C4KKt7Xp1npkSJAaMi3JNuUdFHMcHTVuqdl9xEOktbbRjQThaMe9LheVzVDo3aD+JsOCAuJ1UK5
 js4vACaeOZu6Erf6JjDic8ffDvhHR6A=
X-Proofpoint-ORIG-GUID: hXPc2vKG_5AQ7qpT5Wwky9hjfNBcBYhp
X-Proofpoint-GUID: hXPc2vKG_5AQ7qpT5Wwky9hjfNBcBYhp
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b119e99 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=q_A1cxkaZBfKfFhyi8QA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The CSID latches the global timestamp counter at start-of-frame into a
per-interface register pair. Implement the sof_ts operation to
read it, so that the frame sync event carries the time the frame
actually started rather than the time the interrupt handler ran.

Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
jitter, from the timestamp userspace sees on a 60 fps stream.

TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
CSID_CFG0, so replace the single define with one for each.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-340.c | 37 +++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-340.c b/drivers/media/platform/qcom/camss/camss-csid-340.c
index 42ff629ce410d33f21930ee56d714f41911cc077..ec4b1d9a86fcf08c2ceb12b4c4c2b85b5c7b8e51 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-340.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-340.c
@@ -49,7 +49,8 @@
 
 #define CSID_CFG0(iface)					(0x200 + 0x100 * (iface))
 #define		CSID_CFG0_BYTE_CNTR_EN			BIT(0)
-#define		CSID_CFG0_TIMESTAMP_EN			BIT(1)
+#define		CSID_CFG0_PIX_TIMESTAMP_EN		BIT(1)
+#define		CSID_CFG0_RDI_TIMESTAMP_EN		BIT(2)
 #define		CSID_CFG0_DECODE_FORMAT_MASK		GENMASK(15, 12)
 #define		CSID_CFG0_DECODE_FORMAT_NOP		CSID_CFG0_DECODE_FORMAT_MASK
 #define		CSID_CFG0_DT_MASK			GENMASK(21, 16)
@@ -61,6 +62,13 @@
 #define CSID_CTRL_HALT_AT_FRAME_BOUNDARY		0
 #define CSID_CTRL_RESUME_AT_FRAME_BOUNDARY		1
 
+/*
+ * SOF timestamp of the most recent frame, a pair of registers holding a 56-bit
+ * counter value, the low 32 bits in the first and the high 24 in the second.
+ */
+#define CSID_TIMESTAMP_CURR0_SOF(iface)			(0x290 + 0x100 * (iface))
+#define CSID_TIMESTAMP_CURR1_SOF(iface)			(0x294 + 0x100 * (iface))
+
 enum csid_iface {
 	CSID_IFACE_PIX,
 	CSID_IFACE_RDI0,
@@ -108,6 +116,7 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 								   input_format->code);
 	enum csid_iface iface = csid_port_iface_map[port];
 
+	u32 timestamp_en;
 	u8 dt_id;
 	u32 val;
 
@@ -125,17 +134,21 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 	 */
 	dt_id = port & 0x03;
 
-	if (iface == CSID_IFACE_PIX)
+	if (iface == CSID_IFACE_PIX) {
 		val = FIELD_PREP(CSID_CFG0_DECODE_FORMAT_MASK, format->decode_format);
-	else /* RDI is raw, no decoding */
+		timestamp_en = CSID_CFG0_PIX_TIMESTAMP_EN;
+	} else {
+		/* RDI is raw, no decoding */
 		val = CSID_CFG0_DECODE_FORMAT_NOP;
+		timestamp_en = CSID_CFG0_RDI_TIMESTAMP_EN;
+	}
 
 	val |= FIELD_PREP(CSID_CFG0_DT_MASK, format->data_type);
 	val |= FIELD_PREP(CSID_CFG0_VC_MASK, vc);
 	val |= FIELD_PREP(CSID_CFG0_DTID_MASK, dt_id);
 
 	if (enable)
-		val |= CSID_CFG0_ENABLE;
+		val |= CSID_CFG0_ENABLE | timestamp_en;
 
 	dev_dbg(csid->camss->dev, "CSID%u: Stream %s (dt:0x%x df=0x%x port=%u vc=%u)\n",
 		csid->id, enable ? "enable" : "disable", format->data_type,
@@ -184,6 +197,21 @@ static int csid_reset(struct csid_device *csid)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int id)
+{
+	enum csid_iface iface = csid_port_iface_map[id];
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR0_SOF(iface));
+	hi = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR1_SOF(iface));
+
+	return ((u64)hi << 32) | lo;
+}
+
 static irqreturn_t csid_isr(int irq, void *dev)
 {
 	struct csid_device *csid = dev;
@@ -233,6 +261,7 @@ const struct csid_hw_ops csid_ops_340 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

