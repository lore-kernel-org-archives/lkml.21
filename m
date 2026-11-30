Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041617;
	b=Z6sHMJVb9LI+I31egenF5ate+ly2uNGHLXs4puqqaeEUFivyxA1xrdjcIWdxm5C21opw
	 gwZt7/pXaropSBM1+lIQbD4jVPxMvL57WZiK3eLur085dSsClpVpoKFxUcqj9Se8ynUzZ
	 8vWQ1XWSqisY+dCJRMunscglbXnrkRvvevyeA5KKIcLZMhP028qY62L5OWdTx826JGOIj
	 sH4FMxQaOhhDPuyHQWUEke3UiVHK8Jhvg9ikUMWZAGvpoWuY49pFn4cTPTGBtVVfLkEDd
	 7UoEfDPGNI18+zMxZxHQxsZaAf0RZDedk8ti5QVcMineq1EyZkgl6UbD/MoyF968lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041617;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHR2GDLCCrdQLwqwF0ZtM6rLyd84L+BDdED3H/njEqY=;
	b=wwSLJ0J0Yhqv4y37BekZ9zsvNDYq4/sbQQCulevyVaAEDtuXtdvntJslF0cQkB9tM50w
	 AHFaamGrauqnfodfbJfiqgiQBxaUoqaAGQKCfL5hrG1iTf6ONr/3JuzJooIN3Rp9X0P8B
	 EiqbucWtevr8xrneSehjalf+dM/dlYZf/P7+SGLUOVxewqehCOmfJBriIUPpDjf2Iz6T3
	 N7SCLW/eNeWdJJbSZaLcNhBLdRaM5EjjCEK38aa97FTCx5X/gLR0gaOYsiT8OjR3PestO
	 jKeC9gmkm3MtIC8vWUJyhFzMRizRaL3KhZs03pjNr+Nrahhi5Dz+eaH3eGYKdQ9ZdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TgdANpzA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30123606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30123606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TgdANpzA
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YiLJ2800062;
	Mon, 30 Nov 2026 12:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eHR2GD
	LCCrdQLwqwF0ZtM6rLyd84L+BDdED3H/njEqY=; b=TgdANpzADwr4Yf3lVs3iFw
	nStx1gxCg4+8rYcoTOA4jAUI5W5MYm9gKFbrG4HwmzEBVX81WosMSCulBME0Hh9U
	zZiUuiT2EgbGCK81JTkwYUuJcbM99hLOMPRfieuwyRMsnHTNI0TpOXhAe5xLCELH
	2WOlS0DSricEN1vFvyazv8gqpYeuvt8rsFtzeLijKkSVC6olUqsx2rDO7g2rF6nq
	4HoIgwtcVUrQTOg2+aybyJ88LjNTK1T2ZHLonxd1TmQLox2YpXWccSKIH79XCyTa
	NOJG9hCRDG+3FN2x0h8Yp/iVcO9RD5S0vOLKBj4S/KnZZJsdzEiDhNJng22Ngzcg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5qq0y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:24 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YHKE3927104;
	Mon, 30 Nov 2026 12:26:23 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s50r9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:23 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQKXN48431606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:20 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2893E20043;
	Mon, 30 Nov 2026 12:26:20 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 224F620040;
	Mon, 30 Nov 2026 12:26:17 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:16 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Aditya Gupta <adityag@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/kexec_file: Simplify add_usable_mem()
Date: Mon, 30 Nov 2026 17:56:15 +0530
Message-ID: <179604151697.510846.11331021460121121022.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260916153149.127278-3-blum@kernel.org>
References: <20260916153149.127278-3-blum@kernel.org>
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
X-Proofpoint-GUID: cDhbUgDsh1cp1GEZ3_ISurROjAXXiffd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX9reEAup7Y7en
 bsyc5Ljl0DHOlE/K3Is9PSllckw9M6PczviEIy700xmjiB8YyfiyQ1yqcOnNl93Ac6OhlISAAkC
 lbkwbaJSPyqICt2p9t8xMp1YpAnqnUo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX33T0MokUz7rH
 m1FyOJgkBB36a/JLEixH1uxc+QUPfYAi1GylbKm15qb7qEUQgwA83Ok7mCt339Uw1qVUJ7t4SD7
 EIPF5qfNr5YrdYUfP67dkQpFajPXDn+WttQyB738VvLyxEyxmP07GldcUOGHpXAUmaZG3TI/I6K
 ME68hyn3D04nmArp7hbQFtu3JFaZkI30ukNmy9wodKJNgO6oZwHR6f+Ej9MrlSUP6MYt4v/ISXN
 zGV1+PENEqP4+7cjOkZ3ljZIZgLyFfrmGUZ4u/Owd/YtITY1xzFKYR6RC+7YLYRlCw1oIfOhEtV
 mNAiykgOqaqsDR+JYfFIvuPqyGQkrQ0xmAn95Y3jMtSS+OzDWGjrOpixiY3v6DuAi2r6Q6jOFSx
 avT8tmEgX5y2Y/pUCqkDSamrfg914cHyfqr7ep48FWXneePqzOo0XgS67zAQ1mcrvxvzUVlGZFE
 Ut78Sl+ZdpWYTl0e0yA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0d6b71 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=V9fIVY6CW5wdaxHFTkMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QF49uvfC2RJwoHSH489zzagHhJCglccT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On Wed, 16 Sep 2026 17:31:49 +0200, Thorsten Blum wrote:
> Use max() and min() to calculate loc_base and loc_end, respectively.
> Skip to the next range if loc_base > loc_end and drop the now-obsolete
> boolean add variable.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/kexec_file: Simplify add_usable_mem()
      https://git.kernel.org/powerpc/c/35716a2bf2d9d1b1300727e4ec2197814a04334d

cheers
