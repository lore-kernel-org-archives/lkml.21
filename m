Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126905;
	b=2NwEcco5yj72qTvXrj1jHSR8jaTlaQGPNgoMJhxYhJMi6HJhletVOPYuc1AMzQBh+M/X
	 fA8Wlh8POr0gvPQPJ/ugMYnLeOc5Vm1mUBXdA4wJQlkJ7q8SaThJdX7kRrFBIVAaFToDU
	 637jyDeHm/iEIvO0nYlMIgczbyy94ABQvhZe1/NyPHvV5kuaNYfflb8bSdkavhR4rfNX+
	 +0ODMS4Wp6nnIWHwoqIq5g/QXLsJq2Dss72m61a5FaF3dnwWVKTwoG5KYYMckwPGkYPgw
	 CULouY2E031BiNiNGSpOXBxg0ghIuuog0d7boTWzegm6ewYDOAKykhFM3HU6vK/GlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
	b=a7KOXZXEbcHiF9jLLA5rYgIzhp8RMj3Rdnwcx2lY08wfplS+wtFiff6CvKLZdargBHkK
	 iK8R2ucp9faHOCLwsA/N8SZW6eJJxaaJoopOTqlwXf3fRCseopF7e7cO/gfJM+izBGwie
	 bImipBbAf2U95OXrRT2IntJQaE+Kf4OQbpZWT4SFA1efBC9fHNPSCubxeHhsi33oTT48f
	 pvuDUseCPegfPFHUAKq2LDpnakK6Y0c10kr+1HGyzdXFzd++vpidK4Qn/PDqLnrl4wjBX
	 OdpwO4dYyJ1cBS7i2tYiQ/h7GBvsVrXLhrP2GsdlEt2qpqfEpdlY/Rv8i8SxcMDI3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AW7lPW/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D922606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D922606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AW7lPW/8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbKi9072998
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=; b=Wxf4S5q2SJEN+BPI
	RFer1Y+VVLZ2D4PM+bzL64LoMZa/o8gEI2ZE5JYO2j5pFMjafWLe2dxlydL3VDUP
	axGqD92AFVgx/Aj4PGQFdHMLAvMGEl2kvp+hxXoiM2lpVQBjv4rRlG05ADYa9MLk
	z8/ZvGsBSW6ZFEgv1m0chkbzmTQ7P3mECgnpVOiQ8MUD/p1af2BwcxP2YGAzfnHc
	s+bOVVww0BO9c5491vK7Q1cvoAQ7oEPhn44FXD3HeL7sWkyHLra990E+579E34qE
	8PEBDOvIbbZSIKsJxvKhxDVreL9e0Od8LpFKHlH+Df/f4c1mIEgfgM3bCAs1XL6m
	clvamA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkstpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d32919a3so62538456d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126903; x=1797731703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=AW7lPW/831jjozlWGzcS73WIOt/e+NFld4yG/CAyeaNdrbeRgwAdYrdtdg0GlKJByy
         K6w0TCwBTFwFUGo3aF6bwZgkLn2ASnmbfz7EZ1r3WHdv67xhsjGSwJdGP5qt08Q/VFHs
         Jzy3MKhlQ7JAG7iQ94sQOyM0leCl3AO+MqWSJsJBNmeqm7IUvuigXMz/uc44/6bmBhnf
         oN5FmMzGFIwEeRFmHgQBYcBXKN7Oi5zwgLgQEwYNmq4uY4cxMRjoWjA9kSzvgm5ulxfw
         IsXn4g+u6dz9utgmfXtStO8qUz9gsIM5iYwKljEiWSzX/HDh7WtwLKAVaM37xsLnBtPo
         vyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126903; x=1797731703;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=VXhU2lS0V070blpmlIyTJHTT5TSX55nB4E0GVZqzs6rIcMmgkwYM7P4psvcYP7cHVa
         6tnFmxyeQlAvXD4X5GHeqN+vMv//0oVzHIR+Hy6DTRZqicDoZPcp4FqcXWWiu8cEM9+2
         0uxetGkdkUucc2e6h0Bdl4OQWawOe16gynFc65fbAYXiewfYhL4VAjcxa1vEZ+JeIm60
         z6lNlRfbTUjPlCh7VDTa08qLGjn2jDaLblL4uaC9BIQ32shRjvKXJY2iMRhLvmYBL4TZ
         /CV4grTHNsszPl+RZNQoHUMzAJNmsrwu2cBf8Swb2mBBNRzQkHIKyEQ0T2crik7VgKRQ
         3xQQ==
X-Forwarded-Encrypted: i=1; AL+hErEylBX7mH6bCqIlXFDGk/r5i8D/OqEnFjHncYpPjW1G1yK4k9BL79XImwsG8bvNi3Xb7R4ODOrqJYn2VjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f/uZyFMnXXzZlGD923mw+OhGYNzR/CuDIipZLI18aOX93tDNV
	S2j2ZUnkTpTR7AtmUen71VpH/tmptoBWzXQ6VqflWH1+/151YVOPW4UW1tJTypPEP8Jmrhu+l9D
	bQL4uimUWxDgQPf/KIur4jrWyY6c75h7aej0gRlW7ZOEQudL3RODfFzCbtqQ1suTLr2B/Uor/su
	k=
X-Gm-Gg: AZFdTZcXfL7HyrNxj1vmjUeSqlRNvFKBY1VkGxgyAq//RQ9E5mQ/jbY8axqcA51GYxh
	AQYPElaAklZJhq56HtNqE7bCK+aMnXwZRQdRNhqOY5ClzD80w6QF09raQz3ly255zGDTsaHH9Eh
	2GNh2o+3mq0cGxL6mbrY/blDQKq2l1Ikp6PBPw5B99k2hpin2OJjx8n4VzE0WZDIL9FaINmBmNW
	U09PmUYbaAYVgxTwQcHhnM9OJw+md61rEy7GmOekWiGbtnK6YUo7b7dioCmmnOEwqmlXrYGC8nc
	3dldsyGKapyoFdxFrgJuqzZgZvoS6FTo46doXjLQNCkA7P7thVQTAVZVfr5z6qn+Amkf6Fs+xgX
	UicesJcdlPd8I6QfeC24h9WypMHsU5dM5DGTu/kTf259E68op7PN0qySGjjLR25SY/4KhyL39td
	nAXeZel+B9ckBh5NHdPKsRuD55u0pTnViB9RNmcs7A+w3A0SdPuEi9d7zDHO4ZYg==
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7604151cf.42.1797126903367;
        Sat, 12 Dec 2026 17:55:03 -0800 (PST)
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7603941cf.42.1797126902855;
        Sat, 12 Dec 2026 17:55:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:55:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:08 +0200
Subject: [PATCH v3 15/15] media: iris: decode interlaced H.264 on AR50LT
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
Message-Id: <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3380;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Py+5b4+CPqtQi/Mymi3WhuPcWoHmh+vzfRfC7XMOR24=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq8RlHkTDRM43mLepFnKd3L+zITmfpQg9W+R
 jpHxpPXM36JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36vAAKCRCLPIo+Aiko
 1Zw+B/4/jwSPZAve7q2Pjh1pEktCxUuhrqZHd/Yu/8ORzVOO2hJdExXE7HhdvzFd5PykbXgUWXW
 P4zyaMvXlcEwxJ/Fw6eZ3S4NLRUJ5nA7b53CXLxT0t0Im++s29+wLbXz2SV97P+x9yWlCJQrrBn
 e7daFeRqnAtpW0JoZAyDfogakLtV7hYigzA2rrS+CiXT6u0pYhyoU5bkEtzxPjcHDHnHlGcr1Xz
 gqdIaeEiVLOH8vCa+Fz8r2ftRBm04C/doEFGh1anFgBN4hpvjY1tpVxnrkasau2pfm+2pEmaq4K
 AjkTSpuG1g4oT9gR5gkRePuPae+AiZpuO8SfHAkaQa9r3gqZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX91/Y4wjYxKa/
 izk73TXQ/xA3HEalaFqsVmGfHikVLL3O95BF+nBcGRvOd5CvaLHiO6LBGLZtgK3ezfbhPB5VLJP
 UkVuRzk8dqsfnPoC9wqDDHRiTq/82Kw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxhY5u6K5EHsZ
 L9UsdWtAMFSk3cJuDPtNvQ/C2kCKGicJ+wwx0SPpP7YLpkh4HMtwvDmp1ioRMWftv0W2Qd3We2X
 Hrg62zU8WEfMf14O2G4P7Q54M89/7k5stP11GNgoe4v2rGtGV3p2SNfQOaRhIoqwwen2Vidzo2/
 SLt6x7+pmgklblybo+37MNLHImVKAwLFQZbofotw222dLefrKlielRQoHEVcu2zdGi23NLr209B
 BqwNaYKeOBE30bEXl9uqL7nK0dbhNZZDP4nzLPFgLAumo5gSfnYvarcxv6BHFV/DRZxI6bZyr1k
 8t2DLF+8x6mn1L9aWKPR6VpHGY7ms3nkMRI5GzS6/ZQvs1jMKApmn2ybVVAHOGqs8RQXuCzsBGd
 xy6dg0gWoMQFnIUZrs/Med//nlzmsCOBaId0o2yuspWCtB75N/ik9O/CFPwEaImbvoM2LVzpi0f
 27EFCGtQw0z3fPcxlvQ==
X-Proofpoint-GUID: 45JYm-ZD3xCgCmqOZpSJHXlIdjd89KJb
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dfaf8 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=u7bP3Xkq4ooM85MRzpEA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 45JYm-ZD3xCgCmqOZpSJHXlIdjd89KJb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 decoder refuses every interlaced H.264 stream at the sequence
change, because MBAFF and PAFF streams crash the firmware on SM8250 and
SC7280. The AR50LT firmware doesn't have that problem: with the check
lifted, RB1 and RB2 decode all 48 interlaced vectors of the JVT-AVC_V1
and JVT-FR-EXT suites bit-exactly through FFmpeg, field, MBAFF and PAFF
alike, without a single firmware error, and venus already decodes them
on the same SoC. GStreamer decodes all of them but the three labelled
Extended, which it refuses at negotiation.

Let the platform say whether its firmware decodes interlaced H.264 and
only refuse such streams where it doesn't. The firmware reports a stream
as possibly interlaced without telling field pictures from MBAFF or
PAFF, so SM8250 and SC7280 keep refusing all of them.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c          | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_platform_common.h   | 3 +++
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 8073e98e2a8d..78b84e2a6eb9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -1076,6 +1076,7 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
 	.query_buffer_requirements = true,
+	.h264_interlaced = true,
 
 	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
 	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index f7b49f22ded1..3bbfa34b8b8f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -295,7 +295,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth ||
-	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2 &&
+	     !(inst->codec == V4L2_PIX_FMT_H264 &&
+	       core->iris_firmware_data->h264_interlaced))) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index a949feb6202f..5449cac25fb9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -277,6 +277,9 @@ struct iris_firmware_data {
 	/* Query buffer sizes from the firmware (pre-Iris HFI Gen1 platforms). */
 	bool query_buffer_requirements;
 
+	/* The firmware decodes interlaced H.264, including MBAFF and PAFF. */
+	bool h264_interlaced;
+
 	const struct platform_inst_fw_cap *inst_fw_caps_dec;
 	u32 inst_fw_caps_dec_size;
 	const struct platform_inst_fw_cap *inst_fw_caps_enc;

-- 
2.47.3

