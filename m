Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316839;
	b=fAbMhcGuLa7jQkZtGMFSxs/IiCbt6BRcL+upiR9kYzMpbrJtI8nK/anGk/1ntrWLJIyr
	 N255XwMD7GlhAvNbba/21PAEY6pIIJGKPrZkxvdvgwtAnNLJGQfVz1vQoYVl1dWU8W86u
	 QxfoCi4mJ/ksOIzmlIEfAThMJfm3xmnzobNGnTkWyfZ3FgbfrkDmJXTvX/bviI9fZZ19B
	 ylB7OFZK3G7KdhniNqPO74wNQU0S1QZGLGCYNPnSgRK9+7eQZ2e2C/ehf/lDP3kR7NvN7
	 J5iV/zTZCix+TRNX8/1Qu4HuOdb0q2knT/0gtOqbbKcG9lYGW6wnwOch3HEsfqh/+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
	b=2TZVpEYCw+LIYeenivNCUkvm695RoooBhhKjA46W+xA7VjfNCflwmpnC+H/wV2RAxETn
	 wHo77GbCE4U1YnYBL/KhHluAe1b6KrFMlD2raj3+sbBp4HnhCOjLqEoWu60rAXfQ3Xynx
	 VZQzrQ5qL060e9sAWws2DBdKFgNanlxwlmYMxSNQUFyFEp0W9+PidnlXthI9YNk33GMjq
	 I1V94/fnQFMf5aKF4lqN0nFe3w6sTJA3o6B94CEwXlylAI8v5lMPyVHLKvZ+VGO38MVuk
	 dfVN1YS83AtUM6fP8wbNJSDWAiMq4UBkUkEz3cZYxdTEts/3mUDFCteIlOeGzGXCWVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D6560A3834
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D6560A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmSug264436
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=; b=GYotfP+Ctx7zKFBQ
	NSgVzvzGaEb2c7gOMRkSv0ylXcM5wtyDtroM5pj+BUT2Z0yCfzTwNJeAvJt2TA8H
	rnPeVMFYxO/+dNFvh0L0rN6+ngVPN5LfP6D9GU3i0icDA4VY5Oiv0Zx+hD3HMDE1
	sZREENJdBaVKyBCTpfTSzI7Yw4VEAhowfr3txe7mISPEIUDJM3abq5KJWOdgQAlM
	oNP+QkkrR21hdRBhsgXJzdi2bkTEjl19nqwAKix5/6j64+zjxTiBb0awQdE1OB0g
	2jWWA5Y0cUWfvzAvz7Oe7U0THuXPj9GdAuU9RpcLojd/bePcf6LX5/JBz84kdq+z
	u1pN2Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5sx6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:57 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2e2cd9c85so53286137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316837; x=1796921637; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=Pdz19ys26ovBazrHrATUmPizqwsWh0C7X0+FKhVhlJSe1ElhDnoEJAmtwVQa9vbil3
         AKdLp0Qph9HnPLxnR1UqO3QaLnxioOKXAVkCITejbdNiZecq73cipKcccWA4n82vlu5n
         BpVQfD3SH8noz0HnC1WswXvP5OntANeJH1uE7pO4aYP1yegjE9TCMSwDkYq2X2wsSNKp
         K7EAu+FV2GLv7gS30l801U5xhVg+XK5Dm2zS9ysvN7waoP/GxJB5o/XFQNciJeazWa3a
         Rx1V+Ol1DbJ2F1JKbR63xYjVEMUM1OtDqVaXrXBxSyFSfrjqkR6/smBMMWvAuBw5JjUb
         kL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316837; x=1796921637;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=y/wvyuQRfUh3FaUTVWz/t0QYPuGkNRbF6AOKWXkTLfyJVI+ct7Dd+0TBIzG0g/Qo/z
         OjH37jUrWHyvxgPe0/ByYJPRbGvGofpI3Q/xvZs5zV5ca8pcjeFc5m49NSRdRwuxF/1P
         76KPZ+4QxwafPet6YXGo+KQdvquGhHvXJXKbCO+jr8npIIPP3d9YccxV9XQXrOhTf3wP
         UF+TpiliyBuAEXCmorTBTGBdlcce6v49dtRpgGgTvUNjfNHCXyBleYhdyM+alkVQHFI7
         cVId+7AEOVcAuy29PNH76YxkZeNtwINi28EfAipcF3RJ07zztQjFAQkRClSP6tr7P5eE
         f5YA==
X-Forwarded-Encrypted: i=1; AL+hErFJ0v7h3rHYZCzHgKTnrRnI/SVErqxg63w2vyU8kxrlVf46fAZiSEwz0ch+/VbwCtAV6+nChW3ntTCtCa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pjlrb4/xLTgT5gMVgGKWDhCdDVPEPesMrRFnxGHVPSybsGYP9
	GCI57l678vnUce/jhOAB6aylQINYBfzA2XguD67dKeyjsLcWLDsSzQo9oYUQPVQ9Jp1ETzpOJO2
	HbiDh8mA3e1nMSyJA0x/iS5cbvSpYhHgOU+Nr8GUKsZw9YprbSeW5MA7OltvVTJxvv+o=
X-Gm-Gg: AZFdTZf/kGcfrEmaPAhGopQhHm3uvV64jlUVgnmEo7+NnKaILKjqejcqvslCFgVaISB
	PXCEC2Ncx6hI7zRXsZXstDhwKEJhGJt1ANp+Qph8QJ8UQA+nOv+bZUMo8A8GkyHzeDtg6E1bRgb
	/lRA/1L7UjC3rCFpWyLtr9Gu5KhuK24LIGgoyTKXsZGQzqyaoa0gVxNeFNLWwnPz0/mZPUYuxwQ
	WJFJW9RDi2jcyq3JDSKAbfIaMFboTzuikncmcy6Xl/3GBuOJGqLusvsxxxB1nTsubaURthinB6S
	SrFs0096aQxOcQVPZHAC08hCmi25VzNC674SbZ10imV5O3Auki+4reSNULxdRXlgZuKA9MThry5
	djm5V7rcYAApVG8E+od9rzONV++cQZDbIHmeIyHa5MM+bXFgGEVGfG3jIWu+vNsHX7+DR6TAgF6
	O9q5WwIZrw+SezQEhDlovHZPqVZ+znRHa0ec0WQuie9G/0m7jWffbsLgg1GLyRLzYKhOhL5J9iI
	Cfhhdx/WuGkvjlCH2RHiCUMsEJA
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502136137.25.1796316836631;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502115137.25.1796316836125;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:55 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:47 +0100
Subject: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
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
Message-Id: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: ip3mrCl2dAIVZS2SgxWddgBUBjdDigu3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX40btCWFDB6hE
 llQppGV58KqcWOg5pXXuAmrLhz8Nf+cePxbaSY4He+LL129F6utDp4ikRfT3sBwr2UbuHW1W3OF
 qD/V9bCK8BOLVdBR+Yc/AUUR4JIoB6vIhqVhBOZLZP2OV2XHceOP9lWzCWuefWR84+yDYY2bLWh
 HjhsDwi/dn1/4P2SXH3ga8rcNdmJG14Jdx0UrEzl0ciXXaAxcu4LqMFbsHK/9FXdHVqd9MEGrW+
 VLxRtpO9rCJoy2deCdGczeXQpWikFD6yLOMV0gOEMUdJeZfT0QigY49/RzZgU45uEvNQDIYeJFJ
 o3EnFUoOc2YjyTaUb4qnfPVSc3q2vg0xlIVtRmPR0cV6XZ/sFNeJ4iY5xZoFQ8c9F+LUFc4xo06
 +o9iUUHPNj58iWhJiVNUhpGpw4HHdSqOHn2gx1ov9QAvZ3lFDZUbzqgu0LAwOjRmaOR7XszdFtp
 z9qLB5EqeaR3zlcjJ3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXxYIFSx2ydvS5
 p1n2TMxnWDGWty/fz+L/ZhJpFvDyFfd56R7nNgDss7vyfcObRSlgdMKcuwmWXcsCXBNzp1p9o1/
 LAMPEy0VqdtgLd5VQZBZ43gcW7zdHew=
X-Proofpoint-ORIG-GUID: ip3mrCl2dAIVZS2SgxWddgBUBjdDigu3
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b119ea5 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=X4QFdrT7htE23z50KzsA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

Titan gen3 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

Extract the shift the write master expects on an address while here, so
the readback can undo it.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -70,6 +70,16 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
 
+/*
+ * What the write master reports about the addresses it is using:
+ * 0: Start of the frame it finished last, written at buf done
+ * 1: Same for the frame header
+ * 2: How many addresses are still queued up in hardware
+ * 3: Start of the frame it is writing, written when that frame starts
+ */
+#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME		3
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* How the write master wants a buffer address presented to it */
+static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
+{
+	return IS_VFE_690(vfe) ? addr : addr >> 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
 	wm = RDI_WM(wm);
 
-	if (IS_VFE_690(vfe))
-		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-	else
-		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
 
 	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
 		wm, addr);
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u32 addr;
+
+	wm = RDI_WM(wm);
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
+	return IS_VFE_690(vfe) ? addr : addr << 8;
+}
+
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
 {
 	int port_id = line_id;
@@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

