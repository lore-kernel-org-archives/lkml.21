Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946696;
	b=F7oZdfrF/MBhH9YB3EdsIy5F2u+FoSQHXRzZi9BjGu8wZji7Jcp4ro7joXIJ6sc8VS00
	 IYaSIImbAs1QXcYThnsrctBY3dYAYPLjGdtOA01neDonQ0i2Fm7WS9INRX+B5IsSb31vy
	 h9LTdyNhdTd9NNfa6W0/lR/zNGFQxtQH5JCXXh9uScB/478r868CmJtjJzRGM+UMnmmYD
	 9i8hJf7yLlkILvDBCqNNqSHTjCA1AlgTQ+GTz3Ft9vcVgd+6f69zNdSczw/c21oOrf3qv
	 eniHgPV3gW8yhM2nNA3rUmQetjxnwme1I+cniOyI6L6M5I4yMTiZ+0V0KHXnIZYIEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l0gYIpUQFbuTHVMt3vAVwuGCGHHfBMAMkXBUoPiO/ls=;
	b=gSuY2cy0nMOf0saccD3XvA5sZ+Rlq/lZVA6u+adEKwzykjezyInBrb1hZ4IO38PYu2UY
	 i0hoIYEiWRe2pkfDWMKWaAP6Rkz7JZaqAopYUIgbXeCp/DrRhak44kv3oRdT1WdL165xZ
	 isuhJbkIOirKaEDqsECr4IA77WGmvGNXkK3WbhC8dlysbzhDmo22paYITs16JbJ/fi5f8
	 2ZP2br2dmKwKffkegnch7yjabc8P9gSYBUg4KkRDASuyMRS/ksROt/tx8rbMnYgBXqt8g
	 yiAhX7F5ugoe0nt0+jaUoKYJh8DibzadPJSqwyGbq0cuiggzrDIfrVzjqCnRrf2Zk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YEKu+gS1;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44BB606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YEKu+gS1
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXPKH584758;
	Tue, 22 Dec 2026 13:38:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=l0gYIpUQFbuTHVMt3
	vAVwuGCGHHfBMAMkXBUoPiO/ls=; b=YEKu+gS1XzKmYzkx++C4ulgH4fScKEra8
	8qTPHW/VezJMXsp9rBR/sbayCwkrpPsGi/3dqyMtJjnl7KGmarq8hOyh2bea0Uef
	8uLxe2Ixrhnb9OBISktR9NhBlIMCB2OluYa6wyCnPR/O95OdPf0cNR277yVFa5Zt
	H6gbuZxFTdnrJGnYeMIlND7LInJ/zVAAOr+M8o5u8o1Q9VsaQ12HqulmMY7yq4Ww
	yAehJvNRwc5/+kBGajhPWvaoVtelUFasJFbtPLJ1Et4LShF3y9eGMtWSZhRPrwQg
	wF6TY+OlXhoXQ+SIqEETeVySCLsCgWLwr9mLFXUcx0VOr4a97KJaA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjevg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYQG0086991;
	Tue, 22 Dec 2026 13:38:03 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgye7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:38:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDc2WY22872810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:38:02 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4356A58056;
	Tue, 22 Dec 2026 13:38:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F1FB5803F;
	Tue, 22 Dec 2026 13:37:59 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:58 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 08/11] powernv: Remove redundant CONFIG_PCI checks
Date: Tue, 22 Dec 2026 19:07:23 +0530
Message-ID: <20261222133726.206675-9-sshegde@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d3c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=5s2jZiw6Y4Qr1iC2KhwA:9
X-Proofpoint-ORIG-GUID: brAO4C4_o6DaIGb6KuaWz6sI0s0TFdyE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX9SmBF9mmXjW4
 z2z8itvjSPNpUGJfN1RkP/YP3gHA+K6Ctp5SZLnctldSlQ6LroRhx58tOuqV/Aec+3B4BsxgbvV
 ZzQ2b1OLt+QdDQbxWt6pXYCjVEPNot/A2YrlEOyg7Iki5ayT1uMKD/qe/C1H8HbxHMD7Qo3luqB
 j9dKZAa2CKhVx3A0E5RKCAJTFTxIF49z9zZVG9NUD0gd29m7YrVPCuzvTTUdS1E6aJbc+J+67Ow
 3Dc67gkPBt8ztqqcH886DTjHe6BfAiDv99IvyEUcpOE9HJcfvtI/vG/7nZz9C1mKekAa2TQsiOG
 EniYgYRjEwrxutatyPHVg1QdKnZcRCWsXpDT7L56p+ZFsVDjxHhpoGS4ZZOZahZC106qt8LviJj
 x8LNqKvHf4+19AMQfFpF2QNMsvMIZ5mcPKirxH7T15CaoDUDSJk6a5LWa1PbsJRt6x4OcUsB9JJ
 x35e71B6FapFPrBm+Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX43P12uNyE7Sn
 iIpIoPAp5+Ny/ehTSeo3yCAvPP6GYYtLdPWJ10j61jhq9Lq+lAkrQEBBvucFVlrgFx59MToYcc3
 2+dSpAQkYH9UhG70T+bBUdrH8aHZMpk=
X-Proofpoint-GUID: NRRrRYBXgCDvpL7tpuHgGo1wJUANXbz8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

PPC_POWERNV unconditionally selects FORCE_PCI, which in turn selects
PCI. Therefore, CONFIG_PCI is always enabled when PowerNV is built.

Remove the redundant CONFIG_PCI checks from the PowerNV Makefile
and header, and build the PCI objects unconditionally.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/platforms/powernv/Makefile  | 2 +-
 arch/powerpc/platforms/powernv/powernv.h | 8 --------
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/Makefile b/arch/powerpc/platforms/powernv/Makefile
index e678444d29b9..ee5812a07960 100644
--- a/arch/powerpc/platforms/powernv/Makefile
+++ b/arch/powerpc/platforms/powernv/Makefile
@@ -16,11 +16,11 @@ obj-y			+= rng.o opal-elog.o opal-dump.o opal-sysparam.o opal-sensor.o
 obj-y			+= opal-msglog.o opal-hmi.o opal-power.o opal-irqchip.o
 obj-y			+= opal-kmsg.o opal-powercap.o opal-psr.o opal-sensor-groups.o
 obj-y			+= ultravisor.o smp.o subcore.o subcore-asm.o
+obj-y			+= pci.o pci-ioda.o pci-ioda-tce.o
 
 obj-$(CONFIG_FA_DUMP)	+= opal-fadump.o
 obj-$(CONFIG_PRESERVE_FA_DUMP)	+= opal-fadump.o
 obj-$(CONFIG_OPAL_CORE)	+= opal-core.o
-obj-$(CONFIG_PCI)	+= pci.o pci-ioda.o pci-ioda-tce.o
 obj-$(CONFIG_PCI_IOV)   += pci-sriov.o
 obj-$(CONFIG_EEH)	+= eeh-powernv.o
 obj-$(CONFIG_MEMORY_FAILURE)	+= opal-memory-errors.o
diff --git a/arch/powerpc/platforms/powernv/powernv.h b/arch/powerpc/platforms/powernv/powernv.h
index ca9dd208ef0f..8f8cb1ee90f2 100644
--- a/arch/powerpc/platforms/powernv/powernv.h
+++ b/arch/powerpc/platforms/powernv/powernv.h
@@ -14,18 +14,10 @@ extern void pnv_platform_error_reboot(struct pt_regs *regs, const char *msg) __n
 
 struct pci_dev;
 
-#ifdef CONFIG_PCI
 extern void pnv_pci_init(void);
 extern void pnv_pci_shutdown(void);
-#else
-static inline void pnv_pci_init(void) { }
-static inline void pnv_pci_shutdown(void) { }
-#endif
-
 extern u32 pnv_get_supported_cpuidle_states(void);
-
 extern void pnv_lpc_init(void);
-
 extern void opal_handle_events(void);
 extern bool opal_have_pending_events(void);
 extern void opal_event_shutdown(void);
-- 
2.52.0

