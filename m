Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512346;
	b=0UHZZpuRZQn45Fh/YTtmZH/qfO3WYlqqwvPfqA44ykb2Tb5P5nVi6F49c9sW7uBNLFvr
	 je5cQdrqIhUXFw6MWkWB912u4N7rNQVN+QvcB2FAEtrh2jvObWLq8rjCvXwHv5s1hkewn
	 55obqKtbq9EVSbUe2u8Dw7CYs/z1spvD5/qurBrD+gQp+U07DSRvJb/jZUJbmjGrMuk/z
	 jwywFtnvJ7kAUWvWXPWwTzXrnUdDRdTEE3K6Vn2qb4xaTdHtWNRSLYAyfesgfjSYz5yM7
	 Hq4P+gJKMveUVsSG0oLsz6nCaZEpcw+PsM5zd+ZVDTqy19ijL5l3WDO1ipKyMUPi2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
	b=kCD8S4XmK/fXHknRPMOpR6zvrPFuPLye8I/gCO5ZDRvDaMD5cAWRhe3AefOPLCa9QSn8
	 47tLUbjrZ4xGbxibv5fPeDbhiTXCZIxxlRNIWoHH5DQKWr7k8CdTfCN3C50SRL5ACZDgi
	 WpAvk67RIgoJlv8VnkCXwaXXScL2iHsNtDhmQsDiaHPD8u9E5HeDnqmfzoXYOETwLMqvr
	 aba37nXqC2tv8OXsrkdvJ0tCRuNUa7b22x2tAw0Tdmza/MhnkqnajSg8YgfU8AXVdcuny
	 DyKs+6Jy8equ9RiPO4BxwSbf+5KXigUzBszgDAVa5rtWkbVVR8YtuOa9gdiAgyUNvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1G1pJoq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A49606A33A
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A49606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1G1pJoq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6LbO2163864
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 23:12:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=; b=iv50vyCdY4WAKnzv
	SDCAESFs/fzOlUspayFUhM8kWa3QNWqLHnVavfRlSovaCFwF2eChb108YF3WlU7Q
	HgsAvAeVBfeie5CM3DT4aTLtoDUocqxRiXKWhmGZa5Lb8j2/B/9gl+CtjfA2ptBh
	LbcL8fC9T2q0o+tyx4YSKltoNNLyNNTBWal20vwT6DSmHrxFEibCfyi5SxSXXAl8
	dV8gqAWBWCZA4sUzN+wmyrUDwqmdq7Hy3QlPhWe2dXLIpeAcijADU6qGQdHPOoiM
	pVwlDM3GY8iMT2Ejdo5p9P9iGPymcwkQrhwyTm/YDAugrbF9uCF/z8mg6wVAAcPv
	LIluOA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs2bkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:12:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so393687885a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512345; x=1797117145; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=V1G1pJoqXfo/EBKrb7VbKsmqbmoCtCLq+dpe5WnN+8H4cdKgn5PJdaznUi/5H4FlvL
         eVVQU/2i2FApPPyJnwCfoQ76S/3JnX+jL0mG0BFNUW5ztPwf3Fgvh9D7MQrX6nO1v0z4
         RyptwfXB2BUYJJlTUv/A++mBtW7HFg3VELfjDBo1z7nWqOIYXkxoCM+mDZWw+TYT8WbR
         W1FHDBM9B2vnL+eBJMlCX67/nmGxzEGoi8psMNTYjO+tPqHUYCLthytCwpFXM8V4uUn3
         JpFBuon2QOYMl7lESZrXB8mj5o1qeWq3XkwYahY0naxqva49Fcoy/r9eGRd42Ij0c0XT
         oQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512345; x=1797117145;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=VHaJuaDZ9rnTMBUJbapU7SOW/Ajg6Vnbv7suZzvjNZzDYlycxTzQtOAdbUpiTbnLa7
         1Qbaf4JMEIuqzcyZvPRM8IcU17Kbl9DAdcjbzHtDKprblV4hBJ9zqRnkXqDZx2ybYuXO
         ZMPRuiX7mUXfkE0H/ybu7JzUX/KEGBaZRPcKJBcqmS50sdy1Q7NS+gzQC6mdha4+1qqG
         AUsBOyKDBBQ9Run59anmGQtrjs4wBKGvrj3ucC4Z/6fRHQN1CgxQQnY8n3cdVjdupGfY
         f01ZBv5O+pmsS1SobFNWEDd9/Gqi65dc/q6rn4q0xS7sDgDJhrf5B2p5dNnsRuSDjqVL
         Cl7g==
X-Forwarded-Encrypted: i=1; AL+hErFw0lvBHT2rGKkZ0HCkffvRYNHyR6B6i9GI4ShKyw83a6BqGBm3uCU7dTDnf0RTsLPoFe7QsXF/NO+El0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jttuDAw6t2tdGZdNTDrINiowY2OCuXM1CluaIenkFBZxwpHSR
	fZ6Z4PuoK91xAxc8apl0IGM97YnbmaQmZ/GSJh0CVu/Y1Sa4z3oHKA/XfaIuRo2qFeTVwh0N+rP
	2SjkzS/B5zcwENf56XitipqwZHvxw0FFmXodUH3ELvd8u0SdbUOIbux5XSZ4toNvyQR8=
X-Gm-Gg: AZFdTZdlVtk1rZWF5IPHQvHLxdXMSDZfav4IzFOpvLC5FhIEC/xtUPrLrWv9RVpXalQ
	psj4wiEXrT/oZsqTk7a/csH2tZsxgM1Sn8NuFB2LRaUT/VaTO4VP64Rq14dLWj0SqpRjIOlMBlw
	0BSdIXo73TNKX1UFEPRQ+4e7gg5AWR+pCi9/Q9ckgcAPD33n0NSH2lcpZnsLW88PoeUL1g5Ylq5
	W76+oDkiPWuNF3ItV21sS5MwfSdG9baQtRQQ6oRvlgLaI+8/Ew+GG0KMWsJ/9Zhhe+DHwB0AheZ
	yICw/M6s1XU0sXT7SQuiQIjGlD1MUeqIC6Ql0s8dKhe0tcP7bumBNxyNzE1a/t8Vef6VnkXhIUr
	Z/yz80WhhFLSxGfvghoIeoYEazC2vUFZjgXPexxTTj10VnCvIDhcjM+Vsox24ZYVHF9zcImRd9T
	P/j8SdNlnQqHUdrQ/+uITi8TfbsX/7qq6XDHnf+WjuOddfVGiqoV4/vNBGIuETPQ==
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540328885a.2.1796512344534;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540326385a.2.1796512344122;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:47 +0200
Subject: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4316;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bSIAl5OYoeK+j0ilqlj9G/wRaQVx/k5bTccspThrOI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpQAAdybPvZ9+fsYX1t6ctw53ApgogoNn8lh
 6YQQnCTpTSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUAAKCRCLPIo+Aiko
 1QbZCACZ5cNI/feqOSDVzSqIo9YjfuycZkziuzB231P4wz9gTDuGa3HnlY4ujtmZGNbt2VHDxY8
 pVnSLrVedzAXucBLiRVNM4+34s7RX5H/UAcGF1y7mSAGgt1au5P7kjnp04hGwvLARkqMhOwq+L9
 NGLZWT5gTXRr0DT91ebyihY7skkUD4DAXbySJV/1/noQtPDzecotR+1aeT+/4v0xwaYUrsSSjWz
 Kdjn+Dv/rGYpdyzpyT/H/dujtfjDsk7RqzrCajUbSufULBekDWP4NuXicVmI1tmIZY73S5En4Ri
 KhEbuzMKdCccmQEpybNHSYnsgqkOmx0DrlcOFRE/VTf1zkln
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXxKJr1DA8O5gV
 8gOPC34vgns1ygpU8guocTB0vnATNck8t/6c/PA8CZojFZ9AfMkevK0kxfUiZ1t9mNoWtk0srDD
 YGie3lP+wJRY9DshCG1K7nWLr4gPQl2MqeiV3lwbePKnVrF4LGFJSMTxlZFKrUNaQCPUA+yFt8J
 /Vra7HXrQAGvlY0e5zJ0zpsgsFBObiovUwaI+zAuwNA5Vd+38sGRiVI3eNmf2RrjA0gah9k0riR
 W53f1L0fUO1kDII8lGtWv/AYlE7IQb/n96DpNXScGU05D/9jO67F5nSDL83wkcIcIcvLkxhO00m
 7YlRmVD9IVBis06lgiV0RUL5OTGqDU2aDSnBSvledSoeQ8DlYZUoP5bpHXkPFC0tdtOuGGqNVWq
 etj23zQL/TpwHDaT1GLQ4NMgvMdAd9sAreVFXeHiEzIOWJp/xSvQJEKausszP5iSKHE0K43d/3M
 wFm9D6yWBhZawG+9xkQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b149a59 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=7Aew2NCHUXjXK3PxP3sA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX6OvVBll7EAhE
 U8+jQ9relyPmyZCSA+pUUUPVmGDuXelQmROei8GnUbfznsV4LUyRjzrsj62TXq6lFOLPcQQzndT
 gxzK2P761MCyDd9B0UCkcIRfvsgKa2A=
X-Proofpoint-ORIG-GUID: hZwOydTNGaomzlOIbHjuBQVetaAM2jen
X-Proofpoint-GUID: hZwOydTNGaomzlOIbHjuBQVetaAM2jen
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050092

On HFI gen1 the encoder input and output resolutions are set to the
aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
after userspace crops it to 720 lines with S_SELECTION: the firmware
encodes the whole aligned buffer, padding included. Formats whose
aligned height differs from the output alignment break completely: the
firmware does not scale up, and with a 720-line QC10C input against a
736-line output it returns empty bitstream buffers.

Pass the cropped frame size, limited to the raw size, as the input
resolution, and the same size as the output resolution unless scaling
was requested, as the venus driver does for the same firmware
interface. The padded layout is already described to the firmware by
the plane stride and scanlines.

Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 38 +++++++++++++++++-----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 862ce20e2c5d..bed0e0adb524 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -896,7 +896,32 @@ static int iris_hfi_gen1_session_set_property(struct iris_inst *inst, u32 packet
 	return hfi_gen1_set_property(inst, packet_type, payload, payload_size);
 }
 
-static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
+static int iris_hfi_gen1_set_enc_resolution(struct iris_inst *inst, u32 plane)
+{
+	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
+	u32 width = min(inst->crop.width, inst->enc_raw_width);
+	u32 height = min(inst->crop.height, inst->enc_raw_height);
+	struct hfi_framesize fs;
+	int ret;
+
+	fs.buffer_type = HFI_BUFFER_INPUT;
+	fs.width = width;
+	fs.height = height;
+	ret = hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+	if (ret)
+		return ret;
+
+	fs.buffer_type = HFI_BUFFER_OUTPUT;
+	if (inst->enc_scale_width != inst->enc_raw_width ||
+	    inst->enc_scale_height != inst->enc_raw_height) {
+		fs.width = inst->enc_scale_width;
+		fs.height = inst->enc_scale_height;
+	}
+
+	return hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+}
+
+static int iris_hfi_gen1_set_dec_resolution(struct iris_inst *inst, u32 plane)
 {
 	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
 	struct hfi_framesize fs;
@@ -911,11 +936,8 @@ static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
 		if (ret)
 			return ret;
 	}
-	if (inst->domain == DECODER)
-		fs.buffer_type = HFI_BUFFER_OUTPUT2;
-	else
-		fs.buffer_type = HFI_BUFFER_OUTPUT;
 
+	fs.buffer_type = HFI_BUFFER_OUTPUT2;
 	fs.width = inst->fmt_dst->fmt.pix_mp.width;
 	fs.height = inst->fmt_dst->fmt.pix_mp.height;
 
@@ -1163,7 +1185,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_inp_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
 			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
@@ -1180,7 +1202,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_out_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO,
@@ -1199,7 +1221,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,
 			iris_hfi_gen1_set_stride},
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_enc_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,

-- 
2.47.3

