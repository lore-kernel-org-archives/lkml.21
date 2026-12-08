Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728024;
	b=bFEj28DmeusLfFF47eR9kz5f4JVlcZAq2+Kz/qpvmOYUjSnnsmCn/h2CPQKbWSJfMHW2
	 b099XFPcK4f9xJxUS1e97AufmxHOS2liX1kqWoIuT9FekN/eZPoFGTFpMlsEAiR9qyXp+
	 8O4LFkZitmfOr1EO7quYKNtNBI9WDWnyznQHe17aeA3icFkuTPVh1mR2qotU3GV+Q0n7C
	 0Ug72T+1niN9718OHv0QQ8Y84kyrlGMAu+6HMmuCqbWj+KT7sqaeO/0Qm4HMFlo3weqLn
	 NsTDUfdMdlQDK7oBjPwtvVFyECok4xgv7SQ2iZneWld7Hlxc68MTvJea3lv6nQSwUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
	b=i4/X9WoTqBC/DenWErFRGJn2mN0OrTlY/yhtrZlHfgkL3iQGzZFPHOWVGy37spjkkdem
	 nnwIr9eBuEBJJsZ3tlSdK9L6sZi0br/z8Gv7nQBRS+aud42cBWAMbM292512fRNHIs1UA
	 rsfTUTHnN7vEuUm+xraSHPIRQi5/c+1ihG/+RYyTaQf/oWkvMzywOXio0x5dzREUUHaGJ
	 7xaeoSm+y4GM1sFv1L+C+dPQH8XzLzQmbxqsn1UHnt1t8gcqKS2+UVlbXTXJ+fSJuFuLa
	 /bSjl2PwIVw7Rd9+CHU5reJ4mVDlBW1axg2nYvEY4JB2fMiVochba8nheuSSgDT/62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmpmIMeG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pz7yUac/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1C5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmpmIMeG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz7yUac/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87owhP2448779
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=; b=TmpmIMeGQj+ZBHpv
	as7iLaKF+dV3bmFA2d8flC77XEBsbunBM3xUonNGjsFbgwle2dbdAdKH4oiLxUq5
	FJZmR48XVz4q5WMLYLbZmnPIDDITRfSDzzEHgapoixXi3d7mUocGsEeruwbqrSkf
	A4PQIdZA+zoEB3I5csS/6a/KsAE16JPnhT9R0Qy93T7dFUQGR5zY5fOc0TYVnIuQ
	JPrA+rN0gNpnSbjsq81/pWpeKBE3fCvjojIcrOWQOz+LonBTRODG5XENwfcSkInf
	0O9DEvnUiSOdWvxaj0bIIfpY8mG7OlKeEO+/mY3mGfXiccvc4EWSMUBVCdpX1FyJ
	jxuB3Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68pyf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso629841385a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728022; x=1797332822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
        b=Pz7yUac/XUfSI1XB+wdWmOv2HO1dE8UFHk/z+ErvhpiyQvSawMun2FRumgGQ6gjk/h
         gAvbzb+j6QRHTUakFlDKMfAGZGY1T6YqG5vU5tpsTtCv5wQiKvycB9Hfk3F+ADtiRiQG
         FFJfYpr1eZtRLNO6iJn+eTpBA5SVZu2gE+YAq2BqYD+xu0fLJc6RQDyROAmVm1wnjROD
         X7cM5GciDnY+g1JN6GCRq6gYouXrr7CSbElubcN5BwovzAYpOanNvu8y3cRW7YLjnK8X
         G6uhY1896U/bKjdWdO9NlF0JdJhxcSGOtoqD+2MYgXvokWN3lqpjeQMX4QyeN0PvyV+5
         M2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728022; x=1797332822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
        b=PPBO+zKn9Rn0x7xXLM6K+MAtGg9gpmG7T7pQ0T/rz00Z+VkJecLHHdDPTbl1Uzwd2d
         aPRg9wI4wjqzboyxUPlMLuguHZGMpSAp9/Lq+4uvZXNeSA/1P8yJehWH4m1MDrEAmnuo
         ySnOOT1oghzeVo/DPh9oJW3186kzjvxAdwPon0F95kyddZmEniKvzo6GDtl5uIMQoLpZ
         vQ2+rM80+XqDF4WzOtohb/BsqcCexjG/7MKfwOt4/90fkPfvv/+GdaLFV0ONRviihv4q
         eblgSNzpw6qYfY3TsdH4VqgARwYHVVzYtbKE3S5o6/htMRYOjjGQT5YQ4DU+6foNeTYi
         ULsA==
X-Forwarded-Encrypted: i=1; AL+hErHjYt1pBElFEcv+UZcPmmBwrQoGekBJXFjOGF+OfVbbmR/I471EGF/dPGu7YFt+Jr3I2ByeDbYzagk5OdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ypMMjmYIuTj575Dv8Z5CgNIi9dcsqIHH6rrWPz2zFh7rfnwAK
	xccaHDMrCQqMNCR3ev5RtIywIB5myGX5mBwfRWDuj00YpTPcpQuBA5OmzjaQAvxMPBMITAgkFhz
	KWksog6HbPg7eXEXfVn6wAwWdEUHQv0ufPNbYR/XrM3PTJqLFkNBQcSCCbkDdL0U5rmNlkKag+X
	M=
X-Gm-Gg: AZFdTZcoSMTUxQ3cjqPxEpZ0+zIspfmOSFdvYvHgdwzwu9RwdX0gTGKv34mCL7I+PGD
	7iMPNYnjA6yZ/Uur/75/mRmqU3JzufIHjHfW5GvP2tXoHQwZV6TNlkAx+M9GNERCh9tFfNZkKXd
	lCb2rKdOXKDdmmKOI5Ty8rO7QDSK0MDrwZ0HUjiR1Cfab7h1cHcXPNas2Jj/0J8E6HhHaLod0Uv
	jIN6RRImYoK/ISgvR1Bn1mJpvd4z837HE8uNcZTUekiN/fjhIyXCnX3HBc5Q74YS6QhLxxLfL0M
	og+x90FBGzftuwqgDtmRIkYE1jOjfFhtFRnf4BKEMasjtcmGE/u4ch5i3O14gyCc0chggUxCvs+
	cHRksjx1z9q0yIVr+rfjrDktu3bf1lRbsLwdZuRdYGxVE0VuBeN/7Au2ZMdfgesh0MxjM8o5nri
	f8gUWFK5/Wa+xKMIOmMOiZQnkWzbvTjow0x05q
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id af79cd13be357-94a82f56ebamr1958038885a.81.1796728021640;
        Tue, 08 Dec 2026 03:07:01 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id af79cd13be357-94a82f56ebamr1958034185a.81.1796728021063;
        Tue, 08 Dec 2026 03:07:01 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:00 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:39 +0800
Subject: [PATCH v10 15/31] drm/msm/dpu: use stream_id to select MST
 interfaces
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
Message-Id: <20261208-msm-dp-mst-v10-15-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2620;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Y43hR8p32aTVge681JEbVOXrZXVDHDQymb1faoffrnM=;
 b=TDxc1etHbJuoRAvh827LECtZsOMbD2QZHZ27/IyK5lFUXH2aMQikSSMp4dRcCfGs3BkIY2iC1
 HX34+ZajIwmADDCxCLYSC5R3QLhCvGFRqvM7Ve4lKO+KSkD8ZOfLAPd
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: eD45cw9e1K0WFB-yotcCD1AL_gsfAAIE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwmFjBmaZ7MOn
 C35xQwO5RzhgwAS/gwnOBgXnv4pfmu8ofB5A6vC6WaRGtVp5SL8HbgggnVKifanrY0mnoz3ynoK
 LbNjQHWRo9W9Drcog2TAyarIfog0CAc=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e4d6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=m4XVQ0OAQ8bppu2UB-MA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9U3baqx3oPcc
 CE/uwlY+HKQCpteCWTGsD01ueyv+MB0yqdwRLpwzRUCISm1iMUvsO9913qt+GJCAtDz9xoXdCFD
 tUGoDqt0p0l0jRxc6INr4oUzhzL+OTgYmzVvQTYoEiNbrQNnRzFlRNQyFqPmJzM6n05BLRPJnmP
 QAyDBFAM0+qZrFAemwIKTjGPlbGHs9ejfAc0xh7lK6MaYP6AbvCi/u9yhlmnPIhzv+6WEnLix5I
 3JfLUyeaPnNnVjZswFqswdQiput/lXYNg8uY/saaN0GhQAfZFumNcVjRM5Pin5x5h93+48d6baz
 ab6kk9G6WxLkfWH3cZzwpa9fJgvDSjX/43/h5ml4SmYZeJ77PHbmso6L/UV24Y+x0cHH/i29ul8
 qU8wYHbF3TXiZaINZGN51hvGFtIjOGtY7hY/aYZ+TZoZC4g/3G0FxC+Yl7XVa8wGJjgmXgiZN3Q
 oe6Mobr3V68p9fExK3Q==
X-Proofpoint-GUID: eD45cw9e1K0WFB-yotcCD1AL_gsfAAIE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

For MST, multiple streams can share the same DP controller, making
(controller_id, intf_type) insufficient to uniquely identify a DPU
interface.

Add stream_id to msm_display_info and use it to select the matching
interface for a stream.

For DSI, eDP and SST configurations, stream_id remains zero and
behavior is unchanged.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 7 ++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 5e1c98371181d..a8dcc8c684eb2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1437,17 +1437,18 @@ static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catal
 		struct dpu_rm *dpu_rm,
 		struct msm_display_info *disp_info, int index)
 {
-	int i = 0;
+	int i = 0, cnt = 0;
 	u32 controller_id = disp_info->h_tile_instance[index];
+	int stream_id = disp_info->stream_id;
 
 	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
 		if (catalog->intf[i].type == disp_info->intf_type
-		    && catalog->intf[i].controller_id == controller_id) {
+		    && catalog->intf[i].controller_id == controller_id
+		    && cnt++ == stream_id)
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
-		}
 	}
 
 	return NULL;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e76137..d277c162c1618 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -27,7 +27,8 @@
  * @num_of_h_tiles:     Number of horizontal tiles in case of split interface
  * @h_tile_instance:    Controller instance used per tile. Number of elements is
  *                      based on num_of_h_tiles
- * @is_cmd_mode		Boolean to indicate if the CMD mode is requested
+ * @is_cmd_mode:	Boolean to indicate if the CMD mode is requested
+ * @stream_id:		stream id for which the interface needs to be acquired
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPLAY];
 	bool is_cmd_mode;
+	int stream_id;
 	enum dpu_vsync_source vsync_source;
 };
 

-- 
2.43.0

