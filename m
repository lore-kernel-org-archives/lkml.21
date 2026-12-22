Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946685;
	b=n+x0tlXbFMHmB/dqdy/BofjLJy7WwMAqlnA0yxVDL4+Ha6nqCazO6a7L2D/HCakznj8C
	 g1cB0jhZ/FawcWvH3txmx2VJvet9JnIRH9zbG3NhIpexPyRZ39E+XSKBrrmOTEoDmV+x0
	 YecMZUSKNuHtIOJobsrdRy6CPrQx+Zcuqb+cITlEoGd4qQUeFVjrPuPbbyPtJK3QetQGA
	 syaCpc4Z6OIO2BLagXDw0jjO4YRLw1tEe602oKnXw51eJHrMNN9IjnTEvWs48iwb0jTVs
	 V/UItwW2mEagaimfe3aslLZ2YRQ89/Fte1MhTb4+yQi+b+q5xXqrIRA7sEPIayDdQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xksCskK99M1Bmrkiirg4yaGRD/ehB11uJ2dbjIsMFBo=;
	b=LyfsI9D4R2zOy38d0c/+SNPQX1dlsI6MicFHUq6VclHlnhzWLV+jx4qqUDF1lQaML732
	 HFY7RtBGbVBWJ/jEnJzeKBdzfq1U3DnG4MwDlx/3UAxiILDtXVXAt1zxBeUlOlWovj9hv
	 hoOtYZNTjsA8kwrnOlobFiducyzpTvRWy5NiKQwhFCCaqTkWqBvOxwLLr+cc3uFa7Oou9
	 GrrXMhyy0UaLD+OgxtIcuGtridrMWtmGElABIpyV9AHPiondZs6Ipod4cVaihmDUAl0Jl
	 PrzzR5XF72+VHWuOBtTBh9KoDUx6Ylh/KpXQdjthKOTAYjwXfu8cnak0MBAC+yczwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+4Oc88c;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC4B606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+4Oc88c
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXbkJ612062;
	Tue, 22 Dec 2026 13:37:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=xksCskK99M1Bmrkii
	rg4yaGRD/ehB11uJ2dbjIsMFBo=; b=X+4Oc88c9WqDTKNW6XLVY7ftVDSw3sjYe
	ltAtEk//oW+fNEqnJjx8y6h7p90SgXBss6nOICCB8d1+6wvl0NRQ4plG9QLD13aB
	xU8KkkrKZ3/8LEqxGcpzfL+glVBFI4vM/W9RmLDVTfWO+RcA3sGicQpAZeyw4FOG
	wjcheCSzPAwAuBUDRzewxf/UDwKIFtGjFBkSpWHuGJDeMWIIQJ8a2s6XTQwpLCnp
	MSz11g9N0jrKivdd8wLFFOG2ohukH6+LHCdNRfL0qBKQVyylU8lI1hIZjvSIu+I/
	bSJj5pxlP+5L07th4VYKubYLERmGPdsIX3a7KAUprsndZD9batSIg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkdxuf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:45 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYRlR2328631;
	Tue, 22 Dec 2026 13:37:45 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19g91b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbhaQ19202682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88E6B58061;
	Tue, 22 Dec 2026 13:37:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C87358064;
	Tue, 22 Dec 2026 13:37:40 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:39 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 03/11] powerpc/setup: Remove stale ppc_do_canonicalize_irqs
Date: Tue, 22 Dec 2026 19:07:18 +0530
Message-ID: <20261222133726.206675-4-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: ilv3xFru4Kiw_cwzdXji96dRbQlnJK6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX3sC4ZNcg8KRv
 PJY8ufxnuvygMXfBxqFfKPp+/8aTTO09eJDNKwjZdVCD2UrTqzfcrnMCH9sDkl84dkX0dGmb1Ba
 Ra2leDUOigrTkT4JzF5ASO6hiEa83D4=
X-Proofpoint-ORIG-GUID: y_0m3M7sZQrvykzpcS3tecWWfbLXUTwn
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a7d2a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=-1fteCIwb7mBOtmrHM0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX48fnpL0odUup
 B5lPRbuvjgVZZJP3DeRhZgQoZZfcWRZ8Oet3ayA7S7+QSbVxBkGchf2AyS6a2Nsx3gRip/FoOFI
 2CNAgnifPHm/gOA2JU5WdCvx2Tf1K2cWDXmhxAo2UxBzhWgmFspoGvEkIGxDKdw74JSCAb/bgZW
 t+vMb10SQ1xh4zo3UQHSUZ0Y7pNEaQFzQjQVk83VtzCmN5kGNwropzK6sEuNLNoIFuu6jumNtte
 CSM8CQnupcRLe9U32Q7vd+PeRxFFPRMpbeYosHokEvqqlYCZrI4yWlBDDxkoNUZYXj460VsZIOa
 83fooC0mUY/H0cThmp3hSwsexjrmUXUACQr3hu6I5UA8RvSlPPVBgrAgg9iUkPTwUZUO0HPgXGU
 tIe4+xSDvbzd6470UhcQcGhprISPU/WTd/Gv+52GW5U62qmiX0ZpQZozqO3WxPv2V6IIVA2uRqA
 UkvWP+BOOnluXsxpH2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

ppc_do_canonicalize_irqs is defined and exported under
__DO_IRQ_CANON, but has no users.

Remove the unused variable and its export.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/setup-common.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/powerpc/kernel/setup-common.c b/arch/powerpc/kernel/setup-common.c
index 4afaba19b586..11c637edb3e1 100644
--- a/arch/powerpc/kernel/setup-common.c
+++ b/arch/powerpc/kernel/setup-common.c
@@ -106,12 +106,6 @@ EXPORT_SYMBOL_GPL(of_i8042_kbd_irq);
 int of_i8042_aux_irq;
 EXPORT_SYMBOL_GPL(of_i8042_aux_irq);
 
-#ifdef __DO_IRQ_CANON
-/* XXX should go elsewhere eventually */
-int ppc_do_canonicalize_irqs;
-EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
-#endif
-
 #ifdef CONFIG_CRASH_DUMP
 /* This keeps a track of which one is the crashing cpu. */
 int crashing_cpu = -1;
-- 
2.52.0

