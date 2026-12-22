Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946704;
	b=bQ/tb10+24aCbggCOTziHKX0ZTw/+q2wgz9lIcRlA8yBJQV7ZZvMfkxX4jaScrFWZGXd
	 JYxsVVTwegC6upfmnMlNiEzWF2RvJ5NQ8LOgQz7veg4or9WNpFuo4tobSbRcAN9XZQ0uK
	 l3rFKZ0Swy6oUUvTbxEW4lc6aSS+/8w/Ydv1x1+x1JAL29tu7xzcJBODXJSVqVUj0BXxX
	 xxDj3G/5JclJAXdb9OJYxhJ4Fpx7FBSwTCNnGtCdqxLzVWq0TsQKdK8lLdW2NfY/VRcVH
	 UWvcPJbTtEWfGay3icAlRz8Z/TBREIPelXzklqcdPyo+qrDeGI8zgYsf95J7o0Z/sVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EJ6+eB9mDM/+SQU+IC8WlaYE7LClM17XJFU1SvLTrFw=;
	b=euLBGkJm6XxTwWFuKswwT0AFqN5Yo6nOD07PqCJrd2aQDJjsDSXJ5Ligpa7VWJlbpMSz
	 VGuLyejG4MB/2EZc4fDATXjAcdkOKreiZlF3EwJXOsxzMkH7GuW72S2g0pUIi1oT7P7Lh
	 ADyNCpby2OHDX9Cxb5BxYY64jNcb7uq8IqP4m/VEJMF6BinSGlNN30bOIAaVWed21540V
	 pJIdB4fIQzzaGyKUZ6wK2LPU/A+cyc/GDbkMVsS+UftnvlPR054aCnKLzk8AyfxWdB38a
	 oCCTVScftRaZ3vJmqz4JIB8zRL6wjCqJK4YbXcjqmm9WWdYePIAiridF6qi689J20vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jn3MX4Zh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D0D606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D0D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jn3MX4Zh
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYN4o3530983;
	Tue, 22 Dec 2026 13:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EJ6+eB9mDM/+SQU+I
	C8WlaYE7LClM17XJFU1SvLTrFw=; b=jn3MX4Zh9RZJSf11/D4VxkSoxCOakNuMr
	1mWNjfcvuAFq5q2HVjontZk2TNAPrPJ9f0IXwRisYDXwIjSXS5ZILZNgJ8Hf+6yZ
	0T/k7WzAzt5gUWoW2auShF7de91MaqLtUxItkJQbdfScWgtAEe0RNRyRtk04uUuD
	q+PbvxXPUxzKrq7l7JZiLpAc1mqPq+W+1BsusZPxC/bZbqKbwDstLqY2XJ+5l/AK
	NrfmKnOtXWeBxSW+O2CRo+NCS1Ss/ddPs8veOOt0rEVHxmJQWg8M3vkkL1iFbTnf
	ECzbq+aP1Jxd2j/o46wh6myFi/ML6IC9CnaI1wXVy1dUZzt3+lnAA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfu8vw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYUY21949010;
	Tue, 22 Dec 2026 13:38:11 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh0uhx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDc9FQ18023162
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:38:10 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D64A25803F;
	Tue, 22 Dec 2026 13:38:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 91DAA58061;
	Tue, 22 Dec 2026 13:38:06 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:38:06 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 10/11] powerpc/udbg: Remove functionally stale #if 0 referrences
Date: Tue, 22 Dec 2026 19:07:25 +0530
Message-ID: <20261222133726.206675-11-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: kqxVqoBRBggO0sdVqr212l6QDLm42l3o
X-Proofpoint-GUID: bUTHIVkFDqJliNzf7K2Cs5eYbXy1zgzx
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a7d44 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=Jyoi8deppSzf_rgijjEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX1r7eRXKObbjW
 xk1L9UNqMKT4LJZF8HXWNJMES+CD2VjAbme/g5QTV+HSR9Ae/hY1+12S4XQ+MjSn0DCP93D4/hP
 TI/xD2UdIsHz5I4EL9KyDR1nsRmL0kw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX9Kyay6LwEEeG
 5Y7R03KO3gqUo+614RsHcIdlRzuRCBCrZ7R9jrhZlWymJ4aMOJ6P+NbG0vLeuWHQHuqaPG2EJsC
 rfurN71fX0WxHOt4F8gPwvKNTMbJzti2Lu0E+uSZCclfxLi6rVyW6V5KQIWynpMEXOuxO/JLObu
 zHZE7iszBGRqjXf4zyI13vywhpaXNeqVlWeZ1TGMbE5AcXyw+ffmMcZobo4gARoWPLKLG3vmm7k
 qtPwMt7eXaldCUjilpcbRzI6sggfs4RbbkYK8F93SQFKZRtdyUd3F6kSq+l0OjkmMMk0hWtwEVE
 EdM0CXkx9R/A4f90pkCU1gZqIPYWwQvJ8OrSCHQ9re4NMmnyMawGyHphVtmT66uBZpm2sLBPJW3
 ik8QKYqOP9y3qBmgt4tOvvzn1PUnul2n0ZquRX8be7sgo/DpzQvLqj3M/+/rW6bQQcVj2zunh6y
 ivzw7ZYkhL3+IWc8MTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037

udbg.c contains two code blocks disabled with #if 0.

One provides a printk fallback in udbg_puts() when no udbg output
backend is available. It may not be even safe to call printk that early.

The other code block is to register a regular console using
register_udbg_console(), which no longer exists.

Neither block is compiled and never updated in past 20 years.
Remove it.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/udbg.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/arch/powerpc/kernel/udbg.c b/arch/powerpc/kernel/udbg.c
index 862b22b2b616..d59633d245a7 100644
--- a/arch/powerpc/kernel/udbg.c
+++ b/arch/powerpc/kernel/udbg.c
@@ -83,11 +83,6 @@ void udbg_puts(const char *s)
 		if (udbg_flush)
 			udbg_flush();
 	}
-#if 0
-	else {
-		printk("%s", s);
-	}
-#endif
 }
 
 int udbg_write(const char *s, int n)
@@ -165,7 +160,3 @@ void __init register_early_udbg_console(void)
 	early_console = &udbg_console;
 	register_console(&udbg_console);
 }
-
-#if 0   /* if you want to use this as a regular output console */
-console_initcall(register_udbg_console);
-#endif
-- 
2.52.0

