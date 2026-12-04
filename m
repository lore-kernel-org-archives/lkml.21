Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408711;
	b=kPw/CSqj0ZHjw+7lmRx7x7zpSRQpWn90OMedOfSWsVdcF5jPZRugjnhWR7pTRSo8wdZ+
	 qx0YsStyIXUnY/3dLRrYgBiWkatvDSg2edfZyCegQ8OXZKW1GtcAGniqsCi16Mymfe/2Y
	 lDTlN84FAMy05TPKx5csvIPmD1hdeeaur+ojRuE4HaAFA/rD3t9OY9+nPayRHg2iLXUoM
	 BIA88TGYR9yq7hXjY0IuYtgW2vTd+2lWrDPgS5t9HihATVHXq5kWqbTYQYHKjjy/xK+S4
	 D+fShkNGr5gV8QtgapWItSEWtpO+rZ98b8OCzTj71htxrgLucyF4v8ImQdGoOhWupXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
	b=CbZ/yfuOU1/47YPUEfLsDhL3YiDnW7Gliyz/nBqPPq63DsTNLdibkxgVBHgzSRrKb87g
	 sWoKgK28Ne1VIVsCo2D+W5ujmV2tmZzC8vY87PhjJaxlkqtPzteyeEMeuCEtqaIQrJL7Z
	 9Pj6DtuJn9Ux/hZu/hU8DAbiYV1ghtdOKXw+nhDhvUQkWJIFDiDZ7wE23M7Aiwzwyk+ra
	 P4bunRb6rprWQ9WjJdjsT18wBAZyg7LLlCAlOVyYnAOex26/vIKD0n9wQlK1U3sVrdf8k
	 lzJ7twEDOqPHbwEmaA/kYPCA30vzncHH10BqxYPD6Lmy68d4iI/MWpVDRqvjjDkyI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgklJ7jc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C4606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466C4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgklJ7jc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6qYv245731
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 18:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=; b=OhdukjnwdTdehjiz
	yELHbwHygQzV/BwLPomqp7St1FpauG+YTlj468+fEr0aorPc0fyuu3tDZ6rCntXg
	kdIPzlyodGDx5sqWllmAXeVnnryM3mXQEuPReB43zWe7jVCi9D2QxznpO+wUWzKB
	2PxevDrcpqybh+h88pj5FN/8Vo/w+ctFBMdbOF0B4mWL/2J/+oHDAUaE2mb+D6ui
	RbUl8LH5QmnMwyKjBwonh3qzqFljY7+Dp9BdbVx93n/LFGN+m6FGifhl9PtOSjEt
	9RS3g7xKFrhPzN0xA+AGitR+OQBSAokwGCZkmtPDuEMR+f4qgv+9j2WjLCsflzsk
	ljkLtw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s2ghp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:25:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so182606785a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408709; x=1797013509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=fgklJ7jcOSxEoYHGcRoe9I+9S7RBVG3XEY+/MCO6ocvJEs6bWzJC363TUS6MxLEZ6O
         NR90R8FMY/Z6KLBlKUZXNTska+yvO1ik4HQl+elfSRrCDb5oDp+r3YXVab6VX2D7ZN35
         a8SKxRwOoyWZaAPj/FMAwsABx34vfiSSjsM/qzvDF76Uor3L1khLkYqm7w+7TE7NpnZ8
         HjS/R1NybSBF6EKW7B422biTUofxqZvWOw8Hyt6bZAJvsKxzOGPED6qS8rxjA3GdQBud
         4MVuslq65CYzQ11gCSZo/8fdS9E8q88sJC/H339QamrT2e1afublNZPDBP2AfHz+foCo
         D9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408709; x=1797013509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=jMU5TK1ah8rM5tIFJzZuvh4nNhwWgPpIkVLgLrdnL4hep+CWyfyHAnlFiw+GbLueYg
         YvKQG8Vik2liTqBJhB79vQzWYL+Zggzuwek/HaU1x9rfb/zWqfo/jpIklsSE5vXuoYUE
         FNgnLkU9jIroDQB27tD3fssDNWavhPIbcsm5YAQs7r3Cb9Lbdz+AG/Y1520bjjifMPCO
         DByUSIBfuJToEg1+Mi391dECq6O5zCelq5Y4Ya0NetKHxEX8hPnfMXZZ0n4kOytLt9Oc
         rKaLf1gtFCunUJix8dO7/KeDaSbl4fEUzZvMQ/+px7m9wxu8t/ZMgPW2bZfRqGKNkp4H
         h/7Q==
X-Forwarded-Encrypted: i=1; AL+hErG/BQToG8Pu/+NzDfeIi0uuWstymSHMIrflk6TdrwMyzBTHd1T1pZ67MeuwAkS/kzIAtPoMmGZ98gUShF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zmA9pAhfZ3VfOHCtYJW4Rh1unxNEYNEdZDGr2fuTkvuhdwrBV
	5ayBBKyDnOtDXVW6yglj/CusWFYUgD0/vHRmDh9L3/GnPLgOqBXNwd4vb3TntV/yQSaXd10ARIP
	7hoFxWe82EJPhUajUo1hisk9Z03bnJ+Tv6LRYmSNWNHmgsT6PkO/66CLdMO4+4/rTGHs=
X-Gm-Gg: AZFdTZfy5OalCSC8BXn3GCF9wbeIj5NdXT7Gw8mznXUVIGENkRiWNS8mqKCOHdnwd5j
	C1bmwVDeYvVklUmk2Ay6xjr8CVN+fOlKE41YoGKqhZAR9iWsjp+myoMZf08A68vIKQ+s8rIGOGr
	diU+R5oug3zqsdA8tUbumLEFsaZgjdv1aXMTKIFxkjCkpMgmJTSWAk/rsvktkRVBnPsHY1Dcrks
	z4/gbo7wErXrP+RT480bpIzQjYNu9Kjdptk/naKtRRw6vf26EwzCMDmieVdIJ5rt84YiCvR6Qvg
	5PDQhgQvLdLrxPxQyXZANLPzr9KpyXXsHa7L6KJDnoCzYFWyrav7sc6UxNfnicCf4xIfQXQtAde
	DnnEeKvGES1SwtMLnFAWtrtW6WwlgFozyqIppsPQpkkCK9OjVwUDdahx9dOnylMWm2y9Gf6+ntK
	L5OR6g3TwwQO9rZatBiYCTTKgFJzHuFt1d2oHkbkyST9Ju0Dx8QC+tT9Y6uF56Kg==
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443241785a.3.1796408709307;
        Fri, 04 Dec 2026 10:25:09 -0800 (PST)
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443237085a.3.1796408708797;
        Fri, 04 Dec 2026 10:25:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:45 +0200
Subject: [PATCH v2 04/13] media: iris: size QC08C buffers to fit
 field-coded pictures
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
Message-Id: <20261204-iris-vp8-v2-4-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EC0kaW6JE0iMzOclCl/BHr+BDyOyE8vGvXiUzZQGzYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwVzrb5ikx6FLJjCr49Qr6V3I7sZ+v6dKxGmf
 ll86LhxBcuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFcwAKCRCLPIo+Aiko
 1SuZB/0SMZuKGCgGydn/zvzooKd1vBq9nDol2JAdcRh3D4OZAtMfguS3rC8bY4a5sxxW3Q/msq8
 I9GC3e8R4B6SXgx45lkVPZs+uZsgw+isxNva+U2qQW+VCelxSomnN7paDICT1/QsdrwpqH0ZgvH
 ubnRLR6VACPKVL2G3dwFoW0OKza/+I1L8W/mJgDF+yBXYtnO28NxLDEiyfslWT7GXua2//TLOSA
 /J/vf04yAEXDGT5UVJnPwu90nU+Z1mVmjwDrQ4+9KMBBT+2rSuJnGRQPOsUOih2Jk7mguT1qlfj
 KOVkSzphHxgK7OPrJkYecAFxyXD56dlOdGycP/BJ1cHMkgsI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX+4KefiEJcSXC
 zxRNu23VU591p33LX2zeluutRfme6QWA3eBWtQbEF1/xvOlmBJHL8lTCZt5Ydv8jMFlZkfAZo8h
 0mwwaj3PrmxnyPtcxtSsTpLcHOX09JK6mcGlIyt9+dAMpw/ZmSdA3m2FAU3aM6oFRcn8WQ0rkN5
 GFnc45JDTJCZCvKCdQCuFJb1ULZEVWzTrDQCbBtrWLHfmwJrKHJqoqm0gQVXAgdSDeSHJWdD7zm
 FNtpfMo28f6OH63CAIK+YkW7/5t+O7OMpLKvnEqTiCKQqibFYfKsMbKCSAIv0+Do+SJOifbbxLN
 WRo8DwO79lwZq960H/f/J409cqTb322YjeLIKX8YV1hSPG9DurGk1hDSZU9wO/M3915fVxPpyQu
 H8sqWeJS3Lpv37h9jpeyiNLUD2KZpAINF1D3S5AOaWiKng+mMNGqwZ78iC5au1py+df8ymJyASJ
 MbnDBij79yt2f15s1yg==
X-Proofpoint-ORIG-GUID: 9oZCpHnN-yFmtMx9jcLQn6PxfZUTji2F
X-Proofpoint-GUID: 9oZCpHnN-yFmtMx9jcLQn6PxfZUTji2F
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b130586 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=_FsbzGpxyOgX6G1SCo4A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX+aZTcherAnJK
 cj5S8LMXbGayyl0Z6hrrSGd+bVUr1h5Fydr8R6RRSkvGaBc567WmZd8APVq36acz8Twkboqe9/G
 AD5H5+zcZSu2xcezbH25LaDFU9jryGo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

Decoding interlaced content faults in the IOMMU: the firmware writes past
the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
lays a UBWC NV12 buffer out as one frame, but for field pictures the
hardware stores the two fields separately, each with its planes and
metadata aligned on its own, which takes more space at most sizes.

Size the buffer as the downstream driver does for both directions: up to
1920x1088, take the larger two-field layout, otherwise one frame.

Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..b5588fd8997e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
  *
  * Note: All the alignments are hardware requirements.
  */
-static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
 {
 	u32 y_plane, uv_plane, y_stride, uv_stride;
 	u32 uv_meta_stride, uv_meta_plane;
 	u32 y_meta_stride, y_meta_plane;
-	struct v4l2_format *f = NULL;
+	u32 uv_height = DIV_ROUND_UP(height, 2);
 
-	if (inst->domain == DECODER)
-		f = inst->fmt_dst;
-	else
-		f = inst->fmt_src;
-
-	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
+	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
 			      META_STRIDE_ALIGNED);
-	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
-							  META_SCANLINE_ALIGNED >> 1),
+	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
 					     META_SCANLINE_ALIGNED);
 	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
 
-	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
-	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
+	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
+	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
 
-	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
+	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
 			       META_STRIDE_ALIGNED);
-	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
-							    META_SCANLINE_ALIGNED >> 1),
+	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
 					       META_SCANLINE_ALIGNED);
 	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
 
-	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
-	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
-			 PIXELS_4K);
+	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
+	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
 
-	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
+	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
+}
+
+static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+{
+	struct v4l2_format *f;
+	u32 width, height;
+
+	if (inst->domain == DECODER)
+		f = inst->fmt_dst;
+	else
+		f = inst->fmt_src;
+
+	width = f->fmt.pix_mp.width;
+	height = f->fmt.pix_mp.height;
+
+	/*
+	 * Up to 1080p the buffer must also fit two separately aligned fields,
+	 * which is larger than one frame.
+	 */
+	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
+		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
+
+	return iris_yuv_planes_size_qc08c(width, height);
 }
 
 /*

-- 
2.47.3

