Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512361;
	b=SIc/DNf96vl6YzLu2hWxZQg9JvG9SCl6mJADakxPTX16JyCLyklSxTDM4fHQTDJXTZiT
	 D5WdmdfdNh6886BgLETtKXE0ZOywmt2ifFfqet7ypIKnhARQ7KgQ7ayvTP95VJfhZDghp
	 GuZPnN0/Iv+ddrFBdXmEXZJ8nBLa55MYu1gCcIsEMdUkwKfp3EWMN/G2oW0Hysz3Ifal2
	 b0JHCFfe0izoCXFJ2J7mEkhgBY5x8oKsiCCd4kp94dp9StgUdEVZLVpZxjT5r2gQZ55jv
	 xV8C2UOJkGZnWjY41XSw4PUu6GXD5net4MJDFMzEhayOXKLyyI+3KYQQ7A8cOM1z2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
	b=eranPHIa5sEisqqepdsIZtWUsiXtWCQ1Mkw1s1C1jCx1q6HAFWbbRG3Hc0SWwGV4b+q3
	 insWX+iY+ObriVDHla+BfbJ/XqvTOq/tx4ciB0q5pe/DnreHYZ2gkCRofkvhIGuUJUIGi
	 R4kyMA2+NZu286S7Twk3vndq6fVFvTUvrkbj2mwUIa+/VUtCWMqVT+U8dUSyTbKnzcgj9
	 0UU2UC09ypslRj+k2qDg2S8W10IDw99wAmz1UUxwzF70lCdU5pWW2hK0OryNWN2fxRO7p
	 8JwRBC9T1+W/RGUvyc3qNE1gspx4mymGwMCpHzzhJuXR0UjJH9qD+r4K0NsOFhwDKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N44oxdXP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da4Nh2Se;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2843A606A686
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2843A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N44oxdXP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da4Nh2Se
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6Dn72685891
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 23:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=; b=N44oxdXPdTUN9aJd
	VRvR3fmrSA2EAfWJyXqyg+ZToCd8LNBUJcM+Qf0sQ5vmIIIUTxAWYPCc9q6Krg5R
	riHq6Kc7gQkn+jDtjzYpVlA6tyf8V//1o1GvoPAFapISDCGbtfdicsn29sEUVmCJ
	Yygj9OQJ1c3FwWtfhA99tKUTChCCRDeP/dPdWZi8g4tEpdFtHrE65Tiv6oa4ynuQ
	PtlIPnWwV168fPSJb67vGej93csyvIILR449AuSVBknUUSMFeCfcNYYAXVRnOEFu
	UBgJLK5REdPIil9qvXXB/OfggSISUNsCqcNs+AAdoqjFMuykJ+9Miop8zNURkzEn
	fKPYcw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk52any-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:12:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso457316785a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512359; x=1797117159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
        b=Da4Nh2SePLOY4BVYnsKry5DlGkE5uU3+nYnypGb8xG6TE1Xlz2X+0A+3NEXLKQVWNC
         qZkYqSpDwDb98Wjib9z8Ijw41G13fEXPLVeoDNX2Q665y7Q/5N2nvkbHFpW+Nl/awhWK
         k93y94QY5ZtXasyvILJh0pErCEJ+S7rq5p/IsqPOsRfupcEyWD7DgAL92Xfl3ejDdAAU
         5N1tqhV/NlLDCVUA17yIsJPJXg69L41vNzHt55k3K1pfUBTUzj3wQ162efnMU6q56TrO
         XJtsdtXkzbaerHPKIc4cVZpORRwezu2DQ5YXJJpZyXr2if+0hO/p/7i7/rvADd9zcnKw
         TTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512359; x=1797117159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
        b=C9ohWc8alv6QjhjoBwfL8/XKffPkoD6tJTjg2fnoFBG7H4lAQ/NzkxtAHBPPad/AqT
         RVcyqJV0PtELBKjssLiF+w4yCjMaDIZ/REEtCNhmMWxF1DWy6QYB+dQv6Kq3opMP/ybd
         pNeQThtcUlsOShfkF4q/wxrZYfJeMIJnFPMtx9u56pHAb4oxghLyZiO/45gqEyJ9Htax
         eLqN7M/XuqKPspT3pO+gig9iDiqYfp/G0TGLpvt4cM4x8p9izasblXG2PAwh6sHix9Y9
         TL8KV+nSdqMljBYYDe0HknlwJSjMZaAUZRCl7e0eu+NNuPd+PBFZuWLQOmps8ykQaTuM
         szEw==
X-Forwarded-Encrypted: i=1; AL+hErFeXrQukIwjfhDoO6vIyPFZRvyKqSxFD57pnAhD5QV8yW7vdr6CHrgWMuI/m3lGz2GX09zVgtswB+lb78s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c1YoFBWVRXlFCheC4g5TxqcBY0j5AE+e/6KYXoqlDA+APAN0z
	7tOMNMKKaS/3PXY5RfAa0LDGxrgpsFmqJ6YoUMvnrLOLcNVipwdX9/07hLU+5vaREUwNauc0xsP
	zaJznit29EKgpqVttrUXSvETFoslS51N1xjcGWFcyzzuCYhPKiaxbT1c/OF64ALBPqQo=
X-Gm-Gg: AZFdTZc4pSs/AsrMc6KwYbmTYQIG2TvWGkr/oLKnG4lJAuJmb2kZGTQn9M+DllFnDBr
	ZNGqo1I2810laj5zuOilq8Dgagdh+1p0cX/yflKudNnoqBjnCKkFDBt4ZjLSQqosx+4XpETwDqn
	YwLIwdFT/mS1cBjUyyx/1ODDssLqSxczYMePaPnL9LRJb8CPMiXPNmQbJQQI4lJDW+gTcOw6ydL
	3fag7QVwIzL6ZcottzOFEimmCUSHzTZ7GWSY3zeolqsCeVnpKVbWYAxh0SMWPeu0OaGyEuCYIeM
	HUhfImiRHXAXc/A1QHO6UgwlOojxx5cWAT1DeDzxQ2Xp25dPPw63vImnDFAuBiIhWp+253dUqwH
	NDvcF2eGTyECfqnv3I9+/9DON6wwQwBUwfFj/GYhvZ74hKmAS4+/OiiHjmHqD5U5uf+gA28gaEd
	GF5s6HKl/vIkxecbhaawkw7gm8YWWVnFLpCSP4ZOsYrjvRhDq14Y5gIjum2x+1Wg==
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr997122085a.54.1796512359430;
        Sat, 05 Dec 2026 15:12:39 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr997118885a.54.1796512358963;
        Sat, 05 Dec 2026 15:12:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:51 +0200
Subject: [PATCH 5/5] media: iris: encode from P010 and QC10C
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-5-a01a8b901ce1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7631;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HKIs0UaJgck7PfLBRAR1cKKaatMilxW4zIBNOWmKraI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpS9/0hkbqxEc7mwE7pyjWB/6ByaWtKe7BvJ
 n2Rtjp7r2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUgAKCRCLPIo+Aiko
 1T2AB/kBLVCHQ/keHYJcFh3hbZIVvPL4ugCDb+rAhaiYKBKKBgBNT47Hbqm0XpW107Z5SIicmMq
 qYTWoMC2+AOfzR52xIavx+np4qTKCvG47/+PTmavn/um08rNeBPkqWs0v9bEfmSp9617OaXDx9W
 LaIqGjpLAeBS0BUx4N4KM/O2IJp2p2avqFaSFvVoAdInj9HW/echGuUE1bQF0efpJcDT4yFbHeW
 xiz9u8BXtCtxAhJTPNJWcM5z3CxlVh3DKf39NhnSjzEqoLFRJoNT6b3KrwbSnU4ojZ+LkEZjlod
 jZyD4vVBw9ORBINIpayFbhB+LdMhE57qJF3eKOjmmK4kOXPy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXwCx3+Ytrdc1W
 XIhL8UY/cuPgNySL63CgoSoZ5hi/or0rsfL8by0Ya5oLsfHw/gHPQ9bahRUVSKz4RRSyKF59jOI
 HTfwpkkB1OLbzt5tTrk/2XMLnS3QS/c=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b149a68 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=3IwqkmSbR4uC4UKh19cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: nlhe8hJhvZhZO5PkCjMNDdOzd_FPU5Nn
X-Proofpoint-ORIG-GUID: nlhe8hJhvZhZO5PkCjMNDdOzd_FPU5Nn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX3SyA6LOZY3+i
 KraBuZPagcHelc01ncnfCA2iWCP/y3Z8WzKE/xzJeEs9MVmCgpo+80ZixDMw3D7esF75oUSc0Gb
 aaR5GjqrSswMiZn/FYBkuO89/iuKUTtcW63kPV61E15IyjMj+pnN8o3EjPCRfxmtodqOqurHeTv
 9qpsX5WS3wwcH10dtvHjOGaGRWttVKLfGJdqs9sNLh7bwPL7M64mLoB2A2F2wfCOAOSOFGHcOjS
 9DAVuh3AVOxkeghjgb9M+l86Wog/CYPsj5ssfxyASC1L1D23xQwbXuwjTq+TVGs5DHHMlyGtlG4
 t95R8kQOQdscb4uv02JlrawvbbpgDNxfnZ+OmPVJTIoLJ+jh1wbTm6IatGU+TgbFqQLI+2CvimB
 jvN4l3kJldz04QVo0q19u6prUSr1VHGKqy+0lmciF7Q/SaioqMT/3xO3j7Ggx5N3/rdepTCOz3X
 JMk4sPu7SWeo1F4B5PA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The firmware on both HFI generations takes P010 and compressed P030
(TP10, V4L2 QC10C) frames as encoder input and encodes them as
HEVC Main 10, but the driver only offers 8-bit input formats, so 10-bit
content has to be truncated to 8 bits before it can be encoded.

Offer P010 and QC10C as encoder input while the codec is HEVC, laid out
as the decoder lays them out, and switch the input back to NV12 when
another codec is chosen. On gen1 leave out the NV12-style plane stride
for QC10C, as the downstream driver does for UBWC input: the firmware
works the P030 layout out from the resolution.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  4 +
 drivers/media/platform/qcom/iris/iris_venc.c       | 89 +++++++++++++++++-----
 3 files changed, 78 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index da8f3bd37f76..2d1daaf2a100 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -488,6 +488,10 @@ int iris_get_buffer_size(struct iris_inst *inst,
 		case BUF_INPUT:
 			if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
 				return iris_yuv_buffer_size_qc08c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
+				return iris_yuv_buffer_size_qc10c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010)
+				return iris_yuv_buffer_size_p010(inst);
 			else
 				return iris_yuv_buffer_size_nv12(inst);
 		case BUF_OUTPUT:
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 2448fc453061..ecca4bc28332 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1178,6 +1178,10 @@ static int iris_hfi_gen1_set_stride(struct iris_inst *inst, u32 plane)
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO;
 	struct hfi_uncompressed_plane_actual_info plane_actual_info;
 
+	/* the firmware derives the compressed P030 layout from the resolution */
+	if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
+		return 0;
+
 	plane_actual_info.buffer_type = HFI_BUFFER_INPUT;
 	plane_actual_info.num_planes = 2;
 	plane_actual_info.plane_format[0].actual_stride =
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 91e70da4d7b6..d324f0528895 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -86,26 +86,56 @@ static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_QC08C,
 };
 
+static const u32 iris_venc_formats_hevc_out[] = {
+	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
+	V4L2_PIX_FMT_QC08C,
+	V4L2_PIX_FMT_P010,
+	V4L2_PIX_FMT_QC10C,
+};
+
 static const u32 iris_venc_formats_noubwc_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_NV21,
 };
 
+static const u32 iris_venc_formats_noubwc_hevc_out[] = {
+	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
+	V4L2_PIX_FMT_P010,
+};
+
+static const u32 *iris_venc_raw_formats(struct iris_inst *inst, unsigned int *size)
+{
+	bool ubwc = inst->core->ubwc_cfg->ubwc_enc_version;
+
+	if (inst->codec == V4L2_PIX_FMT_HEVC) {
+		if (ubwc) {
+			*size = ARRAY_SIZE(iris_venc_formats_hevc_out);
+			return iris_venc_formats_hevc_out;
+		}
+
+		*size = ARRAY_SIZE(iris_venc_formats_noubwc_hevc_out);
+		return iris_venc_formats_noubwc_hevc_out;
+	}
+
+	if (ubwc) {
+		*size = ARRAY_SIZE(iris_venc_formats_out);
+		return iris_venc_formats_out;
+	}
+
+	*size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
+	return iris_venc_formats_noubwc_out;
+}
+
 static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
 	unsigned int size, i;
 	const u32 *fmt;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
-		}
+		fmt = iris_venc_raw_formats(inst, &size);
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
 		fmt = inst->core->iris_firmware_data->enc_fmts;
@@ -125,19 +155,12 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 
 static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
 	unsigned int size;
 	const u32 *fmt;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
-		}
+		fmt = iris_venc_raw_formats(inst, &size);
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
 		fmt = inst->core->iris_firmware_data->enc_fmts;
@@ -217,6 +240,8 @@ int iris_venc_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
 	return 0;
 }
 
+static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f);
+
 static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 {
 	struct v4l2_format *fmt;
@@ -263,6 +288,17 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 	inst->codec = f->fmt.pix_mp.pixelformat;
 	memcpy(f, fmt, sizeof(struct v4l2_format));
 
+	if (!check_format(inst, inst->fmt_src->fmt.pix_mp.pixelformat,
+			  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) {
+		struct v4l2_format input = *inst->fmt_src;
+
+		input.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
+		input.fmt.pix_mp.width = inst->enc_raw_width;
+		input.fmt.pix_mp.height = inst->enc_raw_height;
+
+		return iris_venc_s_fmt_input(inst, &input);
+	}
+
 	return 0;
 }
 
@@ -277,11 +313,26 @@ static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f)
 
 	fmt = inst->fmt_src;
 	fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
-	fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
-	fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
 	fmt->fmt.pix_mp.num_planes = 1;
 	fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
-	fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
+	switch (f->fmt.pix_mp.pixelformat) {
+	case V4L2_PIX_FMT_P010:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width * 2, 256);
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		fmt->fmt.pix_mp.width = roundup(f->fmt.pix_mp.width, 192);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 16);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
+			ALIGN(fmt->fmt.pix_mp.width * 4 / 3, 256);
+		break;
+	default:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
+		break;
+	}
 	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_INPUT);
 
 	fmt->fmt.pix_mp.colorspace = f->fmt.pix_mp.colorspace;

-- 
2.47.3

