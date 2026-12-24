Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112938;
	b=OWfu6y2YKqIWOpkAopeT1Y9PKgZtoGJAAYJdKue7GkFR8gBMHYHI5kblzFtXxHIx4XVE
	 COy/WVUL2n7rs3pz4h449XrFmEwSpcyvQLWUPEhHHl2XfszFDInGJzDUudMexqn+CMT22
	 841q51QM/8p5OEJIJvEMZearkmrC1d3Whm91yZ/cdMwsRIugOff9c2DXiqJUsCEFMaMis
	 jK0x6rdMjrEq96CJedlK20w5INUH0AU2TZD+Yn4l9+rP+Iuun3BWSA75yj+aaDZi3mUGw
	 H0A4LiCi+ESWwrxlA5QdHpHFCJvGXfLl487NrR687Toki7mB6JHJD8TilNHSmy7V2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=4rhkunUoLSTYNG4AqOtJld4rzNTWaUF+ITtZrXlYGuBIID6O7RhOPX/NbtIUDQaI5j5Q
	 Ug4lVDT0Kqod/Xu5+SPK6ruVldjxd1WKymPydp87Q3o69Ewe/bvfBZ/S6Z4+QU/JYFgvh
	 pARXhKVI0LvWDzhztGgPDwQNOcVcBRdkk1qobL5sGREphgW+gdI2pZg249Dwbs6AaVvTA
	 E8W1I90JPwJJWCfXncRg3pWc9dhiEA2W5+B46lh7KAHKYWyqm912S9+eDCgwDS/ao7V1K
	 UhBVQ5O0IGz9loJh4iX3s1JxDR0PiBZ3ngFu6gIKy6Oco7NIhMg5DaK7WgWN2/KJB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E0D606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E0D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJnVi1ie
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOB4YBI1024996
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w83j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9d455ee4so6143666eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112935; x=1798717735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=EJnVi1ieguxa0dfuefAYeSHUSQVySmQ4v8toSfsfEp1RzVdRYwUd6oWfw/fSWR68AM
         WBhjsvb4uO3k+sg3o/+OIfaChN7acyEFHGVHUgkb8zHZe+n3rozQkwG5VPGO0bHMN2rU
         I1H4vKLo1hv9HvLTp4I0VhIxE2uGu8bk3auPGU/MqVqm32dt6BJ0qJtYjbZjY5MwmowW
         T22RV+Fc3QbENKC8uhpK+6AIZLDMkr09YW9WQXoklYF5gYxVXfIcTR1GZY8OnxAdlAnz
         bxo4TttfZm4j7MOrQ7ddPzp/GAt7Eh/pNk5rR9ibwHFCR3gzHI5O1N9JeTmIE1i3Yq4D
         EeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112935; x=1798717735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=IglWPYs+8tFYY954VokzRsSqSheH8yKK9FisBYhR+cu41l7Q1wIPIC8G/HQ9PygZxz
         mxSm41HdXt71h7QLbN/TmaDdVswRlLPCjX70DO7r1XiyD8Ad8Y6tKNUnasC5Pl9qG6p0
         dmgByVrBpdjDG5r5twyz+rTqI+sBu1DEFHC6roSggdek67qKs5U1fSyNrDGlqfpm0ngE
         1BdyL0cqsRFRSgcNfX6Ns2EFiK3e/R5J2CSwbkjezxyGrkvjuSoSPAj1AAPd15tBeDT2
         vfj5UXBbxW7sTnRE5f8hkG9Wk02cj+CwsTShpLK1Nm0Sb/fdoSJ4IMQF9en2V/GuaM9B
         v2xw==
X-Forwarded-Encrypted: i=1; AL+hErH53h9uuu94HQFh4EFjm+HZgt5EcUG/x6ErQ3ePRe6L/qTkKcQApPCBl8lAblIe9gwToXZFlJP7kguDn/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKAo6Rf3IerSZ1lapESLzm1FM0lPwj2bbpFOEKBngNulSthIdu
	WwV/nMLGec2LABaUUqUqvOoCer6e7OVpdwqMzCKzq4PQaJMipl7hyB4PKX/38FgpRIq4zFyxj6D
	9fAMZTfRjvTLxoNR9d32JIwErU8FTCta0ziN+273Yob2lCBJ896bX0R6+ZiTi5l8CHQA=
X-Gm-Gg: AZFdTZedl1CBeOYwRaA2rH14HqU2p9gFogA6ubokt5D2kN4U8zcgH/DxmYyeN2sMQQp
	P2nGku1eE6aXH3NkqrY7YToFJX2jOtBb6vMxkq4Azd+pEWVp0YeOpnwhy91u/rVMWnAyiyJ3Ax9
	Y9rKKF2BqBVB56eM2SHMWz1eG9JpmuLNooWHuz1hI1RhEerwWwZLXOn40czNnr59/BXRneeUOWs
	QEZEepdMzyoMphfit4W1vwacD+jeqb3m72vj5zoWSooISvGpeIVr49UoXJ+SvLZDVvsOw/Ls5nA
	Z4ZV9D0VI9nCZAzhuI/HUCDHlmaLtTxz1mXvKr5E4NJOzuzLESEX3GOB5fiMP+ofudgL/G2NcXG
	bqPqRVviwhTNOZXXCZtMYFxjvR9na2/UHiSTXbPhYu5Tva3HF41s0P0HLmIqo6E2X0XLP1u38Lv
	U64rSX3E9fs9JqPfIPwBU=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867572eec.9.1798112935384;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-ORIG-GUID: EXceNH90axnFGb8qv6qfFdCQD-zLLPTH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX8IEpxDpNzPy4
 SuWQDoT72dprIS6UmA0iAuZBRJl0U7q2/LBHPM2LDZOA7b9qz9e4Nvf0I8BlFgolVxu20LOaPXT
 HErldsBn+xdoS+RtcI6C3JeL9oOU3Ro=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXyz7fJakHsXcm
 CH7zd+8dB4mhv+vV2xynJfpu9uf5jRac6rMHPDD7m5PGHAHLstizkcZMXqSTQ8/0V/Igj7thJfw
 HJkmMtCsCB38+8zvfIi9k9cyB901Ky1p96HOnW1loyz5ADcSd1hZqH1hSbVM65Rw2z4BEbwZ2Qa
 /eM9aUmHpqNFRe8LHJXzJfRvjEzjwYFao++0YTVS5w7NzZv6zy3ARK8V7t8CECu3jxSY95bOlw0
 nP0bCnh5Bg9u6cBDWMT3XUPiCVhaDO78Uzu+J5oaDBvGe/CjD23ivJm81Vg74nRHu3iFHd9nJZE
 UnKhehA3KWYzp6eNPjZlA+nZ9F/GbdxG6TMCc3XJuPRUCwqKR9o0yWocy/5OANy4R8uiEjgeGzD
 A5AQKXW8ImE6e5/4xm3WGAmE4jrujAAhYQBYBh8ASVyJP4OTjE+SfQCczpUUB3xTWvzSFBUKjI2
 PbImpVSN4irNI9za4gg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: EXceNH90axnFGb8qv6qfFdCQD-zLLPTH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

