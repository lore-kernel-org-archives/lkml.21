Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593240;
	b=swH0hJzNOBdjc6D4RDzyv0eNO68itX0fbDEakg4aHB0PGqq6xY4R+KbskkteAsArTi9w
	 gCeLU01MR8VrbmmGynFlBlRnaWZWjUA92V39w12vdUNUDa+/71aBfAE0Fs/EaN4sg4H1o
	 4xG4ak0YqOOS1okA6u/glonPBSW5+zzHkpbKXyMtb1V1dXgQFOk1S8Vcbj3/Yw/2YVShS
	 n/uxvIsr0JJ/Sz5NaSC+HcrfdbWNQukyC1jTXDjavuzTuWfoqtvLlVVsCSD3F+M272WmA
	 5r9O2N6Aoq9LiTT3jygJm912Sa9a+MEAbzO/xwdY8yJn5e1+st0uIvI1bgkiPySsO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iHUWjmV4SrUzHCBzzvBYIgvNFjEH3i7ldVnCIK+wSxc=;
	b=lYaf/cbO4LJbmg5R3hRxF9kczY8V7AwR/+XNt1wb/f5fzeSgiGSlyU26otm6MEh7lYP5
	 OA2rlOpm9W8WIewVx4ao/T6q0epgXoBNl6XLweB0bN5/wTf3YmL6GWaTY8Jc3kLkwx8ol
	 7ArHHko8VTiYSVG4oLWfoDUM9pArSJM6Y8lgbo3ZYINMh4/9lMkCSYTP7+8pBwhmOKLfH
	 AH0XtJqIOa4XBvZ6TfP/zqJ47OrtOTugYuCuaS8xlJssjcFLPogRAda7/Id+jZBQ5hM7d
	 7EKUfybxVTutYJeI/feGqsJzQhrvxIJcM8b6hZ0dAtXXMbWDmdlKMrQwRQ7PyWfUF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHkzTf4a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qi8wTLgN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0F6606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0F6606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHkzTf4a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qi8wTLgN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6OM479389
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iHUWjmV4SrUzHCBzzvBYIgvNFjEH3i7ldVnCIK+wSxc=; b=FHkzTf4aIvu3mVNP
	xF3qFA3xkbiJi6eDIVhcNn4M8PEfrZE/3fzzTrcaIUjROIL0R4140DxVXhMsJr0o
	KQGfYMUIA79ohEOShYGc2Yhw+pNCfB+VKaZ40+rJkcBcoUnqL4hXkcI+wtpktvp4
	vlzwu8TYRr57XrZ/uoUQIf6qqybi2OYgf6iUlCoK9XKKsVVKC5ddVEuAC8Wd/zX5
	YysnUasrdJO141nTA1jk9ze1n+MDnBFvkJxXVj7n6kwz9tsffw+XK47OJl+N9Pyl
	24/joZ738As0tb+wAqX9u+2hntgv00wD4RTYgjN/0B3tnvhfr3isx5sUPBnLCGC2
	g1To0Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbdja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so407555185a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593238; x=1798198038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHUWjmV4SrUzHCBzzvBYIgvNFjEH3i7ldVnCIK+wSxc=;
        b=Qi8wTLgND83FyewUHg6npv/PyoJoBWUZTqemaU1rZbIZiHh8h32D1NvGoB4w6nR+Rn
         mJYj+oQbh43hAYeLeGldgGyhRSfMM1cHICp+VZZKw6v6CE4osjDGji87vQ5WD37DnzJM
         d1+o7nnInQD90Mi6v5Sz38VZvbTHgthFpbzu/YPSSr2IoWYg1NVzkJ0hX435mNjKpBdK
         7B5aCvYiH//ESuZckuKYcPXPJOqRtNoxUbbq7lvBiM3SoY/vaU1cCGKh1lY3PftPROtm
         an3Slvmws7VcgbwjuvPKJBuBt8m7ZAXwf5nCmwhkny6zriKx4hPCYct1wI1SFuCSzMee
         E9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593238; x=1798198038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHUWjmV4SrUzHCBzzvBYIgvNFjEH3i7ldVnCIK+wSxc=;
        b=sWikIZqVCXv2xrmvDTK33d6KJIj6FfuaKME/4eqkDo2mOQltUfaL+rJn9AZFntunWL
         vrYqOLiWA/JUZjLfk46Ckwi++jy1bIalI7/oPDuhV3lb/jt/niWkhcvzSHXWqFbHNu0z
         EQ7PT6l3JbTFnVJWK7bmHuu6GBzDImjyoiTXKhi55I/sZE9TT6KvlFTMOCDF8rVnUScB
         c23qdV/fsT6fvyj4kepdDq98Xxg8WqcaF/2kRp3rD7gOLivKo7bAHnQWyu4BH7GSlpDa
         LCOBZoUBWYTtGrd1OkDJCeNE4Hyao/tsRjG1p7J2UXv/ttv8xO7RPKr5ReN+1Kk922qP
         F43g==
X-Forwarded-Encrypted: i=1; AL+hErE3u970LClORQ7MF0V4JUSi0kc/eKRa/swfnPZKOAsVZ5G3L6r54Gzp7v15ruGwnajbVlH6Y3Yvre8xy/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKHbUSPwt+UzepcH1BQ47C3dRz0m7KuES2SgR+HiDdYz7ipZaK
	J9xomIxwOQChXgR0JIILwInZ05qhbwRMJC3zmUetJBXqchryuyXsMsHowYR5VG6Rfv/k/gnSbhd
	uR/WMCkCpeYYuLWmz8hP2iVTdgyKHU5tnOekHWOJm3+tAM1+e/6c73BFf/1v1lbmVNAg=
X-Gm-Gg: AZFdTZeR9X0WMxF2339qf1xuUGJnJrhA/Y9bBBThR/eN6XzFQtJYB7xWavskl8aG+NL
	8gtrg9VX3lXgLB4pkjSI30uboY5iYqHMDkEOWHB06wtJqYLk/bPaJP5BMhLBrnWUCx379JR7GtD
	+FLy5VO62ivTX3gJlvKc5M+KkDD7yynBM6fdBZD4+mM3TO8zON69577PfeaDeoM7l2aPWWslRC1
	v5wowpfNWhlrhcVaLK+Qw9NW6J6SpXn9VxExfdPzQpkU0ENFjQKYhyDPKAWdi9CWif0VFGJSZdj
	06qvoLNKNXEl+cK4lEEEPe26ELDcEvpteLNUt23i+/gXRf4EMk2GWsRwQOtwP5YnGNltbYjBx6G
	3Er7ssBLvjYic01vn/UZMoAK+lMlLOQn/FjQdfLgNo8igdU5SwBwqX0K7qYy6wkW9TPZpiQi2Du
	LgDDobqKUlLFcRg4uYYAZCTK20w3bPk/NB4s+r+OmD1ReCElGGE+C7S0pxc32pbbt8OZhYqCRn
X-Received: by 2002:a05:620a:2992:b0:94b:a2e:7d6f with SMTP id af79cd13be357-9504d8f85d8mr371453285a.13.1797593237717;
        Fri, 18 Dec 2026 03:27:17 -0800 (PST)
X-Received: by 2002:a05:620a:2992:b0:94b:a2e:7d6f with SMTP id af79cd13be357-9504d8f85d8mr371450585a.13.1797593237182;
        Fri, 18 Dec 2026 03:27:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:49 +0200
Subject: [PATCH 08/11] media: iris: boot the firmware without TrustZone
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
Message-Id: <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13184;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KxeW1SBaOYtEgnmbb49XS2pCCJzSM9N6TJSLYRC+Mzk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aqRJMuh6A+c+axN2E9s9dt3a6ovHj+xMRkDZtrAo0tT
 sI8QemdjMYsDIxcDLJiiiw+BS1TYzYlh33YMbUeZhArE8gUBi5OAZhIBhf7/4hewy7fLYEigR0X
 b2/M2BW6/M7yTFmOLPG2JUd+OE49n/LG8/Gt1kPqIpZHfvJWFDp+mxq9/MfEC//u9D3ZGcElJ/h
 YSaC9wvOo6pdPXhumf5oR+uxO59VbLmZ613bEq/skpH/aGnnmQsj6111ntjg2ZdtHpBunRKw2vp
 RpqlMVsKz+6qdz63VWLpZU283MfPz2nt/uqy6E5ytYJqXu/hR/QO76JOcLLv+rAnfr67rGJm9c/
 YG3UiOAw1zbPfDBRK6QEhEZ1ejlxeX1XTVtxiuKwz3/SCq9mBtYfFSjU4dH9fpekdNljILahUWO
 K/M3KyddKK0/zsvNIRC7S5LpreGd5VGcCQ91Dh7JnvcQAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXzFHI2AFtbqGx
 rwEp/1OEsTO7FSanTssEAR+nRdzSPh6gsjCEnSw//wi7XOggBWktJtTR2PoU3XSubA2BtbVTxjt
 a4Vm6P8k0crDDQi9hgQl/gypEtbHgLpNrhLuYXYOhWMdz0LcLmRetjd+trrZaIc8f1A0Cs9uRef
 AZoSuvIoh4JNfXbPiOHurOZ+kkUbMjtWVvfamL6YcLdorxYMF6MLqJvUNTRuBqpZe8T1+LO2eyy
 EZ2lhOXz7VHK+cniGfOQinnsmbnqNT7Q7tvMXzcZK8s8BSyRsuxsUJSgg6Uo0WxiPS62PHYqS4T
 CUtPrwe6CWry0qawoZcooWe1+VFxx1KCxCYPQCYNsAjEtlP71dhJO2JK32q9O6fDH2G7jCd9BFq
 TmCkxHN7ErRDagjsPL0H9m2jMzw1WmT3ySRvbx9JNBeIUtL/OR5fCbQxZ2EPjxsQ+Z1ljuu9TxF
 snuo9NfQe0lTDWiW+lQ==
X-Proofpoint-ORIG-GUID: _Lu7cPWDz8uCYLqJ7EnvF2PajWwozY5o
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251896 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oKIF_PAjT7jQtki0vdYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/X1FQd3M/i5H
 bLMZ2e0eoiiLVCxhjxMBI4SyEd4tFliSS4IU7WZz62Rfg5WODQUl25SbNNPUA5/VvzkEjlRaPgR
 s6b6mH4JF+bBXqJAAJFDE4vFHX/zK64=
X-Proofpoint-GUID: _Lu7cPWDz8uCYLqJ7EnvF2PajWwozY5o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
authenticate and start the video firmware: there is no PAS service for
it, and the DT describes the firmware's own IOMMU stream in a
"video-firmware" child node instead. Iris always loads the firmware
through PAS, so on these boards the firmware never starts. The Venus
driver handles them by loading the image itself, mapping it into an
IOMMU domain of its own and releasing the firmware CPU from reset.

Do the same in Iris when the "video-firmware" node is present. Bringing
the CPU out of reset depends on the wrapper register layout, so it is a
VPU op, implemented for the AR50 cores only for now.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h       |   6 +
 drivers/media/platform/qcom/iris/iris_firmware.c   | 153 ++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_firmware.h   |   2 +
 drivers/media/platform/qcom/iris/iris_probe.c      |  10 +-
 drivers/media/platform/qcom/iris/iris_vpu_ar50.c   |  34 +++++
 drivers/media/platform/qcom/iris/iris_vpu_common.h |   2 +
 6 files changed, 203 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 0eda0cfa2e5c..8549d287bc76 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -82,6 +82,9 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @fw_dev: device of the "video-firmware" node, set when the firmware is booted without TrustZone
+ * @fw_iommu_domain: IOMMU domain the firmware runs in without TrustZone
+ * @fw_mapped_size: size of the firmware region mapped into @fw_iommu_domain
  * @needs_seqchange_event: the firmware must be asked for the sufficient sequence change event
  */
 
@@ -130,6 +133,9 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	struct device				*fw_dev;
+	struct iommu_domain			*fw_iommu_domain;
+	size_t					fw_mapped_size;
 	bool					needs_seqchange_event;
 };
 
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 16e19c65c7ba..69c26c37c91e 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -5,14 +5,19 @@
 
 #include <linux/firmware.h>
 #include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/iommu.h>
 #include <linux/of_address.h>
+#include <linux/of_device.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
 #include <linux/soc/qcom/mdt_loader.h>
 
 #include "iris_core.h"
 #include "iris_firmware.h"
+#include "iris_vpu_common.h"
 
 #define IRIS_PAS_ID				9
+#define IRIS_FW_START_ADDR			0x0
 
 /* Detect Gen2 firmware by scanning the blob for:
  *   QC_IMAGE_VERSION_STRING=<version>
@@ -208,8 +213,12 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
+	if (core->fw_dev)
+		ret = qcom_mdt_load_no_init(dev, firmware, fw_name, mem_virt,
+					    mem_phys, res_size, NULL);
+	else
+		ret = qcom_mdt_load(dev, firmware, fw_name, IRIS_PAS_ID,
+				    mem_virt, mem_phys, res_size, NULL);
 
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
@@ -221,6 +230,47 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 	return ret;
 }
 
+static int iris_fw_boot_no_tz(struct iris_core *core)
+{
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(core->dev->of_node, 0, &res);
+	if (ret)
+		return ret;
+
+	ret = iommu_map(core->fw_iommu_domain, IRIS_FW_START_ADDR, res.start,
+			resource_size(&res), IOMMU_READ | IOMMU_WRITE | IOMMU_PRIV,
+			GFP_KERNEL);
+	if (ret) {
+		dev_err(core->dev, "could not map the firmware region: %d\n", ret);
+		return ret;
+	}
+
+	core->fw_mapped_size = resource_size(&res);
+	vpu_ops->start_cpu_no_tz(core, core->fw_mapped_size);
+
+	return 0;
+}
+
+static void iris_fw_shutdown_no_tz(struct iris_core *core)
+{
+	size_t unmapped;
+
+	core->iris_platform_data->vpu_ops->stop_cpu_no_tz(core);
+
+	if (!core->fw_mapped_size)
+		return;
+
+	unmapped = iommu_unmap(core->fw_iommu_domain, IRIS_FW_START_ADDR,
+			       core->fw_mapped_size);
+	if (unmapped != core->fw_mapped_size)
+		dev_err(core->dev, "failed to unmap the firmware region\n");
+	else
+		core->fw_mapped_size = 0;
+}
+
 int iris_fw_load(struct iris_core *core)
 {
 	const struct tz_cp_config *cp_config;
@@ -232,6 +282,9 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
+	if (core->fw_dev)
+		return iris_fw_boot_no_tz(core);
+
 	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
@@ -256,10 +309,104 @@ int iris_fw_load(struct iris_core *core)
 
 int iris_fw_unload(struct iris_core *core)
 {
+	if (core->fw_dev) {
+		iris_fw_shutdown_no_tz(core);
+		return 0;
+	}
+
 	return qcom_pas_shutdown(IRIS_PAS_ID);
 }
 
 int iris_set_hw_state(struct iris_core *core, bool resume)
 {
-	return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
+
+	if (!core->fw_dev)
+		return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
+
+	if (resume)
+		vpu_ops->start_cpu_no_tz(core, core->fw_mapped_size);
+	else
+		vpu_ops->stop_cpu_no_tz(core);
+
+	return 0;
+}
+
+int iris_fw_init(struct iris_core *core)
+{
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
+	struct platform_device_info info = { };
+	struct iommu_domain *domain;
+	struct platform_device *pdev;
+	struct device_node *np;
+	int ret;
+
+	np = of_get_child_by_name(core->dev->of_node, "video-firmware");
+	if (!np)
+		return 0;
+
+	if (!vpu_ops->start_cpu_no_tz || !vpu_ops->stop_cpu_no_tz) {
+		dev_err(core->dev, "booting the firmware without TrustZone is not supported\n");
+		ret = -EOPNOTSUPP;
+		goto err_put_node;
+	}
+
+	info.fwnode = of_fwnode_handle(np);
+	info.parent = core->dev;
+	info.name = np->name;
+	info.dma_mask = DMA_BIT_MASK(32);
+
+	pdev = platform_device_register_full(&info);
+	if (IS_ERR(pdev)) {
+		ret = PTR_ERR(pdev);
+		goto err_put_node;
+	}
+
+	pdev->dev.of_node = np;
+
+	ret = of_dma_configure(&pdev->dev, np, true);
+	if (ret) {
+		dev_err(core->dev, "failed to configure the firmware device: %d\n", ret);
+		goto err_unregister;
+	}
+
+	domain = iommu_paging_domain_alloc(&pdev->dev);
+	if (IS_ERR(domain)) {
+		ret = PTR_ERR(domain);
+		dev_err(core->dev, "failed to allocate the firmware IOMMU domain: %d\n", ret);
+		goto err_unregister;
+	}
+
+	ret = iommu_attach_device(domain, &pdev->dev);
+	if (ret) {
+		dev_err(core->dev, "failed to attach the firmware device: %d\n", ret);
+		goto err_free_domain;
+	}
+
+	core->fw_dev = &pdev->dev;
+	core->fw_iommu_domain = domain;
+	of_node_put(np);
+
+	return 0;
+
+err_free_domain:
+	iommu_domain_free(domain);
+err_unregister:
+	platform_device_unregister(pdev);
+err_put_node:
+	of_node_put(np);
+
+	return ret;
+}
+
+void iris_fw_deinit(struct iris_core *core)
+{
+	if (!core->fw_dev)
+		return;
+
+	iommu_detach_device(core->fw_iommu_domain, core->fw_dev);
+	iommu_domain_free(core->fw_iommu_domain);
+	platform_device_unregister(to_platform_device(core->fw_dev));
+	core->fw_iommu_domain = NULL;
+	core->fw_dev = NULL;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.h b/drivers/media/platform/qcom/iris/iris_firmware.h
index e833ecd34887..adde46109966 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.h
+++ b/drivers/media/platform/qcom/iris/iris_firmware.h
@@ -11,5 +11,7 @@ struct iris_core;
 int iris_fw_load(struct iris_core *core);
 int iris_fw_unload(struct iris_core *core);
 int iris_set_hw_state(struct iris_core *core, bool resume);
+int iris_fw_init(struct iris_core *core);
+void iris_fw_deinit(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 0ac61f7deca8..e0c54590456e 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -14,6 +14,7 @@
 
 #include "iris_core.h"
 #include "iris_ctrls.h"
+#include "iris_firmware.h"
 #include "iris_vidc.h"
 
 static int iris_init_icc(struct iris_core *core)
@@ -261,6 +262,7 @@ static void iris_remove(struct platform_device *pdev)
 	v4l2_device_unregister(&core->v4l2_dev);
 
 	iris_unreserve_iova_region(core->dev, core->iova_state);
+	iris_fw_deinit(core);
 
 	mutex_destroy(&core->lock);
 }
@@ -324,10 +326,14 @@ static int iris_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = iris_fw_init(core);
+	if (ret)
+		return ret;
+
 	ret = iris_reserve_iova_region(dev, &core->iova_state, IRIS_NP_RESERVE_IOVA_START,
 				       IRIS_NP_RESERVE_IOVA_SIZE);
 	if (ret)
-		return ret;
+		goto err_fw_deinit;
 
 	ret = v4l2_device_register(dev, &core->v4l2_dev);
 	if (ret)
@@ -368,6 +374,8 @@ static int iris_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&core->v4l2_dev);
 err_unresv_iova_region:
 	iris_unreserve_iova_region(dev, core->iova_state);
+err_fw_deinit:
+	iris_fw_deinit(core);
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
index 301cc6b8a02a..adc843fb5e8b 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_ar50.c
@@ -37,6 +37,17 @@
 #define WRAPPER_INTR_MASK_A2HWD_BMSK		BIT(4)
 #define WRAPPER_INTR_CLEAR_AR50			0xe0014
 
+#define WRAPPER_CPA_START_ADDR_AR50		0xe1020
+#define WRAPPER_CPA_END_ADDR_AR50		0xe1024
+#define WRAPPER_FW_START_ADDR_AR50		0xe1028
+#define WRAPPER_FW_END_ADDR_AR50		0xe102c
+#define WRAPPER_NONPIX_START_ADDR_AR50		0xe1030
+#define WRAPPER_NONPIX_END_ADDR_AR50		0xe1034
+#define WRAPPER_CPU_CLOCK_CONFIG_AR50		0xe2000
+#define WRAPPER_CPU_CGC_DIS_AR50		0xe2010
+#define WRAPPER_A9SS_SW_RESET_AR50		0xe3000
+#define WRAPPER_A9SS_SW_RESET_BIT		BIT(4)
+
 #define WRAPPER_CPU_AXI_HALT_AR50		0xe2008
 #define WRAPPER_CPU_AXI_HALT			BIT(16)
 #define WRAPPER_CPU_AXI_HALT_STATUS_AR50	0xe200c
@@ -260,6 +271,27 @@ static int iris_vpu_ar50_set_hwmode(struct iris_core *core)
 	return dev_pm_genpd_set_hwmode(core->pmdomain_tbl->pd_devs[IRIS_HW_POWER_DOMAIN], true);
 }
 
+static void iris_vpu_ar50_start_cpu_no_tz(struct iris_core *core, size_t fw_size)
+{
+	writel(0, core->reg_base + WRAPPER_FW_START_ADDR_AR50);
+	writel(fw_size, core->reg_base + WRAPPER_FW_END_ADDR_AR50);
+	writel(0, core->reg_base + WRAPPER_CPA_START_ADDR_AR50);
+	writel(fw_size, core->reg_base + WRAPPER_CPA_END_ADDR_AR50);
+	writel(fw_size, core->reg_base + WRAPPER_NONPIX_START_ADDR_AR50);
+	writel(fw_size, core->reg_base + WRAPPER_NONPIX_END_ADDR_AR50);
+
+	writel(0, core->reg_base + WRAPPER_CPU_CGC_DIS_AR50);
+	writel(0, core->reg_base + WRAPPER_CPU_CLOCK_CONFIG_AR50);
+
+	writel(0, core->reg_base + WRAPPER_A9SS_SW_RESET_AR50);
+}
+
+static void iris_vpu_ar50_stop_cpu_no_tz(struct iris_core *core)
+{
+	writel(readl(core->reg_base + WRAPPER_A9SS_SW_RESET_AR50) | WRAPPER_A9SS_SW_RESET_BIT,
+	       core->reg_base + WRAPPER_A9SS_SW_RESET_AR50);
+}
+
 const struct vpu_ops iris_vpu_ar50_ops = {
 	.power_off_hw = iris_vpu_ar50_power_off_hw,
 	.power_on_hw = iris_vpu_ar50_power_on_hw,
@@ -273,4 +305,6 @@ const struct vpu_ops iris_vpu_ar50_ops = {
 	.raise_interrupt = iris_vpu_ar50_raise_interrupt,
 	.clear_interrupt = iris_vpu_ar50_clear_interrupt,
 	.prepare_pc = iris_vpu_ar50_prepare_pc,
+	.start_cpu_no_tz = iris_vpu_ar50_start_cpu_no_tz,
+	.stop_cpu_no_tz = iris_vpu_ar50_stop_cpu_no_tz,
 };
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
index 0e5acc3e189d..601f8dabc9d6 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
@@ -31,6 +31,8 @@ struct vpu_ops {
 	void (*raise_interrupt)(struct iris_core *core);
 	void (*clear_interrupt)(struct iris_core *core);
 	int (*prepare_pc)(struct iris_core *core);
+	void (*start_cpu_no_tz)(struct iris_core *core, size_t fw_size);
+	void (*stop_cpu_no_tz)(struct iris_core *core);
 };
 
 int iris_vpu_boot_firmware(struct iris_core *core);

-- 
2.47.3

