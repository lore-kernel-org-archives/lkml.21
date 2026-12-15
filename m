Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330325;
	b=IjJsCxcqJtxV6aaNsSMz1JqDFnpugxhSjQsIYFovuEW/coQ0MNqSaoMYhZNNzK9ENBoj
	 BFJ3iaeUUtMcnY75Rz8JBuDcKtNh9zdQ2cme3FSt1hJHvtc+qcYVTpcuvdZjFxfEQT5DY
	 RlgP/z3Ci5Lx01mcyiWnv9sfwjlGrTXPngy+909329ypwXpEp/6KgoMvXzbb4Vck0Dtot
	 lkMnQvPrURSJJuJVPhpKneCFl6JUfHfAUyxSpX0kZv/u1WZhn0DiWfReL9e1vfKKeKl86
	 EaebvNaHteP98AqaLXl5MLFp10e9evmPUHalpxI/Wg8BbBjM3xbV7VWhEpFfG1YxejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
	b=az88zl5FRSTxBr3aftSYFo/k2WyaHcYFv1JVSVQkiDiPoRLFWLHwDOEtT/IsxN4xJP7d
	 apFfxYPmO7kBOyB1GBi4o6KSV6z7TZZ5mr6DmppZLCON7efDXQTG0wQ6qyJawe8H67GhT
	 5Q2QJbAmIrgNU61kMC853RDdjo/EoyGfJwKCedlo4VPpV9iTYHdZw6rgWqPOurbk/Nxuz
	 fNL84UyM0NWEUCsSpaoLoKZeQAFPpp+MOrW0rZ81bjNRuAVeYT1l8MNIBRkomyH2GI1Gq
	 M/f2l9e47tck7e2a4F+iqvN+q/hxNH9mQ+hSX7RBNgH/jRfli0qB+yyat2Dqz5NXB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA2360A383A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA2360A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuSd3917717
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=; b=NGYN0x7+UjM03H+I
	sehfT3J1cVRbSlgdCJc4pMvoG2LTsrUVtaepQca/Qeji/R6eiCWmuaTw0ZGmi8NP
	hyAQu9JKwyM57IJ5z2anik+MPSIV21x5zmHvY8YDKkB1+25CO+lOeSex6lftPWpt
	YyWmvYGjxr6Sd2SHVtMgTycqAYh07MbZF8EgukhW62UqIGUXdMLRMZYq0bFYa7iC
	X3waY+FU5HsObJd+rp8AenN+wQN6q8Dosnjx04WsIDUpV9r2MBIq5hxsYH2b/E9O
	r4vWQvXdWp1OesCB3yH2kJlXhVNms3f4xVBQi5iKIVLmkmKJ9I0B8LxknmcAIGaY
	3zlm/A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrsfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:23 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so10036711cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330323; x=1797935123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=gi0D+b8rb5HK7GktrZvTNYb1i8deiCDim1kijQLTOgGuftakt5XnVuS1CW7QRPqMMw
         afIoe6x7f4hGKudRe/i1RTGSztHy+/Niol0hiCJC0aqjNRMloMVQuShvlExkqMRUdlAV
         eLkpsxqjLW42U5FOYif0pa3bSzv4JpFWz+g/h+Q5nONzqckWFmA0eMZUBTncyOvbICGi
         d7iq196r4EXYbq5xhmbT4vySHvCy6FQgmfdb20FMxzLW+w94p8Ezr3/qcP+e7wjMHPlN
         GNQ7ePRtOHURtRr6wWbiaVbKwc6/3u8t4YA0S89YPTI8qCG4mkybKuqI91hC+aDJU205
         Kn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330323; x=1797935123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=xTlF8f58VWeQNJz4TX3ns6e/NT6ETUVcgtxKLtpk9p6KuGRYHAW/t4KfXINmFEVoo2
         zFwkMANLGum70yTRs18ntYclK6wUwWv8+zpiigE77mqNfF9JvNfP4ClkW9B88e+1mceS
         1kLtTjGbf3oqGP36n0HOgF5g4u3hnuCJNK9SKhm2KBDSn1pfcxXKtVbDtX6F3bvvQLV7
         Ehq8ux+/2FL8T7QwqJikZdQsi02qON2P+pD7C5jUD9S4YtCiyKkmItXHFcQoxz5Wnf9K
         e6uItQ28QEC9r6Pp8Re9SxkhJ1IbujiD3F+ZJ4PiAvlfyrN5cA6ukRXbo8EVlgBjPRyM
         KRdg==
X-Forwarded-Encrypted: i=1; AL+hErFv3UVA0mjtSLZLlFvyMWEjBvHOk5cHEtp6kToXXVeBqFxiKD4B1EyYTzTXob+v+k2GsqwxSMG80rW90EA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NozuqpizBk3t6qwiAf+MhPv53WV3NsGaYbE1rWugf6zhKXHw+
	mUQiygsS5IMapVeIoxU7J9B5KxoOJmorDb79HxbmkhieZVwhsWnB1+OJ0/SSCREuzHNEEONFEYI
	s7Jt0zyTT8KLVEnzj4Y0+gLnldz/7HXW72t8P/1tC8FjlMdzvIqM/K7sGcgp459QigixrJLgQnQ
	XEiQ==
X-Gm-Gg: AZFdTZejqr4uK5hRFKFjC5XWuiOh9ihXCRetTYmLyBXKxgO27VpByQTKid6OHOYYt9o
	tYUDSZQQLHVmAYzaJTGDtZA+1xBIPbVsDPwJSepocmUmBTTihRkHZiOQ1tIS6LF2YTCbVk7+KmG
	503tQofk0W/rNcfaJNbuPFuOMwmeJZ6zcnMvnNY5Uthcglbfj27F9rg6dM+5PChxupg7YGXcXwz
	fLIOSc15PoPynu5Nby+x3CRiWUnlqrRut1YbCbnfBnF/4GiBv1VsJ+azsVwlUrD49tAHWmMWqJD
	ACgKVX2tiDvN1IWF/euoU5X3dJBgR0janE5YB9O98RHcKBb1bqrY40D/Mjfg5VkhOPT/LUpkQeI
	47pR2TZ99ztbAMuPgJxvNWbjVBb1wcTdzTFLJ1KgbwE+G1I0EG2TEzWxw0Z4G0GsYUOYdHQj5nU
	CIuObErJIXuaZp6btTtDq/2aj3Q1y9tnYU7ZVjgaDpk+cTJfzxB+J9iVJEdQb90dEy9KEqpw51r
	V3q9wHKeVZn3t0R8zaL5AHvEfvvemIxPosrZzw=
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29918031cf.74.1797330323095;
        Tue, 15 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29917751cf.74.1797330322527;
        Tue, 15 Dec 2026 02:25:22 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:04 +0100
Subject: [PATCH v5 13/15] media: qcom: camss: vfe-340: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-13-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: B1DX3OzGhZCqXz9NwNBxSoARP8uW-riM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzZ7Id/HhQPmC
 oE2bDaJI+ZVOUxQxzkmfvLjUchH/v4B2+HA7fnJd+TGnM72apWyLtA2yeDFaN2JFa5NzZK5bEcz
 S9HH9lSrtl/MaN3rGTCL/GQHqaAmcdo=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211593 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxsIPRVHtiwLF
 HvqD2CyD7pCW2XLTCtSYhm/JMh67E4HznF0Pm0XkFOujDHVgtE3rQvJh2+H7UPsso9y+XAp2ISl
 FHfi1O5JnPwggC3ZZB/nc9KFe+k3os3ZOdBjQ3y8lwp30FtV4kV+pXtqnzVrtttDY2OtHkiG5rN
 scsH7ozMpC3T5zOotrPtWfOTUmmEQ2erhMKM3LsjNnJfdsddq6UmbhlWTkZlFzzedAQ9/Fif+cj
 KPURItPjGPab+WaOqNa5gFNfMJeQau0+g5yRhVOiAVQefI3W/ffpD2YOjNQzE1XZvgrKw2cxnN8
 vLmicxo9e90pe5C59V8xQ5bZwhHzCttKPSZVtKhX9iu6BonvKQW5c6GAXZq7ItJS46wiK5PUrD4
 3pFdN6X83Co77YA5MSJOgPRRb8+BzA==
X-Proofpoint-ORIG-GUID: B1DX3OzGhZCqXz9NwNBxSoARP8uW-riM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
@@ -72,6 +72,8 @@
 #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
+#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
+#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
 
 #define PP_CROP_REG(a)					(0x2800 + (a))
 #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
@@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u8 client = tfe_wm_client_map[wm];
+
+	return readl_relaxed(vfe->base +
+			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
+}
+
 static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
 {
 	const struct camss_formats *fmt = vfe->res->formats_rdi;
@@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

