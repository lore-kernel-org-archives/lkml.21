Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611186;
	b=oAYbUIcUQSQAbrGRkMCccd2SWFq2SHg/jv5JTTxP858W8XzvPa2Q2yM86Ohp4jiq7Cd7
	 IgstAgjncQ9VpGn04XfdrDB/JcXZkMIqb57j+oykfMhDT2MsLWSSlnbcgLwC04qZWNvX/
	 f645LQizjpxWjzJD8xnPUzA//SiY4KChGnMLHQ4cJMN7fWeXVouKaCefrIQAsEUwzpk62
	 n8wbW8LkAPtX5b1nlHhYWqF2yYtFMPuNUBk8mmUEpXb7bunVJLQcd8+Ha+yNsV7ekkY4O
	 5x8zsel1Jdqk7Gh5QIhZFhKKAKKrozi9/EecA5wkewkNCdO9bJkfDpIJhxIKvmEc2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=gJuLCd5DHecpqugNlzcfnsC3IgIdw22eleLedeu93Rv7LGOUR6k71A1zjTEdqwHTsL96
	 R7s90exBw1xxxqiVtT1ghbi0Akd8slnkYNuTL46DzbyszHaWXjTaobaIpbEw0BB5qtZGO
	 920U9jNc3442Mt0vYO/WKxPBGyl1ScOyCicQnuifv0KvOis0VDqym3Vudi9RKPcdTAGYc
	 3DNH0CSb/k1uZ7zzoQ+CL/7EDC8vhW4H2Mtxv8THL3Nk/q4NnjJrWExfXmmMd41pJrQql
	 djkgH+sFTOOuxtRul1peqsrxldx74bEGJfvTfc7owHeeNWN5fFPH5uRET7FTbbHuj9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E215C606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E215C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbBa2402325
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1msk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso3627185a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=kQFtnY1ovylky1y+VOraBtLpwM0qaMMhwitpEMZvCu8OabTCzbdwIdFlsoEqcAscMe
         HDXIFIpWlY/InGY8uCiIJ0vfxExewMhhxeROff2PWOk2tKp20Skv/HgR0+a1rwUgdOYD
         egSmAd/XfauuBx8PYcMqKzDmcwJidYrhOkypSKlmkmE0aF1cx3C1rvUKaUO5Yq670YbP
         sQ159BJLreBtVTSy3Uvw8saq2POjEWWniJp/x5trwxt7L2ECVzgy6IvlELj8nZFXItQs
         Vz6Pwy7DcjHdQPKO45xjKN7VY1D5tqZqFBgyBTZ6toVZJgDq0p656BHnyVsohCWBF2ZJ
         Wgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611184; x=1799215984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=oUWASbSzYbcrUeJG9XwzdCrTuI+OX6mw0asJ5rNnc5PrSEuZ9GZey3YoVLMtBsGk2N
         ptXIMpA1ukB0cfT40O1v4PkUr2eyTXReXGh4rKvs+swUQjDtUwEHZ8xMfsIH0xanqLq6
         SmURbXG10h++nqoaONjAPUT2LoCSgNf99rUAfsD7AWlg2uxeaYbEESz1X/B2CZHoljsf
         F448j5Mh9DLTK9xf44L4pAc8Q5sJ36cK4VwGUuWbHV+C5fiThRL3g3t98ktpzTbNt4KZ
         R4j4fPmXwQ0CZASWI48anTZ//byqgt8ySDtqwpP4YDtOlVw+Qbu4v0uGp6ylepdW6R9C
         lUPg==
X-Forwarded-Encrypted: i=1; AL+hErEBpmhsFGmyO2HXocpUosq2/Gm2pkqwjvwI2CcOcUYRDpmmag6808A00gwsEsZbjKnQUPkZgMv2imdUrF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPxsd9/e+C3ratIFCvxq6zz7Et0JiBDXznDd61HCBeLkyj9MdO
	VLqEBWLxSjLuiTS+40YNTrSdowSTMJwXRSzPxFv2CGWnERc+MaeI707weRAnAZn4+wE0ZXlrt/p
	nw9OGXMEsebcRi4RLI33BbHyR74jZzgI8LQkyjGSFKDRyI+6elYhW6feWBvseiFbjw9M=
X-Gm-Gg: AZFdTZcaGSAl/MyWRea7y3fyXixgTFORx+YBVPb4rJ4To4/aCZoaZvxv/cIL+kB56mn
	iMNKDs+xg+tPHfJZlED1kunXaVSSeRJFr3BLT563MbjWQYwSVJDzJrhVP6kslOzxwxpGvYfn2Qj
	zhlN1RyR26L0rxjWLK/MNH1yqJ+l3IJBqJXJ/i4MDcU8b84/KxzfM9+3tyYeY6QzxWANteeorNQ
	2EJ443TsIRJgQT/BNpbb8TkZpxCEpPSs/zGbrOW010la/LAWTPRG3NzrJZaTNfsZyxBBFBTEVZZ
	MmbRvVHZv9YDi8tmu8s3Ol5MN+RjJNn9B49nIJGu4+TErjmEfY/dzHq/zL05fIrnAhQtYY2wo+4
	ZneHF7erD51VtV5HR+PgTIeLB3p21Ia647hKyPCcPd3ed/OA/VLqLlQS+86le3tnYK05Er6GPoj
	SotnEgpnRGI+cVOf76+AQ=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315653a91.54.1798611183516;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyTUlvorsFdd5
 bFDid24ARK0Y+yHsKr6rqUgobmNWD9h6gSk3u7TH6TiEc5M+f4IpUhAXGKxFSL+yMFpBplzuOmm
 fK/p4i6qSGi9g1jhMjqapwTHjVgYoSs=
X-Proofpoint-ORIG-GUID: uYtCGNRlaTMs_iFuXIARd3oBDILrMJ2x
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: uYtCGNRlaTMs_iFuXIARd3oBDILrMJ2x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4pXWHs7j6O/A
 Io9EVJJtOZamcq3xHjQeLcDkZHg79yvqF3CqsHlTN3N2lP/EL9BTvdc1+A0vG7Jfu19sfngv9iX
 1AJbrzeuyHn9enBnIAbguEFTeXyeUEJTifi09My1YKnBkSNhWAyTTDB8X0d/d5zc/QWSwsZDpmh
 xSDSsxNdSQWg+FYKYUW61PoPoMN46RXzWzO9xkJcVR4n6nAWjs4BCuwDOrdqlV3UOx8Lj98fYWK
 f8bxwYziAS52PowC2HkbGtS9ZIonmmqWnL+J76tLRdvnuPwxlaaWfT25rd/TutrnJsah3D0nd11
 iyucf8zrO4suQ+Vd1kDRap3p+DuXzgLvrQeLqBca9rYv3O8z/Gnt2dRUGIAc7S+7/52tOLxsWkr
 ndUqrgdvWgJB+juLKEfLTKSDoDEYtIqDVfLXeS6huh88Ouu6ijs2GCA3m9Ng67Fk3V6Gw2ql/nv
 vjKeDUmMRs4MBGF52MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

