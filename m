Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092094;
	b=YuoY/gtSbnw2+J6qjTtaaXpAYMMZWBiYi/guZzugbANWxOdagmG2sO+18I96Kq6RJ7Gf
	 5pZ0JfFi+/2Kn1NmhYU6aTSbVNSXv4nHrT864BS6rdNAKRMCZXoT6yYgJkAoCPzBBtvJf
	 zHEiBBdMvIFkW2FLDXqTiM5QSRHxYLIgBqOk8GbB4dqoFFQQZTzMkcuaFFiPvlkncIvsi
	 k2ajgdiaUo7v/wpcD4+lRSlC/q/p+r614pSHkp2JLqbRCJwFj1cUDHOuqH3kHbbfxpsij
	 95LbCb8Jc1mP4/paA7h/D+lnwsOCWLWqJbKr0RshFMNV9le6BbIctYLo0XmI1dPgsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=uf71yOqV05CP9Q+Hq4WuEoRCa/Ipu+/N/wMTRGHSQUob5LALXfELRy3qOTa2V5Lt02q+
	 3ZNtugplHx3re2FobtUNu1W8jBlbY3N0truUhOy98jswrzXCSXTK1Uc6G7O0L1q5mjdnD
	 qBh5ro+cUU2NrBaoLIXYFDDr67l/0JKTI0jm6BGYNV3LaKIoUpVnfHmFLsdOGA0ZmoamK
	 8RQXkyW+C9672Ql4OarXeOXUtxny5TyCCHFa0vANye3WOTNJCSmsooYyzSC/UQYFuWOpF
	 e/3Kw+QmUwfswVD90PDkRrqtqmTOur1JrZYnC8fhnJH5xt0YxeVbligqzaNiD9nBJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eFac2/Y1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CA4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFac2/Y1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SU723722000
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=WpG7H90Y8YfUAG2C
	ctWjj9kR9xknMchYsIQJDj2+E6FhrJr3etyPuw6GZSgNBq578HUWU1fpTjzprMBx
	hEaXylhf9GLdKmuRg7x6r5Vh9fiHSanmxbI6NTGwAW4Yk21lnRp9R3KFLJRFx2ak
	VrQIZfHaSCTTr1pJG8attAZ7OdBfp3zeIjdWCRGu9CDnWeGPBJWrTBRdP6dH/b/V
	mCiEDNrZP1D/+9B3wnhKd0WVjxeQOxujIDjR+imKGEE20sN48MyuDVxEnLNY/So3
	4ZT7YKwUWJVqOwR05QR6JeBPXNASpRXAS0jU6HDRotgCzY86v/79FwIvmiGi3r5Q
	klfQlA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcth1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:01:32 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3597801b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092092; x=1798696892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=eFac2/Y1T7iQp/WZaTTFRbiE2K7AkWOPvlEvxUNtQQIZ5mQyPOC9ADg8DFTUD2e5yL
         wRjQI7+igkBsBd795CmjH7z5qYqHQzcEkJ8J5adPRPtn3ahgVFaWwCHVc6//Uk+sQcSR
         NHi9crVzQKLhalMi9uDYWGmJCdMIvxwyMRx9oFidMcpTeROcoQ3JrYEE6nAkRnAi0c3U
         XossYXeUxKunHucyv7zFQ5qOZOPH/Zt4b/SRXbh+6jRkBFvFCaZ4YdhyZ5wb/5TNIfs0
         RVbpD455lNCvx1pYDhducto5Bb6fftMMkmCK3ExFhYq+iFAA/yd8OuWEKo3dy7XjVfj3
         LLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092092; x=1798696892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=nZNj2H9STY2QwtDqYTbRbv388j9/S06OPjpVNFJCyV5YtsqJrQCiinKqzErR+xuQni
         82rWupXWg61Ho/JFhHRtZRdSTd9iil/rGsCFUzro9h/N94M5m3OEksenqj5irdM0Kdtc
         bXf2/BGMy55GjEj4Uk5NuAWbp4wsv5uGrv3G3aW3IZpAUIZSvM+CCKwTRuNoE42mJ/RL
         Z4jKa4Ya1NK4Xp0MpWiG4lLgObjzHPfHayXmwoe95MfAWjnmu40Dmls/Pulg/+428fSb
         8wCh+u+99Nl7f60v6vI0P2wSYIThHfErEUA+l3JBh6KF7WGYH+VGXfjAe+uifuS4WZEg
         jT6A==
X-Forwarded-Encrypted: i=1; AL+hErEX8ROt9KW4/hdqsGoiU6cQN3VuTNM7n/KlqGUwoTH6vKbMOayBF/loZtT9Q7GyLcMqowc9g1CbrysTwYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhmz1KWw+iWc6NrS9/gom3lR/2TNQukM8O9QWd3ba1YqbACXIC
	AKJa+aJ6lgyB0q1gd/382YnGlXq3rQOAkl2XE+FSxMM/jdjymKayU+44i+1ovZoPIdQpuvdX36J
	gUY08nXixhN8zdv0qisJxGp5G03KXE3+nOwEjuO92YZ+bpj3LglyTrxGM9LNkBSh/aaA=
X-Gm-Gg: AZFdTZc/Q9kIB5Dqqc7W+Q0ftNxFnkUD4LMQw3awK8f620sZUEXlDRe64pkwL2Xi3kd
	7YYiqsINZB/h+D6fiKrzgsCywU3FtmPh1zoxwqgtCLYW4TXasg5lCZhPR7nyYU5FdI5YHyVxkCc
	Aldcs7Mllh6BYyR2NStkixaVgI8hmKhx51ZZ4iJIK/Fg796txYx7deczm0JehbSS6gmYJ5PgCUD
	HRk2rz1FNf2CgfdZFzD+WDI6sZPBqLV6vwqNdOgBdZ+qeNwYb8SWJcJVVRC0AiKHNJBUaAxsveg
	kHiZGUIN4vQ6rGFMpbG7YvPDAg3oLEZcLUJRgOVO1QoPjlJQcbXkfhptCZmd/bijtmx74y3cD8I
	SgPI4z43ivvn3eV4/1pCDLRBqqrEREA3cJEvXLJc/uW8o16fZJA9eBrXpZoNlCqLvX+SMs7yTdJ
	NH5lhSixFWG4yQCZ5WFI8=
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7415018b3a.35.1798092091924;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7414980b3a.35.1798092091382;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:23 +0530
Subject: [PATCH v4 23/25] drm/msm: Support KMS backends without a display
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-23-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=wbey5voIBOq28+scqWCpI6KI4y/6ihaGkxvxGvAqAtdtp84NOBJu6uoyJobQUHK/sl2Th4XcS
 7LuIOOMPn/BBfDY1trvcVfiawoSsf8wWYN4rMA3uKKpj8aFMZZ8AyH2
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3UExRLza5WUZ
 xgJPyizJ6kBEkY+9zxEZGXawJ5x+ZAhtY+gCQfLtZokPNIjbTfs9xnmVDuuMkizvYmfhWwp2eL5
 Mk+XM76XPzI4oosHotneAzbyWab1WDI=
X-Proofpoint-ORIG-GUID: X5eguZsSRB-VjWu5CTZuS0NnYd582A8f
X-Proofpoint-GUID: X5eguZsSRB-VjWu5CTZuS0NnYd582A8f
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb53c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwYgjVqSPVB6s
 m8Uym+Tn6nPnPBHaK0i8d8HQY7Zzk6RSqSoOIg0fPH/AF+bRdubpO+thZcwn3T0fA5v3FVzE2jt
 tecyVOerCIPdIa/897ppnrYxwegyp7p/FKxjxWEtPJYp8CwjTBlRbu2AgnDTI4XZBRUpbmKRiva
 CTEyBn25jCnhE5145UsaUBFxu6I32HwWPGr1vd9k4+pB/Z7BNaDCVh/hrtgMHza2kOEdErVAu1I
 Xyx7LFu/EC4C40vyOe66V1MrekSJNe1o8AiKOxwoiOOoPl1KJmmKr5FFmn3SiMhnpdKXJzPFi7J
 htx0ocYomQO4XOykGw/iygHlVoLTqNbY89wQqzF2awnad07Bolx+b1jwM0ALVnl2BGF4X2Juvi/
 8N5GcxfhJtJyxcmr0tyjx08w6X8rXtaUlkUNW82OKTc8F9/J/Hyrr10QjVFcsaVILxnwwoxBxNa
 wDJ+F/eGzEUm0/oE29A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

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

