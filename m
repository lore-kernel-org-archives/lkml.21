Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622087;
	b=3lViaFp90x+Jck9Ba3r3vF2pUt3dVnSre276I3i5NrA3P77oeVVlAR6DZCvp/4nMwHKl
	 IWz819VHwo5tBEnRKphjEGf6DCXWKO0RKGRVnjyW2+xHBtHQPkhb/XLTXw+560PiDX730
	 XZTa2XnJ035oiZ78Edu4LfcfsaMEmavymGRQ1LVepHPOgMDueVtdV3Ntxq+3i9FWZMdsN
	 v+1J5UTmV5XzERDhBbou0X6KSn126+HViTqcR+trds49nrJsUmJaZFpx1x7zr3xc9Y3L8
	 G+bPQVI3pEhgSe1lrO1G7BasH+eK1aMmwzAboTaAJmdafkWerUt9sSrlr9gkmWxy/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xGI25kqfFFPO+mqfsuh8UP8VAtp8IxTM6YZlXKZCLYc=;
	b=cQbI20g3AlYRvpBzjXU+Q6gv5i38sGVKYJkoxdMOJFwNVN2GL1HgPKNwPQmmohUcWb1l
	 KunM4xDxISXmlQVFEzulfh7r/KiiU4BftO6vwBPQLR/ia4T99x9kGJ595Pkb8wCRXFW3T
	 TVeUKoOCqZ55nveMRk9q3+893RSPwXWYZRqiAmuBA7kGdh0KoXV9WkCfKic+ypMsAzvPM
	 g9kuesiw2ngJxTjo1BKPd+kiMgnJICdaX/AuN1CUdKQnzjSkLUxa1LVf3/RPRxhbsvWnb
	 sOMlza85LktLpXErie1XptnIPehVeQfBPb4yU2wkGvuFAXlDllXlSI7wEMO2N6dcqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qWu+vW7l;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7C5606A31F;
	Wed, 30 Dec 2026 09:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qWu+vW7l
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU712XI1792610;
	Wed, 30 Dec 2026 09:14:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=xGI25kqfFFPO+mqfsuh8UP8VAtp8IxTM6YZlXKZCL
	Yc=; b=qWu+vW7liK87Cl1xEE6IGzzWHWTFQWXQIqCxlltiuVlwzMWx2h/wi/MYa
	PpPR7AZOSb2fUf98xCtYnxqZQhbPLu+yFwWUiLE/NzVJEJr42HzcC34I4WoPQ6I1
	JQC6mbeiXq23rmzouOtRmwWa3Ay38mm5DmMA1iFiiozWRRbOAnRmNoXDbVUFunT/
	Ztem8TS7fpG6/hTDM4P3IqFmUcHAmr9XTV91oJIOlOEVkZHNjpj5sQL4xCXBGwqC
	9flZuVjCxJciYp05GFymftfMByjDFzBIZPrHacX4qotuGQgObMhOCNt1BVVhl6es
	txqw2CqbONmXdUBj9lJ2dym3WsqIQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hwd19-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YRfc1414441;
	Wed, 30 Dec 2026 09:14:24 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jvg5cjf3b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:24 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9EMRx28639792
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:23 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A60E558067;
	Wed, 30 Dec 2026 09:14:22 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0A9525804B;
	Wed, 30 Dec 2026 09:14:17 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:16 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 0/5] powerpc/perf: Add DTS-based PMU infrastructure
Date: Wed, 30 Dec 2026 14:44:08 +0530
Message-ID: <20261230091413.516195-1-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX4iYy9hYXBt/M
 Wkd/qu6jE+37IDSFqQC9dE/2uuiQpDGtJv1g2NSY1+VPDRuKJsXenaWUboWoDhVO5wmrO0rpSY5
 m9qrCOHFuoviHdz5RavdnmRe63Z7zYQ=
X-Proofpoint-GUID: FonOhZKIr6MMhCNY7vbrnryRCKczz7-r
X-Proofpoint-ORIG-GUID: fOESOka_0DKbyCGOn-UaGj5OgUmYsF9B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX0+Cmr7ucBuuZ
 +FKNkfLI1rLUehyNNRKBHaH1dZJHt/gkrk3z0NXYuVC2dfKT2woeqeVGprg0DTmTdJcmvMyv8TN
 9mH84j1JTvvj0iQdsB63e0+zN6Ylt6HO5zJWC6CdbR+RQA1GnMblHdoKn9tmGpSmXa+QmBuHHE9
 71/ZtJ93R7s8R9VfVPBdIdBaNDHvuHdfiHjeqCxRVGMqqSc3Tcn1YD5sml0Eww72i+P9Wso5QCL
 9I+IjKnZ/jb4uS5WSA5ujf3cvFDqzTch/PEHBhxdzvoEBzHwgWTw5Ipl6tM/xVk+Cj/iyRbRtQN
 qtIWwbF7gBRU89ouePPJntYpzUXl4bo9m/+71WxdR8qubveIzxzyyhCFCbUA7p1AvUGdoOYoBV9
 fEgNOrgcChzKT0NBlV8XMTVEQYncX8a0N3Rja2er7t8upLtnhFsxTCTs6eUoIFpcHyVqyEU9yUe
 X/7lyc4mJC8Kunv94sw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b34cb71 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=NEAV23lmAAAA:8 a=zdwraMBJb8hbjSDUOdkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300033

PowerPC provides a Performance Monitoring Unit (PMU) infrastructure
for processor-level performance monitoring and profiling. The PMU
consists of Performance Monitor Counters (PMCs) and Monitor Mode
Control Registers (MMCRs), which control event selection, sampling,
thresholds and other monitoring parameters.

Currently, PMU hardware descriptions, event encodings, register
mappings and scheduling constraints are largely maintained through
architecture-specific kernel code. This makes it difficult to
accommodate differences between Power processor generations and
introduce support for new PMU configurations without modifying
the kernel.

This patch series introduces a Device Tree-based PMU infrastructure
for PowerPC. It moves PMU hardware descriptions, event encoding
formats, register mappings and scheduling constraints into the
device tree, allowing the kernel to discover and configure the PMU
dynamically.

The device tree describes PMU hardware capabilities, including
programmable counters, control registers, event encoding fields
and scheduling constraints. Firmware such as OPAL/skiboot can
provide this information to the kernel, allowing PMU descriptions
to evolve independently of the kernel implementation.

The Power10 PMU configuration used in the example provides the 
following hardware components:

- 6 Performance Monitor Counters (PMC1-PMC6).
  - PMC1-PMC4 are programmable counters.
  - PMC5 and PMC6 are restricted to specific events, such as
    instructions and cycles.
- 5 Monitor Mode Control Registers:
  - MMCR0: Primary PMU control.
  - MMCR1: Event selection and configuration.
  - MMCR2: Extended event configuration.
  - MMCR3: Additional event source selection.
  - MMCRA: Sampling and marking control.

The device tree describes how event codes are divided into fields
and mapped to specific MMCR registers. It also provides the
information required to calculate destination bit positions for
per-counter fields.

The DTS-based infrastructure supports the following functionality:

Device Tree Binding and Description:
- Introduces a binding for the IBM Power PMU.
- Defines PMU properties, programmable counter configuration
  and control register mappings.
- Describes event encoding fields and their corresponding
  MMCR register mappings.
- Defines event descriptions and PMU scheduling constraints.
- Includes a Power10 example demonstrating the PMU description.

PMU Registration and Event Discovery:
- Introduces a DTS-based PMU driver.
- Discovers PMU information from the device tree.
- Parses programmable counter configuration and control
  register definitions.
- Extracts event definitions, supporting both 32-bit and
  64-bit event codes.
- Dynamically creates sysfs event attributes and exposes
  the discovered events through the perf subsystem.

MMCR Computation:
- Implements DTS-based MMCR computation using event encoding
  information obtained from the device tree.
- Extracts event fields and maps them to the appropriate
  control register positions.
- Handles programmable counter assignment and MMCR0
  configuration.
- Supports per-counter field placement based on the
  device tree description.
- Enables BHRB when requested.

Event Constraints:
- Parses PMU scheduling constraints from the device tree.
- Handles counter restrictions, including events restricted
  to specific PMCs.
- Supports sampling and threshold-related constraints.
- Handles cache, EBB, BHRB, L1 qualifier and radix scope
  constraints.
- Computes event scheduling constraints using the
  device tree-provided configuration.

After parsing the PMU description, the driver registers the
DTS-based PMU with the PowerPC perf subsystem and exposes its
events through sysfs, making them available for performance
monitoring and profiling.

This series provides the foundation for describing PowerPC PMU
configurations through the device tree, reducing dependence on
hardcoded PMU descriptions and making support easier to extend
for future Power processor generations.

Comments, feedback and suggestions are welcome.

The corresponding skiboot patch is available at:
https://github.com/snittor/skiboot/commit/2461f9c451a282b220e491e96c29903db0322129

Shivani Nittor (5):
  dt-bindings: perf: Describe IBM Power PMU
  dt-bindings: perf: Add Power10 PMU example
  powerpc/perf: Register a DTS-based PMU with the perf subsystem and
    expose events
  powerpc/perf: Add DTS-based MMCR computation
  powerpc/perf: Add DTS-based event constraints
---
Changes in v2:
- Split the original three-patch series into five patches,
  separating the DT binding and Power10 example.
- Added DT binding schema documentation for the IBM Power PMU.
- Extended DTS-based MMCR computation to support dynamic
  event-code field mappings and register programming.
- Added DTS-based event constraint parsing and validation.
- Extended support for PMC restrictions, sampling, threshold,
  cache, EBB, BHRB, L1 qualifier and radix scope constraints.
- Improved event validation and PMU configuration handling.
---
 .../bindings/perf/ibm,power-pmu.yaml          | 852 +++++++++++++++
 arch/powerpc/perf/Makefile                    |   3 +-
 arch/powerpc/perf/core-book3s.c               |   4 +
 arch/powerpc/perf/dts_pmu.c                   | 998 ++++++++++++++++++
 arch/powerpc/perf/dts_pmu.h                   | 109 ++
 arch/powerpc/perf/internal.h                  |   1 +
 arch/powerpc/perf/isa207-common.c             | 323 ++++++
 arch/powerpc/perf/isa207-common.h             |   4 +
 8 files changed, 2293 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
 create mode 100644 arch/powerpc/perf/dts_pmu.c
 create mode 100644 arch/powerpc/perf/dts_pmu.h

-- 
2.47.3

