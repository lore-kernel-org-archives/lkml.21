Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508107;
	b=kfMCrLYhYutMIov+cPrIzLhXWBO34v+HEgqNEhrp8aoBdOL6wEM+U9YXuNk+bES+w/Hk
	 zt52ig5vtzNGpbSDE62WacqLS9o6mrXuGhdsOfc1sGv0NQvsU++xNhWXGfaApTpYucy9g
	 8hIHLrd1JqXrBPv2D/75gys53LsrmXI4fzI46bOpQ9zd9lCxp1ncXiEmxY5pjJUnALN5c
	 zohbRNytoy5Cyx0wTjWJHhVhXOFnMvOTZbTTvRapb9DEhO48GO+LqkmGRfdboRnsvQ0WV
	 dzwRZlEA0tJbysIOCSulrECMwjfkaY8wsNM2ekfkojpGrfhluqh0XgOYLgGgv5o2BYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=YDdO2Z2hQ3LUFQnoUBcY3wNEU0CHgzm8j+RZ44p0BMM=;
	b=OUxjC10lx1rIkR1OgUKTfhx6ZOJDXRmHYJBf7INIcRDb4RTmRoUjxbkBCylunBYaX0Eb
	 UdQSNzEJqEaG/JReII6qK5+uj2pWoSW/EPH4wEsbXMAY/+cneZ8I28dk3cOCYVLhO2lur
	 TNpZq7JcIsyUuNCVEttjwcs4rVPC9NcWevx9ZqBmtalBYI4tjt0cHbhn6lMM6ZglEDwiy
	 uy/KEAQ4RtC03DzcmkYMyei5VKNbYZR9KSRBr8DB/6qu4ZEq/rCY73hx5Lj+KHZ7VLt5I
	 xoqZ3EPYbX89q+aZjEEWgFqZlJRnT+T34yJwOWKcY5ONSMRlqcCgCouJ7wf21BpqWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=P1m2FT2D;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779BA606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779BA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=P1m2FT2D
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BH82sAF1413414;
	Thu, 17 Dec 2026 11:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=YDdO2Z2hQ3LUFQnoUBcY3wN
	EU0CHgzm8j+RZ44p0BMM=; b=P1m2FT2DQ9lObDJT6rZF97kPSZD5414G2J6C06c
	taCeFj7HQIbGgjOH8M57Mz2Pnnni6PAZvViBJqmKz2t/Ve3jc9YgXELzxuk+m1xO
	dWsCMDs1jbWgqm3tZExpn0SlGvtfBDvTaTSKSp1wm9ZZGAli1FJ7+IuaZRuR+JJ/
	itp1JGd8cE+JMlTWhY9uy0kakn7LKNAti5N7DcsFJSewDyAcbUzVnUM0R5RV2mvz
	Omf1boC9yb1Oxj/7LVSbv7Wl1HY4pMW9piAETxfr5N/+JQ/FG5JQU6hfZd32VfsQ
	eRWxlmiGM7yNoiylqUgPI5pKwu8tvRa+hCdl1g47BAaqa7g==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ckpt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 17 Dec 2026 11:48:06 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 11:48:05 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v2 0/7] drm/imagination: Use arch-independent names for
 shared firmware defs
Date: Thu, 17 Dec 2026 13:47:49 +0200
Message-ID: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAOXLI2sC/6WOQQ6CMBBFr2K6dkwZQIIr72FY0HaA0UCbFoiGc
 HdbjSdw+fJf/v+bCOSZgrgcNuFp5cB2ioDHg9BDO/UEbCILlHjOUNbgPDkw5mFd8BqwrAow3jr
 wNLY88dSDt/1Cyev4SQHyTmFRV0qVeSdi7S+Irbfmy2FRd9Jz2knGwGG2/vX5tGbJ+2N+zUAC1
 kYbRSgLVFce+5n0SdtRNPu+vwHwwbNfAwEAAA==
X-Change-ID: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>,
        Alexandru Dadu <alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508085; l=2777;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=PDDGuca0nkPIX6N/VUHynlhjF2vd58KWO5IfYfomxz4=;
 b=umAQVqp+C8lNL6HPRhMWtMVC0K2BSbgWdvCULF1W+GrG3q6OeBG7lIxT2+UIkTf+jDELLNVSu
 gqAAxNs5by4D9yJX6q0UrD80lhlqyYw4CvEoOn0GWpLiLjd3ovuuhcs
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b23cbf6 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=2M2yq4f3RCkhfZztSsAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: QD5CCg-ahhg_hdqQW9GIFPb2IJqlVqX7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX4iqUIXpQx91W
 mzsY7ShXiiR7mG811EFQ4LjBWxTdCVTGn6TRPVE6dMnvLE8a4ut+2mnNMt56rRq30vOiRH1k+1M
 4ajHQnT4NqDEIxHH5w6yWTEQhZI3T2WbJGw+gCHWwBEBpYum8fmvRuV41CHvfz42SyfEOR1hBB3
 qQ6wKZCFUEpPDVFe726s+AcDjD4eK6Q+DbOX3hnUwP+q5n8ffifvRec28ud1dreJ8VOz1RjAUVa
 HkQmIdFDig2ye4Ldq+wBhNEJVQjd+BsNwxLBDjC63QPIsdI+Sw/u/nuUuvoWJGzmdnU5F8v6bSm
 ddTrtbY0H6DFg05OTCyW3ldsDrBblgqGys68SagGAzwAg/m9FhvQSblIMhFUWVDK0im1qDBIJYt
 3NmNI7678CIgOrkyEdIvdkJON3+1gNi5cBvR04b7a1m98IOKZZCHDd4hy9Q8bD2wwVySeFAJe9+
 3KpTFzQsbMY5rzxfdaw==
X-Proofpoint-ORIG-GUID: QD5CCg-ahhg_hdqQW9GIFPb2IJqlVqX7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9qeiRC9sN9Uc
 wQnvs4nVbFeFkNWEChaAsbm2OFJfOR+avpZmXUYKMD0tr/NUPEkXb97SQaJ0kVIjmrlnTOWW2ga
 6O5uiItXT8k5UVOaP6qfy0veW/7wtlQ=

This series renames the definitions shared across architectures to an
architecture-independent format. 

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v2:
- Rename pvr_rogue_defs.h to pvr_defs.h, use PVR_ prefixes for shared
  non-register hardware definitions, and remove unused definitions.
- Use PVR_ prefixes for firmware processor heap-size definitions,
  including the Rogue-only MIPS definitions for consistency.
- Link to v1: https://patch.msgid.link/20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com

---
Alessio Belle (4):
      drm/imagination: Make common firmware interface header arch-independent
      drm/imagination: Make reset framework header arch-independent
      drm/imagination: Make firmware logging interface header arch-independent
      drm/imagination: Drop remaining Rogue prefixes from firmware defines

Alexandru Dadu (1):
      drm/imagination: pvr_rogue_fwif_dev_info.h rename to be more generic

Matt Coster (2):
      drm/imagination: Move and rename non-register hardware defines
      drm/imagination: Rename FW processor heap size defines

 drivers/gpu/drm/imagination/pvr_ccb.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_context.c          |    4 +-
 drivers/gpu/drm/imagination/pvr_defs.h             |  108 ++
 drivers/gpu/drm/imagination/pvr_device_info.c      |    2 +-
 drivers/gpu/drm/imagination/pvr_drv.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_free_list.c        |   15 +-
 drivers/gpu/drm/imagination/pvr_fw.c               |   41 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |    7 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c          |   18 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |   10 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |   10 +-
 drivers/gpu/drm/imagination/pvr_fw_startstop.c     |    4 +-
 drivers/gpu/drm/imagination/pvr_fw_trace.c         |   28 +-
 .../{pvr_rogue_fwif_common.h => pvr_fwif_common.h} |    6 +-
 ...r_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h} |    6 +-
 ..._resetframework.h => pvr_fwif_resetframework.h} |   16 +-
 .../{pvr_rogue_fwif_sf.h => pvr_fwif_sf.h}         | 1618 ++++++++++----------
 drivers/gpu/drm/imagination/pvr_heap_config.h      |    2 +-
 drivers/gpu/drm/imagination/pvr_rogue_defs.h       |  161 --
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h       |    8 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c          |    8 +-
 21 files changed, 1017 insertions(+), 1063 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

