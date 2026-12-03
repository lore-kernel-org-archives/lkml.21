Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339783;
	b=TTh4pSurpbhrqywbe8YMpbclah0m78pEFio7OOclL3JRhcO/z/kTCYb5ZM6jsX6Hth68
	 JHUj141Iu7I6SLtzcg87jfSBfhADS2ClSfOD2BTuFehPyjeWXoKlKaU2vxNKUdCumYGql
	 ti7kndaGdEY+955X2yp2s8SyU7HwpknZWuYMmTILTo3fUdPcIXesJEaXRRStsCNeF9R+l
	 Nj5iFvBvdKt5IS+BjrXs0U4JmgeS1hzCu1eFrOOBhh3vBSeWXwy2S1aBstUl2dx0osbVd
	 WUpQtcqUJWEitHfX9TpiorJ+Xb+ho6OCmHDqET4Z+bCV7cZ6mSCTP3qwG3KQ9XzByRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
	b=bUKOCnEM6wcfA8dQnj/+isWxtUtApmRoq08uNiWgkitWRtZ5Hn9Uk5Oi9aq5RsYI9LCi
	 KLCHJuWJ3GsnR7frzb0O+JqjkEba//pcvydekAhGBIMbPKw0Un1Lx0jOyCvJgHiscRs0q
	 y5pPiKCzgw6uLmE5QDsk/1adHsckMRqpqR0ev21eTMUjoaoxlpkE7Vo2xWFQkxKNGr9dx
	 Io4LDmhBDRXoAeWRhJoy1WdUnbgu8xef47Gk+ilheGtXhsAQFbCxrGyqi+IBEbXa0E2pN
	 l+PBjaxEjXCm5xydthXt3Lqp0TN5Qir65S9LTj7Tllhh9U/2nvcaeomKHSE0f+HOqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OU65u/yU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwMJXRcJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF8760A2605
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF8760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU65u/yU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwMJXRcJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6BC9356688
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=; b=OU65u/yUkUF1jqzL
	bnn2GfBDijwU5SvQjsPSIKKeJ/4jGUWVz15abbWMEgSRtQCZsz00TKGAEs/OWVdJ
	ckQcUM6Q1c7Wd64tZSHW7kChfFaGo+tOUywyUOAMQixVEqnj69hK5aurw8Uv+cXn
	xyB/Au6O2IAHxdxwfZwNQZBLlKP65zckqueI2fsnY8am82jj1I/qvcj9ryx3hQCh
	ggxX0eUp0Bd6htvrU6XD2oAB47p/FlZaZ1ea15pE6FHaZUEBD7j5Pc6stvgW7/mQ
	14FrRiW2oN6u6QPNJ3zcqhIrA+Z7Jdt24/D2HbsR4y5v3K9fIoPwG2TW9YAWmXdx
	K3CkHA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg200j3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:16:22 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3838b531addso34903eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339781; x=1796944581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=PwMJXRcJzRyPqyBSZvyJXzI+s5+wPfSI2qzkBOh4Yzx4kdoTB51g71EZ6P2XlYHKx+
         whTrIgCfJgbZLuVF4EpVuS/DDpZ2h5O/AO4NIPvcqyfyDVJIi6IqyCK2ThsbcWAw1HaP
         l8XsRifoZDfKpEig+w4UY1KAssfVBqiN7dFhKFen6b7oP+718scoojwIGFBbw+sUN7JL
         7CgxMeBUnwRRkjaV5epy1NV8D39OvgdFIAHPbJR4yI72prhH6P31WrQH1CTeBzFJ4rGR
         SmzqPDIKMiqY9GbcnebUpGsM9bfIxtCQNJ/2MIcWL90H1hrfSIz1+xjNcC+BhytTJ78e
         E3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339781; x=1796944581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=dpgovey5KFyEy5XdK6WtWerniRXEvUbbh12/tqwSGsiPd6PdtKxTI8qpCDovXNo2c4
         JxgjPto2VmRd1RwvAnizaPFZUC3MTxYMVv9d7qFcXvJPhAE3baIOVrz3OQFKF7RGDUCB
         HRtKi92EH3h3Ud5i6F7NgmiEXFfJJyBjmDmqs8tu0+yEvHezi0ZiGaIlkQ1OT1zFybGO
         IUMzF6RcW/rglxCshRS3RDF0+Y+AYlkiRnWR+D3kYBTfCsg0wsKLgMUPoTFdhtxJdfGa
         Fn0kUzBIyNa9VbVrSRFSQPVWdxmHI1cdmSC9haS6TwhyvI4E+gdEKskam+yQQOa7da9M
         3tow==
X-Forwarded-Encrypted: i=1; AL+hErFRFe4aDwZDdPF2cfIcw5FZ2fRbEnElzAYypBz4sDNFHRAEhf0TVu+btOt55uq75XNSR9OSghgB7g5ugkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z93f/4l5+PtbPXaPb3SiMpegwd4XBP0FcNhJknmGAuWLYWoR1R3
	tNmHXToOEI3oIq3f1F9j9F4L0+4bs+hrKPnY9SiMY9XnsnbPCSiRT4RaEJzUHY3CdTz1zvjj8ov
	OjrSgTMv11S5U2ekcXkOM2Okse6OtzdXy+ECLvugqX8nyZkvDLYvhBJy1y4K4wA/ipCM=
X-Gm-Gg: AZFdTZdpKq2Js7VBPQEX2sUX9htrxTfYKHGOWbVspQy1qVBRpFrGeGw22enl00wzWVl
	SU2K/t/RA2M1YPWj9w3aIj/6tLK703tyQ9MbkihrZPR7+YhaUWJ4HtxvM88q7P272xutnV20k6g
	VmWUDKn2y+ZC4GKRpDrXt+MQ6yCwSYSaDeh+oPWz8jCKZovJv48AgOKh7d3JTo9TfbXl0RoaFao
	6i4yt8waPw0CQWiCc2gyPB5GaL0OAYraN1jIdz/2sBdc4J38Za0JK3mQMEZMZA9S7PeT9kjW6rk
	+etPox8yXX2mtxBIJ1kogzrS/uYElIdecJTsLJ5MXd/B9enceBta20tACt0lepSmJA26ULnDHw4
	tuIwjUhfzhQhLZwhFKqInyNv92bAPYZENFoP76Goi4yenluqDSN2c7sd7pMfsT22sHbuZ1JiDav
	lSbPbLTlpbXvqOh0a6LkWGVN2gFgsE+e4/Hg==
X-Received: by 2002:a05:693c:80c2:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38751e5b7c4mr459945eec.0.1796339781169;
        Thu, 03 Dec 2026 15:16:21 -0800 (PST)
X-Received: by 2002:a05:693c:80c2:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38751e5b7c4mr459904eec.0.1796339780479;
        Thu, 03 Dec 2026 15:16:20 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:20 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:16:14 -0800
Subject: [PATCH v12 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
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
Message-Id: <20261203-enc_roi_enable-v12-6-ce5c12d9a6ec@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=1950;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=phTucLpL9q/Ln4EuspmbLUgrEFTjSDEVwhc3zvWhwqo=;
 b=giPbiaqgsbUgXuKZywLBK2JhZ6NO6OWm2GEApwoODuFEGxIsdXL6V2bi2/hfKUKtLMvM512yh
 SOIsFKPiM9FCaygEMSr7BmOMkTKyiMCl6292nhX8DwYiDnkwK3l9G+s
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfXzYQGIwetgXo2
 ncVKD+3VDU8NEZIjo3YMSUIdBbMn1gUVo6sAf2peQChFr0LkvbutlmWFlG1sbuuaaUbnlI2elyB
 PSaDyRfEEIttPwccc8pMidaahal6m5iFuK8jBbY2CyYMxluvJcKjt6KSWRVAxhCtpkFy5V175HA
 fxNzY29L2UHdaegn5/F5GVGweRKsCkTtPn95Ij4l3gFoGSn9eznJ3ZxnyapBvKNxhu9je3joqdU
 v1gk3Kpiy3Pw8k+9HohjjI6L2/GOW0lmbUynlZBHhMjdwNx+BvwW/kibqUrdbx3/PGNcMLuAs41
 ALszHIaq66SIC6nlddNPOGkKdeYf/z7dLLv6HpddwTp3qCsZ3YwoNLARtcJj/+18RmMYbOW14bj
 cnCqtYDhQkQw49bEfRDDp1mUUPkMonVKigAmSxhyl7Z0OmD+hN8NRpxYyTf9aULOHA2zog6GkL3
 9E9swgamdkLXiLc35Tw==
X-Proofpoint-GUID: eVGLuDTwVPi62NNsJrdii-GwfLxQEvrW
X-Proofpoint-ORIG-GUID: eVGLuDTwVPi62NNsJrdii-GwfLxQEvrW
X-Authority-Analysis: v=2.4 cv=Ir+L47/g c=1 sm=1 tr=0 ts=6b11f846 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=sfkT7zIqho72fKKtG6sA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfXyX7xBsAwS3Kf
 Nq/Nlp1RhN+89QLH0nNzFUCL3Zvg5CowcmUf9r6JC8YsXFKePUKJB3bnLH2RbAUbI1Kq4NCGtUp
 Gr1yn6BgUBTjhb8Ax2lFMUfjyDiVcjU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test
four-dimensional arrays of type V4L2_CTRL_TYPE_S8.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/test-drivers/vivid/vivid-ctrls.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-ctrls.c b/drivers/media/test-drivers/vivid/vivid-ctrls.c
index a8a134b36720eb56683fa6b3175032a090db1a2d..60ceb4e1804c24cff93afac9a59ec180e539093e 100644
--- a/drivers/media/test-drivers/vivid/vivid-ctrls.c
+++ b/drivers/media/test-drivers/vivid/vivid-ctrls.c
@@ -38,6 +38,7 @@
 #define VIVID_CID_S32_ARRAY		(VIVID_CID_CUSTOM_BASE + 15)
 #define VIVID_CID_S64_ARRAY		(VIVID_CID_CUSTOM_BASE + 16)
 #define VIVID_CID_RECT			(VIVID_CID_CUSTOM_BASE + 17)
+#define VIVID_CID_S8_4D_ARRAY		(VIVID_CID_CUSTOM_BASE + 18)
 
 #define VIVID_CID_VIVID_BASE		(0x00f00000 | 0xf000)
 #define VIVID_CID_VIVID_CLASS		(0x00f00000 | 1)
@@ -272,6 +273,18 @@ static const struct v4l2_ctrl_config vivid_ctrl_s64_array = {
 	.dims = { 5 },
 };
 
+static const struct v4l2_ctrl_config vivid_ctrl_s8_4d_array = {
+	.ops = &vivid_user_gen_ctrl_ops,
+	.id = VIVID_CID_S8_4D_ARRAY,
+	.name = "S8 2x3x4x5 Array",
+	.type = V4L2_CTRL_TYPE_S8,
+	.def = 0,
+	.min = -128,
+	.max = 127,
+	.step = 1,
+	.dims = { 2, 3, 4, 5 },
+};
+
 static const char * const vivid_ctrl_menu_strings[] = {
 	"Menu Item 0 (Skipped)",
 	"Menu Item 1",
@@ -1740,6 +1753,7 @@ int vivid_create_controls(struct vivid_dev *dev, bool show_ccs_cap,
 	dev->pixel_array = v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_u8_pixel_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s32_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s64_array, NULL);
+	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s8_4d_array, NULL);
 
 	if (dev->has_vid_cap) {
 		/* Image Processing Controls */

-- 
2.34.1

