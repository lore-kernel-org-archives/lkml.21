Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330312;
	b=1SpKGbAKUkMbo/nQLxgoYESZ659dP4Gr0FwZd4zehnIKruRMePfs6hVCLnxVROEBrGxi
	 LV+JKEmF5+8bT7AFGNast0WWWRckl6nVxwzwMnm87iDJRLemB1wbgvnCfu26sBC6TxOJt
	 j4fJ/uvughlVz2xAHx8aMMFuS2OH11PlrROj/iM/fujfyNTdBwpqlKPM8kh3R+UN4cL/b
	 16nPTXxgoUW9m1i4lb3387mapDQHcFTDpAv8wT7XdfsrUz9I24vCzJ4HTxXEuQo/sfBtX
	 Qx/JJt0/i+Nl8JRrtLNWiZrL3CzkvCaa/ImiZY2E/BBey3Q41rt8ZiODoAf3eh+UnBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
	b=AGamh1ypoG0iycwIShgfhzMYlkMz9bKU7fkLXuvNH/K6+6PSxml2vJTvyDBM95JUSOsZ
	 2Km7Kfji5l0ARW4axcw2lRju7gDgIQW/LeAogfh5pJwDj2kx51wwBK/4pOyp4APTeH9eW
	 EDtPWLPAWJV4/oTvuVZ2BhZG7BTD5c5423HwoWM+NbNz98q9i1HvaZJBsaOWHC1nznZrH
	 Mb20/9E6bxnmuyTCt8ePejfhfXaOzpGns4Ybc0awcqZrwyJhaJj1z6/j1r8oYNvIgzL+C
	 ZwCIj7QOO76CYBVMiNiVhICH/VrKXhfTGnRMfsrbMoS+6aBN4Mp1XIdZs2PLoRtm5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BH0/1fvQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kuin3Bcj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8355460A2622
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8355460A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BH0/1fvQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kuin3Bcj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HmQf726367
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=; b=BH0/1fvQBa0EVniN
	uMSCZXtb33KNQGZ0D9rESIOvskosTNogNEsYMdKiczDk7f0nISMKm/cRoEDgE2lW
	IfSACXNgLaUMCExe3lWOZDu2Ok8WaGbk9RdboBLzsosdrMM5dRlP54OhxvNkLB34
	jtcu3viOJV5IAP+Vof1DDnBmhtmUw6wdJHVMZgXXQuC7CKEew1qiY9hNVp3+cpGk
	530YQBvBjPo/y4EEWtUKhEya00ZrHXV5ChHOQ/iNNZzWd49NVnVk0Vxghek02jkZ
	W+rDp55sre8vLvfuzPQei+Pa0R/HPsOipN+ZUKJXCUP4OhRvVwsjWOtDlhx1zzsK
	+QZIGg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht6ce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602169ed7bso11221991cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330310; x=1797935110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
        b=Kuin3Bcjj/tUr9IC84eYys6KPlEQzea9sQIm4Eoj/1wMr6HCo6KRg22Ehpe3ec3Avp
         RE6a3heES7C36aiMKRteT/1xF56P2rGHLGeLm9edjQKJ10LbzpouFTgUt5qcBi3Q5BD4
         pTCv1FsLR04593u3sbVJj9nKcoCKpWXqO5Q87Is6ZK4sLuIc5fAm+YFe4TDjFtie+X+b
         1OA62FWODvRl4lWMwfQ+iB8FPg/XzA7exf4ERhoibYubJ2UJ3KkfwXqtZGfhOSSKqCDK
         2vFQ+5E7t/t9OXHgf+ipM95XebuWIWQjqueb4WULveNLByFP0c36VSp7w3zpZSoyfLDN
         E5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330310; x=1797935110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwfoCt9MflLFehaeD3RQU8UwzD36qYcFkQnJQOICT4w=;
        b=SK3IbCu+5chZeOO4N26ubQ7AzTPWt33U2hp9Ou4oKAXqI+dMfB1ZQvMe90raVn3mXN
         AgAkGe88PDgVqbbv+jxaRJaBth7R1YDmhcwLkpdmugPpmoV5lPieLMPMsBZN+Xfevcqb
         t8f74g1SS4mKtav603DSF+ecLyr9G8zRBetbSH4RCKQWlK7R+SBNrMrqPHCXlU4XW6LA
         TjrnZxa0DumHt+6WNlirKCalZpKSh23dQvV9tmprWokC9JaksXNxYw+yfKAG5DY9BDdc
         mMhk1X0VnlfKHRV97Q1CRsvMv22olJnjurxqXc0D5I7L1cYp3/8HgHECq0wUUY3uSde/
         ES7Q==
X-Forwarded-Encrypted: i=1; AL+hErEwvU4DilEzFZXobIXDhdFhkLCTbKLZTZG4Wv8+vRSOxyQ3I5rZ7w0phoMrLhvpMoArC+0DZQMSo6i9G+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U0ciQ9Ba+Bg/sQBBHnQ+oQmG76e2S7Brc+woCvVzkShNQD1Ki
	5p5DvB08gFzEjKo6RGBS8T2V/ElS0VNwgE/FYBd/I40JkPkmFrbYqCesL3KS/m2Nss4uXW3W8n3
	XBuxZ6zrvkciScpfFbDnJOdbCJvAwabzFSIlVpYYF0wtPeYhGmyxZVKOiDrL23TnwELU=
X-Gm-Gg: AZFdTZe4bFa9QEWktdjmGlWvTBRHhMSxa65KP2QHzHOFoKIr+CsEqvmRSFB+tqGrzFJ
	0Kzpqj9uDkJE3FRwPePuu4IeUsENTJvMjkOYqVPHPPXwr4f2QwpDZH7VznHx5gW1cy6tQ7vpQzY
	CwDyVywp0qr4WypUmcIDdXY1s0My0/s7XWW0xE5H8IX7qgUCUtttTUQUfuq7i39yzvcJmo2E3FL
	J5Z3wWgWeQW0PqnMgGkQwNrvrgZ1gNPinAG7dk9UAJJWh8zxdDZWlorAwlc85zelFJSPc1KP3eP
	/dUCYpg4fjmkmo+hfli3/KUiibK05pN4iAm8RTfOJpYKucjRwWiE32Zf5+F7/vT9szBJ2s5Nbk4
	VqDQQWQsfTqTxU7lxMO0VF0YgONC8mSOMhq/20irtGLVwWsDVTU5NSNfXNfgn0KGJ+zX28qcCLw
	mXa7MzdwsETLKto+XEBMy9SBDXdKNFbH27EScDBZlfvpJuzEbmxQW26FGOSL/do4wWaXshu6PfE
	TcZxSBD7hd9X2ISg2Ym9O+q14nqlTzlsE9nVl8=
X-Received: by 2002:a05:622a:c18:b0:534:20b8:5d1b with SMTP id d75a77b69052e-5602fde33damr31595871cf.38.1797330309684;
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
X-Received: by 2002:a05:622a:c18:b0:534:20b8:5d1b with SMTP id d75a77b69052e-5602fde33damr31595521cf.38.1797330309166;
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:08 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:58 +0100
Subject: [PATCH v5 07/15] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-7-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX1PbMkIrIN2zB
 NkTHi7fUqmFfBF2q4uRsj8PqjoTfBWhZHYquBpzWk172XDqysXalNrExVz596usRCxgSrXJG7HY
 2uu1htr9voXoa7ZD+tgwV1OrMUA2FcLQxDlRlJywKbsWdwepC43ica8522iDVQZOw79hAUMK005
 OO7pcKFiomRaSTG9CtnVQ3i554r8avTxfMLmTi2RQ7bWzQJqQzsyHnqCQcAfMFeZUppk9qHC/tQ
 5uwSeXd1qFIWtRA+UU1oDtuUQI8crDnQ51AWDE1Bi73D1E2VohP7KZwTIaf8Q5km5joGS9LeMiB
 hEVGm+iu6sebiOu0OR8LH/2JgZK/miP6VIZt3xc1WIp8cj3jvIHI89A1qFrH3fwu6GtHaD6drB7
 uAXPBwtvbnzB02VTI0be3T0xDxaPS6O5MNXYRZGoGobB6/AUGgt44S7qGHXTaRuP2ae6Dpe76W+
 r0/NaHPcRYusdRfODgw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211586 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=uYcjsKY6Ai37ZVY45MYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: XHLl5NmC2ICkMmN2U6YP8Q87893abYhe
X-Proofpoint-GUID: XHLl5NmC2ICkMmN2U6YP8Q87893abYhe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX53kTZ3rlgJoR
 j1G6xvc7EeckNdIpVHjHQucVgt3ZFzK77DJWa04XDnLrQ0NK4WOCil7IvjIynxTaLOaWMtCViO7
 cYzu1KEdoex2lYSyik6H3BfNDwVLeAU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame. Implement the sof_ts operation so that the
value is used for the frame sync event and the buffer timestamp, instead
of the time at which the interrupt happened to be serviced.

The register pair is latched, not free running, so the two halves belong
to the same SOF whatever the read order.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen3.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index e3a06b54e999434e95c5bb72d326fe5c81646879..183a86801e7b56f3e5376821ba0e2f0e9d6fcbdd 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -118,6 +118,12 @@
 #define CSID_RDI_IRQ_SUBSAMPLE_PERIOD(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x34C + 0x100 * (rdi)) :\
 							(0x54C + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x394 + 0x100 * (rdi)) :\
+							(0x594 + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x398 + 0x100 * (rdi)) :\
+							(0x598 + 0x100 * (rdi)))
 #define CSI2_RX_CFG0_PHY_SEL_BASE_IDX	1
 
 static void __csid_configure_rx(struct csid_device *csid,
@@ -391,12 +397,27 @@ static void csid_subdev_init(struct csid_device *csid)
 	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 const struct csid_hw_ops csid_ops_gen3 = {
 	.configure_stream = csid_configure_stream,
 	.configure_testgen_pattern = csid_configure_testgen_pattern,
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 	.reg_update = csid_subdev_reg_update,

-- 
2.34.1

