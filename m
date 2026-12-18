Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594992;
	b=MN2lLvQN3vOZMwdYcM6jG+8VJDxgcYD4wTZ3YpR2x+cTa3kNuttbbt/HZbq7DvXoD/RE
	 8koRAhA47EdFm7UaIgavUNH/YUeF6Ct/gz9Wm5OzS5klNxFOVc7eOD57m6yZkhaKzJLLv
	 wlC97bBP8nRgE505JDqiMYZkEHC/ctbEfSYEQ8DaNbclBic1WGb55YAEJS4vxpgb31nwo
	 +VNrWpEISY8R5fHLBps/7wH8GFmnVommcDISjuMbfhYRdsnXT8e7vFo2eaVfS3PFgoaSd
	 Fjizn+XyUtm5trAXOlG9yh7P2MV4ZEXn5eSnLNZv0ul4QUTDh3e62WL4JIbo8wkEwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
	b=w4aJrtOLJDc3+iAdMiIXaet6nz2bRSAN6hrh/5Yd+o3N2brPYdllbQwym53duP+wmBXo
	 VmwXT7JxypOVRlIHLGNWC2L1DnNOFCoJBXBSV4L3Htcb2kuchGJh9u5u7WUGLXkfs5FTy
	 BgetFafgx+Zh11lpQGa9AZwDNi0lpINTfGzYE06X08+hd2UqnTy3xq0ENgAXkcJknR3dk
	 uapaZPtD/nNmH3Yq8rsLnPXaZVU5+JB+AXbY8Quh6eZb/6UTnyEryU5uOswjP8MK1sRll
	 IvqDqD5OTc9Ba6vyxqUAYoeYjI4h2FZtHBg3RMw7iXvldKzDAruAmJs//r+4X9fDtRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dkvo/2qs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03312606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03312606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkvo/2qs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBft1J2436787
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=; b=inp568mTQFncJi52
	EIGRwkDV/wrcxNMXeQstt3+dFP5y3X/mrRvg1JNHjeoYfsfdQKdC90lA+2aSQyfU
	uGVAd4QegeeLhdd+XKMGQYt0Uw9CEFJ7sShEn0ZDOFQK1QplcrDhRHHHaaoFHQVn
	Krx0B2lZ+dMvYQPEUMdDzVtZi4NxUoj7G4I3/fWWzjSWYmn9iTAQ+ATYdxNzmmB2
	3aOOrQ/ZvjPgqK7iq76z6osOw2R45F8xtJJ8Dm5gdudi2vrNRU/X23yAfjG3/9Ek
	2WhtJtO+6ifWmTMHMx195Gh1Tcaq3x/CNZUh0SmTiivBwqOwyBsXUsfq1n90DM1k
	7Yu/Yg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2fd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so433938685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594990; x=1798199790; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=dkvo/2qs0Xis+LWA+6s0DV75dq9mLrOLxFvYiE9AQq+7OWms6z9nkra5bFt9eyvnhI
         OhCDIkvT1kpGnUGL07FUahPrVszWpbYPqB3g7B2YsH/TCBVfsVzb+DlZMFfoJw/hfiD+
         cp7ZjquCdF2TtpawxtI2dRXfkakTyQUqeFivEt+moOf0JPHy6v/OZNH+zYJ4mkh8U6OK
         DjsBjoB48Uln84vQRooLZi8CxkUrpUgRBdVDoV9+Jx6U2JxKMjW3UNV7kjInXrDejGB0
         L755NMsFJP2Lo5XEsDXomS6RTn67ERr6NyH4i4JtyjL4qZX1s11a+2ijPP5GkKsb7044
         er/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594990; x=1798199790;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=vLxjZxentSENDSidIrXoBy/ezEB2CQjSvAU8u1WYJYlZoNokjNkqz7shax6dpEr5Lb
         S4HyI+2H3t9XRysAQrQm8gsbXoBAj4VE4mnNxnrRtErb08vOjSw2+BK97cAG4Y31bjjm
         ugAtRT0fFyKeVlv7a9dwwGEmAPpH8F9+91+puCWzSGFABONzM0M4eetrDxb1zfzoWZcZ
         E3fU2oKciQ29caA3m3ozZ47qN13EkwPXcDsG3ItYc71Hi5DXPB1qj3U7DvJ/fESwWPht
         ZtlO8VZ526HxfAqwCcRVMroG1tgbP6TmCiOFyM0Po8ewATePZJHXyn+X1PxhbtiTHReu
         PsYw==
X-Forwarded-Encrypted: i=1; AL+hErHMBWIWRJsUa6lSx1s9Ua2OEoNWOmJ2udedCS/oB0NsmQIEHarEhApwU0akGj+UsHUX9azyl4G32jhntdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZoB1rLznSrGtw9DUMCLF2BmhfdhAs+LxaP9UjdvPxauWIjsPY
	c+G0goriFq4CpqzBIqopfd+iDjb9VnJ8UFTUtQ9mslAC8qNsAKPF0d8JO++XTlXP5JSw6KDq9aN
	eC/TtCh4ttqczow6Rz2PELqesNk7Ldj5cVJDCBMNgqsDIegCEL8AVHeePQ6XbSCOdMlU=
X-Gm-Gg: AZFdTZfKWhBDWrvZSoa8cXD3qqm83WeP8dozo5ZcaRi/Skq3AopsBUnelc5siTNY7cD
	xZoFcc1YfHWTiLcnppWF76N3v1DvbPYt4QQBLcl1YoPmIyZXAKQLpWuVg+gz9015yJXyGT9g9Hs
	NzaLfPHFPmiI2koSNPr02U1q4TXw6kPJsEUSPXOY7duweJ1awAARnLAt/q6JaE4yH71+caDy6Xu
	3l/T42OAgMOgmA+VUKaQO3MQH01YQSuf3Jz00bY6FChgbU2pwHRAPeHhgonYiP+GcGRo6EORgGj
	+KdUvXxj5FDz5gtpqQxJhcfq98oo2yX/aNK+tWHdDzu/Pk/tIcNo0NzR3skNflOjl+9osHIiIMT
	1y54nmKeMMrjuuSVZLOY7pndELuZKS/5acAmnByoU8DipLH1rxWSiqqc7WyeJXa++0/nag7p21k
	9BIpoxFI+Q5LvGpg9YKvz/AEXnseYUG9QieH4YmT1hrNwsyvxlCf4SpIkK396iSFR7TMqPasES
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997777885a.0.1797594990141;
        Fri, 18 Dec 2026 03:56:30 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997775185a.0.1797594989585;
        Fri, 18 Dec 2026 03:56:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:44 +0200
Subject: [PATCH v2 21/26] media: iris: return dropped Gen1 capture buffers
 to the firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-21-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vCUO1s83d/D6xskO08zxe4n52qa9QCyJyG5CqR8MUhc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR88JiKWhbUZHkr/uZzzCVpmCsl8Jl38JnuA1
 XnEpywVO+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPAAKCRCLPIo+Aiko
 1aAvB/0a1W58IKSBS6HAMXY7QeR2ItWXGgLlP62sV/FCnSqwohXwO3gB0D9vCWx42k73DKGRIwS
 Zagg07VK+0HvxcS7UqpGIasxsXKrg+O0uCLtrDK8QSZPnLA59nYngAnayV94WlSO4/NLnXlqu+9
 9r3tlnb4NPPd3gj5p814rngzZSo6U2ts3iKi4QPhdmUQUsUYd/6aWaMVuEPlZmKzphbGm4RIa1N
 r9J0aQJ21l+EtA40dIGm/sI24nMokzN4XULwWK6i7TOSvCk5okHuwsBFmoTfddTrXxAjAWIOwCX
 SiLv4XQ6Mb/6itsUrn9CK8w8lMyWe58peNjM4NTLkNZnnEtU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f6f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwhxooiPisd0A
 71ds38KGDCDH9IEuUbFhBVUhgU3nysaqq0wvUmKqupPhL6xLmCjJ1HmI0gwITAzsQ8UQZHvcMU4
 mZek8mF2bKxnEi+ZDjgWZDNgEX9qFEZWMtFCzuyE1sJqOpMuqQzO6K3mdlXWl3By62gjwIC+Hyl
 xzlWSDBcK2xml6xaBf6w0kGnN6ffZ6JbmpVf1qQEAeqctOyAE0lvPwL6X7kdzdSgRYwzlQ+3/ER
 L5YP27PfN+WAk6AWiZu6mqpzizXu1wzEBXkW0UN/rBWe5G3DVq+oPo3zyE5ODi8+w0GZ3PAj/pB
 fg/ARDQLIwexr8MXucTAeNWCyQAIrZQUPjJwuBAVRkZxcRzJ9mGLTGjP66FzFq8Z0xRKDg0TRHe
 R8vLNb21lskHDp1t/tP4RReLceZEwJZWq0COROS4LTnEn9jEON1rxTD9P5w61A73yCwcmjDOeQV
 RlIlp4yM1hNzyOp2fNg==
X-Proofpoint-ORIG-GUID: 7uhimKaK4rFgtIB_GfHOsyfFNRpyvpFc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0i+UIijdVFJK
 nXXvp3QdHG6B/4fcA3x/nncIXancVQj4EUnFX4QD1nmy3qqUUTDPMHlanLQmEuj29/2XOpZ+lJB
 6/q/jrWRza6cTA7BODk62kSexiPxNMA=
X-Proofpoint-GUID: 7uhimKaK4rFgtIB_GfHOsyfFNRpyvpFc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Gen1 firmware hands back each picture it decodes but does not display,
such as VP9 hidden frames and HEVC pictures with pic_output_flag unset,
in a capture buffer flagged HFI_BUFFERFLAG_DROP_FRAME. The driver
completes it with V4L2_BUF_FLAG_ERROR and no payload. GStreamer drops
these buffers, but FFmpeg outputs each one as a frame, which fails 17
VP9 conformance vectors, among them the superframe, show-existing-frame
and intra-only tests, and HEVC OPFLAG_B and OPFLAG_C.

As done for Gen2, queue these buffers straight back to the firmware
while decoding. Buffers returned during a flush, a resolution change or
a drain still go to the client.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 5c39260df833..069d7f9deb9e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -478,6 +478,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		return;
 	}
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    (hfi_flags & HFI_BUFFERFLAG_DROP_FRAME) &&
+	    !(hfi_flags & HFI_BUFFERFLAG_EOS) && inst->state == IRIS_INST_STREAMING &&
+	    !inst->flush_responses_pending && !iris_drc_pending(inst) &&
+	    !iris_drain_pending(inst)) {
+		if (iris_queue_buffer(inst, buf))
+			goto error;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

