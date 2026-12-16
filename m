Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462913;
	b=3PiP0vyTw1MMx8qFsJXZtDrKVe0DnMYxWqBaprHBjPbSRRZf6Q/hfPQHTqMSTEFS3yoA
	 u009gHEhqZLXVqePXqe3kztSP1EyKqtAwRt2/ER06tOTHRf0B5IsQvBwbRXDi5olPPEMZ
	 JmJgF4ih5nfvb1gO9vBxfai2e9Wybtp3ma+B0Wo6yP5uxnbdoMrzVSAAWVrJMfOQxyr0q
	 5hZZUricmvVeCMW8n6r7vBewlx7uModCCXQqMnqtQ/aPyf7x9Uj870UPaGv9aCVJJC+GI
	 M6Z9UiSsE2WcQE7U1HkLGuBEUCxCrQ3upI0Reogr+OJVn1NNKwYKdiaues5ASW80E0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
	b=S12UFIk96jgnFu3fAy33uyuV3NNCijLJ6fD7LmcBYQnwk7VB4sppw+vOPN4DBrL4eYH1
	 qvPCs2zoUSFLi5Lix1kPAjVSqCxk7HtEo+b9D5djK6mDOdKTBqSxKSnzGRTc/BTtblMBG
	 a8M0eBnE8a8OntanWFDVM2l3xI/ul6dzHWm1gwQToX/+/7oryzG9DwFxqLn1SEW0Dv365
	 QtyXw7u6EN51hbYtKAEneFx3TXPCisPQDlTCs49T6JWQ2e7p9xcyOE7pauY+umqJqdMry
	 cVNIQzrwidxHF3bu+J0ftH0a72wZCNlhLwAF+qNvBnWe12m4jSJExRySr3ywEyPaOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F43AADgh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42205606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42205606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzGcDcGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F43AADgh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6im22540305
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=; b=RzGcDcGMACtCY9Uv
	MTx0Fuot2R7IqxkqavucgVy3U9D91p2PK8q+MVaFVk+84fDAA8IUfzLM0ETZY11N
	klqXRl/uihAKwKxKDWWTOULKKpu12zx3pBaPH8k4iGadAJxsRbJUqzTORwNleK7W
	42UsqUlNEHHWpt7bMrk+3j7w49pL60gTkeSZfL9jYv2pEuJqfmUEu3JoP6FxKYAD
	ku3p53GU4lU9mBLPNCSkKkQ6qcfxw4B09A4xr/5WR73D/f9ge7dmJoI28J//PdFe
	YUPbRY7PKiERKgi8Mda4q+AppfasaqVXgHcTczm3toRySYRwbnmkl5BYbN2WOLgh
	fyj6rw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso28529385a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462912; x=1798067712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=F43AADghC4QiZXa6j/kUKHcgeGP9QCboev1QxrvNiA06fBlJzOgIV6zdYUaDvqFHfs
         qvPV+vu1PA7frPaSnLWPPrvkm4GrJmxbq+tFxvPJfNKdzNpVSqJNuV2YEMUCFZ6JbhnP
         E87Xqai5gegsF58ezWxmojn0gftlzc99sjmP8x7p0xmgBWvN//hSKcudBs0Lj3AAzSsn
         qKuTnNVXO31s0PiiklHiA9QY0LZ4sEnEMG5QkFkcVWU85/rz9u9dGPVu7CMnFnvpWZ9g
         3F0Om2M7L3xxysW0oMdAYggh7rZnGKjbIG2oDoz5Vfkci7Rftd98LAa7HBkJVtZczSoD
         HTcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462912; x=1798067712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xoFy3t6RId5FTffEa7iavenntk3Ye9xtBsGaWb56dvM=;
        b=CmRtcLRYA1ph70Vg+VOZRNokQa5ex1d8Rn0A770O7C/gOEaapuFICLgkH+3+ozfCDY
         t44lWN2JQs/GcmEmeG4QvOruG1LgEJ4E/500zS9RgSVk+8jeZN8k3hsaHlsUHxi0WfQK
         CQoB2dOfPalAldVbTeYgKdtW99snJyd70uRbIAySlOCq7fPzB/Ai/HtsFogGRc/3+lYM
         WLX4hFdMzkg/WfqWBnL/x0v/tKCaUGdWdkND/N2MdGzxtrMxnSTY0LJq4kt3qcPFV/5t
         PvQ4voO0fCeG+e2gUyzSJlf1auLA21Ul+Rr1AHK3nnPPqRwSjxd9Me3S3L6D1OEutf12
         BOjA==
X-Forwarded-Encrypted: i=1; AL+hErHZL0tD1Xb7VAWLosBPmWoW1o2rzk40RoDzUypWsXb7mSoLX499jprWfaHzWFsOTPaBc2xlAUQRkaMj1pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gn+5UT24Iio9yVNwWh8kBlV6tyVxbN75lBRHPUgGe0NOlRku
	bE42jpHlnY8WlU75p5Lzpdft+iTdj1tYH/HhzcoTH1/CcsKiDs1m649PW/k2alKdPCMoA6Qwydx
	ZQGOtTjc7oEpjQ11k0hDY2RJFSugTIJwnK8S69rnTl5gjggEw32h8YjuMKrW9aJTCp4nD7PtVNa
	M=
X-Gm-Gg: AZFdTZdYoS/+9ZY/nD01DwrcciAy+e202ofFX8jXgDOTzq8DFTtr29mlGpuI0tO+waH
	q7khx+D74ExMv9KNLbhXL1M6f+yW6TEQJjWakBu/HEUIQb5qW3oo8TEtdiiJXtADwEvS5aQjoCr
	n5h7dn5S4F8RMAqyXlmOuBuc28639h4RGAhFL72ILN5TfeCUUmf9LrvG+wTDPUtusi1TnTgjiDy
	4nTMCL0ZxyadRoAndSypNCmT1W+mtnWVgcPTKp2zImCAZgQbq1fQ+zBjnO7k4bXnqrVc5Rig1Hl
	ED5YZPultNaiLRKeffinCxwumYJ05NcXQS1fVPnd1nxn9BZ24oAhyfLap87YNIlGftL2V7f44Ns
	OwTRMj+gQfTmDbr62WNvFIY3Du7hJa12Lzyp74o9ZRX+kBbLVT30noQvUFydKin9uaYWlvtTYIA
	1soWXRDDq8MUHMx+QaWqyMYi9jNe5UFMgI+PtvigFkSo0Ar4ERwo+q3x2bZyTsn4fSaw6mv4jB
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715436485a.47.1797462911196;
        Wed, 16 Dec 2026 15:15:11 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:949:7759:7fb2 with SMTP id af79cd13be357-94d8071459dmr715430485a.47.1797462910691;
        Wed, 16 Dec 2026 15:15:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:34 +0200
Subject: [PATCH 03/27] media: iris: keep returned Gen2 DPBs until the next
 keyframe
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
Message-Id: <20261217-iris-gen1-fixes-v1-3-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5495;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JEhfTJJ+bFb/S7VK6PDcpFiz+Q4ilzlU61KC/1DVlJ0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtgZriuKkQy6NvpYq6inOqkyCMJ3CfSlm80x
 Q97jH1v86aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbYAAKCRCLPIo+Aiko
 1ehwCACLWHruF9zp1DP02RtxcgudtQ4GDHgTHRW+xVPfpnySDz8cBAEgzo3ksn2NLYE7RC5mUb/
 +DL1tF8UUgyErPPDsNcC2JIof6/Y3XVEPrX3wBNq0hPvF0QPSjgCyUQ8flFoiFhVliP6UtTGNev
 U9pVpOrx1M1jGbUEbuHFYUz71U1hGiJfZWVgP0cGuF7+i8608a02sybW+D+JSd7Ke7vFW0MzrBr
 9hNMOdOkx6umuh/8gi/9UhL9kVLFRqhlugcgAWx0DCgw+bH30U8bvoSE0Pf+i3zx8BjNH/Rtb+O
 +SEWZ0fQRJ6Bedpjj4/vATZ8Ss+IEp14xxBerhSDK+QlD7ck
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXx7hOcvBGazZc
 wD18GdKYws5kNX6ZE5WW7PVGlte1+q4sM2h1Hwm4rGwYWrKAK9p2o+b2ktycPRt7qhB2zJIx4nW
 qakkFjuxM2NH3/g+MMTrq13YSfPkqIhoaddblyMqfyZLGETxZCOE+DeHoYFG6spPnd+LtSYvvUx
 0g1KULZBWiGTvFaCuse42G2utfh5bDllwJx6fjYLOcbMb2GyoOxqj/eVU/DTkImcca2dH+ocZLT
 04qpjoLX/YZsTvPKoKhyrzpoqUXrkPDK312aow8xjcJJOH9Ss1mUYqK2tQG+YyfHRjpaX0QKzA/
 MRel2XrU3uzNmPiSzhoaCIIrXb2dv+NqtNfBdiY69OBQCud4b+PVhvVGyv+YmgbmXd5lphHblr7
 8s2tr9u7LISCoEknFVknzn8PGFyUYaKtLeWb3sYXFhsYzyRB1o2FszlxrPsmpK3XgHQkIGyIrej
 hllk35CiV96IkDx3UdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3msgoPcxukWg
 RjVTiYr6ZtoWyM5MNGDTkiar6vC207NhxsLVBJQ0IusITkfyRU3HQtdI00cAxcJmPmLUQhMeScz
 7uV+RcRF8aNkcqSwqL4bVhznhs6Go68=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b80 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ii3lDhZ7sHkUyLQVqDMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GUmDJGpmZlL5OcUk9DdiephaFUm_ttSD
X-Proofpoint-GUID: GUmDJGpmZlL5OcUk9DdiephaFUm_ttSD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the raw port of a Gen2 decoder is stopped for a resolution change,
the firmware returns all DPBs and the driver frees and unmaps them right
away. The firmware has not finished with them though: a VP9 frame after
a resize may predict from the references at the old resolution, so the
firmware reads the old DPBs after the new ones are queued. On Agatti
this hits an SMMU fault, the firmware watchdog fires, and the following
sessions fail with it. Every vp90-2-14-resize vector triggers it.

DPBs the driver asked to release come back with RELEASE_DONE set and can
go at once. The firmware gives no such signal for the others: it rejects
a release request for a buffer it has already returned. Park them on a
per-instance list instead, and free them once the firmware has decoded a
frame that resets all references (an IDR, CRA or BLA picture, which is
also how it reports a VP9 keyframe), once the bitstream port has been
stopped, or when the session is closed.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h      |  3 +++
 .../media/platform/qcom/iris/iris_hfi_gen2_command.c  | 19 ++++++++++++++++++-
 .../media/platform/qcom/iris/iris_hfi_gen2_response.c |  9 +++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..681d085b6e16 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,9 +33,11 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	struct list_head		retired_dpbs;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst);
 void iris_hfi_gen2_response_handler(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 73c705e562e1..f9827eedef6a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -846,6 +846,15 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 	return ret;
 }
 
+void iris_hfi_gen2_free_retired_dpbs(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	struct iris_buffer *buf, *next;
+
+	list_for_each_entry_safe(buf, next, &inst_hfi_gen2->retired_dpbs, list)
+		iris_destroy_internal_buffer(inst, buf);
+}
+
 static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 {
 	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
@@ -871,6 +880,8 @@ static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 	kfree(inst_hfi_gen2->packet);
 	inst_hfi_gen2->packet = NULL;
 
+	iris_hfi_gen2_free_retired_dpbs(inst);
+
 	return ret;
 }
 
@@ -1155,7 +1166,12 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
@@ -1385,6 +1401,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	INIT_LIST_HEAD(&out->retired_dpbs);
 	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index e836628f4fec..f45b75575a3e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -390,6 +390,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (to_iris_inst_hfi_gen2(inst)->hfi_frame_info.picture_type &
+	    (HFI_GEN2_PICTURE_IDR | HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA))
+		iris_hfi_gen2_free_retired_dpbs(inst);
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
 	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
@@ -447,6 +451,11 @@ static int iris_hfi_gen2_handle_release_internal_buffer(struct iris_inst *inst,
 
 	buf->attr &= ~BUF_ATTR_QUEUED;
 
+	if (buf_type == BUF_DPB && !(buffer->flags & HFI_BUF_FW_FLAG_RELEASE_DONE)) {
+		list_move_tail(&buf->list, &to_iris_inst_hfi_gen2(inst)->retired_dpbs);
+		return 0;
+	}
+
 	iris_destroy_internal_buffer(inst, buf);
 
 	return 0;

-- 
2.47.3

