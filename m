Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858147;
	b=ouzr5+HrDb+K51nBLV64ZMMLwuG2YlQLSi7wBQkLeCxnKf8FdZUkjx68keZgqn44Pqh6
	 bkVUptfW1mdUw9Kr2IU6xrB/Nm3v9U0Dj8jJiFGFnFiB6OxBi4kSyWI9u+QeSB8lJeWxO
	 xSHf1pDpgiCXX8E4y8URlu1UTNLddbRwk+0pvYPtAxugDie9IACPlw3vScgRkuncsw8Ie
	 UV6nXIax+t3TxYk9L8uGHcIXYzGKi7s/HN5PTZ6dUEKBlSzQA3WjjoaP0mv+2AhcQPWHX
	 brcknPkmUY+Aazbbs1VcpqxDxhsYeyCg/UgRsYfV82sUql9+D+R3ffRV6cgOJE/EJtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=zc7fxluOaYFV7xWogaLtUm84x0R3Ct5bnb8ROOAt5tE=;
	b=ze+zbbLckYCNp7wcXTUCTmMoIPcwLqeH3W/oWPLGpQLzHFHZaqSvytq3VWGFEkVDxUuW
	 1Ku71lu1OdKaKhhUjEHoA8GuCLWu6s4e1f0lBHU9CkudVzgQOdBlAP81qyHPP1MUquo3s
	 Lv1cUKJ5hr3gST2Qa7dzTuETr1GFiNmAhlw/13o6ZJJUDdUBx1+vmYFhzOsZLf/l/CEHz
	 G7pDG8VC8V38S5wbpdD/TEuy+v+/UMl8yINRhr25JXWO3rbyh5v+sDzzxDCXH3BmN6Vmn
	 CthWG23Q/ejrAeAeeaT9i28JrPEg92wbGO4hBXmvw06UHmXZP5ye8TTZHdUuLTKz+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=T5Dd0gBr;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E11606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E11606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=T5Dd0gBr
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BLBfMj33831148;
	Mon, 21 Dec 2026 13:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=zc7fxluOaYFV7xWogaLtUm8
	4x0R3Ct5bnb8ROOAt5tE=; b=T5Dd0gBr/XXz2jtTU52e1r9G/2ugwYvCeXV32nh
	ZhD8SC1A7lGngPxqIwKiw4n1nqTayLnt5cK3m7m7eCPsEBQdnTjLvWoQxec7LduS
	+YAnXAVqS8J4L+aLgpn8Yn3RYM69rKMRmEXXb/yk+nXcrYkNXcjEmNLDIHnOLmtV
	3rDvyEcZkrAB7vsmK/kPvLe7X3slfKzOhsG4M2wFhfWnZoNPizzQqaSVRZHiHOw7
	YNsdpqaQG1/oRwbPI92XGQMxyX3lLDzyldcu/2cUfN+okjnJdhszoiWXiSwGJ+NS
	WRIvQtLh0k+njwPpS53Pl0xvvOh5AeDUz8SiUzPz8efME7Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whas9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 21 Dec 2026 13:02:00 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:01:58 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v10 0/4] drm/imagination: Clean up MIPS firmware interfaces
Date: Mon, 21 Dec 2026 15:01:35 +0200
Message-ID: <20261221-b4-simplify-mips-pte-defs-v10-0-7fd15127641c@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAC8jKWsC/43RyU7DMBAA0F+pcsbIM/HaE/+BOHiZtEakjeIQU
 VX9d5xyaFCQxXHs8ZvF1ybTmCg3+921GWlOOZ1PJQD+tGvC0Z0OxFIsBw1yVMBBMC9YTv3wkbo
 L69OQ2TARi9RlRugJOgVtBNGU98NIXfq6469vP3H+9O8UpgVcMo4pT+fxcq8+w5L3nzozMF6uX
 dTeK0OIL6k/TBSew7lvlkIzrijEGoWFIkLBMfDWCb+h2jWlalRbKGk0Nzoah0ZsKLGmbI0ShbJ
 KKi6AuODbruSDKlaNkoWK0odORysduA2l1lS1K1UoJUG2PlinIWwo/aAQqrvSyw8qboNQSPGPX
 Zk1ZWqUWahYRjOKO9nBhrIrCqFG2UKBFJKsiFzr37u63W7fZtcczC4DAAA=
X-Change-ID: 20261014-b4-simplify-mips-pte-defs-e2be1f613d14
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Paul Walmsley <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>
CC: <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>,
        <dri-devel@lists.freedesktop.org>,
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Brajesh Gupta <brajesh.gupta@imgtec.com>,
        "Matt
 Coster" <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858118; l=4186;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=et/mDiNhNr4IL1hD65wXrfteA1YQ9cOydhsNE1mfNHA=;
 b=bEO/rJTWkBY1pFe2rxYD0dgetslP6qEHcIQxBv/RfRDkw0fE/k9KK+JCMrKhLKw19c7oK3GzO
 B8xRQl9MtzkBywj0ZyCLX9r5OJBwolGx43qpvUeVWOy3wHq3eueByx1
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: Q6aKlbRyoZZbd3P2q6lkJl3Y4oGDnOAi
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b292348 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=_O3DOGVWAAAA:8 a=e5mUnYsNAAAA:8 a=Epjr2bh0dWxRFF0fu90A:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
 a=2TKV-7w1aU1AVAwN0oqT:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3y7Fq87RXe6W
 YqLN+0/OHZPmLNRCiZjry7LyzjijE136/ZR+cx6QeA7HWVF5lVY3zcE9nVkYT9gl3zY5aRUXuTQ
 K4XwLkSTcyH4DDrHctqpYiEzvBkpiAAUzth52Fqo649+vgyFiRBHYpLpLTfw/hD8uaVfJRhaufO
 TNa3Ps34c4TOh8wzVUcbnirVcFvCQzFCqU/Xr8YAiq30nbAbqFIJDN576fY6DTJXDAT56a9/pVq
 GzLwQxvgLL/ssYROQgJcKUV3VUdszlpLe+i7/r5m0P5XK2Y2pYOf8BPQla7K3JiZc3n1iDThHhR
 /l2Mw+qmz1GVFgGxsXuO3J5dK0mjx9uScXrXr4hhai47jnCGAtXD+6W39mnY7My2Ip2sy1Nq1jh
 Pf3Qe5fRZ/q69hYkde8eBrD4AfmRSDOV5OiPnk75m/JyqIZhJ2miOwSPQp6C9FTxxI64V4Rq7TV
 PuWGsOrh7CNxNjR+bbg==
X-Proofpoint-GUID: Q6aKlbRyoZZbd3P2q6lkJl3Y4oGDnOAi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/keaFQ07AIye
 zAc6ae1G6vFFrGHH+4YNonuDCx1+r144Bw9svOW8k4wWykLkejmBkFBZrR9fhx5oLt2IGpPc1iV
 Uvc8s+SxmEgboHq8MhRHMUvJoCwfLdo=

1. Limits access to the MIPS firmware interface, keeping its state
   within the relevant implementation.
2. Align MIPS firmware headers with the other processor headers and add
   "_fw_" component to the headers filename.
3. Improved logging in error paths.
4. Simplify MIPS PTE definitions.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v10:
- Add #include <linux/bitfield.h> to pvr_vm_mips.c
- Fix the removal of #include <linux/bitfield.h> from from pvr_fw_mips.c
- Link to v9: https://patch.msgid.link/20261221-b4-simplify-mips-pte-defs-v9-0-1545e94d077a@imgtec.com

Changes in v9:
- Remove #include <linux/bitfield.h> from pvr_fw_mips.c (by mistake, will be fixed in v10)
- Link to v8: https://patch.msgid.link/20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com

Changes in v8:
- Update with fixes reported by Sashiko.
- Link to v7: https://patch.msgid.link/20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com

Changes in v7:
- Update the pvr_vm_get_pt_phys_addrs() to use PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES.
- Remove include guards around the include of pvr_rogue_mips_internal.h.
- Added "Reviewed-by" tag.
- Link to v6: https://patch.msgid.link/20261109-b4-simplify-mips-pte-defs-v6-0-65153bc9a71c@imgtec.com

Changes in v6:
- Included linux/types.h in pvr_vm_mips.h (issue reported by Sashiko). 
- Link to v5: https://patch.msgid.link/20261102-b4-simplify-mips-pte-defs-v5-0-d5bcf7d95a1a@imgtec.com

Changes in v5:
- Update documentation for pvr_fw_device struct (pointed out by Sashiko).
- Link to v4: https://patch.msgid.link/20261029-b4-simplify-mips-pte-defs-v4-0-9656041e040b@imgtec.com

Changes in v4:
- Update the commit messages to better describe the changes.
- Link to v3: https://patch.msgid.link/20261026-b4-simplify-mips-pte-defs-v3-0-587087d8a284@imgtec.com

Changes in v3:
- Squash a commit that ads "_fw_" component to the MIPS firmware headers filename. 
- Link to v2: https://patch.msgid.link/20261022-b4-simplify-mips-pte-defs-v2-0-ee2402c03a4b@imgtec.com

Changes in v2:
- propagate the commit update to PVR_MIPSFW_TLB_GET_PA().
- removed the RISC-V group from the target group of this update.
- Link to v1: https://patch.msgid.link/20261014-b4-simplify-mips-pte-defs-v1-0-b4ad7bb68e22@imgtec.com

To: Alessio Belle <alessio.belle@imgtec.com>
To: Luigi Santivetti <luigi.santivetti@imgtec.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org
Cc: imagination@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org

---
Alessio Belle (2):
      drm/imagination: Limit access to the MIPS firmware interface
      drm/imagination: Make the MIPS firmware headers arch-independent

Matt Coster (2):
      drm/imagination: Improve some logging in error paths
      drm/imagination: Simplify MIPS PTE definitions

 drivers/gpu/drm/imagination/pvr_fw.c               |   6 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |  11 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |  80 +++--
 drivers/gpu/drm/imagination/pvr_fw_mips.h          |  49 ---
 drivers/gpu/drm/imagination/pvr_fw_mips_internal.h | 305 +++++++++++++++++++
 .../drm/imagination/pvr_fw_mips_internal_check.h   |  35 +++
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |   1 -
 drivers/gpu/drm/imagination/pvr_rogue_mips.h       | 335 ---------------------
 drivers/gpu/drm/imagination/pvr_rogue_mips_check.h |  35 ---
 drivers/gpu/drm/imagination/pvr_vm_mips.c          | 164 +++++++---
 drivers/gpu/drm/imagination/pvr_vm_mips.h          |   4 +
 11 files changed, 520 insertions(+), 505 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261014-b4-simplify-mips-pte-defs-e2be1f613d14

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

