Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594967;
	b=VHNRGPXAEirhbKhLVoL9OlV+GHsUx+Jd3kL8l21ujSElwyXQU++DU8hrYgxZn8wpbAQn
	 2KTubSsuhH1iNJ8IfRKGgnw6DVH79MW7ZQla/Wzk7O2GmlxQ37x6Nf1Wg683HLq9wJdqe
	 /0ulZB9F8hX4f0SAtL/z2hxPaI0kF6e0HrcMwcG+0kRxH6fgHIYxKV2KJGmi/qDsUR4cg
	 4U6kgyoWwmDUH1Vcx8NfpGLQ9Kviz8CTuVp4ACJyRVi/vZeqpi2DniJ/TV8UUoWFF/snJ
	 2hBd0w2pg1FhuaPgB5PghEvqR6yn2upZtYayMC7OU5Cc6ohB1+oaooJUMdRPfjB1NVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=U3MHV2TOZiMvfhvS2/TGZgYzRSxOgIa9SvjHQqd/1VwUssfCqR/UbSl+Ozw3sI+MCqFP
	 irUJzFlmuSEVXMcgZZdJtu+NhaJgnVZKTf98NHD1RucPNMKTqwrEBxWC4K62tKPipt/Q1
	 GBu5/XepyfCPliUdowKBaopUV7J0FRCsqFnNjYaBrhpVuDCmY3aa2beJvUKGpbaEM7m67
	 VChOHFjF1YUqqpzS20eiUGB6Qd47jP+JtZWVeneR87seSRefk0s7bEKvilKiXSeNkJJ3j
	 iBj43ccDYfet3ZUOlp9uspTntcQk+h9u1fYS1CavxtS9CmcKo29w0ZmkhpP0zGEGvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VLlQodA/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E799B606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E799B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLlQodA/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfssQ1523760
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=HFfCRsAJWb63YwVs
	5+CVgKSFfqh6lEnWwG9wsWg1/F0BA4fmISCXw+ZQ8o2xAeQxmImAetaMs1+jcPIh
	si6V1jtehIIJ+fU//37xXlNe8mDlZrU3QmbF03mvw21Rq5eMjOES7dT94hRO0f7O
	KUcwhaJV++i7H3ZdK1OZU43yazz8dGIQ55ZNGQdrW4SwNU1PE+6PG8E1CHQL8MAn
	C3FmPKr8DwBK1hM5PNnSNvpFZMi35aLeFJ+vr6s2sxPdN4J83Mz1LR4d/gCn4xvN
	ug8u8YT3u19NXuJ5/foaOv39QCWZspVWB0lbp9RnXGY6ZLUFxw8fNg/VZlI5PzDS
	oYS4wg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huga0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso320769685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594965; x=1798199765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=VLlQodA/f9pYFf0POb9S+PR2gnvRvQHB14weJslNdqUyLsOz+E48L6OqFHn75Bx9Ks
         oPLifXnBVAEk9CsMtws8/7PE/PKt9MkFgT1R6IETWwgC2Bbo+taCjT2Oki7FqcC2QCjC
         sJSATw7iZaBgKrwdOO+wCxtJWUAgZMKyTnhjuVZ2sMx5RT0maQgkW/JRFPkSVjFzr0Sm
         BIl5t1DqxbN/F2Bf9ShYVKpz0gjjD9WxrH1fRDGUXxFpYyZs0H0Q/ToWRwRpOSL/doRV
         ak7KJgqTDFA2n40cGnJhd7if/b64mzUqlj0/PUerRU2vu+eZkrBauI5qIN7iuO1SCeEa
         hgog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594965; x=1798199765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=Gq9yW342YGtBfnliCQ4TA0r4wTKfMG4w4PHyLTJI+WCUsAa+I2C0R2ESug9GP1waXp
         ZpOgMoPHwkI+yQo+4eSzhJC0DWDlkycM3h9TTstZcdihLGDu/EQlHBlxsgeTHJvl25I1
         6KS7dT4QyZQ3dYC5eNhqKycj/8ciRs5yqFWs4wOeznvCbxUDcLjlQ1/s737KMTjWfBfR
         rEGaDCOf45Jn1A0jNJPEXVhpFQh8Pl/7K4y6oABzhrE2oml52kzdUU9LMnctZU+Li+Wm
         8f+VjlROKk8NrofOz6kR0Oe+mhlzTKperRZYfeNfZuqt3C7U0oc4lORioTYw8REZm/uV
         Y5hg==
X-Forwarded-Encrypted: i=1; AL+hErEtyFQZXTmd6lEbp0Cvh1rr3HKQmXC9D3O32P3XoUTURrOaEkjFUygpzM+HLeFEgi0KG4j4XqIWohO+XrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKPjalFdTsE/kFZKdmgK9qc7KnaA5MNCNUn5qYsRI7d467jkdl
	cECl3h1bt9lgdWkvlPvP6RJ+m/bUSl4DrSqhjln6FUzx0rPkZRW47sk9MB+Ntmrvpza6cd6J4FN
	YcNoI6vxq5nQyQWzTHTPdB8gQ3kaUFpZj+e7UPIMml+4C2Sr861s/nQn+QmNEz/n0BBA=
X-Gm-Gg: AZFdTZd6hdwKpRBluv3C9FxeeLBskMl1qPmRtg778XayzoiAOeB7zV1zApxtD0sVkh1
	V9lM/DxR8xtR4HV5NJ9rr4frF59xo9ppR3YKwuqGEuUhMDOioSVoPGQows+Jq64SfJ4jjW0jKQ1
	riDM34SdgJHQ99AcvabKaJzOblRev543t93P/o/nJoLF7fipFDO1qeaizcI9dB+obeKpGi7L8NV
	BD1YfrOBMW3C1Xv7rl1zaHyP8yISvX7TZhTAFibCGo4dsMS7o6IJ/ThL1sszEnRN6e3YNz34Tmg
	cLG3W+TVJ1mlmOvjj3ZJ8k2sCy3cfZoRW3j8Xh7kkQaKGpwwrOxsX4T51PviME4Uc64zcg1rqX/
	qWWK3T5MKZHVs4ZyFVqx0o2MRfT1hll7SFSacefwhF6uDacdFN9fnQS0UPXokuHXcddAl/pueJr
	Lq58xeBDQluyWQDZ+F5xAyFJD6vlkcM5Ua17BxmC9dsRZaMq2Ep1/Qlcvoo8B5AsuVO8WWvxpt
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042131185a.47.1797594965381;
        Fri, 18 Dec 2026 03:56:05 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042126785a.47.1797594964866;
        Fri, 18 Dec 2026 03:56:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:33 +0200
Subject: [PATCH v2 10/26] media: iris: send a single CONTINUE when resuming
 a Gen1 decoder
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
Message-Id: <20261218-iris-gen1-fixes-v2-10-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR82msEA5PgeyoIFG+FdGUJ20IL2F1f1TzTMM
 GMKWhabavWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNgAKCRCLPIo+Aiko
 1TUTB/9bdvLxizjpwAlJ9vOMGrFvmcnup92vK+aXLouZYG9AnVGPIyeX19dybMkfRsH2d+Bw2bd
 LJkwi9bdvRHWvZRJwY23C7Nr70jCALGbVo0RTFfgDHuItnUwlQUaQutgjUHuQvodbFdFU2797yO
 kO+1FAma1gj68WnXTYCtMhPOKvW/rd+X6BqoG250wSLZFHwxW1GdVqBE5RnWFeKRp9Kqxvl8Jg/
 4nwF1zyln591g5o8f9u/zbQDCEhQYsIgvzQJSoHWaFBjtk2p0JparnyCnrMeKmRRm/fR8fqS4gM
 yW3aiDVwmugIHPZ7bfqKi65QSsaxaYYG+j1NkqRLWDwrA0OZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f56 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: TtGHIIuBYKbjDMII2gggIccCSza-NIwl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+svXdKHGbr8H
 fLqspWGBhO5oUDf6zYdZxndsdY6DXRwKsP3pmS4I9HjHeZC3EMGam11+7mMJqXpsk4plPWgeZSf
 +ytjcNtsYrfzViwSPhfCPSyErcvf9ZkV/SIvqw3/nyirGS9vyzRYzQLyyT1GP1YeA9Ol52r79xe
 OCYA8FvkxVlS9e2x0vN4GGQ215So9oGs974ZXsYueTqTL20cpxTkPZY43is483CpBOzIjkXgz2e
 GCJVZ7F3oJDxRoIlYGC/nNL/Wz9EG6Fs0aqkEJOeYEz8h3UbGEzQuxPAWCqxJ9F2Bpd7Zj64lhN
 f/9TsRt1ucaRNdCbSv0Ulx0RB9zn/sptu1vaTg9epjOw9/wXXKln4ca1DIpwvVJxrYfWeg85Kd0
 jX9OYoTe9c0Z3w/wFQzqAw73xMx/QW++i75vapdqnKwFa7PHe9K3ae8y+imwWSslaxnX1/ilcd1
 y+uY5Hn39rPAj0MgtIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3qdcG9mQwvL4
 DVXJ7tP3Hs1cKcPVfa7b4SChlWQTnkBgegGG63EOu9x3k7swCz1n5HhgvRirWfZCf+E8I2yuvNh
 d6urTqQcxCbX78RL+Yq+p38q0PwaWEc=
X-Proofpoint-GUID: TtGHIIuBYKbjDMII2gggIccCSza-NIwl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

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

