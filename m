Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944712;
	b=j4GA6d5BCm5fJS+vm0xpHqk/ti1Wj3fCHbqJ/zT03+NHrfdk8yVVD+4qbi+YjvMdujUq
	 dXUF6qNqweRTZFCx0KXWywqjOYH7kdiI+aG/hXOO/Hz4hhLgT2XUvbqHY3W5n8Kd+GnUF
	 YiZqtGLEVCR5z+WdjOMSa5MkExjK2DhD23NK3Da8CMxbGYcYsHhMLpS43EkWYWUEZsZbx
	 AtdW6O2G/3dgC8PC7Hn3WPO/TPOzbeSzcjlj5ircc6lYVyJhs9vIbxuCZDtF6mRZYwJeu
	 I4bgeLiIWQzzUuXVCZMufoFHfU3X3dhWrJkkCjAZLzuKB9d8Pg/tvPl8JaEnDBA1tsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID;
	bh=NolJs4AMG4qzOiF5uqnTrZfwXSFlP3fBfNBRWlw+QJ4=;
	b=paXN0kUKwJUEaP6IcSDtdbgjasPTFTzrfIbmCF4vschLAbcUdblUoipkYbnqGYHeCZ8b
	 dGuERRwHx8JJdEtmZwU33wO/9cPKYa1aA20tdDAPYwlh/GFktIJX52vT8rfEaDNkX8XHV
	 DsX0rPraf+Ex28HuA9wZPtZIXO3AZCquG/VT7A70PzFIk2dOANV5DBbo+cYWrs6z2lSGl
	 arUUR78ZCQxzeVtse8lvTg3df4y0qp1hOcadi5YuMzdxtOmbsGm5wfOFmQwAVlPND0F7b
	 L7cqRwp3w2ClKxaYiLIb9hxIJRhkBTXoWHE1mgtfAmz4RRy62Q2j6/NIfS3G4Tsa1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=GMja79F3;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919FB606A686
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=GMja79F3
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BMCeo7u2542816;
	Tue, 22 Dec 2026 13:04:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=NolJs4AMG4qzOiF5uqnTrZf
	wXSFlP3fBfNBRWlw+QJ4=; b=GMja79F3BAQD1YXKVGZDHUbtitK9XSsxhHEbuBd
	0oYBwO4CofZM1dBGkxx1UevKe2GK+FimW/MX/XkmIMYqvrNB3OnTehLwTlu8n3PM
	6sxmlpV42uijizFRvDXZBwnl421uUhMs+pIFRj0UM/gKbBqurEO2xWLTbmvqrQ0+
	wIOs6Sy7C45IiHDfdVrLDATzqyTuD/+6edaRR8aruMsF4gVBnzx/FWBLfG8f91VR
	TzcZM1d1/TKfHc+zq6a4v3xAZPfyZnA/T3oPxuYaCee3WsN1Yf34d4yS6Oeydvh0
	8OiOomy0SxocxbSitFTKZjKkoxGwPPTpoN1hWS8lcbMwf4w==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw129nj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 13:04:50 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:47 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v4 0/7] drm/imagination: Use arch-independent names for
 shared firmware defs
Date: Tue, 22 Dec 2026 15:04:35 +0200
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAGR1KmsC/6XOQWrDMBAF0KsErTtFGss26ir3CFlYo7GjFltGc
 kxC8N0rtQQSukuXn/n8NzeROHpO4mN3E5FXn3yYctBvO0GnbhoYvMtZoMRGoTQwR57Bua8wp0i
 AdavBxTBD5LHzk58GiGE4c+n1/sIJqt6iNq21ddWLPHs/5NXD8Tens/1kWopTGieflhCvPz+tq
 vT+wa8KJKBx5Cyj1Gj3fhwWpncKoyj+ig+Cal8QMAtaERpZk2tr+iNUDwLiC0KVBdsg9w1J0zX
 uSdi27Rss0P85xwEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=3132;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=HkZG3U2UR8WaIyg5qqjHI/SVROP+htdtfySixlvQjH8=;
 b=nzeB3z3PT7hmlF5I0sutRmYkoEFa93Yw7fu0Wx1w3xpsvHGFUiAYr1y+fajWuBgQdOqV87o7l
 YAEtz4IwiY7AS1yMdqNFXXBNKOs85CM7T1TDNZ42ETeB+xdKYsidUmy
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXy/dwIlab4oF3
 vr3kk7U6wdJY+UREAaKDAVqrDcrePHB9++aLqWT+Z92n7pR9kNyFp+bcVNQiRy1DG5d87+PcQjv
 fdlrvVEyKj8Ka2ZRx1SNOPaM6rcuYGzohjAzU13BawHf9iUqHYXdSzYFtfEjdOXroGExLEQbnal
 004aGFKUFUIJ7rNxugl7n2nBVUd77MoeEbrUOe+V/YG4jV0NmyMwcfLdSewahn+EnCEjDkwqeDo
 qFpsJlHoafClflzXfq5dAFM12ETXyc/nSDiumaxS6UdOSR8ajVFRTa5cNCFrv6nto9t60QxHF6O
 oTmwt5xbzp6zYeLX8n21gxqtNxn8b2dYqaHJkvRE14dFxlkRP1JQuUSCaFK4/mTTJWtPEd3QqLG
 8lKKDONZo/NRNf1chMrmFHPnsXSevvWGFOXDNjVXv6WDrng6MfXkEEgPfeo6vA3Of4QYjPFKkB5
 9PBrsg9lMlyRiqyYKNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX0d34MA9MsdHU
 HhBfsf5BCq6bix1Bp/596gF6Hx8KY+b2iAkP+NA2GdOubW3yoUYA/ayPwmPtqvM79vt5p6RURJq
 Gny6lYJ+fQkb1PYMapjcVD8egMRlUvA=
X-Proofpoint-GUID: 2iAlIw1V_gMMzHkYVavYmx-BzR7h8znV
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a7572 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=d-XdRG6Zd7GS9apYwHEA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: 2iAlIw1V_gMMzHkYVavYmx-BzR7h8znV

This series renames the definitions shared across architectures to an
architecture-independent format. 

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v4:
- Rebase onto latest drm-misc-next
- Link to v3: https://patch.msgid.link/20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com

Changes in v3:
- Fix some Sashiko remarks.
- Link to v2: https://patch.msgid.link/20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com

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
 drivers/gpu/drm/imagination/pvr_defs.h             |  102 ++
 drivers/gpu/drm/imagination/pvr_device_info.c      |    2 +-
 drivers/gpu/drm/imagination/pvr_drv.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_free_list.c        |   15 +-
 drivers/gpu/drm/imagination/pvr_fw.c               |   42 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |    7 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c          |   12 +-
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
 21 files changed, 1005 insertions(+), 1064 deletions(-)
---
base-commit: a5986f1885c3c30d2b923ed20bc0def730b0c4e4
change-id: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

