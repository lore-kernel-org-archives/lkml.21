Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112929;
	b=BgOn87ulutZgwiEjNU+7wqyOFR4hZwJYU9VkQ++sPhxNsEKYH5W4nHRqkj0+CUlOGuJk
	 F+4/EJz4csSyCy8iRqgrtFX1/r95c2LgV5bIObAip12MgcxCn2tji2vevVnuWgfb1AtWj
	 ay4ZGK3OWcz+YHPR84R3AjeIqAuhvaba3qeSdjzO6LwdSzdl2K0PUmUKeSwWsLKephAfw
	 0wrVWqY8VmzuPr8gOYUwN3yF4JwIXukWWT6rT31XA6ox0tGh1OigNMypA8DB14cXv+7dD
	 FC59oZ2ZZs2nsGg05TOwlvePoinV9ARKVZz6l/2Xs34GREGezC0DkeV9aJsk5ZRhdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
	b=qf7E5AysvL4f1E4Uo7Z+9vM0bENvU2fpEBctlYhNI1ma47UAn/24fMSIGZK+ud+BlAfB
	 pYa9wxTHtlCaIfa9yyg7ggomiFkTVY0OjZvPlmFk2nIaDGNKHxbtA7FBBCmKN1jLwyi/p
	 btPeHwJlpN/SZasr+NNsBsWveL0v9mWz36aFQ3Se1LFeKOREyMC6PI+r+KiS/qzF8gETd
	 MnmThCCiu6RjrksfqqQiFWoV9WnDxGWkvXTD+kdzIKmx2wsDlu++YOBn35ZH7qeOHdEo5
	 wEPnMoQKQ68p74DWk4guenr2lEoNXwwtcMsza8aukhMryQdmo52ggPDwGVUwL5Iz92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F36606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F36606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93KcD3249760
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=; b=juTLNxDk7BoD6L0j
	180dumI+ae297X8nvjZydtwFEHklcIVMepkjnSmHowQdxyWC8Fh9YSDnwCoVkrnl
	sUIWDwEARXzFPtqss1K0gGVd7lnFLWV5cuWO3iYIiPR5QS9PfdF/YvwxHyuhOTym
	4eE/aMqMpDsLY5iRsOp6X8BcW3H1OrxQ4LVxvnEkN2RGRT8lMo3voVjJX4NwJghL
	3fm26LlXh6otIAhRIQ1gO22Urirl+7qBPaPhBn0rnEufIW6l0pFLnX+RkQ/wArW8
	lyU8eAtn70v4C/PJEwCqsO1VYLbJq8uTVmzJitP1vg7+eVPOzMvxt0dGnuo9xg52
	c5IlDA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bv57x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso3811163eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112926; x=1798717726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=W7e+G3J9E7Pr6S8zu89PKLhE7O3Nbhsc/XkFrtr4yhH8zW4Vzl1CuizqPP+nqFJ2E0
         C0LP1ZypKMjVh+qBSJJODTK8wmtGyuFvpUti0hbfD8LCpa0mpJDhXdgGPTPHf8MgUXCQ
         kFLFTfS9GLflwVoFUhvlLN1fAwxaBN5JTDUKXFGf6SnGpKWmtZv5AR62D02Zd7iW5yZk
         mRuA32rb+YWU8hjtkr4ZuZzrGMdD79ecFceghQ5tGuWi96CqfIZNFqPOchJf2Xr2oiLt
         pYBNFCkJ4ZOOHZfQESqcfeJeFQx+3HIen28R9+A755T8SJDtLUpKoWL508Jl8SvRizFw
         P0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112926; x=1798717726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=FRyBwKhwVPpdpVStbjsqlJO3lvnsZ0OmDNIdCM1Scq2Bt9m9KBdglVpb0ei/fNyRIZ
         VWa+zT/fAE1siPQ3dzNOcnspVOxbBQaObdW4MqnbARdi/ndHQJ0s9MQvaRFs/ixEc15/
         NjGLfkoP4kV+slX965X8gHbv6RK3o8Bd9gATF0+Tc3JnhYrOhqloj/yXqss76ugdAlmt
         amLEJWtDxbpxdth+flOF5mTB/KRWEEbYf63v17znp+0c8hiKjhPk+AWAXloC9OWzBegi
         ZHzWaiqFC5TRAdjjWZMrYkVrF4y6ugCrsSjDn7UXRiZosSugpLprf0SSSsR8rZ+DCRxC
         QUdQ==
X-Forwarded-Encrypted: i=1; AL+hErFpBO1A9dSDuzPp18K7paKo4hll45e/7ZR59DLI9j8dJ635gylghFFI58haJRQJYt/TUsINuYWAOXKrj6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7bCZUy0RAX08c/pOIrB+YMJWaDmAgQHO2rEZwJ+jCw4crjHQ9
	qkg++LC+foO9T9ZoZPDf44uvRKVzo1qqRdAiDfxw1hvTM3Cc+UP4MmuYmMmDb89u3Hqtq8hkgis
	L3J7jL4Mkn8Qyo5amwvU6dNojipyicSGed0onjg1D9MAoFrVfUAmy1ZORVfm1PC7I3Ls=
X-Gm-Gg: AZFdTZezIbNIsR4vhj+vf5WUKuBdetW2zb96cBXGNbeAgFnFBYq+U2h0gBsjiwTl37V
	M4nXHDSSejfoliH3/mY61JNiwKlML7FqtSut14ohp8FvrQV9XI5GU5UcOmqfrKzCTTnhi1x5YWB
	fR8/5pTDJ3B9yfaZN3t7Q2yhtfCOD4ZR6MVRmwvnGSETYA/KIX6YYQGTsq79jW2yi5GyK8w2Zvd
	Du9WduYQD7WpMXR9p+d3N0fO0EmiI5jT8oMNVh4bfWNUkkrj4saKhMXioKZkeQQ06sVMoOKftEP
	6/w4a23KK/oGaOPHHjIdJTX99ua+CXGsU6rJbBLOfFRm3LjPudDA3587+oN5Jf+nYM7QZycIFly
	pucFjPpoCiByUoo8EkCwTm6CD0ZIfjX0k+S0PBD50wZZ2H1ACYY6n0dxnR5GyP4uQYnKbmuS0zC
	l9J8XlBaAPLiYlqhEHE3Y=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311654eec.18.1798112925932;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311616eec.18.1798112925422;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:39 +0530
Subject: [PATCH v9 2/4] iommu: Use resource_size_t for reserved region
 length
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
Message-Id: <20261224-add_iommu_ranges-v9-2-9bf2b7ef71c7@oss.qualcomm.com>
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
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=7421;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Etx/tU+Qfrd/oRuTTvGdclBbAwDIFBpNXd2VhJch4LY=;
 b=BRBbQq4dvP4ITYLR4uttV8VoU/WmlIyxzzILRF8uIVSrJDRdVhU0GYZpfv5Wvz+O4wKyq3v3n
 GReELNaWZb/Bqc4jSb3Trh3ft+RuOpRr4BorB/HhcxizGkCTb1siVvs
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-ORIG-GUID: lGWcXr5fVgiuHQMqxW_y8GxIDG9NW0Am
X-Proofpoint-GUID: lGWcXr5fVgiuHQMqxW_y8GxIDG9NW0Am
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX4ivnHbOgXGrh
 5X5c5p/oJEyH1DKai/OpGKSLKfpHT/NObwgEVv5khOkHTz9qtuwvWkjPGTxhXveolqBugyt4oRp
 kGivd+4vly5B+hjc11BtmL9GQ6nsMn4=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d069e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OYu7oO-Aqzh5uGTkRJkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX8/heen9OKORl
 BS53zjgJTMc2kSoLCVzIGEwCY/JiaqMC0JFQWacwEzXEg2xP5DamojrDXChU0UCBo98odvpZnry
 fTEXgNS/U+TmJ+1oCuT57Rnj5Z2rBz1zeCq3kiuXZOswAO2C2oqxvySb1WW0Rgn//3QItj66LF7
 zBxQnaG3dEqPEu+0kWpzFPu4CmpY4g/2+bo1L7RGRSx/RscA4bU/0Zs2IQfSd2EDEguui8c8xHS
 P4kahK/R8to6ifihk0hlK3R7QGWC+61wS/B6wmSP2HZegGYa3g6mt4Ec/5x3YuLPo+89jsEHwa4
 QSDiGpsYU38j4hBSZvUyttiEKkw7ee7voJXk3bSMT7Pu1qaMeSjO878at40uGPlHEQG/i5nm4eN
 nvFvTTrkedH8VwuuMJNnJZFNgnqZFxtlAArlaJwY5YzE+2SzopUBihJJu5hxUKjBJMbEXx52qo2
 yRvh+Q0yxmgEPsats5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

On 32-bit systems with LPAE, physical addresses are 64-bit. A reserved
region can be larger than 4GiB, but its length is stored as size_t,
which is only 32-bit there. The length gets truncated.
Use resource_size_t for the length so it matches the width of
phys_addr_t and holds the full size of the region.

Fixes: 2b20cbba3390 ("iommu: iommu_alloc_resv_region")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/d223ee9f-b262-408a-a201-8b16d310bbe0@oss.qualcomm.com
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/amd/iommu.c       | 2 +-
 drivers/iommu/intel/iommu.c     | 2 +-
 drivers/iommu/iommu.c           | 2 +-
 drivers/iommu/of_iommu.c        | 4 ++--
 drivers/iommu/virtio-iommu.c    | 2 +-
 drivers/of/address.c            | 2 +-
 drivers/vfio/vfio_iommu_type1.c | 2 +-
 include/linux/iommu.h           | 4 ++--
 include/linux/of_address.h      | 2 +-
 9 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b5632e82f8e3ad904b15f0fcaf92a..3c49f5020e76ac410fffbe398070c85c7334a24b 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3202,7 +3202,7 @@ static void amd_iommu_get_resv_regions(struct device *dev,
 
 	list_for_each_entry(entry, &pci_seg->unity_map, list) {
 		int type, prot = 0;
-		size_t length;
+		resource_size_t length;
 
 		if (devid < entry->devid_start || devid > entry->devid_end)
 			continue;
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad363b786855137ba86f08c6846948c8..ad52260361c5cbad6ee9f48238cff383b8dd310e 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3565,7 +3565,7 @@ static void intel_iommu_get_resv_regions(struct device *device,
 			struct device *type_dev = device;
 			struct iommu_resv_region *resv;
 			enum iommu_resv_type type;
-			size_t length;
+			resource_size_t length;
 
 			if (i_dev != device &&
 			    !is_downstream_to_pci_bridge(device, i_dev)) {
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ad84d450eb926ba41e23ecd95d28c887cd535cf1..51c346b7c71728e85473da11b776b2e02dec234f 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3087,7 +3087,7 @@ void iommu_put_resv_regions(struct device *dev, struct list_head *list)
 EXPORT_SYMBOL(iommu_put_resv_regions);
 
 struct iommu_resv_region *iommu_alloc_resv_region(phys_addr_t start,
-						  size_t length, int prot,
+						  resource_size_t length, int prot,
 						  enum iommu_resv_type type,
 						  gfp_t gfp)
 {
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index a18bb60f6f3dfdba853b6e16dd2a8616f6a731c7..5c266511db78910d6fd221af5437cecff4931c22 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -170,7 +170,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 static enum iommu_resv_type __maybe_unused
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
-			   phys_addr_t start, size_t length)
+			   phys_addr_t start, resource_size_t length)
 {
 	phys_addr_t end = start + length - 1;
 
@@ -246,7 +246,7 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 				struct iommu_resv_region *region;
 				enum iommu_resv_type type;
 				phys_addr_t iova;
-				size_t length;
+				resource_size_t length;
 
 				if (of_dma_is_coherent(dev->of_node))
 					prot |= IOMMU_CACHE;
diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index ec30e02048a58215881457944d7b17dbe2caae3f..3956f2cd15e863a45634756a32f66d3a84cd6884 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -483,7 +483,7 @@ static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
 			       struct virtio_iommu_probe_resv_mem *mem,
 			       size_t len)
 {
-	size_t size;
+	resource_size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
diff --git a/drivers/of/address.c b/drivers/of/address.c
index f6aceaea4a48609b69bc9c4e1f7d49440aacd71b..1716c784d2b5a5e641e5f78b80670800c92c2a03 100644
--- a/drivers/of/address.c
+++ b/drivers/of/address.c
@@ -655,7 +655,7 @@ EXPORT_SYMBOL(of_translate_dma_address);
  * Returns a pointer to the cell immediately following the translated DMA region.
  */
 const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *prop,
-				      phys_addr_t *start, size_t *length)
+				      phys_addr_t *start, resource_size_t *length)
 {
 	struct device_node *parent __free(device_node) = __of_get_dma_parent(dev);
 	u64 address, size;
diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 7723682c9b8995feedd88c6d31ecf349286cf355..26dd8226edc3d107ef6c6f943471163c1b3ba78f 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -164,7 +164,7 @@ vfio_iommu_find_iommu_group(struct vfio_iommu *iommu,
  */
 
 static struct vfio_dma *vfio_find_dma(struct vfio_iommu *iommu,
-				      dma_addr_t start, size_t size)
+				      dma_addr_t start, resource_size_t size)
 {
 	struct rb_node *node = iommu->dma_list.rb_node;
 
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a3651419679316c5a20cdf049efeaba..1d8f9381a358ec2309503bfe2866f08a1f236b2b 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -306,7 +306,7 @@ enum iommu_resv_type {
 struct iommu_resv_region {
 	struct list_head	list;
 	phys_addr_t		start;
-	size_t			length;
+	resource_size_t		length;
 	int			prot;
 	enum iommu_resv_type	type;
 	void (*free)(struct device *dev, struct iommu_resv_region *region);
@@ -968,7 +968,7 @@ extern void iommu_set_default_passthrough(bool cmd_line);
 extern void iommu_set_default_translated(bool cmd_line);
 extern bool iommu_default_passthrough(void);
 extern struct iommu_resv_region *
-iommu_alloc_resv_region(phys_addr_t start, size_t length, int prot,
+iommu_alloc_resv_region(phys_addr_t start, resource_size_t length, int prot,
 			enum iommu_resv_type type, gfp_t gfp);
 extern int iommu_get_group_resv_regions(struct iommu_group *group,
 					struct list_head *head);
diff --git a/include/linux/of_address.h b/include/linux/of_address.h
index 0cff9036539168b0cf2826ee34417738a4836ace..ae6d96c8c110adad966f2c1bad2cbefaf55e5c57 100644
--- a/include/linux/of_address.h
+++ b/include/linux/of_address.h
@@ -56,7 +56,7 @@ static inline int of_range_count(const struct of_range_parser *parser)
 extern u64 of_translate_dma_address(struct device_node *dev,
 				    const __be32 *in_addr);
 extern const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *addr,
-					     phys_addr_t *start, size_t *length);
+					     phys_addr_t *start, resource_size_t *length);
 
 #ifdef CONFIG_OF_ADDRESS
 extern u64 of_translate_address(struct device_node *np, const __be32 *addr);

-- 
2.34.1

