Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886036;
	b=zzITgOZ3NGCbCQ2ktw+qTlFjs4L4CTjvib9jPTTXn+p2K7ZiLtIrYM5FnTDoLawUv6TT
	 4HMEfeAyqVqYn2QLzLG1w44M0YxG8gDYgsNmc27G6UAxxUcAhp0dzn+w3wXEHlumSjo4O
	 G7G/HgZg/cj8B9wQ+NCDY9H9qSjQxuNr1Q31YNQY9ddHc1k5/wSysxIEyQ3lgfgCdonGV
	 TfXMLNr0WckTnoIUhzOabKntXDdH6/lljrqHu9irwzgGAZfkntB7aD7MzrQ8yh6tm4N0Q
	 EYhTlMIY6KbsEP1IZJlVFyCr981nRi2KjHatO6581QRO4VOPTSVNpAsDFmAiEJ9mjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3y49fM+gXQElUlkVUqjQ4q1rTnYVefYO+jMozFG/yaA=;
	b=4Y0AFN7KbHKFZXAHYU//lpM0kBy5F6XtPz4AmKBTnwufIvkjnoh6X1YD0Uw+NK24r2wQ
	 XctMSSzLOb7mbQKfB5mG5/UJK2AvDfpMusqy1HG3W3YX6k/sXhHg8B1mBSRn5j9ITGMQE
	 0WHbMdEr6Eh2gZJLJAFxQO3oDhYI+QvUvGi1/nt4QwLCw18xEHS8XA128d9TQJyk/i4Qv
	 Bed/mqI94pgsAwdjc4rZXpXyCop1oeGWam/uwZHA5he+L+gOU8c4FfqhyjUMkZeVY0OyX
	 18caeQZHrXhHAOe1vuLfxq8SGk70yN/bMYCvh/taKt0diwIM6RM56kDf5ys3JsLt4MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="Tq/YRa5W";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E82606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq/YRa5W
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA61uqQ073185;
	Thu, 10 Dec 2026 07:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3y49fM
	+gXQElUlkVUqjQ4q1rTnYVefYO+jMozFG/yaA=; b=Tq/YRa5Wb9Iuyd4u1Nw9vA
	oBxCmrZDz97NNmMh+58X8/nTnLlgnP77pZBcDBjwNb0/n2Aw6bvAYaGtNd8OZSv1
	EGt34ro/zdyBUhULEFWdFI42TWGxals7NxtJHiaQDSrw4QhZrQbSLpOZKhGGoJwa
	/aWeD6yJj0+f7cFtuZlLl0u+Zfv7Y7GAZceFhF04KGzDIsVWRBr8ZsvH7URi2Yud
	o8EHMwfItwfVjxQB4FqlylT64KkyfOyIl/XdOLlk/COyv81khbaSR58EjUr8C6Q+
	x66xwqAufBV/VXGeq3ZJJJxt5AJ50K+Bw9PEh25a4JwpmLfKCC4bQ0gkD02WAs2Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43g1fy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22RGA3523621;
	Thu, 10 Dec 2026 07:00:24 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurtu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70ORR14942862
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:24 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78F3058059;
	Thu, 10 Dec 2026 07:00:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 27F7E5805C;
	Thu, 10 Dec 2026 07:00:20 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:19 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
Date: Thu, 10 Dec 2026 12:30:18 +0530
Message-ID: <179688591765.472712.5166398300817522434.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203184304.2549750-1-julianbraha@gmail.com>
References: <20261203184304.2549750-1-julianbraha@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXw0wpOd40zrGB
 zh5d88al0qTxEWzIsiEeKc/DC7eO3KBA9ABxReFbevvEFKVCyyBekYmCSFA1WNb7qhoJqTnO3bd
 E5pVJiwMVySgVvleThV/S+pAeuPjQ6BLxvsHB84JtlRoqW+ivtbuZHvsnAEPKiVtpimAuXeWBwB
 d/k8GHOFYUbdopgrah3ayD6N8Vf1RbjVxrhK48sdmQCGrNfBRPrGx7mV8jQ8mCbHwi+T25KQqyG
 cQ44a2sYzZTun5rCenAOtMR09aTChO7ohephLJxsZXNSkd6esFNk2zUsVlJos+X//gG/N0G70UD
 8W0uyrvm1nUt2Jn5eNUJAIMt0Mjpl6C+3HVimoZyU+vQhno/qPfKgAaXDCc0o0d1IzLF6g/r8XE
 2uCGiAM8mPX2KlwECIl1h1eamtk7f38zLBpIo10cSGnHWF0zKPyzz2ydwaT7ar5Uq4cest47YJN
 YG5kixWo3Cd06k0cBIA==
X-Proofpoint-GUID: _CdsNYwM_5gdvlCyHexMsQJDirB8MvYW
X-Proofpoint-ORIG-GUID: 4NC77IyXw-KsDt6qUj7eM_QWpbIF7GKU
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a4e0a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=6azR9fJvL6q_WNXp4X8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX9hz7DEuy9nEj
 x+yvsKD/LQ8+84VxYN74cvjwKfmGCOTCcTOECXXYKyFMDazmQPLl/inIH/UVT9jeKwc3w7fPJb/
 g71cn6f0oYf2glU5FhyS9ojp22kfm/k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027

On Thu, 03 Dec 2026 18:43:04 +0000, Julian Braha wrote:
> opal-tracepoints.c is currently dead code.
> 
> Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
> and interrupt handling to C") removed the Makefile rule to build this
> target, but missed the file itself.
> 
> Let's remove this dead code.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/powernv: cleanup dead opal-tracepoints.c
      https://git.kernel.org/powerpc/c/8f2313779e81e8a19bb997aa33523b27c004e470

cheers
