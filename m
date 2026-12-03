Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316840;
	b=UjL5wBNjx9JqsZmAklNMzdKy9tmbaxEQqztL+JvBF0dM0oDtWDw4akx/i1iT0y694g8H
	 BWu1a4AAdrkPE9BRhmYT1oih+DmdhCCtQSICrclPZB4lMcSRHUySD59ZJzezxfSUjbAdy
	 A0mf9QQUNlTvALJmgOaaxt5AZFoVihswNG5EN0xm1KKWbR4BFZxfKpw4FTYqvrhaWi4Ej
	 9rKEZqU0uc1If20O32bM7vxmRhAxx5BpHZ3vlUKbtBOBw7ccS0iNMY9CIs4DDo2ArBkcf
	 gBuKIno0cABu9pfaJ7SYa17AZaZo635WRHujn5i7FtgNwPuzkblQagccaJIKl1H7jUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
	b=wM/la3AKE3U+c/QvtnDAwMgEzfJ9EF/otEuaIxKeranOLTaaOi8U0L20HGdG9fzBAB6Q
	 PMpX2pxKlFsXV+yITXRVMi/n10A0KIn72KFXsRflu+Y4s5qlezahqHWDjZKTjckqSIMD2
	 1A1zIzpNu1VbuVnUH7JN2hpXjIIVJ1oB1bRTd4hLmdUJXOmpFXlJTEeLqQEh63aoeBS53
	 3CrjT/a//6LScPEZ3x+WMarBBLFOXnDd5/MijJmYEsa8NQaTuSmI+yFUUHjHh7PHNtPCr
	 uQCsZcczFoskLpJJlcwVfMaB6JBVV+sv8jpRskryj9PiNjhB26gLt4m0hHfyrJTKlYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C89460A3835
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C89460A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Gr79D1992499
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=; b=MW018YrWk/4KeDFg
	e3XwwMB+2G+IYHN4rObAygKSxzOYO9JXK44JpHjBxKnyik7Q5RFkshCcTSc1JVdp
	wc5H4ZQb6uHNxhyQKjim3eS45CDBOAViqaJ+1Lvls3MBMlFPfaqeKUcJTl954XjD
	ox8v/nmvvdCNohdnNGTKnvSoN3WQwHtpLxB0cWgXk8CJTYFMFKFaPkK0jdg2rB0E
	RywRe+a6IbHNij2QiZrbHRP4ozPy8RPeF48C1rABkLxLqpO2/jgQ1XqfQpSvpO31
	ZXo0w3l1NJYcoec8G8jJ/4rpFtx4JIbkK8h1J3iCMc+/SejNBs1jrG+WipMc/Mz9
	zNq6PQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbcbc004e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:58 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so801408241.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316838; x=1796921638; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=Ao6dCTIpsq+Ec2m20cjZ2EdWlUWTwnye9bSHwZDHkYZLbivRRNwFFemxyCik1+GaFT
         KS9rIt99Mokx9cQxXfD3hNnjnVN+XEUjRCm2sxlUgRpOYYCbKVor05zuryVycXuZDYwj
         7rKNhWR1eI8SYrjwESN2UGzqb08zWzh3c+AJYa97xFAUn0ayzUjfQyY5mhMzlGFnhMq5
         DQyFy+z+A+RuZwMeNdxS9RUqzQIrW9v8m+vbdMQIrtlKNqCkJ2B/Y4driwRcoaWe1t7/
         ipcw2DWPxsFiuyQjoN2jI/XuzWqTJ//eY55a1BBSRbQQWqpZHQa951s6rkTiGaYjyQeZ
         7/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316838; x=1796921638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=NhPijEALkWj4V/QmEGdSa3xZ/yNvarY9phD9ZuxBSBVbs+7XnMW8CFuBERVh6uBPB0
         uWnj7BHtGIJS/umIEBOzrsgzXxkdI/SJc63HpJ85iSsr449PdBb0vxv9GTlVFrYpx9PR
         CiBn6hrYXksShSNKSp7W4kyjyDJEUGjJbWx2wHdXiA2zaDDlwS0FRRwYxQvqJuXhl9ib
         yXWEKCMV3cZDiaVbwyt4hRLGJ46kso17K9GXuI8Yy745C4/17GCGmBlc8VfJ6Z8eTd+o
         4RjvqWrvm87D/fc+PP2VhrGTVq9EgfOp3lN3yZoI4Cyh1AIqbZW/83Klhw2yrIH0tdIz
         7eDQ==
X-Forwarded-Encrypted: i=1; AL+hErF6DsVBRluG0CdqrYBYnfunkK78DFt2yeBc2YH5poA+DMloRAUfR75nRquR6nWdGFZV7Nj26ArjCV8WqSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bqNkgBgR0rJKAlYa2F/5HWSmhiLOA7SDi7qM3w6tVzAXFKGgY
	ZH5oDBRoQ2S+u87RvssTANWMpXdZ5ns2z9BlJQA2jKN6m459CkzHd4DuJW3fzdeDHPGa0oY9ik7
	FjbzT2n1dRX9tEuzR44S1CDkDP+ge3h1hMA5mtx8jN7dMrKagjQa8jRLr7/hUoTQX1lo=
X-Gm-Gg: AZFdTZdSFHvmBCYBBJ2onM47MSt6b8J0msZ2xgEzS580pGRx3owUbrTt/E2w7/n3Cj9
	vkjdhzFd+uKgu4vFojCjWUQ/TPgI+wbDJfgYe3Z5c8QKSfhNhIg/H8ho2TkBAU5aTP6vY1X3rld
	Wh4HSPTpx9vBChZH9wBtnCAFPCql+siB4BRSxC6umM1962CJuaZOeMXxrRtyH/X1bUQWdeHLsCJ
	PeFCEmqKElsMgcUVqrilnbf3IlCKQMd4wZ63XfoSxXjCjCv2f4jByZY/pEi8o94ruHpBYduCkBw
	yTVEKQZF4MgnYzg8S2Tuv8r1Y0mVWUnAIMnMW+scaBFFMDQvPnRz8FASbykaG9km/abTtZ3GFN9
	TnGmkkTRosAszEFxN59j/KHMIUg2GGM9I5VXhe59V+mRwGnZFhIFfeiXTfAM1C8FuygfDdRrISE
	r2hdisdyun0V4CAGq5riL9MCZoIG4KZkNy/HdCxOpHTE6B+AVE+ymEljzq0TSfAOOJUSH/ObLzB
	UxlIiXNyhmuuvfR9dtFlWI4z10l
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743261137.12.1796316837984;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743244137.12.1796316837500;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:48 +0100
Subject: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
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
Message-Id: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: JQig8_xwZYXAtAYDVvrRf_qxusCm1d4T
X-Proofpoint-ORIG-GUID: JQig8_xwZYXAtAYDVvrRf_qxusCm1d4T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4CZzyZQK5xnv
 xwuc8oFy7iEmQ8qafuldDlGs37e6TCi27lM6+IwQ1qYIrhZdS3e/zVjeW3f4rPIaGP//EljHBzz
 k/IrxOXQrUo8vp9M6d8QmVYLaSsVYqw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5rqaPU7V1Q0z
 rMbwluwmtcp89LIl/c1XOpcQy15E2/QoLhO4qNMIeUXnmVprfJC1F9StbmvAnmNizRtu8yEVxge
 4GfV12R4yp1yD2aq7aRw6IGxI78GMO8niM2jKKIs4B3hJ3ZKmlJYVsJh1KTUuch8drxdA7sLWgY
 KB5R4m6anWnM8YESVtHBMg/agAfl+xozTaHWFDTBEJ0m7Wilv/JPt/wy7IfwqcTi0qJYioWVseA
 OeAS7yc0Slol8KKuU7YVb7FeQVIYIuXTQ91cn0d72FBCqDERZJqxwjI1uQJG8x6Zu3dGseiD2xM
 P5fSs48Qk/Zx41sf11T7DZomn5oYX4qu/lCYN9r60/Do9dQw9wU1TW/lJLJQoMP2Pi73DkdJxI8
 ncGWmaIfaz/vc0FwoIP+hozsKpnfnLdVx967zot5WBfscBlickXwptO9oyZtDz7mW3e8ITE5cdZ
 7w2vTdU1WUgLa+akDEg==
X-Authority-Analysis: v=2.4 cv=F+/C5ahN c=1 sm=1 tr=0 ts=6b119ea6 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -54,7 +54,10 @@
 #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
 #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
 #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
-#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
+/* The lite write client block has one more register before this one */
+#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
+						 (k) * 4 + (c) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME	3
 
 /*
  * TODO: differentiate the port id based on requested type of RDI, BHIST etc
@@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
 	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+
+	return readl_relaxed(vfe->base +
+			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
+}
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

