Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572430;
	b=ggiKwXyK2487xzOH1kvweHWnf4PjIRDpOMntFUxCtoIVwrU2cf+ZJ3bMSX8IfyDbCefH
	 9CojF3GUhUFd36eMmHsFeEcKaTglnUTxhp1B3Sf4FBnbPXnbEYDwy9loaDpykOBlHKQtg
	 bR2ru0W2gJOY9hstS2x967gLlIgNJ8IBYMX8t9Q9pd7xN61hGbi8qPEXYMGEZViGl1NAw
	 0gQ8xm075IUJDZqC7eAcNY/OMm0jUbNICJ4JMiqd4+Qsjd/Y3+ObfZN2qxkh5ph/tCM0c
	 J2TNwkHCmOVH+bCeHY+oJmpyW2JKPWUXGQWryHd/2fz0EPDCG9HJPnEUsraY14bCIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OKaar3jTEpE2E+mWhle/6Mw1IF9GDkAQ2OgKBdakFRY=;
	b=bMuXXVLRnEx7A5Ulh3QmM7zkvPdlcvkJhs/n88BgkUTQG0bcyWGb6tjEa9hgDptYLzbM
	 VovaB3eFeQeOXb60Y6vwh5GscpGO+s6LP3jzTkegeBq/rEd3VZUZqDZvyTxZYdiQuOqqH
	 yJYAe3VUrkarKQbRkVN+S2+m90EKuhRkozhMqD8nZhSdrlicKs0noDgNKBgOhPExKm7na
	 MQZJVDPfpHkZmNiXet2BBVkbWecaZNHlkETqECjHA+LzC1/wlHS05V9MQcqyuLDylESni
	 k2gBE3S7PJ5mr1kCula7IvHsKl4579XR+3L4i4rxUWjvK4Hx2r70zSPxTk6zdUK6O7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SE1Z2R9T;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91A6606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SE1Z2R9T
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Ns13178896;
	Fri, 18 Dec 2026 05:40:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OKaar3jTEpE2E+mWh
	le/6Mw1IF9GDkAQ2OgKBdakFRY=; b=SE1Z2R9Tijoehjp6i31kLlk/KTHhzzn8x
	XTZMb6hBKeDJK3G2nkdbCAJBOp9eV85QluTvTQXt3DdboavcmOm358j3QxLLnf7Z
	yZY0fSQn01bIKgpmCefXtDAm8XQX+7+q5FKBwhrX3zEYzh3uOjLfWRAuLxatXLsx
	d1vTd0ydzfcWaTvDXsj1fJmvC5XNIGalxU9B8+2pZBmtSfxDzAu+91kC6f3i8Okp
	rYkQUlEjWWil7Zx6ugM1BUNel41b32CsSFG9DS5W4gAjLXFvu58Yfgwh08osxIbM
	5ScerplxeXW7VOzT5DokbclQxG56KJrZ6GKddUAkL1gRBzPGK6BJw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg61tw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nIdX2356970;
	Fri, 18 Dec 2026 05:40:17 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxquqet-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI5eGa023462470
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 05:40:16 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57A0058060;
	Fri, 18 Dec 2026 05:40:16 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0227E5805A;
	Fri, 18 Dec 2026 05:40:00 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 05:39:59 +0000 (GMT)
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
Subject: [PATCH v2 1/2] powerpc/pseries: Add CPU-to-node mappings for all present CPUs
Date: Fri, 18 Dec 2026 11:08:45 +0530
Message-ID: <20261218053844.698175-5-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218053844.698175-4-srikar@linux.ibm.com>
References: <20261218053844.698175-4-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: xd0_xamuzSB2i7InmCNxWUxXJz8vMv21
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX8HOuEAgHBocy
 ODRlnM23rIgZFqB+SXIGu4H/tU0V9f+iKejq6IEM9ALFVYTL1swPvyUBLj6qjHIe8DDeormEtC6
 uF4yTnUlG7/4STnG/w4I1rhpTgwYKG0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX0j5/ASy+xiR5
 xBgJ+iNJRWnevlBNCM/P2o/N0VswGh0wCQE2ieyCP2gpO4tzrgi2keBj7vbYo+8HhfAyv8rQGE3
 m9un8CQdRvVCKCDv16Rc35XvDX8q7Hv0fSkUQuTD3Omi/VyDd0r/xBRCa84BPBCsu0TOE389fR0
 jyHPbTahQm00qXiEmrv1kYjFLhalXbQk5Q0okHbu/X6IYSeNG+CtlKRxt+KRB6mdOzmueF4hHQZ
 U85y0YuC4G2JLkni7tpmuErzNtLjQpCzfgX6403Aogk5vTmIIyr7/7InptqlIfooL3e4w7uJnQW
 v8hGRhuXlzeHLRGvQt5gLYMDEMGuOQTiEwLmpBi4gAU7GV5hvvlI+WJmWKFh0dRGU9EbezxjFtc
 vjHJS7CLj5aIS5UUYP+PeeiqSrFM8nC/MFGPOYZuJmGhJDtRsLlYhxts4FKPXgft4iJoZuC+h5p
 OC+A4JQysUoFgoeiJMA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24c742 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=1fnlYXJgojCpgBqSObwA:9
X-Proofpoint-GUID: lXNWuGXpnrGLJ96X8x_gT1lcsSnW2DcM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180021

When cores are added while the system is running in a lower SMT mode,
some threads of those cores remain offline. Moving the system to a
higher SMT mode later fails to online those threads.

For example, on a system with four cores:

  1. ppc64_cpu --smt=off
  2. nproc
       expected: 4
  3. ppc64_cpu --smt
       expected/actual: "SMT is off"
  4. drmgr -c cpu -a -q 4
  5. ppc64_cpu --smt
       expected/actual: "SMT is off"
  6. ppc64_cpu --smt=8
  7. ppc64_cpu --smt
       expected: SMT=8
       actual:   SMT=1: 4-7; SMT=8: 0-3
  8. nproc
       expected: 64
       actual:   36

Post commit d1099e2276df ("powerpc/pseries: Honour current SMT state
when DLPAR onlining CPUs"), when new CPUs are added, the CPU-to-node
mapping is currently updated only for CPUs that are immediately onlined.
CPUs that are made present but remain offline due to the current SMT
mode therefore do not get a CPU-to-node mapping.

When those CPUs are subsequently onlined after switching to a higher
SMT mode, the online operation fails because the required CPU-to-node
mapping is missing.

Set the CPU-to-node mapping when CPUs are made present, before applying
the SMT restrictions, so that all newly present CPUs have a node
mapping, including CPUs that remain offline in the current SMT mode.
Clear the mapping when CPUs are removed.

Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>
Fixes: d1099e2276df ("powerpc/pseries: Honour current SMT state when DLPAR onlining CPUs")
Reported-by: Samir Mulani <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>

Changelog v1->v2:
v1: https://lkml.kernel.org/r/20261012155549.557256-2-srikar@linux.ibm.com

---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..b0c4b0f5ed61 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -259,6 +259,7 @@ static int pseries_add_processor(struct device_node *np)
 		BUG_ON(cpu_present(cpu));
 		set_cpu_present(cpu, true);
 		set_hard_smp_processor_id(cpu, be32_to_cpu(*intserv++));
+		set_cpu_numa_node(cpu, node);
 	}
 
 	/* Record the newly used CPU ids for the associate node. */
@@ -316,6 +317,7 @@ static void pseries_remove_processor(struct device_node *np)
 			set_cpu_present(cpu, false);
 			set_hard_smp_processor_id(cpu, -1);
 			update_numa_cpu_lookup_table(cpu, -1);
+			set_cpu_numa_node(cpu, -1);
 			break;
 		}
 		if (cpu >= nr_cpu_ids)
-- 
2.52.0

