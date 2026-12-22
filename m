Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946700;
	b=oDlVHHEVn+teLwQbbW887GZwQ5lKwsZsOhQxx9uPA0urMtAkFvN5LWB38VCRQcGve0vm
	 phiwCSORTwE8RTE57eUXFjuc/MKcFBJIYsrewe2dcG5g6GGWhI21jDZSkDIkMWNhiDprj
	 DeqOBg93ca+vpGykjmauIHS0yvcrxWnOvQ2RaOzLriIGeqcweCU7gCVrqadYOYDKlOHj7
	 vVCCQXfIqXBoOUNwqrODUdOieGyRitwyKVKA/ejwleHN+EvMCD2vy5kNUq281PWiQu9IV
	 d20PAbxr3TQG5psBVGeV0FGKbJr4cw/sVkmoCQjImLdNGxm4TaLQ0sChuNQ3ak/nXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aORmhZxM5V9PUGpwHAo2bXvM1Qu+GKq02aRe6+q9aXQ=;
	b=WB46SgBRAOgIEj5JoA+LiFcETQ9eOa3Sjdg6sttAJYPFgR6QWoblY2uKJYJROeOX5mLT
	 r51gaDWFBPbavv1lqaFh9qbIYeJyIyab7XZQZbXLlHB4iEU3ovlWUCJs/LQyW3nZ5fc5R
	 kNHkGIDFt59IJVDWocQ+FWvlUopB2NTOIUVCepZpI6y3i5wQUUUlCoIdz1mTPVfyAmRCV
	 6SCPkaXLEOtJJnBA64lC4+2iC0iq1InwRWLKyi5meVHAoFDVvgvDHLSWx2WsVsE8srrWd
	 +tTncpqjcAikUstyFtmi1O5MxiKvIIPjg8AJwkNG7RXPas8ezyVyvcso2WhbqHfTOMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pvsyJ7KS;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E23606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E23606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pvsyJ7KS
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXTce728586;
	Tue, 22 Dec 2026 13:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=aORmhZxM5V9PUGpwH
	Ao2bXvM1Qu+GKq02aRe6+q9aXQ=; b=pvsyJ7KS+fV/Wis28sLtmqoHZgZ1ARwyw
	OYCtMTYpdFAV/O3hAZ1iluT5IMob1E/El2P7ts0YRCsEeuHtBefcBCziP6O6LISJ
	MhjBZXOdPLVvkhQLFMIcc9VcqOmgRAO22BZWx1TH+FjnkAKC/dziIbCzISkQ4cx3
	z+mhD70xU5qQabFeZmPQKKjy6Pv98LQIAqvX/gxE3z1egYF4PoaKFPN3hU0VGa2J
	uxhDQ07vABHadKuNLV8aD/Xkl9z8HoDA3ywoZDtkYJoFaAxYkeaaKL8OkFafGUtp
	MfCPonDImvDQMv5Ai7JN07k9UA1+2K302kDUCxesXsj7T3A5bocjA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp56759-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYPdr822695;
	Tue, 22 Dec 2026 13:38:08 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xygmds-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDc6af32833802
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:38:06 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F318458061;
	Tue, 22 Dec 2026 13:38:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DED8958056;
	Tue, 22 Dec 2026 13:38:02 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:38:02 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 09/11] powerpc: Cleanup stale comments in __cpu_die
Date: Tue, 22 Dec 2026 19:07:24 +0530
Message-ID: <20261222133726.206675-10-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX9igqS7c6Cg/6
 vLSOgeYd1JQHvNVi5cubq/KqhjjklZX3jVEgfiEZbj+QY9QxmEysEzyMC2c709fu9hNtITzv+4C
 L7rzSUvEb+Hn7aPEHC55uiRr2uOQ5hs=
X-Proofpoint-GUID: 98ZBRswpPqYwq0R2XkwA6-f-h2prRLtf
X-Proofpoint-ORIG-GUID: -7RlZ6kCL0K54_JDSQCpeibMAaplazZw
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a7d41 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=_hA2Ky44fqv1NJWQYNwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX2wqYG20duQx9
 8JdafCytVxjQyD3DH0cwHgAphaBFeW2GiqUUqGH7bay2vSDXqzNuJtVryXsTRkeMMPSKc0kZQ6F
 caU1T6Rin4xklk9Sn8Ls+PWY289wU4Lea+Fp6sFLrWgn+SXaUcxAcKXKfzuemRfjdzbI0F3nHDv
 1y+/6WZTGnsliaBNLFkGEj1irXdMKpafeH6KnKJ9sPJoiZyFcomMvlI1xhRaNsGC9PSw7aB98kl
 fWUQ4YkKYn8Y9v/KU88CiMpCAmcXoGhgChNve0g02HLHN2aBSu45OF9YDLZ2TZTg/v9rRWJbhl0
 kzwNRbUQDyZnKz3FeCNogqqXiqdTmOdZsIEsIU6QYVun5rQ3frHrXf8fpcByTcy5aQJaJ9Nu0ZB
 eyaRKEGe2ttW0dheQGcVYhNX81rljLdDJ2BZwBaOezzUFjlPZBlhTEfHQu8NjCnKZa4H6aXkf4m
 yQ0VkjKG4z8va4oNFCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

idle_task_exit was removed as part of
879ebf19774f ("sched/hotplug: Remove unused idle_task_exit").

Comment around __cpu_die referrenced to it typo.
Remove the stale comment.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/smp.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/powerpc/kernel/smp.c b/arch/powerpc/kernel/smp.c
index f96eff1d8648..97164cd3d200 100644
--- a/arch/powerpc/kernel/smp.c
+++ b/arch/powerpc/kernel/smp.c
@@ -1796,10 +1796,6 @@ int __cpu_disable(void)
 
 void __cpu_die(unsigned int cpu)
 {
-	/*
-	 * This could perhaps be a generic call in idlea_task_dead(), but
-	 * that requires testing from all archs, so first put it here to
-	 */
 	VM_WARN_ON_ONCE(!cpumask_test_cpu(cpu, mm_cpumask(&init_mm)));
 	dec_mm_active_cpus(&init_mm);
 	cpumask_clear_cpu(cpu, mm_cpumask(&init_mm));
-- 
2.52.0

