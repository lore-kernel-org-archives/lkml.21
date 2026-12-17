Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520755;
	b=rspnfN/UJCFZE7YXf/1zDemHfvsg2JCTZEOmmoiefRvUoa+A3yPvnrERG9UkBI2ksJeY
	 1duB7oxPYVU0NFyp3ZTM8h+pw9Y3ysVv5XGBpFtVWwqQRQNpFNL8++7/Mbb2aQGjVVjun
	 WGfSRVoF7Ry9jGFLYebiu7CDEe7adkY+PPhZnPvvgcIndBInoArvGUDXcB8XN9agGeZav
	 gpvH8V2Vp7Eg/B4nU1T4QhtcmBSzds4lU1Ect0Ktw2zt3PlOPuHVJNyOaGy5hbko4Ifiy
	 Z43rduxR5yOXoGObaysPTAsxFUO5e+izc+wIW+MvVZ8qlh+nhmFMEKO5FPfHrXizEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0IpoaxCKpS+Q0qu2yZgP0ElprRhR7s5V5x7XCQ9o0Os=;
	b=dQCDpxX6ptakXGGOgPX2dshIAxfieYQMuaymdT6CsLoHkRcG91OayIEw50HNe3iZxwvz
	 XWxbBoJtCN8axlyNxu9M6UTkLozu2Kdbmk2Z4pVn0X3AyQ8B9N6JBLbAHaOaxFqn+9I9a
	 WWky5SKXjNlBkMtjIEw8BPHdqZMMpOHxu0OGRkyK4FXDV1LwLmhDFS0QWj+RpxV6rIlcE
	 Du7FGGgOujxDaCRt4Z0vGiRYTO5HlYi+4Gfh/hFXm5l+vAINzR/LfEcOibQ1ZqVwYn6jc
	 ky6o9T0+y58Cp571/lqVGr7Yyy7yUe685jzfAxB6K9+0Su8kDHz/0icc3Q3iha82aRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W+gW0jRb;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B172E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B172E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W+gW0jRb
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFFkGh2824967;
	Thu, 17 Dec 2026 15:19:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=0IpoaxCKpS+Q0qu2y
	ZgP0ElprRhR7s5V5x7XCQ9o0Os=; b=W+gW0jRb8tb3ynzNgjg65MLR+P3SnzoLf
	vkJwBw7FxI+SgUhruJxH0xDVsEzzCmMQubB+nU7sfVAAciBLD2xIrtCowrPQGq5G
	KU6jEufhBqqxUk9bWavLr0VDunlYu4CKVUT5C6IOEYyO5ywTEgn2WO69VcpFHBlK
	l8saNEz6KDyGmMEKOKRnLcMM9VG2mXwUheh/ZJ0jSqHWCQj2rGZzXeFhWWSTbTQj
	DwlWXlT8zi/2MyLqGmL6OIobY9q9Fx8dIJDGF18jIzsrGdbPSZrz9cU2aY1iOgrG
	mxoM3LkV/ESvtpBhGwomtj3/HcDM2fOqCwCQZnRSR9a227BsoWPYw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwkmqp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:01 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBYOqP279488;
	Thu, 17 Dec 2026 15:19:01 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbfrvr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHFJ0H830474878
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 15:19:00 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 64DAD58056;
	Thu, 17 Dec 2026 15:19:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D0D2558052;
	Thu, 17 Dec 2026 15:18:57 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.124.210.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 15:18:57 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: linux-kernel@vger.kernel.org, tglx@kernel.org, peterz@infradead.org
Cc: sshegde@linux.ibm.com, mpe@ellerman.id.au, nysal@linux.ibm.com
Subject: [PATCH 1/3] cpu/hotplug: Introduce internal SMT enable and disable helpers
Date: Thu, 17 Dec 2026 20:48:30 +0530
Message-ID: <20261217151832.648950-2-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217151832.648950-1-sshegde@linux.ibm.com>
References: <20261217151832.648950-1-sshegde@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b23fd66 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=4HuNaVOIvil690gIaDsA:9
X-Proofpoint-ORIG-GUID: Bfp9XHE6ToKiAXRMiHmehxSdVlRAXlkf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfXx/B06eyErxix
 Xs4mNW5VP3f3cuDfsMx+hM0+aJ+nEYScnan4rSQ6BHN1kYriByI4mDc7d4pGC78X5h4uTqHgaOn
 FYvl6VOJ5tVmWHEEHe8N10AWKTcF7m0=
X-Proofpoint-GUID: Bfp9XHE6ToKiAXRMiHmehxSdVlRAXlkf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX6+iIdwvLqTxw
 Fytt0aQRnuu68lS0ETDJ658oeGzkz2B7SdjuqpZ2kmH/h0BRZ/E7xvPxGyE/ugklfkdveZ7Kf24
 aSw+JD60a0Ldr8w88nMTPTrL4YEaCDxLuc1jlPcghKN72BmLGr/ojcqhRcdsZBcZEIn+FJDAMcX
 qVsKon2kUsKXb4A8S9CdxaGWTgpgs1fEgCaO8zpf4FpH9BCXZ2gVZLtjFDogKcluiFVV4YPBgdA
 wxqEqRtXd99lXSR+/7XGqDhUMfh4l+6QINdxinPcc0eQWAZl84U27aDl0C9xlMvyS4Y4xuaDUCz
 yk2oyPwcQqonr35fKpKxuog9VlZU1SU3X+hkPWOppCPfCbItoZEqbhNggYMYt6CwvIu4KyUb9Qy
 OmI+DAZ6QI0wz12hFxuJIU+HBzEqhxJDvPITm81gi26InBiwJLwCBjUj/h+s8XE7yFBrvZzWb8k
 qYxXsHFZxY/m5HdLJiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

Both cpuhp_smt_enable() and cpuhp_smt_disable() acquire the CPU maps
lock before performing the respective SMT operations.

Introduce __cpuhp_smt_enable() and __cpuhp_smt_disable() helpers that
perform these operations with the CPU maps lock already held.

Subsequent patch in __store_smt_control needs to check hotplug disabled
state and call these internal api with the CPU maps held across

No functional change intended.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 kernel/cpu.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index e39245d9bffe..e7c8ced62ebb 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -2652,11 +2652,11 @@ static void cpuhp_online_cpu_device(unsigned int cpu)
 	kobject_uevent(&dev->kobj, KOBJ_ONLINE);
 }
 
-int cpuhp_smt_disable(enum cpuhp_smt_control ctrlval)
+/* Callers should hold cpu_add_remove_lock */
+static int __cpuhp_smt_disable(enum cpuhp_smt_control ctrlval)
 {
 	int cpu, ret = 0;
 
-	cpu_maps_update_begin();
 	for_each_online_cpu(cpu) {
 		if (topology_is_primary_thread(cpu))
 			continue;
@@ -2686,7 +2686,17 @@ int cpuhp_smt_disable(enum cpuhp_smt_control ctrlval)
 	}
 	if (!ret)
 		cpu_smt_control = ctrlval;
+	return ret;
+}
+
+int cpuhp_smt_disable(enum cpuhp_smt_control ctrlval)
+{
+	int ret;
+
+	cpu_maps_update_begin();
+	ret = __cpuhp_smt_disable(ctrlval);
 	cpu_maps_update_done();
+
 	return ret;
 }
 
@@ -2698,11 +2708,11 @@ static inline bool topology_is_core_online(unsigned int cpu)
 }
 #endif
 
-int cpuhp_smt_enable(void)
+/* Callers should hold cpu_add_remove_lock */
+static int __cpuhp_smt_enable(void)
 {
 	int cpu, ret = 0;
 
-	cpu_maps_update_begin();
 	cpu_smt_control = CPU_SMT_ENABLED;
 	for_each_present_cpu(cpu) {
 		/* Skip online CPUs and CPUs on offline nodes */
@@ -2716,7 +2726,17 @@ int cpuhp_smt_enable(void)
 		/* See comment in cpuhp_smt_disable() */
 		cpuhp_online_cpu_device(cpu);
 	}
+	return ret;
+}
+
+int cpuhp_smt_enable(void)
+{
+	int ret;
+
+	cpu_maps_update_begin();
+	ret = __cpuhp_smt_enable();
 	cpu_maps_update_done();
+
 	return ret;
 }
 #endif
-- 
2.52.0

