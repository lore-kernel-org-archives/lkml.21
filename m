Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611426;
	b=0caPr30ipI1SUMK5z/o9RqwTA+gyd2hIQt2PyHq2RgVI8XfHuBDSJeKgZrZSbUsYKrBJ
	 eQE0MR/Smevnmfl9LPcuz3U6V2mOk7/M2/kVA/Rhne0SbmvfJArs+zaALufb9+pSAOfqN
	 Ssp6CKG7bN2EBiiksUpuUnpbeMMxzWQgoeO+QRkYD8pzOBhW2aQqT9Zr9GR4UTmeCb8Li
	 QwN/FwhgBN+bslsRHF7XjAUUg7OA15j89U2Eq8BU+psOvrwrte9tUyaMAP6iOSiHmaUKw
	 b4gZzkImhqcyy/1WvAdWGfTcTS3ZBpVh4J4Kh4kUkD0YEeoAlcsDRtqBUFmz/9u8ygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=h2ADa624e2Qa7Burc0hWiJN8ZVUfTcKYsuPlKQzPZo0L7eVk+r4VPLl/i8LhytFhJCnd
	 MRAiYMtZtST+VcddvAANygSIhKUhOBbfcE4zQxONr59BES5t22C6Y801EwnvFk4k1A95/
	 9sBwcRoCGDSC2kSZgkxu17TtJCnD+7hJ9rQkDw6go71w4btfZpbqRQe8QfnejV9iCWKyO
	 fu7zlekC1XvyEO/gjSNRlLkRmZI462uvNk1MzokypcJzdEJFSfBWGXCltED57eczOH+NS
	 xOyphmmXhG6L+qE0mv4K7Q+fYP/QKWYhn6DirdF3oUwShe5vCNsjInTpelkoIosauFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1CB606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1CB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z2tM925631
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so5209263a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=N+iqNRs5TL1zTTuMg0GAtxqILRmFXyYddMlgRKBrqcOLYMaBbMiygRsJlbbPzltJOZ
         bcexC469aB+gkUDVSPGV5dE/ruUMd02SV1CZe0/DPKMPDMm16q+qjPPVIGbWpIRs1RgB
         9HF6DUPerCPp2C3MEOxY2aaqst3QohbSsjUziKKcacoUWd+5ZvhnCFkj0OrPMJvnuuNY
         bSSaT4TzYgDDnRHS1om9xABpI+dnuSZrfTBPJ8Z+I1PIfibsFCFXpf3xKCEqxwFxruEV
         azMJrp+yBNmRaNg8xSawTQYGb2fiGLHn4XEPFPgVytxPy+Ry7zi1f9hQvqaAC5XzV1yO
         cDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=t038QyBkvUiTM2O0t1c0CDr9LzzuCkKe9OhmLd2dDXYdurlwKa0bz8RjAcg3tJnOUu
         VsepwuINU6G/hB1tyCeMjLzxA2E6SWGm1PNnn6iuA7UqzWYbpILOiZtGXShz5GSyZiVI
         Uvw9BV+OVILAH5/LPSUcvfPW6uJH9wN5UmehbYb+Bo8e8PPQRXJSPL2TFDr9X5KWcSPN
         Aw/4DK41cmDyNBsV7AHi/hVOUTKeBWUCm8UTyFhoJKTDBV5yih5ZW8xRVjgKk6cCPgX2
         W7GK+s92kFgDVDU+sh4sIaY0P8EoHw/qOHkY8wfDAOG1MB5ZTlYwK98g9ko6AqOgNZgx
         t43g==
X-Forwarded-Encrypted: i=1; AL+hErEC3DW23bpkM7hIW1bqhkXDuXCXGzm40MJT1H1Hi0Uu/gTT5vjIauPj8XJsXhUps3Iidysp5MP4zMwfmPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHza0RXUyv/e/xnMPQhxfVSpEB01ZqFocT5Hrok38jMKJOoDlFn
	VU3uCFy60VttW0GCrSkd2oKZmF8J9YX07f5mnMW6zqlNW1icyO6PiW2BDbdRyfbR2tyxpUlfyc7
	XQg1rM50zSg6SqlV7TWQjh84CFg9qz5lN2dTJCs9X7J0tbwb++dcL3NVdL21k4VjtdmI=
X-Gm-Gg: AZFdTZfBON2KMzWYFYqcKfNBdIXIGX/4mHtMJCfwAmQhGw3aig8tdqMz1ntI+0a1TcF
	UPnx9VJIywYzb7jl6wxnSM7sH92XGBOLOLaNnOF45x59EV4OUfgr2EliSKsBR0PXUNY430mIp/N
	COtIBYxRs6Qr5Qjkg/3lB0RHtZrNzd5gxR12aYBH8XzTNBFDHU8Lnz+JMP2E52+/fBUxzQM9UoJ
	7SQ2GrC1tyNhHxo0YwCH5em9cUqog0buxesCptgLxYe3VFvBYNLBvPZy/FmkGQXWJQSFYIyCPin
	B0FZbRaijJQs9CKysck5rdFTAD+rCCf7cvFEXCMRZcxgQ/O6xThDl3D0tCATq+7+Y3H8VZJBxkD
	I7ccNJbplQEAsYNxi5Y/7qakHq+EMNFLY3I51E4PRhU/Z2wEw6iZai5GG4wZ2PIVtEhrbGl87US
	ltZQcG9PtOjGy7Sd3C02w=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959856a91.1.1798611423871;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzFM81FqlvOWm
 leeX7ulz0oJ/IIp6xfHJGNlSbIErer3hmHA+npBn6QmdMoe5OMLXt6Bj3ZyX39wez6bLN+CX4zx
 DuvneaumIPylTJHIe1+7XhC5wJy4pK0xLXsfZBo63uw3tli4Q1qB6V3qrIpk25IzVAcv8bJkXDg
 4J0LVbj11wafL9qNFvh2G/kBH59baWH+SEOpApYYnbnG1hpudkZUD59W/+u31tXK6PXi9HuhLPZ
 hf6VQ5WQhE4clhZsR5GQcD+UwzvHOuXhkKKaFges6CAhcevs4QibaUhjpuGHW5upXgxD6Txzo7z
 BDMTWrqd6FcXwSjjd20VcKCZdGCKeZ7tn31D6PEL3ogjb46ST5wjiQ57y1GMAwOrVMWhnblU4yH
 k2vlYzeoTx4BR+bSxyZWY2tJevyl2LGUf7N7yG07ybPsg/HuyRJkDYcLaeNElQWbcYva5uOCk4u
 MTcfPOw13sNQ+l7p/uw==
X-Proofpoint-ORIG-GUID: YWTm1GLJdRhlhpKAQFpmgpCZtf8Xy4jq
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxOnH7pN7wThv
 b0ZWP5M3aJXPwGV6pczJjzkBS6dokECe5N+9rzTx5lVv0tm0N7Q+HP6TVgQ5qSZLacqqkxNipO8
 KdzLTc/3As2r/oqnP+D0BVEYTBpfV7U=
X-Proofpoint-GUID: YWTm1GLJdRhlhpKAQFpmgpCZtf8Xy4jq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

