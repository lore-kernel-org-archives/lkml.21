Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520755;
	b=gF4sXGcys4fle4nfLHokQjLTrm5Cs+PKxCjQtp6J2bIT3cjY8gOkToSdwukOsIkdHAGo
	 Jye2biKDu3rtdHY0QV9hj0cDUn64dPeY+9SzTot6mms+v0ltdEa+YgeD6PS+Fa1zX+phz
	 DlYomNMbppP2gUPRJ/foO6uieE5xg05tWZL4Omm7qzfxVRVlszVrMWyVWgyDl3Pz0z065
	 ofFt8e3RHt6vBlYGfh4jW+mrP+IUiI+8cVjQ/UMcoE+MfhfkpWfv1Q0G4iQd0TZJtlj+1
	 tCSz9HndzQymUuo7euBePTVuFp+xHYRedTlA+iFmKyC6Jf4c0nRt2qGkOCtK4fi7A2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3cmi/FP0n/FVU0NX/O4ibcqRwC2rtyW/FjjyDDifJs=;
	b=X63vGpl+rU5Kc6Tntj9BHfdCADf0ek7qqkFveJUD1zW6HCt2siu15iu9rSeIwyNazkPO
	 yIkKZPrkY/7VCvdF8bvsDZSnf1Grjxk+rGyz3fb3QvC4+Q4oA402ykQsGSdpB9nk1aJkL
	 KfK7RGerKddHU9EFV96kyjFhQaM0yhNMUzO+rQbrw8pqxCY2xKMk5Vt/2hVBQ7SwSVul4
	 GIbaooZij6UL/GWjkc+OD32R6i8IBu7ZWt4cGhQ8dHThRqY9C9dN2zX2hu84WP3wkUmf2
	 zoysRyl5IR653Xk9t756zB/PVrFPfa7w/zc5ffIIcTWVFYzXj4PsA7oOY+5/JhahY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MVqyxLL+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66279606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66279606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MVqyxLL+
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFFkGg2824967;
	Thu, 17 Dec 2026 15:19:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=C3cmi/FP0n/FVU0NX/O4ibcqRwC2rtyW/FjjyDDif
	Js=; b=MVqyxLL+d0yVskJz1h9c/ST04lFtV+mGz6xVF4x0eYqhIrUsq4CenCGhi
	JQifV+0AukfdZChSnVOixPYml8CVL1/zhStbdSsuUQpHeBJfAtIMs9L4gh0Hnjx5
	306WPEAvt3od8UrbduTr+hStuo+XMyMMF3EIvhd3z9NCZJyJ23JAXUc9Z1VAh5VR
	EwAysthUvQ+ufDDk+J/SHlY1v1Dsx5QUNCL67CmlGapy7+815RInzU8HvdPg20Mv
	e5BzswCScTWVV+hsVIGyzBnZ58GCSOktevPr2903YcQA6A7qUv4h+teTVOHyNA28
	f1URSQTPlWQea0WSky33wWWTeY67w==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwkmqf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:18:59 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBYIhM2512676;
	Thu, 17 Dec 2026 15:18:58 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh01f2v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:18:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHFIvoU64291194
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 15:18:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3AF4B58052;
	Thu, 17 Dec 2026 15:18:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C2E15805A;
	Thu, 17 Dec 2026 15:18:54 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.124.210.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 15:18:54 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: linux-kernel@vger.kernel.org, tglx@kernel.org, peterz@infradead.org
Cc: sshegde@linux.ibm.com, mpe@ellerman.id.au, nysal@linux.ibm.com
Subject: [PATCH 0/3] cpu/hotplug: Honor CPU hotplug restrictions in SMT control
Date: Thu, 17 Dec 2026 20:48:29 +0530
Message-ID: <20261217151832.648950-1-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b23fd63 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=W0UgWsERFhAhwxm6PL8A:9
X-Proofpoint-ORIG-GUID: V9frekKJSKuUGIk9IRLhLqMZvvP2sMJ1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX4VF5m2B9zMT8
 VG/oDX2g8LJR7frWQov3hX9+85qSbxzaNMl5V1v6ogzYBCOS6SvSowbfA8pu7NoB8VftOfoxoX3
 m2LagMHgKNCVNZEkS2QcG7Fn/WVK+MM=
X-Proofpoint-GUID: V9frekKJSKuUGIk9IRLhLqMZvvP2sMJ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfXyIEcAIUMpVcA
 gwXES12cmRhDkOeTywrbrUw1tmAcFFD1wCe3AvNUsw7ZfNi7AC3zHLGTmh9a/1YkXkIlVamNRHj
 FBr7NNkZSerdcq6vcJaDz9xiT32hg6QFv9eIGvvynVXtDi8DpUqYMwd4L6iVcVom4OEBeoQ+qYr
 h+rw+tDiVwhlpojWRHr+TSeHM7TaIXabbAMMnCzeQaRq9y0090KO+OcxdP9ucl3LJrP2RtU1Jhm
 ta6Ogg0G2H8OSKIKex2DrjRVE1d5UFrwacKFv2j0/8stKQD0yulsJptLettKADZA6ZIIpFGU53N
 iGk0DsioiTtrkgAFu1nbcg4wrPw5oajdRJW6UVJJzHXgIYEJvI1leOCTDGYEvp70w9I4QCyKYtn
 VffMoWdgFu+MktGVIsGH68YAxpr7a7GqM1OvlieU6PDIt8cfuk6HZc84KkwwJcrKv+uQWj1e46q
 N6BMyX6BqDrI8volJ2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

During Sashiko review, it was noticed that writing to smt/control can
bring CPUs online even when CPU hotplug is disabled through
cpu_hotplug_disable(). This happens because cpuhp_smt_enable() calls
_cpu_up() directly, bypassing the check in cpu_up().

There is also a related issue when disabling SMT. Although
cpuhp_smt_disable() honors the hotplug restriction, cpu_smt_num_threads
is updated before the operation. If the operation is rejected, a
subsequent write of the same value becomes a no-op, leaving the
requested SMT configuration unapplied.

Given the differing behavior of the CPU up/down paths and the explicit
API to disable CPU hotplug, these issues are worth addressing even
though encountering them in practice is rare.

This series introduces internal SMT helpers and extends CPU maps
locking to cover the SMT control operation. It then checks the hotplug
restrictions before updating cpu_smt_num_threads, preventing SMT
transitions and the associated stale SMT state.

The series does not address partial CPU online/offline failures, where
some CPUs may have hotplugged before an error occurs. In
such cases, restoring the previous cpu_smt_num_threads value is not
necessarily correct, as different cores may already be operating at
different SMT levels.


Shrikanth Hegde (3):
  cpu/hotplug: Introduce internal SMT enable and disable helpers
  cpu/hotplug: Extend CPU maps locking in SMT control
  cpu/hotplug: Reject smt control when hotplug is disabled

 kernel/cpu.c | 44 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

-- 
2.52.0

