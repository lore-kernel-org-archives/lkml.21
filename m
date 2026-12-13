Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126887;
	b=3Uvt+AIzLFdm0T1zIJ/hq1YwPyqtd0D3tJA8ImfE4YXIfe3Ib0BRgsMW46bcKyliUp0R
	 TbI0in+rShOSImh1UtQ1WBTVRy+vJn+aGoSk6kUORd5fzNUNe89im9U8E5nsrk+FWPsOR
	 tbPJeXXaT/MZhQv25G2wOsgbyiwYhRwbqmIhv1X/a/8qI2EA6mKhNyianIxe9Bmx+NKLO
	 aha5A+oN2Orw+V4vKDoI5Kfvv9rueeHSk2PjzYb361bEZYjtDfOsJKi3/v9kxc3aomRVy
	 oPMIbDqmqeYpzrqbgNcy3HXy8Bdcbao93quYkNmFMJ/NbDwnVGpIT2P8G4DBgdmrSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
	b=NBMMVMZBt9W2T23k/WukmkX5J6Cf89i62A0WFY4wcmipRRZ2beCDJCN4JOIX8XvDQdT7
	 Xtkpo1GRLUA1EQZ+c1vTfCPHtL+wdjqAhv8SkyAthP6tBQtM5OyMW/wWE+ZIT8miMqcQE
	 +bpHdVfRD+Kj0gjTnCMJVuX9I1BjDzKmDKwza594WuA9JbpEXSQRN4GDb3yGfhmUTHX1o
	 y0EXKtyz+MkSijxSZaX4H+qQFtZqu7V19CmzAtUTQY97iUl5O6LEMqwTcMesnYHCa5Ap4
	 TAAxaGNGFb3Z3ou+CDsiNNrYlQiuhtSRgoX1wgoKNNFHsCEmctOeBbGCum6r2kJuKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlRfYYQN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9zUuTTM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F1F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlRfYYQN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9zUuTTM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaenl826413
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=; b=MlRfYYQN7g3eL71z
	dZzjaNvCFf+J6hLzw4AUxE2wjqZN+rwDyuWsDaeWUY8tV72AXt20VCcDNRIAnVu7
	Mu1pUhagXb1tRUe769ua8QgMTkNYNfAHmSdHSlBsFzaBo/fnUENy6Gh1qsDIZAKH
	jakEwaRRDEyswbiG8/TnQsK0ddfBuV8ok5wYuTw5YY6QnLurfECMJIyTopChBIUs
	PQ32sK4+uM/Gsa/naSi3BMbj/uolHWqP+p/U53Rdowhk53CH5WgHVV+2QNPYgNF4
	VsJrIIyslsDHFCbAy88xxSLEUJ6qspAJ6APYsiwDicnZ8ePoPjMwMHFquZORw99y
	DTpPGA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9v2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso51428771cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126886; x=1797731686; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
        b=i9zUuTTMRxhOL9ckymH/Omkj/C25OBQGvD1IFFhY2ikifl/E1bhIo75RaGbTNgEQxm
         eiVry7z9GFz1kshOYnXcOiS4N9M1pLvWQEfm/aeNxSZlEslVnQKBKrDMOy9D2sFRyFNX
         tEcbfVGws/kls8Nr8hVKbDouKRqRF5OOCar7RuiBo8CMWY6sNuACoDE0ZVFE9k3FE3Gs
         gtp+IHyDaAPuuzhl9qIylfvn55+RG71KPDcfkDnVpYgmIG5i3quyuh59n0FAB587sKzl
         05m0YG+SMZhkMy40NJYrPFwRSf1QYiC3UYPARDvL6F2jXXsd9DnNPTxqEs7MGGNd4Ath
         SR+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126886; x=1797731686;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wr8wbyy0eiVomXyXS9A3wkJY3fMBGs0J62G32u2RSb4=;
        b=eofZfKfgj70xE25QMj+w9RxgNNr+WXuY7cwi9iPnkK6BwfvgTv4gwdQ98ADjhYAxr2
         wc2QxcGlaRDlCIyANXqDpXuroNBmQGxa2sXAOEC4NUr0WQjbXlRS4te6DdAYJofU1m1G
         j9DF9SEnxZdNY+g43TEJrSG82ba+Tf+uFFa+hi2O6gwWqxPa8YnW7uaAXtuQBrXuNbgp
         2ya/jHLC70lTWd9yur94IkmvWNq3fYhUgLwfBx8Ypq5AcDwz37P/wvO9MJl/kxT0/J3l
         9kIXCuBs0Z8IzhiDDKgOIHo1iDAUMREkLjC+rSX8pioWDSUAv3903g9yVKyV4OleTbVx
         eWbA==
X-Forwarded-Encrypted: i=1; AL+hErGfNja3u5l1qr46npAP1co8B4OSgVonsEHKTubweftJQv+n4GxTZQ8t7qFtQs+uGH35HhZnVLzcA0MSY84=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rXiUXxWCsl8A5shgEBAGHMX7+5NI7pO6sLHO390ESlZJ+oztR
	FBS+wm+U6WCMGm54S/6+007Qtuln6eHvaytOrNIFcuOs6CY5DWwSPznx7h0o4OrCmBMR7VoOior
	xQGSYcPwWi59DGp3WnVbuZowcoCwj+zsQOIHBigXPim/1F3GIa16IWZKXMrMuB3BeKe8=
X-Gm-Gg: AZFdTZerJ6xGUjzAOFtMajqZI4wKNaFUXXT8eQSVW96s0T0yDoODhuxc9jgTStO1F+t
	cYrHcfBqrK12mOEs3mQsAKdxzT61HuoDpBQOkNVHPco9o9IESadiRq6dUcwgBEbeuNxxIlUbydc
	8mpGKqA+Nrkl2rKhknIaWHCxIpDulAZRWWr8ZVwLHekA6eftGGxf2Uvl/ZpPITySVB1Bu5UzBQa
	+KmHpZyOtUPDS+jQfySzZaJYTgkE65FdlDeZsZLF/4rWgDAe3fJXLpxL1hHxQZ1cCM7MOreGua1
	vg3wCZFRDccfSTaXBywI8CPM+DzCEHtaT9tFulAMTYKw50Iaw6TJBocgLJo/qKxccLKKI6c1c7+
	w56EoTfD0SHNReIVre7P2GfFVEIhWmhiNFl+itPR8FYMbYyQxE/cCREpN+t9WGU056NmEmZlTO0
	hycooiKQp1QbGXM9kfalu0GWpsUITb36mm4iCvbnJfZAEMktsI8OtFjX4pqPRPRw==
X-Received: by 2002:ac8:5d86:0:b0:535:a5fb:645b with SMTP id d75a77b69052e-55eab5e4ffcmr44990991cf.70.1797126885492;
        Sat, 12 Dec 2026 17:54:45 -0800 (PST)
X-Received: by 2002:ac8:5d86:0:b0:535:a5fb:645b with SMTP id d75a77b69052e-55eab5e4ffcmr44990731cf.70.1797126885005;
        Sat, 12 Dec 2026 17:54:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:03 +0200
Subject: [PATCH v3 10/15] media: iris: support interlaced MPEG2 content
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
Message-Id: <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8047;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=akXeIGe0pKsj1Bj3ThnC0ySHOd9c4lzH1yoXe0jNIqg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq5aYRlX9HDvcas2V5OrJwI/hn1gbscNOGfd
 XDtcRMwTeKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uQAKCRCLPIo+Aiko
 1cgPB/42oHr/ayxG4LfD4A1SLVrIeoRcfqoNvqYhXUF4wm3lCyfZAK9VUK5Vd78hCLpnfJSrxnj
 61SvA8jor5Vv24Zm1UdmMJaGl3OXCcxG3MyjovkbVj7HGOt/5V4XpFOfhjixw86xCkpL1E3Bh9+
 tk/xcpmJ4QcmF2Xh6/0P0n+C2eRH/YkDsnZu0LfmKKd4UJZmVEa4oSE9cany0++1kt8u7A6DE7X
 26ajztFW5i4Yx9b5Fr5oqaCWwTEV72cB3W5VW9GHkMJtQq2vVa7a3Zi5n1UjuW4AyscHq5bR5SO
 7KBh6pDdP3MwsI/9UGKvUSFHMJcvGfY9R8AUzbVQCLa5OQWf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2yM4N5Dvu1YD
 EfC+7yqM7EAA4QaHw/mJUJ0CDCtqyOzheRA/YrQmScweWnHysGMTUpTHNewxCYp2xi6IXBAmUpa
 +GhlQ776Avo4Qyr2eoJwgjh8QgtIBDYYrLWhwNxKSGdWsGHgNujECNe5KsDLaaeWuuo91wDgyIc
 j8u4ZqqZQ0pOjPZs9rJH3/fzfDyIENdSWOeSM9vfAK3wTrKNwyt1sECjT9+cX2q4BTasfAqVIZ1
 t+fz1smELT4G8TZ77zU87PXMWxyrQ1G+az6UqMZA0RzBCQKef4+QoGxBWjnNfA19iTgw5NoWawl
 nS+5RMPm8kTpvLkq0E/tUiRoDoazHTX6jjfi4hdARwrZ4V5zJZXUrmvPqWjeQAgwY9PzFkLXI6a
 1qSJj7mJ8C1YR9tVcE78h5pGAD42M4cCMsI6z0QagBEkE6J0MS4YCIedhMddGAPYg3qsiNP6duo
 AFbAx/GZe/uc6OSUftw==
X-Proofpoint-GUID: FENesHIcYapi43JfMdzmNM1NXsovfUXr
X-Proofpoint-ORIG-GUID: FENesHIcYapi43JfMdzmNM1NXsovfUXr
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dfae6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=LjLmzFBkC8T4rvncs8EA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX/UqER91E52eJ
 mMfC8HMEn2ugGtajuVT+a+n4SbB3juy9XbwrMyVmy1395qCFEXNcf1Cbvmuu0VnKgD1OoEFctMF
 XFhrn2405ZyEP0WRqhrOUqMb7TS05mQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 firmware reports whether a decoded stream is interlaced through
the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
driver treats any interlaced content as unsupported and moves the
instance to the error state, so interlaced MPEG2, which is common, cannot
be decoded at all.

Accept interlaced MPEG2. Track the interlaced state on the instance,
report V4L2_FIELD_INTERLACED in the capture format and buffers, use a
single pipeline stage and skip the bin buffer, as the downstream driver
does. The capture field is the driver's to report, not userspace's to
choose, so it always follows the stream. On the bitstream queue accept
only the progressive and interleaved values that userspace such as
GStreamer sets from the stream, and fall back to V4L2_FIELD_NONE for
anything else.

Keep rejecting interlaced H.264: streams mixing frame and field coding
(MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
SC7280, even with all internal buffers sized as downstream does.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 2 ++
 drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
 drivers/media/platform/qcom/iris/iris_vdec.c              | 7 ++++++-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
 7 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index b5588fd8997e..5c0f76cbe828 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -922,6 +922,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
 		vb2_set_plane_payload(vb2, 0, buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
+		if (inst->domain == DECODER)
+			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
 		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
 	} else {
 		vbuf->sequence = inst->sequence_out++;
diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index b8d053687906..1608d7e2fb9d 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
 	u32 work_mode = STAGE_2;
 
 	if (inst->domain == DECODER) {
-		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
-		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
+		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
+		if (inst->is_interlaced ||
+		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
 		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
 		    iris_res_is_less_than(width, height, 1280, 720))
 			work_mode = STAGE_1;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 3195cf0ffda7..8de6d86e7c66 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		num_properties_changed--;
 	} while (num_properties_changed > 0);
 
+	/* pic_struct carries progressive_only: 0 means the content is interlaced */
+	inst->is_interlaced = !event.pic_struct;
+
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
 	pixmp_op->width = ALIGN(event.width, 128);
 	pixmp_op->height = ALIGN(event.height, 32);
+	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
 	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
@@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
-	if (event.bit_depth || !event.pic_struct) {
+	if (event.bit_depth ||
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 771269e705d9..fe702ebc4409 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
  * @metadata_idx: index for metadata buffer
  * @codec: codec type
  * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
+ * @is_interlaced: a flag to indicate that decoded content is interlaced
  * @last_buf_ns: start time of received input buffer for current one second FPS window
  * @frame_counter: input buffer counter for current one second FPS window
  * @frame_rate: frame rate of current instance
@@ -104,6 +105,7 @@ struct iris_inst {
 	u32				metadata_idx;
 	u32				codec;
 	bool				last_buffer_dequeued;
+	bool				is_interlaced;
 	u64				last_buf_ns;
 	u32				frame_counter;
 	u32				frame_rate;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 2d5052782975..6638a899ea31 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
 	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
 		if (vbuf->field == V4L2_FIELD_ANY)
 			vbuf->field = V4L2_FIELD_NONE;
-		if (vbuf->field != V4L2_FIELD_NONE)
-			return -EINVAL;
 	}
 
 	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 737ccad68314..2adf84aa6d8c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -204,7 +204,11 @@ int iris_vdec_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		return -EINVAL;
 	}
 
-	if (pixmp->field == V4L2_FIELD_ANY)
+	if (V4L2_TYPE_IS_CAPTURE(f->type))
+		pixmp->field = inst->fmt_dst->fmt.pix_mp.field;
+	else if (pixmp->field != V4L2_FIELD_INTERLACED &&
+		 pixmp->field != V4L2_FIELD_INTERLACED_TB &&
+		 pixmp->field != V4L2_FIELD_INTERLACED_BT)
 		pixmp->field = V4L2_FIELD_NONE;
 
 	pixmp->num_planes = 1;
@@ -241,6 +245,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
 		fmt = inst->fmt_src;
 		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
 		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
+		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
 		inst->codec = fmt->fmt.pix_mp.pixelformat;
 		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
 		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index e4add2bd05e2..e74746d73ea7 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 	u32 height = f->fmt.pix_mp.height;
 	u32 width = f->fmt.pix_mp.width;
 
+	/*
+	 * The bin (scratch) buffer is not used when decoding interlaced
+	 * content.
+	 */
+	if (inst->is_interlaced)
+		return 0;
+
 	if (inst->codec == V4L2_PIX_FMT_H264)
 		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)

-- 
2.47.3

