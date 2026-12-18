Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594965;
	b=ExpJqtrewq70iJWEKMTGH8Nj7prUdTF4Fydt9qMhnE4baWoAaUdCsI88h2dRg/sKn3rz
	 ZjkywDLYqgQzqFnnzfe4GJarc/x4eqkC8HV9KPLi7k1d6s4Xlu5M2a899mMjeaNU05A7D
	 L+pS5h1DEqBPsCxiOt4AiOYVP8S9rQ0AaSTTTw0oxxI1YBhdUkWO/3PpNH112J2freoyh
	 VvRKKGyqwJ+FzpGnppeIHAE4eJZmBBLVSOVkqIW5VvNchKYSEG1wSz89Fx1bwCGdKQx8Z
	 yPNdaG65SNy5RTlML8a8FjkScsp92jiH6DmPm+xkP0WA5nrbcEl6+xcuJ8gQs1USPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=4psJBCKf3U1a61KdAIH6faMNR1aUHh/JIsJs4nIFRglMHoUptW+lB0clXLdlwIZ7+wvp
	 GH9Uk2yU0BvRSwvTMCDFNPnU9AMm7Yt1TA60i96zUXz/FwEMv4jM0xH+xaPhEISIKJ0A6
	 PRCwS5udokCl1JwpyzLXY9AhUboZjLZQLUAYTEZi5eOuu3wFlI2Dq/Cdbrc2jN9FjAZ0V
	 t0K4Pw0j/F2wlDHvqrMqWUy5tXblXtUWK9M2EF/4SvXdYdCyw0Wj8z63VPhegveuUFjB/
	 Jc1uu39qcTqmu1Qj3esCx7N8rWk14l0m9nBX8YrFWXNlPa+gvuHmVy6UsZH7akOuTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7184606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7184606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkfZ3727355
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=OsekbJZTmfRx7hVG
	DXz1WwQqe073y/nBtKnbWWhYIjSlkHi9kKuGQunWowNnJ7fpF+qzpW5YOZjDixVI
	CE84MpqygDfTEItNJQBJLMlpLt4b3CCfEFW3AD4AL2yVh8VenXXjctxgZVZoaFH1
	8EWoZqPobzKqyqv0PkgAfAyBQLa8fe7j2s8ODg6ddwBw4aakIqIl97ajdhDfvXUQ
	ISEpKXNQHO4yYpgKMFcbhPhDIV1Q8+ohKHsJpURl3Iaw28UbZsP0u0FkP4ijmEGZ
	dyNLCneNuWNYnAHNqZj7ILSkp+3EneU2UkMKz0YhvOYISjntXDTgpFpxugBDqu3p
	ur7Mrg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so445415785a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594963; x=1798199763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=AzJA9GaKSDTLoetnui40vdJ/mG9BZ+TxG3abdT6G04RBCsb19ahUthbeVqsTRX1Arc
         IDXHirHFBND+q0P4+WTusq4qmLbyJlvlkEyA56Cyf5Z1tci9jgQh7CzQQNsTmrVmbYIR
         4/d7v83RzaI/sC6ksGjYAX8j8RW4dqfGcMQGfX59tZyjz0MVQR5ohXv6a5OsDHPddhnz
         XjXCvMmhQy3NhbmagLgU8g3OU0ehJKVwcnglWUHPytENFCIXxTVodll54IdswbCeHcbS
         yPsoZzd+Z8JwG9vWUow57Wr2Kc/9gS760ldCMQebY9BwdoImKR782MPTb0+it+9dtlE9
         34Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594963; x=1798199763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=CMuEH6OZoC05WBB36IkAxDH63rI/toxHuBUXpnccycyw6nzXRLTp9t92tsMJG3pHrp
         eYTkGHkV3SybjlosLV25aAMLf5U6z5kul/7V4umVomMTY/DZ/3b2fBlKpRRcwb/CZ6RS
         Vmq1JZ8AbNUgdUUTAwz8gIgPv2OYgzlHrkpPC8H+MCdJ8Ax9E5K82G9GxgIsVyyi2rMV
         KLlgsXcbd5C5tvQdDtrP+ads2t6ZpapMjWpzJiad3XNTv8ropYw6MfOEx2uawFOnasdT
         AEfg5DO+GJ/Idj/N6vBiy9RkrODoYRjnMXtEBrFza00opbH4IMUMPCd0P7vJLyX3Zy8F
         /k6w==
X-Forwarded-Encrypted: i=1; AL+hErF4BBYcsac7T/5hlPKwT7erP7MnCfcMqxRLe0oiwqqnHSJxlB9DF924LW2w+8J4GliL6prBzg9kWc0Frd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGStu8IgTSm9+cgvE3LLK65nA3ikk7h0Lr1lIbl6XpNWAo0ViM
	ghBgxBtrH0qDXCc9y+EHE5JWIsWpY4qGWTAeQhdLgQOO2fztH07zkddZCk2BdERDg5sCdQpgmCZ
	ppKO790otTDoPVDqjAxRTghR+F0l5R15To9vAL3o1yGVqJfw/BPxPU8kOh3WIInnGoBc=
X-Gm-Gg: AZFdTZeKThJNS/XsDBF1m0UYxI/LKicmz8iup9rRz82MzWa18YBp2BHQw1StqPBr04H
	uHrf1vtW8feoWKaICATGJzBM3zQ+97lP/c/4merWKB9NcqHKejEjAgwBrYnEJ4dfW4Lj4LMuqRM
	qQxmjMnKRbuogWoiRPg94MM5HW6yWuENECxZMq2H45anCbi9vxKdpvmOc63MZfmbko+Wwfr5hJ6
	DXW5phkVniErG4WFI5o814ZhDiHOSqNq9qebxeHIHDO85rTmJ9t4Hw5hAkbt3yIAKRnC8nlQJFL
	cyJ1nzhBDZ7Z9VHGZI+u4G7GPs06DXeYALsH8fMSnpnt1SO+aFdrX5zr7KmRpfviMqz8o5W2BLr
	jJOPgKA4TFw45oCZuSpxo6rE/Qdd7S/1nR0XqidbAJ0qCsZNfPY3JkGvOfXidRejd9pZojE7Y+N
	MUIyA4ZbS/I8C2OLiLqbIWuBV0Y7CQrJcYtqQ2tHy5vkWd8ph5xyhnq07Mim4K2g9b8C7fgMnM
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950192885a.65.1797594963161;
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950190085a.65.1797594962761;
        Fri, 18 Dec 2026 03:56:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:32 +0200
Subject: [PATCH v2 09/26] media: iris: flush the Gen1 decoder before
 stopping the session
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
Message-Id: <20261218-iris-gen1-fixes-v2-9-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR81fUvaCltCgCdlnX/0kAvN4ijpjVG8tfziM
 SEMiXIOyYuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNQAKCRCLPIo+Aiko
 1R+5CACQmeQA6dbfb3Be8gQR31IY4AeTxThdjtpHVnNYpZVgDsQLzSqHJ3D1E6FshW8k4E6oZkP
 Z9G7Cv1A7Nu5Gs7GgEvz3pismmLf5gogO+zh73iqBAoD/9OA8hCGqDvdX8IuBFfriIk0D9lpJyc
 8lW4ogCicWMlN/cGaPM8muSIDQumj8ODF/brZc4HF2vGqJWGEA9QbYQmWZgcAPMJ9q1mwpRS7Dt
 UiPBclGERyjXoCeK/JZrPapzKymz0OTYut+j5F8Yy6aQNj/NzXDFsqrLwGby+2sl/eRG+sottFS
 j5dKaFcq9PGsCvfJQX2Pg7dbx071U79yF73NkodSppFQ+Oh3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/5tx297fdqqQ
 t2S/PNhnNU4MVJmlKpMrJdPybvOtgz+novLhqzSUyOO9U04CsJaSZH/JrbdvKDbULUS++jf7F3S
 PVim7BVHQfXcZnk3qPK2DbGlagcac9VzqIlIqgzfXqs21P3TpNHla1tI+DVJNstmpQ/90u7jepo
 3EDHovSMoQYhVwOAv19LbKi4PENFJqyaPvrMIE8cceV3RKic1HrgH3IYT7Xij9dAGgVoejv1Isa
 YpRzKJfofN0loAIrITGlmc1DkwzZLXTSp5Q6z5nSVN5tPmmBEXO1ToMtqaJ7aeskEiwbF6iuK+g
 Tx/qBCTnA+hQZgL7L4Rnjl0d2Duia7odZ/Gw0xNm3G4P0/T93bICcrdAxO9Mtkt9LA1NxCIZ0jJ
 KW4xvZP+DaVsNacQe1JG6MArmsJPt22ws3BL1eKdso358SNmef56hXeWS1V5aiemdL1w0JWrZ2o
 KLNLHyH/8vXpGlgHvjQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f54 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: H70m-BkrDS48a8nfblb7BitFX7PhFozM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2yIzV1biraoY
 EVyvf+TP1S+3+mp1GlFkJQJH9fkz+c5KCvqid5Xx+5yzjuzNZK2pQEWwUDlJE/7oCdZ0Dg91SO4
 GxYpVXtdCi5fEJtw5dovLm4IYUcBsCo=
X-Proofpoint-GUID: H70m-BkrDS48a8nfblb7BitFX7PhFozM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Decoding vp90-2-05-resize.ivf with FFmpeg on RB3 Gen2 crashes the
firmware (Err_Fatal in video_decoder.c) when the client stops
streaming. FFmpeg stops the capture queue first: the driver flushes the
output buffers and the instance drops out of STREAMING. When the output
queue is stopped next, the driver goes straight to SESSION_STOP and
RELEASE_RESOURCES, while the firmware is still holding input buffers.
It returns them in response to STOP and then dies.

Flush everything before stopping the session, as the venus driver does
whenever the output queue is stopped.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 20b1497e5bba..3b006c7d51c4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -211,6 +211,19 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, true);
 			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_ALL;
+
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
+			if (!ret) {
+				inst->flush_responses_pending++;
+				iris_wait_for_session_response(inst, true);
+			}
+
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
 			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);

-- 
2.47.3

