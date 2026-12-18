Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572417;
	b=HIuDshDBSz1mW2TOUjouz93CR9X/KN+toAiQiZ03890mTkDqttldoC4Ygq+7aqC93I2y
	 Vxht/ysQpCDsz3dd7t5fTQaRfjMalKxAdJEOz0ei1sxJiIVEsJ6KTFlZzrzByAy0o0ydO
	 VnPLCRflTl2Y+pb0U9IMPYGzdtMvTK1Hd2LNAUEftlJBIvxeAw4+Q1Psut66dsF39uKms
	 X5Y8wI7TI0AZsbNPGiMjTIAUn9OdzOm3ptLeAWAw7F1aoXMWWPLk8VjgrpnwMf25bPiWN
	 zNr443zqW93owRYOOInw9ubYIcamz1VT52kwQZJNNFiX7zBqN2HyH4V0AsrXiJDxkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZ/repUdFLuoEe38gqpW0UzW1/uvlipKW3YFoduM+FE=;
	b=F1XHnGg7SDU9fchp4gai0HHfGnuNapUr3IC2YG42bqrLYkEgL7kdr/pPzqoBlxsd8wKq
	 lsnbSwWdgbPBxS/egkVtzwghT4FEt38aV5ztM9yhYlCX2tAvOe09iOifggtTta66cY0e8
	 +rxMbNNpUMQ92xCgHNlPiW3g0Y9wAQ5Xz9l6fhSrLVgVEb6U0ooe5m4m4i2lDBnFxBnGO
	 cpbSgLaPSOpDuuLQzibOnDuQ4wWYvj4TcMVygDzR0j2bpO3lTSv0hhVxYa9+zdQUkuqHz
	 xAQz+vk78YhMfug81EqgPBR+bN2NoiwUUqbqXVaXhsKgg2fCArMwElpNRJEIEhKRrqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R1rhlFmv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97B5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R1rhlFmv
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40UHs3179019;
	Fri, 18 Dec 2026 05:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=sZ/repUdFLuoEe38gqpW0UzW1/uvlipKW3YFoduM+
	FE=; b=R1rhlFmvYxnkSugKkQySYBZ0OE7YFM5HRvKClFkPXgEnUCCS1bEv80U+A
	HqaixIKaqUHUlO+vEeIm+GmyPT6IqbtB1XlVsBYcgtLsCaXAzGjnQ6e0AUVxBNxp
	mQrAen2CcMChpQo/54XFbz0AJPcAwhpE1RoHFv89bGlxZ6WrEWdSYCjovjloSeU2
	XQcDTGbTvbWXtDoecJYT1UAeYVEjG96GGs8CxEjpDiKL6aimGhwp+MHrMaZB8Lgc
	rPs0pz4EUpmLfRfvQm/OYPV4BGx6g0S8sC6TyYL7+GhKGM3IuJgUjSqXwV2f5o9q
	e5u71u9y0sGrCEk7S016irpdutTHw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg61hk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:00 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ngh62485014;
	Fri, 18 Dec 2026 05:40:00 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp92w2e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:00 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI5dwD151118478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 05:39:58 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EAB605805C;
	Fri, 18 Dec 2026 05:39:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9AEFC5805A;
	Fri, 18 Dec 2026 05:39:48 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 05:39:47 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] powerpc/pseries: Fix CPU NUMA mappings during DLPAR
Date: Fri, 18 Dec 2026 11:08:44 +0530
Message-ID: <20261218053844.698175-4-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: r2sOlK5v1LwTilqFZxPQ3MMWCO4Tfe9F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX/XrAl2tt1dLz
 6ssJb2GDHEiBoe1c1teznyAVyBhRzG4/rbTgEwdLr6iGR/cu6g9Lo5Q4CZYnz5UocBctrRTU1Bo
 iLi6vrvtS6WYAWWKDxuRFkMnImlhDAo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX3/7crZZCMmw5
 rgRjoO5Jk/0M0jM4dfz65AsXpIkYyj1lKSI4K4gQpUTEgKm8dGvyHZjUumRGPEfdrKmMRmKVys3
 +3ooW++UvMwJcrcn3+jIAc42N4Bg0V9dDOr9sfWr9U4M2ijrYypmsmg+8GqM+EJ+/gtwGZU2vyO
 It0tZn1oghJMPKtLkqeo6BG869TXDAs4OjMgRoxT/B8q+1MEkrZqCQtLZFaEKuvyl8FgjOQwP9D
 /a4hyTsHC39KcxWMlEw2KFUQUv1v4wivSprmJl4prYH+JUxUKq0Zx/ZpZ30A9EehoCuehIAtoYK
 L5ReTketG674u3zZ8IHSDF36rlVmhm+RO+2GmN3zpNDstRF4pINRB/iFCYMxxQALb6Nz1ToKmo5
 OZVAyAAX/v1LGyUfLF5rjQ43DhWKDs6blXSTjuMvO/aCJndk/7wSuxE3x7OPQsClwbTHfFkfPxh
 qPRBAEjTyOj5KR35pJw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24c731 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=aI6f-VZGILEGw6V4RL4A:9
X-Proofpoint-GUID: twhZ0nzyJSzKwcz9i-Stp5p3HJ_H_9Tj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180021

When CPUs are added through DLPAR while the system is running in a
lower SMT mode, only the threads allowed by the current SMT mode are
brought online. The remaining threads are made present but kept
offline.

Since the CPU-to-node mapping is currently established when a CPU is
brought online, these offline threads do not get a NUMA node assigned.
If the SMT mode is subsequently increased, attempts to online those
threads fail due to the missing CPU-to-node mapping.

Fix this by assigning the CPU-to-node mapping when CPUs are made
present in pseries_add_processor(), before applying the current SMT
restrictions. Clear the mapping when CPUs are removed.

With the CPU-to-node mapping established during processor addition,
find_and_update_cpu_nid() is no longer needed in the DLPAR CPU online
path, so remove the helper.

Changes since v1:
- Establish CPU-to-node mappings when CPUs are made present instead of
  waiting until they are brought online.
- Clear CPU-to-node mappings when CPUs are removed.
- Remove find_and_update_cpu_nid(), which is no longer required.
v1:
  https://lkml.kernel.org/r/20261012155549.557256-2-srikar@linux.ibm.com


Srikar Dronamraju (2):
  powerpc/pseries: Add CPU-to-node mappings for all present CPUs
  powerpc/numa: Remove find_and_update_cpu_nid()

 arch/powerpc/include/asm/topology.h          |  6 ------
 arch/powerpc/mm/numa.c                       | 22 --------------------
 arch/powerpc/platforms/pseries/hotplug-cpu.c |  3 ++-
 3 files changed, 2 insertions(+), 29 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0

