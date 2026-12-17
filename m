Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520767;
	b=CGrb5mrv/NvYz8BtSRtFpfDoyw22j7SsKa4jl28Qq1Q2V8qLANF/jtO0GQw4kQRpau4L
	 jROijYbuCOa/VGSaggFBuzfkav6dih+oudPRzj+5fNdAqbMv4baeJDN1urzxKYhT5Acoy
	 kiin41D1iJAeT0Axzn8H47xBreALQdqrmddMOv1wlsEikaWsWbRa8WutJ0boH8ezTuuY2
	 4w6r98zRJsIeu3dfCN0CQu8ExfydQX8EWX+KrVzHCaM81H8WEBWotKdcAClg+W9AMHgk2
	 o04C9VgNhM1+lxrwbb/B+0uJkX4MDSp4g6V0EH3TZG3Nwff90W+BdH7FFB2w9+2RBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yFWCf57qtyqed53wMJUAV/y/KT2p9tFvh8UVfOxA8pU=;
	b=AN0ncxBEPdQPpyRzIGjyeXfxUCJzcO/4e86kk56os7SlhJYgGwXbWtFbd5/JMcXjS58g
	 ueE2ivocznQb1Iafe1CjV/K6SLAMyWj5sIoARpr2IBZzVFCJImM9jY/Tqw8ALJJC4MYKm
	 QsiRCK3ghS5YtJ3S5Q7Y9iHdal7VVKNr7V/OfeYAdJ6ags6rBzHuxvd+UPyRp86eNvYq9
	 EBdHPze5b4hfzwhpXtNYlajwof4G+tUELPzT1r8c4yMQSh4BBExIJVoYQQbIj+SjcijXG
	 m8SWRnss3+KuJnbd5teN+rjWcOU5V+g6eX+SPdx9i/uJIpledv3XTkcgbZoqBgYflQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="qZAj8/Ur";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90732606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90732606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qZAj8/Ur
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFFa7V1570064;
	Thu, 17 Dec 2026 15:19:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yFWCf57qtyqed53wM
	JUAV/y/KT2p9tFvh8UVfOxA8pU=; b=qZAj8/UrHSAI4bLOTlQZgKs1zwJPZY9BA
	iHYSnIsP9/CyUS8Fst7ERywq1lbM1aTXp55qOHJtfUqRGd0UOieTrMo7G9Kb6Avu
	WwJEZjF+bukasEBac6WOeoep+orR7JDuNHpOKOhigcWlHwhCw1eAtpss+MHRcwIc
	GgwXV9aMt4X+CRjzpSR/mkvHVPFOKR7hn8oR+krayB0/NXUAlNfrhvfNMtQZGOPt
	2Biz/6CvtTNfxGr+GyWzMzIvT1KlcBkq6BuIPkUPyq6aTXoyOINqAlA2LZlK2Lg8
	5xqgCHbc/qNG6YzqtYT14+0SW8e2pMghzfIYkH+nr51455EjKHKbg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg2tkx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:08 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBYOxc279491;
	Thu, 17 Dec 2026 15:19:07 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbfrw4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 15:19:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHFJ6XX16122542
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 15:19:07 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D458858052;
	Thu, 17 Dec 2026 15:19:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B3575805A;
	Thu, 17 Dec 2026 15:19:04 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.124.210.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 15:19:03 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: linux-kernel@vger.kernel.org, tglx@kernel.org, peterz@infradead.org
Cc: sshegde@linux.ibm.com, mpe@ellerman.id.au, nysal@linux.ibm.com
Subject: [PATCH 3/3] cpu/hotplug: Reject smt control when hotplug is disabled
Date: Thu, 17 Dec 2026 20:48:32 +0530
Message-ID: <20261217151832.648950-4-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 1JCwjyKxQhrUeDtF7aT7s4TVXC5qFjRr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX+iTF4Rxhuz0M
 JuLtGrXC/xvKpjHW2MzirC+YTbCKbloq8a8uiJxqieVZcfE5J6tRhrNGiSiRgtqk3TSpK8NmGE0
 YOTzenCJ8eCPgcxkqHG5OuC9kvX1yEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX7DDs8Xu0lnWj
 qu2TFDRVKXO1i4OiHmmz9z4Sq0LmU6fTknSUO5EgvV59OTTilCoyPUuOVguvRX+e4IAHYvwvO55
 vUc8GV5Jr7T4Epro69UNgt2uoa4Sj1RzxAM7TVqQqbToCK4CvrO+eo8cEIS+pk/dhP3W/VrD3Vp
 dTbvpsWBvR6CZTTcoH61f3TnF9dP2Tzmnz684jYBr+vj9cIpzogC1MffDI/bA2ZDRvGmPFk7PUg
 yF0rYwVZA1tDwcaUSGI4CL9r0L6pz0N8zESNZxB4zMcAr6os3AXWOPb3PJBoTIR5OWfVuuSszhz
 xdhe3qoJ3cW3rC2mWgmiMvFciGkkROEpLwzZvCPRV9lP/vg8+xBus/NP/3SfkIVRsJlvp7CFxrH
 EUNFZVZK3l4U5NB6INBdu+DHmyuObBwKgCrLq6wiOtSCDGb2bUy86PE4QMELaoQTToLK8nXjiIH
 Ux7EG3AQQOfzsnKO+eA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b23fd6c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=vgl87EogBUExYny3DjMA:9
X-Proofpoint-GUID: 1JCwjyKxQhrUeDtF7aT7s4TVXC5qFjRr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

Current smt_control write allows to online CPUs even when
CPU hotplug is disabled with cpu_hotplug_disable.

Though practically hitting this is rare, there are few issues here:

1. __cpuhp_smt_enable ends up calling internal _cpu_up without the
   hotplug disabled check. That allows CPU online to happen which
   is not expected.

2. __cpuhp_smt_disable ends up calling cpu_down_maps_locked which does
   hotplug disabled check. Hence returns -EBUSY. But cpu_smt_num_threads
   is saved regardless of the failure.

   i.e consider changing SMT from 8 to 4 while CPU hotplug is disabled:

   cpu_smt_num_threads = 8
   write 4 to smt/control
   cpu_smt_num_threads = 4
   cpuhp_smt_disable() returns -EBUSY
   Actual SMT level remains 8

   A subsequent write of 4 sees num_threads == orig_threads and skips
   cpuhp_smt_disable(). The requested SMT level is therefore never
   applied, even after CPU hotplug is enabled again.

Checking hotplug disabled state beforehand fixes the above issues.

Fixes: 215af5499d9e ("cpu/hotplug: Online siblings when SMT control is turned on")
Fixes: 7f48405c3c34 ("cpu/SMT: Allow enabling partial SMT states via sysfs")
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---

 kernel/cpu.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index c55718fa48d7..32b8101b49d1 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -2949,15 +2949,20 @@ __store_smt_control(struct device *dev, struct device_attribute *attr,
 	cpu_maps_update_begin();
 
 	orig_threads = cpu_smt_num_threads;
-	cpu_smt_num_threads = num_threads;
-
 	force_off = ctrlval != cpu_smt_control && ctrlval == CPU_SMT_FORCE_DISABLED;
 
+	if ((num_threads != orig_threads || force_off) && cpu_hotplug_disabled) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
+	cpu_smt_num_threads = num_threads;
 	if (num_threads > orig_threads)
 		ret = __cpuhp_smt_enable();
 	else if (num_threads < orig_threads || force_off)
 		ret = __cpuhp_smt_disable(ctrlval);
 
+unlock:
 	cpu_maps_update_done();
 	unlock_device_hotplug();
 	return ret ? ret : count;
-- 
2.52.0

