Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330323;
	b=q9CoX/NmTiRi6FjzUjsOqDmfVamRJw1GhKBikWxUnASqLkvG4b4OfiS8RIEBSFas72O/
	 0IilYg6Ey8VEH2yunbh3KWAHpVO+UVAS+ppbt9j0esd6Fc+Ws02CnLuR9tC3tfqVVM+Nn
	 EvydOHvOTdizQfMgnypsJg+DWwCwRxAlM58DPuSGxTu5IzPp4ejmuBuhO11Z2STH6achW
	 Ww3KV7f0U6vKadzQuII+lKmKOIl1ErZfL0/VbVRiQuEEIFP5FWn+F7EzzycspafKhK/Ed
	 k+BFe0AvcRMTQNEHw3Dsn3nsbaw5zfuz8yeOxTcXtGnmqSsI0AL7rMJ1/Qv8YXl0i4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
	b=fMvSJV/jwFWIgbovrawcFaIwqUSnNu+SLGgSRG6gVrlQEBZ/KkuKU2xO9HIVuic2apHu
	 QlfV7JkBGVTJZngjltHNZVVuodhZs67gkLKfx4AOpD/q5g7qHenSKIxMdZar4/ryRS6/G
	 iV50HP2mFktRcsncALAf6ji336S9lExHHfECC1F+ra5CvnMSNoWPinqWmOapgnTXFaR/Q
	 dR3s3fJm7IJwgPBrIP4+rOvzMSgOXbEKTCRiODq5U3rpqpR2hQgp9K2zUzEZGDosqVTxV
	 CHC5+d6rFQLQv5WGf1FH+5HBPejzJYugrVQJP4eFC9y02w+cQ9AOOdX11DedGBFrDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D7C60A3823
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D7C60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5YF6E4029908
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=; b=pYvHlvfkTxcE4alZ
	2j7s49E0Wc05WUaTQElYd5DWA2DPHxe2MjFwG1dl3aAI/PCQUzVJL7z54Kr/NxoX
	R1wQVP4+1LFAa6tbOkRf0UAjBoVxekd9BJWl5aUkXQoAbgUuBFMuRxuke8bS6UOD
	+VHSAJSzbP9F16V2T0TCVG3SHWZVNncypi2UGl/VxF/QQi71fx0PK7vkIxEjIDwC
	C0qWox8QwAEPi79WewZMzk8u3/uYWdKe0bCcciKvgY0AaQyDi7MGgdJBSKknIshz
	CP1m4XNzSCpUHnIKCGFaEHeAbeefhu5fq2pzMNfl74eXDvm8O7UBF0MabCX/lQRg
	FJBrWQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh097j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so10874941cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330321; x=1797935121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=IeWZb1+yymw/agzBNEY/1Av6yZvnoxWMZ/+kAQRrTS+E51WbHsCTNnZXkPDRnzXqxd
         0gYamogILi98F6LD+6dbCpyztsNo8K7CsNcj4fFarbWcZSsjsJ7kMS+m+38Lubrine+7
         MCz1oQrVJyhEglfFpU3acy3PiXf15DTbcPwG0r1sBSIICqUY4qheDoeEe6B0phsLvND/
         1xOOZ2wjzvFS5YU1nSlVaAA/IhzPeQAi9lR954HGfPkrkzUhzOh0HcgmTCmbt042l27g
         A7em5PAVQDWBMg1XjfIlv2ITY0vgbbPz9eJOhyfDnwXEKP9UqhxLigAopgDgCSWhFeCs
         jphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330321; x=1797935121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=uFR3l+3O5htihxPAfgAzE2H9ypGU+yS+ECuYWCv0d8/7oVs0JMuoR9q3HaDq3/s53k
         n36287QpUT0LRDhymOmC4tfJfAIzyuZpe2naCNcmI4OY/zb6WJaKTyTGeS7U7V9SnL85
         e7lxRrWPvACoa6Lxo6mScFy0WPmNJmdEK5JjVreJme8zGl2UMz+Inh4e5soiymT2QVux
         3PlTLhIyruojTU7gTzWVykq/zTcdaMN7lZzYXsjOJrAGSjOckVf5fDKVImvaR6s2GU9j
         GU3xLninQK4FJhR6lGwzqKxOpkIW1N+XR3enwTt9F8sv86vdtSh7mPs9z8ZwcU85TLVw
         tghA==
X-Forwarded-Encrypted: i=1; AL+hErFL2LJ80hD0SsEEWyNGMNTafHU+Mcg0PREUUkQEq336Y6PqKhLLw9BsOWSzS/ICjxar9AFp4qaBPgYECC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQV7zZgVOA/SuBv912fPkzeChb7xe5CrKpu5J9WjNWy3LNeiJr
	BqPOb7bSLtKZV33ca6wwWzNdJNQsaSl/hZP5xr/Zfn2a2tSbVKvbngBVt8gePMYtdJRGslI5mbr
	lUVLKPK7yUvkAyrWxdqMkduc1CPg6BxRZsSXBHZ4C6yrRAbNsvOnI6UBRyu3tqSDi4kI=
X-Gm-Gg: AZFdTZd3kSYKIcAASYCKzg5ccpaxODc3jXewdujQwFP/j2ecbWwJWz5ZT675F+WYC6q
	5bQTeM5CGWBvIz6syrPWUkdmIy5BQiQH8NJwaXeBMiovY6ApuB/l+lPcANKg4esJIXUYLqjgMl4
	9I3pKnefEObSZ1iDANmgDqG3xfsQ6ZbXrrJddlj7RcyJlcGnsOIxKTLMvM3N2ekYtkKAQf4TWxl
	RKafO5f3b/ndw/5qhckcBU4DI8klf5rq9/x1hUYrux/ZmMfqbvSPj5M75b7zc6KwKiywUWWPuft
	97EwKCdGWIHj3wZ7JTmDIZp08ErhS3ploG550r7fFQqxSL5mdFbnR0o/G4zEmzcHeFqwM1uOa0k
	E+JwvRm59BHKaJ/C7k1I8mS2kfMNI+8bVBnGd2aLH0jUNovky7Yin4MNgMjZp1AJQ0m8pY2zn6U
	CojqCTYN6Pedpqx2KofCdNUIgDSvjee2FEK+14u9ofSc1Vh0NAt7t/tIVZNezcaIMu7MRstOWMH
	NCuBN36IQHUkzZvBqfJfWYS2k+ZIbjsD+c1BVc=
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596311cf.21.1797330321118;
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596111cf.21.1797330320519;
        Tue, 15 Dec 2026 02:25:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:03 +0100
Subject: [PATCH v5 12/15] media: qcom: camss: vfe-680: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-12-122f2ea5108f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX54bGAVy6fDQk
 Q2h9fnQiQJoa7VKtdRcqaVWRIs/2mWhwdQcqWxdBkkRViKghlmERTESBzUgD3JXyH6plYlFkCrB
 bVNNN858u4ZUaKzMY7R48ROz750Jv1vMQUxPwxKvBM5xBbpamkMnyGp8sqSeMUxUivdtR3wxMl9
 VIrBd83ydXJKaFRq5+MZbw4tu4KxzxDV4RONuMeLcuNH4GXyfTRVCKYle3fotkAHhLHL+AaYbF8
 7LFtjDTnXqfiXEi1394PszrCYcZdOp2FzuUUsRlAzyFSfk2NMYpquPN/s1iILq1L2Hu1/VOgAuy
 oGtfD1awgI+5DWHWybumowM80J9Gyf30Tvxff2B/mvkvDk93EmJjoKMzTaj8pb2R9yvBZ0GM0pq
 p3BF5cxw7mebsOxjUz5nrgroDootbcO4e/1Ld9BSVC8yzPSRI2acsI9R+q3V2wzjL6npraQUM9B
 POzMY0fc97AeQqO6l8g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211592 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+K+Z6wDBoEP5
 JJ5Ec2j5Pm0Qj0Xv35xlbepqqCnnOVe91QHf+urKo0kITvILxkjbBwkJYob83+xNDvjqLG6kaFT
 /aJPlvGQARy64jlDX4fiMZJqeGrbY0A=
X-Proofpoint-ORIG-GUID: n7nOGtM1lfpnHtWQ1EYyrixti0KMKTRM
X-Proofpoint-GUID: n7nOGtM1lfpnHtWQ1EYyrixti0KMKTRM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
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

