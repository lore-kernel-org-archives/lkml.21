Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579052;
	b=ckv8jfhRm7oQWYJs67Z1Eq35Chr7GVMyNrzqlq33K2O8znRFK035XGg/9Uyxy/b0yL9C
	 jpym0p4anaEvaIsnvs8lT5KT2a39eSKXlh83l/tZDsC1jwK2bK364JoqH5SgziIHzNHS+
	 EiFJlFqp5deOCdF6S3BcYf45q7/5cPcmPx/kJE4p6xAjo+AL6d6qSBR/uY82HP5ImOv/q
	 Ha7Nfp3HZQ9NdM2Tg0rm7RacfifBPRfHNp+IvZc7xbdHA1RQBvQLDI/yEPQ/zFlx8aMA4
	 MTB0Smhcg8VxM0G6ORCMPTiQbKzHReDcVhIL+9Ja5ezkmLNXHYmmWUKFzSZkjV7h0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
	b=tx69jisZIXmQ+xSU96CrrQOFykYjv3OGXWxTSWK06lAhzQP2lMjIcUVhODPL3K9NL5da
	 JY+0bakLqRDcEFXIs8gpZ3yNUOuNlArVEp++Pzd/Ve2obCWd7B6rYFhgM+LBhnoDs4RtW
	 ou1Vlc38RdnDif03azjN50hA78lv0VZutNtE1hzJUy9TF8JcmsFsvPCYriaQuKtnrpYf7
	 0sfN6fS677itutTq2Zv1r23D3LuiyypYE9dbWAhIvSQTXqJWx0mvKKjxfg/sQJVItsBnm
	 b9ykRUffAXYB1MOz6paedTJmBkeBmQ8RqoOYeRBbaKferrwkqbItEzMmj8mp+B13qcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NWWs/hcP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED54E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED54E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWWs/hcP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB5x1837230
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZyOILbJo2jYpA4jI3Hm1Jn
	uF0kxH4zUBLFepX7P+lgI=; b=kjAJxVhjAbb4gj9Al5j/Gc4KjH1CHlaAyWfZCE
	nnSxs1/zQzDmyQXsMkdIuTHia0flVRtN2/fkbzn5useeU5HK51FJ48IkQIXMZxOU
	dylaCgN+amHdQ6q9bwtg/TJd/yVYRHm2HjoFRkAS6/XxfKuIrGz+8irM7YmELcIA
	v7NoB4hAsRlmY68FYZbjlrqVZ9Ie2vxG37QMI2ZSVdZqgFTCeCwiNLUPkcKz9tgh
	vMjTHzEYF8qynQrkUs2H47AoL4BaYyZX9fOUYjT+TbsIw5WVC5pDABhRdnXYhphJ
	7VGoMUP36a7v6CA3yopxErairNdtjeMWAY/8eZnuPIL8NPAA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1dwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:30:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso16771725ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579049; x=1798183849; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=NWWs/hcP2wmcvAJbolkfZHtOgKgi8qJRNZae5x2WrsDHsX/OdtCMqRhL5bTnbhwmBT
         XBYAa7u5C3Qw9FWW8FWlyOV6X+mHtmgV8pYGdS5Ufcy5kUVzemYV0ECa2JnZC4NkfqZ1
         fkYk6sMzO4oPIw8kVihM1ipX8N2svT+zWBLngmQQ11blimy2kvrWw5Ae2uZ9U0vVQMly
         i9Wubr9QQkQbVVmp481Il0JcFLcsIfbpQ3Ppmr9+PwIomRDUyG9DUMFIuzBdrl6m9LO/
         eopFDICwyJQNng4b9ESO6z36LUi9b716URq0lT15sUzUg0/4hk/Og98KPEv57yAMHr1m
         6PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579049; x=1798183849;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=0NrImQhnh8SIkY1QSM0SzmlaPd//SmC3/JPfXd2Vt0FyBqLcmmmrHqbj12UQviEHD9
         2yyM8hXm3GxK4cwmVwIptJEH09pUoKG2IuUNiCGE5LWJZ1dXk1+U6FzPOWZNPvLs/ar1
         I4AqVTsnIOc82X1YDlCknPyi4nVvRv22x6Q+gw6CwiYYIEWDRJg5MPVE17P/bjVynZrF
         KzK2qAsNWQuPQ7V9uYtfp6QGlYBHN8Y5eBG6yz6om5p3uy1X8rWdjMzG5X8qr4fqXnPP
         5Yb5fnEvlWumOtt7mdD85X2ljkNYGuFo1ktIZoL0DmVIUdAC4SqW5PqMMoWITvPFRqV6
         UfEA==
X-Forwarded-Encrypted: i=1; AL+hErGzmQCfpAUNhFQDosveCs42z4b/nL8lxcpAJhDXW1xtxZ/SJSBiRHKmuzJFa7XQ5l+s7nmW86S+xuNlKaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uECVS9JtHxL3rB5OAPG69x3iXfBfcJ3EqSzsPxbKJgi2YhDSLVD
	oojPGzNjlv1NK+GsVHMbktBnjB5vIpmmq0Q1wkOWvyI7Lw+8Lmiz6L6/sGA3qw57RBy90lC0c2b
	jns1p2ejjJMOEDzrgENOv8hPTi9sPOq0UvQ6PHipQNAuemZPvzbhjpKB6HNzjaFUt3Go=
X-Gm-Gg: AZFdTZeEeFdVBbGesuTUJW+vHJfVX1tfF5wlSNTZ4fe+TeGiLGSgrjTek7NTc3OUORJ
	Bh3Uzj3Duj9OV/w/zVVGmTgp2TaeeemsFPIlDm7Nf6nxjnwf+di9DFqGHzkXQ4IBFeEi9fya2gb
	CuOaoBKWEph/xWUur8QvbEiHyU2NFtod7pmzxlbRQNWlx+ouweYMKNanebv+mf9/O8XO+zHEbTU
	Hlg52bFWmiAy3SRwDFlmQaLrM+RcloYeFXypKd9o840UCEsXVWTDT2rJJu8kaU+slJj7oqHF8DJ
	w1ekSQgPuTLgxNiMoJcrRHnEnb/0TUV0/1AUE/fhOMipCEj/GRaWGlEdCghddnID63uCH4wsb+M
	tU26P8UHtf/l/vZ9vv8oCERuSGbXN+a+qDjz3KAwHZFYe0EgV2BxwBzRgsUyYKDxfjQ6Q7MHvd0
	EBKd95jorzpHL9TOTydw==
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184785ad.54.1797579049151;
        Thu, 17 Dec 2026 23:30:49 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184565ad.54.1797579048679;
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm52949905ad.25.2026.12.17.23.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:00:33 +0530
Subject: [PATCH v3] media: iris: Fix VSP clock calculation for high bitrate
 streams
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
Message-Id: <20261218-fix-vsp-freq-calc-v3-1-6a41798f758e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABjhJGsC/22OQQ6DIBBFr2JYFyNDQeiq92i6QMVK04qCkjbGu
 xdsmm7cTPIzb96fBXntjPbolC3I6WC8sX0M9JChulP9TWPTxIygAE6KguHWvHDwA26dHnGtHjU
 mspK8rEqpOaB4Nzgdoc15uX6zn6u7rqckSkRn/GTdeysNJHE/P9/xB4IJZpRRaISkgsHZep+Pc
 9zZ5zOPA6WaAH8Rgb1HA0SRFMAUPzaghNgRrev6Ae/ScM8UAQAA
X-Change-ID: 20261005-fix-vsp-freq-calc-19b967b79e62
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579044; l=3901;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=oBgscqY1ZrR1y1OevMWEpwYmdxyHZVjYalMaNbnBtfc=;
 b=cCtBPDstzrx8uwcdmZqkDaUkNVnYN5jZMh80tiRj/7uhjOjTac7ZPZzAmvWLsyOsjn/rSpYoU
 h6vfp55K1LFB/0sTyDtYznbqGXwKcvNUEuQcuM7v8fuidA6+TigUnEB
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24e129 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=F9NpsRl77teAfgbx1k0A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX8cKkRpIgDCNG
 MEFX8CSjzuGF8osUZcW/P8qg9DwboWKh4QCOpMlH90kCyBiYG+HKqMtK6j30RmVB6VvrvJJ3DYG
 e6YL1AhEHkxsJBDLovHGZUWiEurEzP4sDeS4r2HbXwqT3EnDCHyaCzDaAAAy3jI7bdOk9hJ5MMY
 U52zcrH7kFNLY8NdUL6SvNKjq2Ya5b7BHU79IFYbOe2+G9tvRsSpMX1KjyFR0qdxhu8PbGCwByZ
 3c2FQxZ/xd+Y5HmMuSofyRDeJSYlfjh6sBrWJ4/+SiobGoDEmrPwOEE+lDiLbFySoIRdXKhQTvV
 /vgpXXjAf1Gk/g/zeivU2TGlnhSbjMXBhWViEMUfT4FV2saOPLljNFMdpSsMX5CEQ36h1NS1zpc
 GLLP8umMCO9fmUuuR2fbl4Ih7C9BoqLxVsZ7PyfTaCoedK+EjzkwIjjIW0zLm8KCITe5oJz8Fu9
 E0rv/sLQUk73AqC3nOw==
X-Proofpoint-ORIG-GUID: bYq3PU0lWxUkPl3EMHfedv6Gf3S2lznf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX9EdGylbZIOg0
 lBU9O+sdKfu0WNxyao0Z8sGkTthINefOsTDf6u+cx+bOEwyQwTocRkzMyHmSNkDh+3RwLiFX0Gb
 Nxkmx2Zw4HyF+3l7ssiySVpBpNitP+Y=
X-Proofpoint-GUID: bYq3PU0lWxUkPl3EMHfedv6Gf3S2lznf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180029

Frame drops were observed during high-resolution streams decoded at high
bitrates, as well as concurrent decode sessions. Analysis showed that the
Video Signal Processor (VSP) clock requirement was underestimated for
these workloads, resulting in insufficient clock scaling and reduced
processing throughput.

Update the VSP frequency calculation to more accurately reflect the
processing requirements of different codecs and bitrates, ensuring that
the requested clock frequency is sufficient to sustain the workload and
prevent frame drops.

Fixes: 82b96a8d8d6e ("media: iris: Move vpu35 specific api to common to use for vpu4")
Cc: stable@vger.kernel.org
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Replaced magic numbers in the VSP frequency calculation with macros (Vikash)
- Link to v2: https://patch.msgid.link/20261125-fix-vsp-freq-calc-v2-1-9825a64d2a88@oss.qualcomm.com

Changes in v2:
- Used the configured bitrate for the encoder VSP clock calculation (Vikash)
- Link to v1: https://patch.msgid.link/20261006-fix-vsp-freq-calc-v1-1-53532d893852@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 39 ++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..f077afcbd129 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -31,6 +31,12 @@
 #define UC_REGION_ADDR				(CPU_CS_BASE_OFFS + 0x64)
 #define UC_REGION_SIZE				(CPU_CS_BASE_OFFS + 0x68)
 
+#define VSP_REF_BITRATE_DEFAULT_MBPS		150
+#define VSP_REF_BITRATE_VP9_MBPS		70
+#define VSP_REF_BITRATE_AV1_MBPS		100
+#define VSP_REF_FREQ_DEFAULT_MHZ		480
+#define VSP_REF_FREQ_AV1_MHZ			533
+
 void iris_vpu_interrupt_init(struct iris_core *core)
 {
 	u32 mask_val;
@@ -454,9 +460,24 @@ u64 iris_vpu2_calculate_frequency(struct iris_inst *inst, size_t data_size)
 	return max(vpp_freq, vsp_freq);
 }
 
+static u64 iris_get_vsp_ref_bitrate(struct iris_inst *inst)
+{
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP9:
+		return VSP_REF_BITRATE_VP9_MBPS;
+	case V4L2_PIX_FMT_AV1:
+		return VSP_REF_BITRATE_AV1_MBPS;
+	case V4L2_PIX_FMT_H264:
+	case V4L2_PIX_FMT_HEVC:
+	default:
+		return VSP_REF_BITRATE_DEFAULT_MBPS;
+	}
+}
+
 u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_size)
 {
 	struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+	u64 vsp_bitrate, vsp_ref_bitrate, vsp_ref_freq;
 	struct v4l2_format *inp_f = inst->fmt_src;
 	u32 height, width, mbs_per_second, mbpf;
 	u64 fw_cycles, fw_vpp_cycles;
@@ -484,8 +505,22 @@ u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_siz
 	if (inst->fw_caps[STAGE].value == STAGE_2)
 		vpp_cycles += div_u64(vpp_cycles * 5, 100);
 
-	vsp_cycles = fps * data_size * 8;
-	vsp_cycles = div_u64(vsp_cycles, 2);
+	if (inst->domain == DECODER) {
+		vsp_bitrate = fps * data_size * 8;
+	} else {
+		vsp_bitrate = inst->fw_caps[BITRATE].value;
+		if (inst->operating_rate > fps)
+			vsp_bitrate = div_u64(vsp_bitrate * inst->operating_rate, fps);
+	}
+
+	vsp_ref_bitrate = iris_get_vsp_ref_bitrate(inst);
+	vsp_ref_freq = inst->codec == V4L2_PIX_FMT_AV1 ?
+		       VSP_REF_FREQ_AV1_MHZ : VSP_REF_FREQ_DEFAULT_MHZ;
+	vsp_cycles = div_u64(vsp_ref_freq * vsp_bitrate, vsp_ref_bitrate);
+
+	/* Divide by 1.055 for VSP FW SW offset */
+	vsp_cycles = div_u64(vsp_cycles * 1000, 1055);
+
 	/* VSP FW overhead 1.05 */
 	vsp_cycles = div_u64(vsp_cycles * 21, 20);
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261005-fix-vsp-freq-calc-19b967b79e62

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

