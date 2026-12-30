Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611381;
	b=LNAtQpgeht94L0iM6FyZIKIUv8zxHrEbHohP6Fxw9EE357tCrNrBOSYriXO1P1hIHy1v
	 rQMsiZ30UzIDCnQATcA/BjY6VQuBzWd/NPbElVdByuo3xSNmJGQ3evz/1rV/0KX1lxOSP
	 HEXjYzsd3+Rh4gq4f+xVkmLqpO9cZ66aJb0yufTLgzdZ++Xp5l/gHKyI0FvJll3eLlcqx
	 UfgbDWrZoYAaRbyGlzMe3KZGMnMK4ze/3qbKl0nKvxHMdvRGNkvrQjmYoS+4o3Z71QQT6
	 L+ia1SAKa+jx+JatY1hloYBwxt2RLA7wdviwGq84hW9a/F/xfEuDyJcGO+5CwumA3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=N/PZ8YyV6BvF+t/zga+K9jLgmUraCDLnz5wW6VqrcrI8v9jSgH+mUcsK6gSFjPuHZn86
	 85XwKzOvRe9ihExQEHXscdYhml7vafH48WfHX+IGzQj8BzUB304MUz/v/XxzIwLXQaUwm
	 BQAbp+jmqeGnh0rt+k6MTOfAEF2PHoHDaidVbcMQcKvn1qeaknVe9Kqz3PRyUxfX3ZKai
	 LSHXMcf4XTWYSScevgXAJy/lTa62Vg2ZifwoU3tVPl73sO0PXbkO+UzNGcuWtbYFvi+uB
	 fZWiKL2NQyI5c9XWr9/35Tgx5F/xDmik0WVxx5Xmezl0sXoT3XF/sgbSc9b1Ll0t+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbnBCz6E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133B7606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133B7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbnBCz6E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbFYY2515942
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=QQOvLG26dSlEizhQ
	alz+FKGVFAFcB3Teg0eb1G3OrcrHaCkYbUhsXTCfjlp9GmDBdkPzXIvnB9LeOrei
	UrzEtezfTqK/Ee2hALHArNPTWNcEaQG+7Cw0kt6m9E9MfzT7zbsK9Q8Fbb7Ouj56
	H6AX5sPsBOnoEqXm8onADrp+vRyG243LOTP5kgRIl+M74daRd2C8E/iLku0RFPKO
	nEIDl7SuW240WM1LEx1QazIl0j/CbPDRIrG0LM7KO0AYSNhEVuU064eVkiTjLK46
	M9ddrPUhvOIjvqK+HVzf0P+aRd+5BRoXuN+AnZF+oDcNopcwhjMVeHmsbJ1v6y1T
	itEUUQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31krs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so5847539a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611380; x=1799216180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=XbnBCz6EPBsGeKzJ4uev1+PxesVxjnZtT2M8TgYzzX/zkKsWxrjBJoItGLKEN1t/sl
         URbRRhtWMLpoWBdTMGTa1ydImF847O0arHr0ZvRWU71Rp8gnHuk4+mMA7jg/BMuJ3aT9
         I/OTkAAGilwCfwcFwoRBhyWZM1F0XeGCWCjk3SMYJV8UkC8w7h9Fo5fEajWZGyF7I4Po
         IznP1lfMcOQaSxayyysrglZaRjZ/idSkCh9+KcWnB0uU7fcffkeEZmHs/b/OFevs2bCW
         sISQOOzdDkP6dAZppcTLR2DqKOgmfbfq1j12jwR6edQysmpAPuAVlFjyqjB8qvKszlWY
         6HJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611380; x=1799216180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=ayurLIBLbl3M2PIYe8+WNc2kUGVZHq6FVLeAflxBfhE1Kj1bBf0fGBmdxQtb5kAQDk
         vQi1CqmV7WNqJ5+/QgU75kfZa3rTQJ0hj7uRWc7A2Jedy6tXA4h/MRfMoyQzEYV/jQIt
         m5NAa9PFoLU0SxMHoWSCIJypTod21+8jks+onnHwW4ikniOitXVJ0nMdkbV6z71woBop
         yPyaEFAXWF/XF+TqEBMj9VSSJhCinBp/Z1x89jogDbUXzX3Lv9sR6+5yEe3BjCoOyW3T
         8c4Zfgp+rjqNLRQ6hgOefUM41K+vj+gDRWe3Z5MXEXYOZwcJfqn8duN5be7kSlrn7lRa
         xc5A==
X-Forwarded-Encrypted: i=1; AL+hErFKtuvmavKs/mhM0nJENum46QKJlFAlOCyyA69iCb4mL9xYC3xi24JaB6RNbX3a8lt3n//Y/9HdE7llMs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMtYaZbfW/a2YGKp8u1sO65irAZwk3QfiPHK2ml3XZ50B3FJNj
	Xa2yixW1ZinDKWbfgCVAjTXQZRmSVc0Ll1mIHX3LRRxbkRSBmfZc4sYe3cKpQQwPAnwpkJbkgwn
	zKfSicdvnLtGtJSzjJl3nSbduy9qvY0Gmd3C8Mrb3dclI9aiTpbgdRkChhHQ+PBxX+k0=
X-Gm-Gg: AZFdTZd1E/ieryU/jPN8cga/83n7yBEFAFA9DFvJqA6ZpVa/yTh+sHiNgS0kvZ466CB
	GVQpbO1/rm0P0vK4d2jxMLUVpQvfcpJAwM4VNutQiKlP7ppvGZWgEWExkrBnUGPeEv2NPVMzyJ2
	++sp6z4MV8TDh6wyM6jqCRBrCVIHTf6VdCx3ruB7jZWzGFbnmRkueXG83OnTuL/ZeWIPxex1ESg
	7At30/vkzE3MFo6/t3LA1B4z4JbPNvXSHGncmPc8/6wHSwo5mrQtbPIaa7ap6YUbERVyh0Cm8Sp
	WEpDSqPWfICtBaIc97MNxkrP5f+JO22JTwHulndiflCLyul9Y3eVd/hxJDuBpxHsi0/FmhBdVgf
	mAr+9DkeOXDIdPI6BIOtNNiNGa3fZHDra0E/3fobUN17y5YwOWvoTYdSNcM7FaAuQCk1GZl+sYd
	x+qXNDgHQhs+pott2q8rc=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705382a91.0.1798611379447;
        Tue, 29 Dec 2026 22:16:19 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705364a91.0.1798611378970;
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:53 +0530
Subject: [PATCH v5 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-19-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=SmvpaKHI2UygxltJXBJeITH5IaTHTmIJvbvLlpPpoVTAbo38fDtiZdvSmatf548zXvg4rmpRJ
 Ezw83mJnSFZBbu1/isUcH0HS/jcb1+Kd/qcEJNyuW2viSbEkfvpoSfK
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0PWxQ02g9Zhm
 m3fFcSAAkfmYmgCB5kP6/a5GC4QcGf9cqR8Fzu0lq/fZaeJbfWPAS4n8Xahs57IoVhX5hGUGr1E
 oMlQsGXExT48rmzI2lfpi07iiToGcJkoqvB1VKOdQUf0ew/Yh0/yo0ZuwENTrQQP06Np50bqLO0
 ewYsTopasjMY8CbJQwv8Mj6YqakmN2k4cWLsyWJRWNrUOZ/6KsVGcgTXwN9RFFO/gTk7jHSob/r
 DQuCsv+8S5JJ6XOnxteZC6cFnb5sBEUzXESEtpMm1JfdwqJPdZJKBftt7XS8tjKNjKTZPrgXztM
 EfP4bZCEKH091/LimLl8MoPRS9in8e2TSKZmw8j1eocsKirOFHk6aomGQxhzjmc2JtXKjEPUnDZ
 8JumViBPktm8eVvH3fDE0VEubI+M6totZfubBjxDqZpvYy4ydwXlJYiowbf/iSODqUiUOR20elU
 hbPcyWoxq+a6TWIxjpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX211RRzOSk4JC
 AQ553fuM/1hqLzTw4H3tVQpywR1uZFGcb1+QhfLeU502qaHxW+O2X6ziUtE8xzlbDU79igY5W7z
 xERhsTKMnibSHDIvt8/4IObnmEAmuqE=
X-Proofpoint-ORIG-GUID: 7LhJsSljbdAj9KeBIixiOV7_xiTagcLF
X-Proofpoint-GUID: 7LhJsSljbdAj9KeBIixiOV7_xiTagcLF
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a1b4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

