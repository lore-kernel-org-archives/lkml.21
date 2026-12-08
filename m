Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728019;
	b=UI2xs/nkqf2gD28tw/a8+XjiENrt5YcUcVYlv4A2BWIkN472Bizo21u+vxvL9z+vEW8W
	 7bfbw9ngxLolgyPV1mgDEpnKvhqm/Gq3oVxeV3K7TC61LjWVerZpJKdO6GI7jGHnbRg4x
	 7WUw6jOeiINUPcAY0VkMM1p/oK3qNUGO0fBtSS02RHls3Df9wJbUDXA3tkVxm2oVBteCS
	 AO20jxNB4crl8dNE1+x9z5Dj119fedJWhIWrSNvOw34sldaLyvvhXzWfxzMz0iv4RwRJa
	 gYXtYvy3wVLMjYL8ta/D2tndeF7r/84KnZVijdGODkmobvOjCsa/xQqoeu66+/DaPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
	b=V2/KO+TQcB50rwTstafq2m+W6fvw+EZN0g9QHo+U8y4+Q7FknI1HHX2d1lqSGzuOiY4U
	 cq4BvRljClUX8qjzfNZi5JixORe6kq6SrgHlyyAzXRPY+RkAxDlKDzdCaaZc7W13T0au5
	 s81f75+RMM+Nm5ckRGVhFWxw+oj53LOmX5Jj+Km+WLzuxmotbil+QWCbRjTumyKIsIkR3
	 gScBw05FYJ6THI5Gur3MU9h1EXmXWkYr4ZQmkT8pae+aWRjZRQwYV5yv7168LlK/Hb6PV
	 ZL4zSHgtecnrXYwRAFkPNUW/NN0aRsLyqK+JrULiGjiEnOh6ETfYH/NrKsFmBEx2YVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRUlN7Qq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCXal9dq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42956606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42956606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRUlN7Qq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCXal9dq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G6iV226254
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=; b=XRUlN7QqF2KbN3Bw
	1BB/rUkI1HkqZ4KW7BFIPtNkCxN2RSZ3JJiIROxM18vrBqzrOk4Y0Cwo7FpoOTqJ
	/ro0P64OyZtVuK3KEstJgkihY98sv5b9nZeDlILZ52b3XQPnW1FejPsghqCVy/v3
	Miq8RbKiNo4gn7t+5voHf+KgwEwL59Nyw7H1zlCGrV+BLVilk6AH1+tLwD038/tx
	YKIwDS0LhLzxLS2AO4Kgy5BCce/IYnvAXk4G0laF+/BCc2+J96orW4gWPK0CuhPh
	7kzf+xXV6Rzfgcy+Q3KHQUFy4eOihGnIIa6+dyxo17NDv7LN/RoA5XybYxd2Sgvr
	bmTR4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so623736285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728016; x=1797332816; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
        b=QCXal9dqkM0snvGxgJKQRadA2o8G6r7c4BiGAYiEHA1HsX18jEjRkG5r4yDtEzsMmG
         TIo5jowB+b81YzzEeXk0i6FZrNnCz8tAcnj4GMW532+Rtj2q++o+xA9Z65feSqCTEDrR
         DG0xrYlJMhFukzlZnprG0I9+eKG0BK6wOSEJYluksO0qlGft0cwhRUbdl31cFZzJApf1
         r29nW1gOcJ6E9egLDfz9AMkfo7dbosaF9tqBHpasEmXk7L2ks9a+HsY+uRG1rIFlVCVf
         yCFile3zOaiv+pFoeAOxWMwjryFxTUbJD3iycEoYj3lfTYW+38LJJX02EsBmBogdnSe3
         Ca1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728016; x=1797332816;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
        b=HN7Y/74UlhxrFU7b9VaKsqohUVdmoYjSKruooi9mm/NswYkdRVRJDAdqkUiMOM+Axb
         kvFkuQUR0DL9DFSAot/F2/gk4M2HYCuD2IQT3w/YuWZkP4FTWbLrgOXcLY46DbRcZatS
         qox9SErEkOfvXmY+PgCeyroLUaxFz8bQ4hn9FZtCwwFedSeMd8Rbf5GOwv3sOKo2m3PC
         RdVtMkv1bWlApF49dmK/O2mGkP65UxzkjMqiI0z/ErCMkJ3bThkpkiRvI7+MZxSweGoF
         i3iXKQo+0kWuOokRVBkADHCFur4TalOkGDjBB/l0IxvqfX6Rf47TKKw4em5/5ey8yXnm
         sYmg==
X-Forwarded-Encrypted: i=1; AL+hErGcl+D531ahMY00piXn+7GLUSMK0/hVsZcy7SKSM67/IEZ7NwKUvq0TI8b5+HiWQK1VMSENBeZGKj7L+dE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ie4671OYDh2U4OESqUV0TZSlckTVWF0GYHpQjIIwjtbuHtIF3
	IhpgOSzrAjCUahVHsU3P+P/ghgvIFt1pj0jjFUCniYsV6Rn1+5H4KbMvvULyXQICugTpkFIvoNF
	W0NXml+ErQwLIcknKxcxX5lOwqBEmVm0VrSMy5iTQzGJs9pvBCROFBYNJDEWQ+G4UPzNfYP9FaN
	A=
X-Gm-Gg: AZFdTZc219gEHBqimTaWLufGhKdJhxiDujxSw7qrmQ8ssvGSsrBTqFaDmKqHzA04/1+
	RDijvNNlDXEokrkzzaKtXMV4zDuw1Fw5fht/2Z5OTOdd2+z8MznXD5pjvk7JxJnDFBzdCaC3Ure
	Gu04CE8C8w+wEI/eMrFkTgf/hLvGtGzQoGplIAvBHPjwlIdkAE5Wo4lg2Eiu9C8fSeZyYTd3eU2
	PTtMD9rJ8Jr0YUaKHg2Kss/of0pgL1QdjhimqxWDv+RNcHUlMB7+9zrcE3JjMLY/anfeLfMWEWA
	HWXC0TkhwB9m/e8zr+qJDYsy2/ow/q2dUbJ9cvzSvZzqXLHAle4iogMceXb7L+22WMhb1ht3ta2
	hfutOYeNfUKkLx+KtuSO1Cq13q9nmKrAdh9VChz0okwhpwj2aejLXjUa9fv9FovVfnCd/Kfzenj
	IyP4OERHH1A5U3riRf09E2y1VblbctJwAWl52W
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id af79cd13be357-94a82f4365cmr1984056385a.71.1796728016520;
        Tue, 08 Dec 2026 03:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id af79cd13be357-94a82f4365cmr1984051785a.71.1796728015947;
        Tue, 08 Dec 2026 03:06:55 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:55 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:38 +0800
Subject: [PATCH v10 14/31] drm/msm/dpu: pass msm_display_info to
 dpu_encoder_get_intf()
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
Message-Id: <20261208-msm-dp-mst-v10-14-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1951;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=kSG1AwjhdD6UXXB/LAoKM+KcPZ/iXxLYW1hElXuN5Nc=;
 b=syGDjGsCulCWP9z58wZ5WoxvWHG4jZ1ugL9J0EJs/h2+WFv5HBrIlca6MkLqWcI+ilIY/HBHx
 cvrTozcg9USCyGpAZdGjAS3aoRn3pPO1UWEbKIHanz7+tjj4EB0f+ph
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3sEZqu7GeN5N
 eqD9AlXaqIAjTj+BS1YYx72z0ExLSAGw9d25iweeUiE5Uac+3PYfQUr70OJD5AtYKA2OfB1dCWO
 zgsRJbsMmRVG/gzqY4/FekX8V29Hcx8SeWOmShSYOVxWPZBKIY5mt6HW01YpyXJqFIsIFFpqFbt
 ic4gxlqsYGPx6AoD7/CCOiZ3877My7VRtwPIFYou9oRbRj/pxtF+1QDN45sTjTKVzUW/JzFfSnP
 O7IlgVyPAute6V/YrBo+Rm7UFh6/zT/3bQOrnKHqTsuDlIiRj9NyWpvOHuo3s6tOZCtaYgULmVP
 QOutLd4nWQZYP6ovDGQyiOPtyQNRqatQm1NCj/kpBhpSS9YH7oSqLIDP4fGG9++o09qt+ZZfZRP
 yoDSWF1JwhQRp9a0AA3hZ+llGv1FN6M2T68f3RtyyG/C4SGoy7dabqxRFSvxb0UUQCk/CEUBHY0
 k2UOyzEVWlpXWa2sVRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2JxONEnyeex1
 ysqMqme8ro1Yi0AnVWwqzh/KQ+0bOFkoaTMoG4Bzqlcpvg/s+NTWT8/PBS5Mtm2bzeJmgxW9YrD
 sC1WQS30PYtbY2cGCHMijT+1lX6aK2M=
X-Proofpoint-GUID: gRP0SWUO01pHP4qrvNW9ochegyonEQPI
X-Proofpoint-ORIG-GUID: gRP0SWUO01pHP4qrvNW9ochegyonEQPI
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=TTd-C8IxYANZTSfMnlIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Derive the controller ID from disp_info->h_tile_instance[index] instead
of passing it separately to dpu_encoder_get_intf().

This removes a redundant argument and keeps all interface selection
parameters in msm_display_info.

No functional change.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..5e1c98371181 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1435,15 +1435,16 @@ static void dpu_encoder_virt_atomic_disable(struct drm_encoder *drm_enc,
 
 static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catalog,
 		struct dpu_rm *dpu_rm,
-		enum dpu_intf_type type, u32 controller_id)
+		struct msm_display_info *disp_info, int index)
 {
 	int i = 0;
+	u32 controller_id = disp_info->h_tile_instance[index];
 
-	if (type == INTF_WB)
+	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
-		if (catalog->intf[i].type == type
+		if (catalog->intf[i].type == disp_info->intf_type
 		    && catalog->intf[i].controller_id == controller_id) {
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
 		}
@@ -2672,8 +2673,7 @@ static int dpu_encoder_setup_display(struct dpu_encoder_virt *dpu_enc,
 				i, controller_id, phys_params.split_role);
 
 		phys_params.hw_intf = dpu_encoder_get_intf(dpu_kms->catalog, &dpu_kms->rm,
-							   disp_info->intf_type,
-							   controller_id);
+							   disp_info, i);
 
 		if (disp_info->intf_type == INTF_WB && controller_id < WB_MAX)
 			phys_params.hw_wb = dpu_rm_get_wb(&dpu_kms->rm, controller_id);

-- 
2.43.0

