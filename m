Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316823;
	b=gG9V8jL3yN/GYYva83mfYk4CHB8DMleTQm6vPBAbooEgz+FeoVWIG+VKzvMJXjk3RI4a
	 E4qPhfndQr6dBkv2h0NiMXSMuIrlGsIRaIUOC2PyzuOMn8PALcg9aMWeaeCMGze9fYqkH
	 aEcUXH2j1Ko1QMNa9hTLh/FTmQg8iZWeqRRIB9JnVzOq4DvQzzUV+kWt7dICe8TwXxPTp
	 qSlOfsaaQgNgu8F4tpi5dStvzev1jPClwQXkupN7Qjb+sLBKP3sx94g9hJWLgsKloMe3i
	 /vXcgPQTgcJxX0zDZu4L70nOlS0/7QfTKL5M3WUcxzDAeAWqD3+3ju4biMaltE7q55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
	b=foQUUuvPnfvIYEhTAglPKkaJieALtqymrzVDDusuQjhp4+Ojb0R2zYdHn7SV76umL05R
	 9WZsWbb2ncz47LNUE2+BQc7Rh4J0RmSskhI7VAmzpG39D4LjmrZkofDezG+2wnzEc4fQP
	 iHG+PDw1vz1kz3+xVIShQ6cBGFuJeiZYm/iaShWOhGIFiz59RlNDxnTtVwvhE5aT8+1PI
	 LI4RGDGgOeyvyAMSAANGae9XINrMkrDHHBP8I6tc9XW1zIjT5jwozdmJu1Otbw/wcxnH3
	 icqL4s6evaSZMKXkEPlAWUOC/FcC1MqBI9ealSQBwdVDr0EHYDWrMLFi0uCWWcuTubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq96J8aG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4BC606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjAIFJm8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fq96J8aG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FnB2o3832289
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=; b=CjAIFJm8HpWLkNI2
	N44aoH+eaOItn/Ua+l5hgzue1p+iJ9C1fL6DPWnY0c8ptY/aIBPs9b17hHeYbJcA
	UJpd64NqT0czPaODuZmmf4W4dyorUGXJsjhXbo4gY+CYFCWmJ4dr2v2hE/M1p97f
	3jZsU/8QRhgqsiCD8XO247TSuvNog8nJtqtBM8Brr8vUddXEnWHxgybS1BxyiSln
	Sl00uWpK8saW7zzOLDek8N06kthUsYqC5J6tnIC7tdaVvXujOcY0ljZ83vRb0IBH
	UovkaIw5enxFnyVb2yj+z0ArAifn+iWcDolRbWS+twJ/iBODQbJs9+c+HBhixIeh
	pj1nsA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42kcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so1669058385a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316822; x=1796921622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=fq96J8aGhUvYTdxPsts/WBOMLe8ImkEBlWmgQLV17b+jnz+bvL0BgPxAVZmAXEEGSz
         wb++3bn4Djna9VNy5rvqkw2h25MibjYi9QC6bkGiqUyi8lRDf708wDc/gay4tOR/ZW/d
         gzPmPb48FvM9OIirVYFdTMMq81pkr69m+61EO1Yil9VXrdWix9eRj+ZjMwGbv7aL8QOI
         KTf3oXzk4v7tEk5EAGBkalDdcBf0uZJPtHzcF4rsZ4mtL+S2ft/5nctU45tfOxIKVRXw
         M2pVeWPFNtOOVJ9HmiH37s7UFuob+hsRw62hNFTHcEocM/Blb6VI3mRoh9ZVP2gz2WHp
         dCUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316822; x=1796921622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsDak7LPjoQFfNBXCtUZz9w5Uj6r27oMOHOX0CcB2Dc=;
        b=ZT4gYdGfHaRycRgP8AiEN/0F5KJGz23cKZLmNeekKQ0H0F8glc0N+zsnlmuTjzL3Wy
         9QKG1th3VDFS3gvmm9y3xVgoN97HYdpsgaVpCPIZRmbfo2FEQCz0QTKgYbLXGPxd8wxS
         FWpP3gogRBqMODq3GhKH+cOYMslF2Ke/s0oNG1T6W3bBm+uM38oHmUsBF6CPKlFDHrFB
         eMBFfiqgCNgwIJ1MOK2gX+HmAv2z+wxPytenOL2bZgm3mYfBn9OTClXcD8dC4BLutYfU
         DRZwYyU+Mqs//4foiMsQhYiq+atv11Ndw3fx0CdkU9CBgnM12KkjbpV2rEUlBFUzSwdk
         670A==
X-Forwarded-Encrypted: i=1; AL+hErG2CoDhiZH6ISsgom4KcGbwRqOnOAyfqM1noR2+9ReKlsTL/BBwIFuGY+fP0SbkL/8uqEB5RiRPCUwm5ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z88upjt1GPsG6VbN1q80p+4eXHGwdxLY6cNlTSUq8pfdFCirljm
	5/iHXNlz//0usnJlTKebB1mZQ15Rkf3GrV9KzJZUtR4ZnB7S/IyEHO3k3S/oK7I+7+Bz90ovVrV
	2RuWurSH1MZDfL/Mgbkoh2DUwZwYroCt7lbMzCR1fEqUCyT3UVbnUN0I252ksa9CI1LM=
X-Gm-Gg: AZFdTZd/01QEHWxu7Wja8JRqWeXRpc6p/HK0QKTUPjmUGqG0lmo8GSduh4PRL6MspME
	3ITbeSfwNYyfEmSY7Enh0YxdFhyFP/+HQyXwtrNBXf1420Ya/rtAxBBVsyhzrar3yJAP8efAbNX
	iNnEgYbxYfHtZIAGALPWifLH3f1yunwkYElHV93HDI7PuUHqM/zN+eV0OqDdLDL+41KF97piQ7C
	PxTdpe05G5NW2XPDzb0x7hcVGlls8P3xgUm6FwzrUdKPZ2XV++p6nPf0eyZRek/jsI2lhXRvDfs
	Tt8Fs/Pdml++P0dzRtuae0FpHcs0Z/WoXUxpsX8jA9ak3CTjpQDWi7DVl+a3xh291b4Dh3WbAbX
	HBCdsf4habfDgSXU17YqyIwdroM1nc7m1PGHUR2Xhg5odY3RSZO9Wvb+5zRk7pnJQoUu6uYyK56
	TswLI/abNsIEMfgRbkuI11YCNqx3Gc5ZAepRIifRPcPqoTKQpXjE+x4cTtWAEswQ86t/H1frGPC
	dHgkiVmTQ9Ni40i2NOqQaucsCDQ
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610451185a.44.1796316821477;
        Thu, 03 Dec 2026 08:53:41 -0800 (PST)
X-Received: by 2002:a05:620a:5390:20b0:94a:11fe:4d50 with SMTP id af79cd13be357-94a11fe4dcemr3610445785a.44.1796316820883;
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:36 +0100
Subject: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b119e96 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4kKeOuZDhVXa
 ZjTPxvfB8w1dYcjdBun+xtCMphZnogrv4Q2355KcRVBEBLsulFwZRi3Ef7+cnhxmp3sxZZKehHE
 F8g53jGLOFVVf21ZgNxe/1wNMLpPkbEZqbqSbvnYG2jU+wzqVCQb/MqSOmBHUE93CSEZz+CVLcr
 /V+xTIXEFt/gMdyzIEijzs1S3lIxxe9tXMMEwFBTvj4KzQhqT+qpy7LJGjXmKMguvCxjl1ziCpS
 YffZ50VbTAa6rKNsa1SjI+BPi9TQPOuFJDWIZxh6WacEOiLxoYk2wBet680Wan34GhP24JrxuJm
 cJbq+DR3MoTHDgR3itOak2V1GQNBYNayZ3YhlxQ+FN2MA5z1lfb/Pl5lsyR3nckXcsoFgFQ6blD
 rePeE/G1wbu1M0UORpf7AY/1BDeEsRZ/tzIrO5EWMpkzyV4ZZwLhwNVv9mvLm7LsCNWvqdhPPEE
 XRk7RRJmQFkbrlbm47g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzcbW2O9LNFw3
 4vXmHROWINabDGyC3j0u9JIljbI8/pujl2OvsqXz1ZuqsyE64qXb26irbTBBY0kyS4wHFBg+f+3
 Ea1XENMlM0RjigXykQkWSaCGc7GgGJY=
X-Proofpoint-GUID: Q3Q_LJtu_0eR_4Yb6NFW94j7EMvGYDdj
X-Proofpoint-ORIG-GUID: Q3Q_LJtu_0eR_4Yb6NFW94j7EMvGYDdj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 588122beec854ae5b78de9997b68c7a81d4207e1..0f819c34e760e2df1aebf2215b8717521f11bb86 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1356,6 +1356,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 	return v4l2_event_subscribe(fh, sub, 0, &csid_frame_sync_ops);
 }
 
+/*
+ * csid_pad_to_port - Convert a CSID source pad number to its port index
+ * @pad: Source pad number (MSM_CSID_PAD_FIRST_SRC or greater)
+ *
+ * Return the zero-based port index corresponding to @pad
+ */
+static inline unsigned int csid_pad_to_port(u32 pad)
+{
+	return pad - MSM_CSID_PAD_FIRST_SRC;
+}
+
 atomic_t *csid_get_sof_seq(struct media_pad *pad)
 {
 	struct csid_device *csid;
@@ -1367,7 +1378,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

