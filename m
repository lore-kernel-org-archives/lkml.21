Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462927;
	b=nnlZZJYBVV10Jrh2S9o6yw+sC5XBVCCmA5w5Wkp5w/vYhbgfNHWaLWqlNGsybaEI3o2P
	 2cpMQ42SYeNowijrmCt757PdGl4giPO555NXnqTNkRGuOrAJHhAMkQF+1ibsSczxqzwFy
	 Kg3VwSAe5mpp41YKh8CwPBh9HyQEWYld7/86QHAFqM1anMyfM6vsuRnTnZLzkVyvs9cQ/
	 TNcLcgDOeg6Wy770+iVS1hqk5w/GQdvdjuHUqCGr7rCe9j4fnDTJB7cOsI/cECzKQfR6m
	 5mjCPOfoRhBVf2xAiMRBXg9Wv3jKWpX4MxX5f6FJDmpz6yOvhrlox/aYBR8OGUhmUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=fi/Y/tEpcvNyS8qn40zAT7BF8e1TBxhO2zGny6p01avJCxr7GtImmxixc3/ABF2T40/W
	 N8hsjoYZglBaWD67RHRBZIL01BDxgzTjakl/drKljjNBLtPz+kOOHHl2Okq7GYueI8SIc
	 H0Iuz66eChT5HiOjbqnBx6knSr9vknD7BGLLPLR5nsTE4sWTQ3N4llyHZjfiaVGFkl+LI
	 x0MJ/6PszIETD8xNq5wgfIPsHdoxqeNACEDTZ7wXAnD+NCS+tpbtCUKT8rlGQr8cNO8g2
	 DUOSxo5H6iUc2WQ1lkIrKoK55I0UA2rGnXGJ/PEaD17s90r1JIgGgomMTK/AfnuAQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9621B60A2618
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9621B60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6YUM1242306
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=YWqYoU2LVxOEDkh+
	cT0gZXIbFAecsWSt12TYVhUJfDNIzWI0izsTIAvWSOo/C/uQgfZbFgFTj+MCw1Yw
	fh6ZnEy+MH95VFe+imdpGuX4XHpdxwl6sYWC8okkzaczsn0QbkOA1840chipUiC6
	9Xpj9oeiHUqDAkGrwzd6sV/UrbFuvfxCdQKc3Ziavavk7TRzIlDQw72VSIYBHEAk
	9aZJ0gLhYriEV7uyPGEY1q6bcwZMhzXmuOEAqTMWVz9zNJyoFRtkvK+UWXq3CBoq
	J2YLm2HWdAb2oDvDoHX3VDI8xi2P6kxXr1kQPvT1IYIu0spJxL2oXF2ssi1Agswe
	UuLNPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so37163385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462925; x=1798067725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=YyiAghXmazxtQQbHkXNTc5bRWFHk896BhpZqHK2M+AOB8QdFZGAqOfeNJU5CL2DP2K
         F+t7vN+PLuh9Dd5SaSRvzf3yheyUj/8P1AfXiLQz2TD5ZzphXdFgPwwAp3/R2K09Sx0h
         IUosnI8T0McWFluHD8zOpCic28hcbFAZpPvXauBRX1vg9KK8dFty5q8ttpDa47WApuYP
         GGP0y5prc2c0QR7rndJeofp20IqzG6tTWolc+yp+60UfcYnsMBELhCibRpKEJ8KTpGC9
         mBclmTQMiQcQXMb7GrCySPvFlbOvPSHUxYok0jR1p6/xjui7eGLIfH+29+VbGse018WM
         lInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462925; x=1798067725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=QUZ7oJ7vbu/nsEthFptDjR6kXaDtNL1+AUEYsX3JNkd71ZUN5OeRoHFY81ReG4L/Tv
         l1kRLszyQLSrqFDpldjGE5/EuRj8PZpKVyMy5L1s27JIgUuE11bXUHFj1PMpcEm8Hbr5
         L0uZXiuBPNYiWW+EmTI/3KV94OfZl4PZoNxy5q2ZhLXjKR3PuK6YP5guNUBgp57JUBP+
         cSywK/Cjbqj3LvDxI3r9wWchRCQAcNoLR+3Psy1pbMqBUsuxIj6KGYih6Ba558JgM/sf
         me6KGVljDKswe0QZiw2AZMJJTlCnUiDfExTXLi/bDsAUxJQsdIhdT4gTqRo2MW+nm+Ft
         cBPg==
X-Forwarded-Encrypted: i=1; AL+hErHzeuZlbkhdpmqBkW7yJDFWvpEA8qJWgBSHv2idllrlJXyn6ZB4nhLMTCiCwKc/1i0jefPJvFfWL9swSoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg1Ip8m+TqviHeosv7uZGJdeK4iqFM5mFcVxqeAm5pukUUmeNg
	2NX/T/T9l5jiMj1Medjqno8YbpMLOIKh++ilYxo+kO1XHPG1TJk4tqcfBBPrl67YKE2Llyuq6dT
	8oWNs9NpHURSKmgwUrHsocOezyCOhCN74aSVziCKrw09uXX8CSKt9rqIVlHNU1NBGxC3gJ9TggT
	U=
X-Gm-Gg: AZFdTZd5Boy7paE+zt6e5j1FZSAW6vRPtcfTLHVwAdfHOzMHN5XFM45cNaNdGvBLVJ4
	M5XvoiZLQeolv7cSSpLo0uBm7d3+m7GrrKULQrIC4ulu9ydX0o06IQdiKfpsRqES4hkHga8mZl8
	/BI/ZzO+EZAKA5aYhO84q/F3XLPaVlNlDv3/8n6q0PLCtfw5GBSGHZqJiE8wpPY8o/M7GWCQ7Qe
	jATINDJSR09JtzJfyG2NXxU/y43t5bXKOdajoOAnbAPVSdQdhepJWtawuYHxqYF8fiSyiv27VLg
	uUQBbTULHV0OOIEtB30c6jLIrI5V2QiDzezG44R1uNQliUg8RYoUSbfvklsYz28wXDGC12NppCm
	VQHExW0Zgl4TU1is8kWbJBOVMEqEFOuXKZ1o70xaiBBzwadvswPCJ3ZdS2jYseUTuapgkylcVCs
	8Zf9300XXXnUDr7PGx5qCygoaJ0Tc2pib91FtcAiao0yPc0tyLGg92YfFwWGKIV8qILxg+k2Tc
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538171085a.73.1797462924840;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538166585a.73.1797462924331;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:41 +0200
Subject: [PATCH 10/27] media: iris: send a single CONTINUE when resuming a
 Gen1 decoder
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
Message-Id: <20261217-iris-gen1-fixes-v1-10-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtnMFrEgwcsZDz3KH66Baod3UY3t+SFfYCjp
 ccW8QAc+EOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZwAKCRCLPIo+Aiko
 1YUHB/0bzydpsIJ6S3HKBnb4h0Z9aCbHZkRxZlK7Z5nuaZEqXb3BbZ9AV+Q8ESiIKyT+SZQ3d/H
 JWBRKLupWTbQqqDoKobJH6CYDF/KfieBTk2VI/0xYsEjSdnmxsTNIp7m7CebOktlXfM3V25C8nD
 trghG9fdux6jKvUBE2/sPpy8qBSTURU6T4iyaDlB00G6jMnSA/5+mTZ0AitCUtb3U3O/H100I1V
 Ns62F7nKdK7xrLdwcyFycSBrUQXNYtyMBSD/ktTjbd097RdVPyGYzaDKsAmQWsbuPrq825GQZCE
 Df3FYx6G3ffSfCq0ncrXF0SGRezB12TBAb6OHxIe33e+mtpu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231b8e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 5fGlxv-PoY9B7cfBBoSrGJs_yhpRFOiI
X-Proofpoint-ORIG-GUID: 5fGlxv-PoY9B7cfBBoSrGJs_yhpRFOiI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/vCTO0q3/+9O
 DwPT4xajtJYdO4/K9RdZbuhL/LhxyqALXTzGZNbjIk+uvMqsb2Pwi3Yqt5mRpHFRYhn3EZACcCl
 cqvm47/KMu3oJliX3D0VMODgADCJ77rWwsav8WcRb3RU00p78+CZVHlsdpcZW0fw5GbO2BBoupp
 hvDN8eqqu0yH1I8CAInW1Hq5kege0wU4DIJBdRkFmyJbfUOCFRHw4S6mxh6iG2dvJBkJXm6rl7k
 7ZuACaqG4O6P2EHSg8pHWoqhjMjTHE3jQMKXk1yvRvAP0sZRd0ig1h9cbJzQ+YcE7IE7O2w2FQ2
 WSClRPtsbR4x2MXp7lWXVvkhRD7CLiFAB5Tp4FJtOLGHb9nCeJpywRHSnuPoVfS//ULiSKRUdkG
 EtWz458JGYvBZd6Nf8UroDHCdHdwG2MVCq/wQGegc3IGS3QJRBQ9a7oPCI3LXrVxfyMg2d7IDgt
 aPg0nIOxTTfwl7h4UUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6a6FqeUd/iAn
 RYBKlYc0jk4vqFaeLpk2K5W1pV8xTZKB94VQhRzSiFis8yZudolJ1geQATCY6Avm6tO1A+/FTl1
 3/8dlld4fzBpwK96wXjX77llGlo5zqM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

