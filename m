Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594981;
	b=W3PGPvEdFc7l/AyTkpqx7fk1MNGvbeOoSAPUg/MEDfHYp0AFlUOFA4zDttsRurr2qW9Z
	 qu88FUy88DL9zWA1hiBov8h1cEBSKwPl157wD1KY063K186qOy2QdBgxo9uWM0eVwMSdq
	 7+FbUzNVpunPFZkO5ymRv6UaEigJLQse4SfWMqLt69k+BiVMOLJI056ktOi+1UzPV6+FF
	 ImXBqsUJcjxRQmXAv15mo1VSDEsPzYDETR9UWM0HgQ1ZTqw4aZtu09uARsqKDpXdfS+7M
	 p5+IIsyjbaZqhhkYvPN1c63Pea1CRC5KhAGkwBpiHCd8lPHWAXoiUIV8u+CQeLmoKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
	b=s+5AMgLSW5ETnn8cj8VA5p25NloQgKiFMkPNOR+mKxJMgtg4AlxXZrpbvG/ny45D8+s9
	 IUUCYbT43r5o1GvLJEisOnzPYyyvhTNfj1obgTga/HqupbynlL9z9LdwwUNMQZpYCa6ho
	 /dj0hjXAdjJCDweTP4xH6i6QhAdmt3r5979AWD3wYSYAzuHOQ1c0RZ2cDIEbgHZnp54hd
	 gWnOSGHcVM74YD7fc9jOU7Hi9QTQPR6abrUh3AUpFX0BwNZBj5h/F2R5B6GshD8XzUkXK
	 lqqTljZrXAbBm/lwxR1bR0RdvG/QevATyPuhdKfyZjYOn5XIlqzM9TrDym9Wi7ju6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898C660A2620
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898C660A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3b1173439
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=; b=TO0kX1F8P/oQqCVD
	7QNWuBrDnshL8QgPFgdd3KN3wkQ36KZ5VJ0y2EZctxU7tq5EUiKMEXa+s2nzF5+R
	tEsGgmEV+zknKy42XJy6n68x9Ci3FiuZzukUX2Jf7K+nyHpJHqbcuHLcWFBcD1EP
	V9SKS3TFNs6ErXda9mTYwHmHyBVbFUWUyB0yBM8Wr7a80KhKc4vV1s2/XrdWaAWM
	OyvnR488oX4scYXqgto4c+KTzMqErWlqV+D7Fp3PAgCO0YWUCh3iXjdltt4V6ki5
	hMgYl1dlvDP1We+JY1HrvEK0aZ3IPctyq8ea11fzVanN6Jx7WvD1y88raapa+Fb0
	XnFBsw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so415881885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594978; x=1798199778; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=bB5mp0cQkFlQTlDaEHXzqgivnPpUUtTmSod/oV0GgmY6KSRd4mIZtjlxSmc6uDzdm8
         Qm0o6GOoLVlQTyWxO1xH7fDShNcmd2zU9L0X2F3XOh8jr1maQqFeQWwT6ijluKqk/cP7
         D7nn+RvUeMcvjTaN0y6V9KZeLljsmjubRBpWcAR4+IRbeZbyfw01gl8YAaVOtkqbCpaV
         Zv0ZHOprHPr+QvaaifAHHQkBGh5v7pcOTNxscPh0YsWRK8QGiCjSjcetsRKX6flTc1Il
         ucSyyBJz6gHWlVQnNi05YBd9VAKXzkxEzLDozTW5jwnLEPhnUXonkQKp9bi2Dd4/WR1s
         uOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594978; x=1798199778;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=y5DDRb69xZS5gi4kRT2BaWnn0zf0i3KVD59Z2VnCHzB8teKDpAVpAfGqGAFYIkFNgr
         6/Nu6E7XK0IjmXmb43BajVKnvew8ayL3VAuy6nnOo8lnmiJx44Hk3CQf+IthJkT4XNCD
         Bhcp+Fu7LTc8K9kFmGikC1drvm3DqiZOo3cTdyVKHxXMD2u2CR8yff/FSIKUWvuI3ouP
         /8eOfH7eohNBxW6IJe9pJm+Uq1tzvLAWZ7bCPdTlmi7cgUWaZdwLcf6YZWioLGCoh0cR
         H/D9pGdXdyWCClB5UymCVY9IztvNPZALs3qR50xBm2DXA7qubd7gxzTcEma8fBwcBx/1
         MlFQ==
X-Forwarded-Encrypted: i=1; AL+hErFDDbccInFu1rLNZJwOtrE6HcMyOucAqWTq/wPlwftsOXk4wYWbOvnNMgYY01pqH20SfIrWuhvEHH51dZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM5HhALmfUJLKTadbaVnWSnk+YdDWDFk/nmAxSLe8lBRsRiNHh
	4IQ/GUvPSzkbxasDwmpmZ5ze9R+wy+12rF/a1t7Ef+hIb8ygyjm10Ri02/sqKrFiku8f51Pq5Nj
	q9X1ZZsBmpO35PwV50hyXZqvtP0sofahkwE2Jop1cszIhkhLKIofzqS4bCJ+Fl0knneA=
X-Gm-Gg: AZFdTZcb0ZHKFtS7d6hoxNSYgdiJK1pBFhWUDa5/9byHY051qDJW9NCm4Ve6UcKtuq1
	qpUoB34fgVhozWenT85cCiTQKAqpYwrVChhQdDjYvRgvK6MBFBR5z1FGRtnm37nUQOElfHkukY8
	NspTEA0lnOphztgzSgWmR7/+yAfuT9qlfSyXyBxx1fG82+EDtLPR626v3ayXQFaAaXOqdU11v3e
	Mx1EvjKYiMKF/lTZOB+UCoHTQwKE7EUSXCxYMDFu00ICJqAYeHgJoNQYuzDQ3sLtQBaLtU4aBXd
	Jo1J2iZYsDZMOSdFL9AmmfwnpNUHgeJs0nmyLMjVeMTXA39Kf19ioscqB6bW529zPdr+BM4RbOG
	EQ/HypD8wX3kjf9D/A5Fdl7QAc0DRPhkkqXhtlGwpnr23SsbThAKSVgPBVLKgJ+yomJ39e5K9dF
	Wtoo7D2GlzD3SjwtWtDOHBcIJtiTbwuO129iUx1d8tsxppXIyDB7vVPcMYo4MgcV2zyOCcdxkM
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880386685a.19.1797594978488;
        Fri, 18 Dec 2026 03:56:18 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880383285a.19.1797594977897;
        Fri, 18 Dec 2026 03:56:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:38 +0200
Subject: [PATCH v2 15/26] media: iris: fail the queues on content the
 decoder can't handle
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
Message-Id: <20261218-iris-gen1-fixes-v2-15-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i+SZGqQ53vW4WTJ//i1mTHuzy/PFMfwyKMJ5bB1lQAU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84RO5auDe6eKmvI3bynoO2r/LlaAFK+HNMx
 PqVpZnWB+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1aO6B/sGm2P/R5gdGLLKh1piFiBVfZpcgmdF6yiDdkwd/y8AucEIWUsEQxCiqVAlmCrZL81ie1v
 gjF36c6HYRpkrM/7T4Qbdh2wSQw8+lZ7rDgBqgB/YUxUuCEzdGHzLn9s+20IpDMW59t4LV5hgaI
 SM9W4I1gybhxO6AeDbH8sMGlJPaUS/2OxJCBazEom/6aGEed3W1UYXAA2P/mk/G8kuE9Go8a+e4
 wkbRBjlvR7b8sJkC6/XOH4VHAvtGS941AjmZ1ibohjjcRvSUF+zXagbDNzaEFdedwjN+gqbf+JW
 d4+rglsXhZgveaEnPfjwHqNONooArM/499Klvz0KuIpM+Wxr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: cHAf5oZeOFrGjcS1eateqcVniJOFnURW
X-Proofpoint-GUID: cHAf5oZeOFrGjcS1eateqcVniJOFnURW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8a5bolRChxl3
 KXAQe65IVx3mWGKW1tvzryybKR0SuIMuVdPDeT3G5vdDdbisOyiTCoCythS/I54kwrBPbVvw1zY
 uNIjw7ic3rXhUD6k0uXnG/yhziC1iCQSREVQ6pzehxzOQPzcET475ym7kMJRwI0EeUqmOex6FRf
 JxAZ5hRtC19Tg8dTlc7dUV3EykiWmOYgDIDhs10UJV3P+S4e5bQJIiDQnj8ZBKQCyfhGkgH5HuE
 5+uPMa37PS53NKWXvJ+uENKiyFVnbSvQG23I5ka2+6hhzT43vXCxGpq9tF60WIWaKdUgCrRuz/1
 yJ1CSmOF/AwIcABkPe3AvDzkDH/5n2ONATUBBxZqKuXqzTtq822vycYWl5ItjVp9YVvi9LHm4+Q
 rCbUB+2CuAtQkwjW+iWiUx53HO9JeH4jw3De1VU2ojeeIkKbxV7G3vcdVXXxH78kkUB0HPD44M0
 +ls4UoyXtUArAFMYfHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX94E/hSMesnCJ
 TfvwzTwq1BNerHnjl8kPsppJxDQsJ/XNKX8QQSkv9rbgnZdJIXrQIxYfX874FGDkU2Rv/t1fwee
 oNLkMHj+lsV8JUCb9uHEgvrdsFFAbrc=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f63 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

A stream iris refuses at the sequence change, 4:2:2, 4:4:4 or 12-bit
HEVC, or interlaced H.264, can leave the client waiting for frames that
never come. The firmware reports the stream properties, the driver logs
"unsupported content" and moves the instance to the error state, but
nothing of that reaches userspace: the source change event is sent as
usual and the queues keep working. FFmpeg then waits until it times
out, on RB1 for interlaced H.264 and on RB3 Gen2 with Gen1 firmware for
the HEVC RExt streams.

Mark both vb2 queues as failed, like the session error handler does,
so that the client gets -EIO and EPOLLERR right away. A player can then
fall back to another decoder instead of stalling.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 94c40209c32a..5c39260df833 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,6 +170,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 9bd3b005b054..45440cd288e3 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -649,6 +649,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

