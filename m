Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902470;
	b=qXOGWGc7mkGPJ+9bmF8OEdCNY5kjpGCE2xSucQNlySPNGnqP5hZvx4ouMwbQXTpPmUZE
	 gv2f2Ky4tyZBENH7eXHPV8hMpldchUuQiMwuC6PKBPCYtVAAegK0Rx47SXYpES29/NqAQ
	 9/R3CJfILtjjWbGDKs5FFa4YmL8BdmgC/KF2OXHp6X91QWij5QhfQ5EpIH6u+tzBmLu43
	 yi3u3cGHsMSwfnKIgznhj0PhrJvlg/b+2gGDJ+4fdQHsEvcErWyP+ySPQD+edQ20kb4cA
	 2U3d1MwPNbUG9GoLeFgtCat6SStFoju4mkZpC4wth0pgQkFfJOdUBHbkWGZCYcxU25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
	b=p+wAayK5PAXWqkQ+21qFUT/RLT1vtHc7R1Yl8oR2gUA5MsaxAEFopbWAY7RWljQUWCGo
	 21UQYE9wntXBtNydldpDGWp7pq4OyPaxw+4vcEunrazpfLrX/3Pq1Osvr+jNPbEtvkTZD
	 fLpCTjbirHbjDCwPxKa854SKlbVD7wB6OVdihYNVIY3OLd7T05vXoURK+fPnCXMBw5J8d
	 SiIHSs4d6JIljTG5PGrvgbAL+get2CemZmyygPnjskuV1IiF1Gena8SAYPff/S++bE+Am
	 icOePIk4/sjCk1rzOK0c+28D5z9WpNQ2MpWmYn9RoUGFHvXzfj4CJQc6GgRkbnBknHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F419B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F419B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J0jF3177826
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhA
	vx115dNo=; b=WygcGSpCfzzOflma+n2jtWTWoF7k3YB9hyjKf+SfQzkDtZQUeMc
	r+qWM03FCyQZ6jSpm85TY112/M3MaQkhpfA8eGf6aThuLgrDoC7De66znNyMqYic
	vyCJhRxX9RKkcDbCkia6sy/avlin5jjhYZ/alwRhj32+NKn1POnIS2XsbS8PavyI
	rtLR1sgmcc7ZNfVORPRvYIpUJVCRHZ46DO3w6u+HxuP0MNH9IJDMGi119nHqeilQ
	lVZA9nwpKxyB1ZY7eqnQUr115eT8gBqVie5bIIrmI9yNiHw0+JaayCjIFvE3iY31
	kNzxNvuE1R+NfsdjSrrZEzVlK79id+i9geA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gwq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso21929665ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902468; x=1797507268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=Won6K+17/wYXjp6toinBcI4Q3ztx3Lnp4yAgbFy4Cl03thq1I5q/SiyIbGJDpAjzxf
         J6WZs2La4Ffh+9YJPl4c5i5o4Cskqm9AfZ+rXWRqPL8v6uSjhvAM1o53sq3fgefh1V7o
         k1ZDe09h7qi/KNA84WHo9Dsr/c+qsyiRAVAU88nlOgPgT8Kqxm6bz+oISywoBB+oE19e
         SIB+eae5UEv62Hwb+B40Cumcxjsd7Tt/R5YsJzAC1ZhVE5Q/vz4ZUXLzmKSyxM9bZJgg
         YELN8H3ZvtkUsQCV0DT99gPnp00mJi3+5Gb34u/o86s6CkGrCbtpYydP4H7MKhc4oCPE
         xzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902468; x=1797507268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=gHrkhYk2tJ1cNRz4cz9iF00veAHvM2wFTEdRpAsWCac7S6FlqsMtPwjAJXBhWbu0AE
         8wm0P7nPk88v/5eXDMS1oa1/GucuVU/ncnIhiH18jVTe4pSIBOt+aAyTbKbj4MSgJE1g
         cl1XTfhOJ7Z/DSLpYiWeUojNhdghWCYkN25v+hpHWwI8IKGMJNRA0l4MgP+gTMGDWJtm
         J2FS00YAAMkOPFlHGKMJ2LN1fcqxuqz2IRsc23v1KUrcYyCj+yewumW33kCH5x2fqM6k
         0kQIXfU8WwlmvWipIUoXakXg7q1hff1c3chbxuWjRKSITz4LJIqaPQXiSkVQSFdK9eev
         n7zw==
X-Forwarded-Encrypted: i=1; AL+hErGGpAHm9apH22GqazqLWsm1rw7CpUdbBy4fygJMmaP6EYT83AQzHEzsF6M5qmnxzGHMdnycyCByKRcs2UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFip340AmIS5vVZiL+b8K/8gTbRi9/D8fE/mZOTsQrLoECU3WjB
	eY3fp1wYgKpgKxXpRmvo5MO0QngAxFd6sOqwcZfjVqgF0jyo6u5AGPNzHV69c8cQQ0Ejg1aFoxe
	iKRdLVP/kuJrw0gMgtF2xlHcvW4KVM2vHENQXowCCMga4D9chzKjPhKWZC0r2x5F6x1k=
X-Gm-Gg: AZFdTZcMLyZ21wPVYPy8KR3N2DK6/FW/w47bPfUDhpqbjPv/Zcv0TaoX0AC1DkvZ3dh
	w7Y21Y26LeFbWhdaPnnU3nFlsgg2IbNxdlkZBZLDpblrcHoPTTLlpT7ADSlulH/2ziMzfN5q4CB
	08QOezPeRunB9+2eTaJi7ozz1tgAuQgwCD6zqv6fC2NrdGaIOii6fFeygpUZbcXUErvdX/H+3Zr
	TseWvArlOU54hjwNBlPIqPDrBwuqP1flJcNuTo+FA2OV7ndl6L7vS9tKuN6/DXtWiBHVhmn5viJ
	6XZX4d6Bd1c7h2siq56hd/uSKh3MsSw+7j7Q1k4QOwiFxVO4w4B4LMV3xXXwrenrGGrFZ2Evvos
	4urJW5JPoG0t2T1SaaLSzYbxSKlpLJs8y2YcMb1V7aSjBBuGJPTyxXfq6O6E3yToeBU9QyqKq1S
	a2HCwX5w==
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945755ad.58.1796902468407;
        Thu, 10 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945545ad.58.1796902467912;
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 0/4] arm_mpam: Add MPAM-Fb support over SCMI
Date: Thu, 10 Dec 2026 19:34:15 +0800
Message-ID: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8e45 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8rNOQlbNFFdjXNNfj68A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: JOXCUdSEtBB00UC3Y7gVOVf5vmfQy5vP
X-Proofpoint-ORIG-GUID: JOXCUdSEtBB00UC3Y7gVOVf5vmfQy5vP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXx1XUMQfx6zzy
 rxRhBRwwFE39cUTnrqD7K9E2wtOWhraC1V+iAZzqiz+QC8p4T9QP9rc96ytHHHX+fPVEoNgWi/q
 /gpQmqb0pUINPt5q8xRF3+6TE37PPIl+jRns7gi76r2KXpphMYPvRZ9+O2cMrSVmv1NAQ7TkmFL
 xC31s8lPPO0xTPE2xhKgDDehnnWL2K4O58iLEtQRHbRxLr51JrUeNKf8BLj+/hbBIjHn3oCmhKj
 oUfLBpTZV9xyFs99Dovu1dOERYbePb1Jxhlphu8i7XlakVRQW8ha+sAywiaa1AtwIbCknX/A8Az
 BzOytUH25ilbxZomy5dq2wjAVRI9WLgIELoV8OkAm572DMe4E0qqfHHA+UkOScdijSzLaCPUwWE
 qpvHqqxeHWj96qX4JcdyebEME9uCTdK203EreZpfUWkMG8VJUgjpEBhH3YDkGIC/EXvkmGCYdF8
 IFADC2NK5XcqLLMjllQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX1yaAe8w6gLcv
 ihOq0xGULbUvOWLmbs0K+9EnK8Z6FyPGFj7u1EiaKf3w9Rl3j66GWp7OI+/njBMJ6dPDG+JwUPB
 mIxyxlVElHAMe9QPcYvMGOLSSVoZWXQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) lets the OS access
the registers of MPAM Memory System Components (MSCs) through firmware.

The MPAM driver already supports MPAM-Fb MSCs described by ACPI, using
a PCC channel as the transport. On DeviceTree systems the firmware
implements the profile as SCMI protocol 0x1a instead. This series adds
support for that transport:

 - Patches 1-2 describe the SCMI MPAM protocol node, and add an
   'arm,mpam-fb' property to the MSC binding, referencing that node and
   giving the MSC identifier used by the firmware. An MSC is described
   by either 'reg' or 'arm,mpam-fb'.

 - Patch 3 adds the SCMI MPAM protocol, with the MPAM_MSC_READ and
   MPAM_MSC_WRITE commands.

 - Patch 4 adds an SCMI driver for the protocol to the MPAM driver, and
   routes the register accesses of MSCs with an 'arm,mpam-fb' property
   through it. The PCC path is unchanged.

Patches 2 and 4 are based on the MPAM DeviceTree support series, which is
not merged yet, so this is sent as an RFC:

  https://lore.kernel.org/all/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Patches 1 and 3 do not depend on it. The series is based on v7.4-rc6.

Huang Yiwei (3):
  dt-bindings: firmware: arm,scmi: Add MPAM protocol
  dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
  arm_mpam: Add MPAM-Fb over SCMI transport

James Morse (1):
  firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb

 .../devicetree/bindings/arm/arm,mpam-msc.yaml |  30 ++++
 .../bindings/firmware/arm,scmi.yaml           |  12 ++
 drivers/firmware/arm_scmi/Makefile            |   2 +-
 drivers/firmware/arm_scmi/driver.c            |   2 +
 drivers/firmware/arm_scmi/mpam.c              | 157 ++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h         |   1 +
 drivers/resctrl/mpam_devices.c                |  39 ++++-
 drivers/resctrl/mpam_fb.c                     | 145 +++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  23 +++
 include/linux/arm_mpam.h                      |   1 +
 include/linux/scmi_protocol.h                 |  16 ++
 11 files changed, 413 insertions(+), 15 deletions(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: dea7c3ecb6d7a73f606d340e5f9bbaf45bfb9351
prerequisite-patch-id: a1a862d0dba54bfee9960ee48525f09a1e0df036
prerequisite-patch-id: 648c6fa3bc170270daeb71d793ce761ea2645c33
prerequisite-patch-id: 0851f9cf75c8f7c84bc8150105bc885b46d8a8cb
prerequisite-patch-id: c530298351990d54fba91f4a9ae82f998b2a1754
prerequisite-patch-id: 5a7e0ca6c37c76920991e96d56cf71dba57c9765
prerequisite-patch-id: be39bbbdd2063621cb0fb2d8fda832974617394d
-- 
2.43.0

