Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253512;
	b=p+WugKK3q8nK+nKqajWg2QnjlLgNINj/YSCMXFy4ca6Zrpf/R9Ztxhz0DTOeB1IvTz6g
	 PUDCvGZXy8kFmjPeKpxJdbwrTgL3PWQuQDC87AiuN1ptOL2L1CFubvpFcEwnzFOFvH0Q9
	 O/kkJQJgMJY2nldcJAiamNjpdbz4DNupeONJCTwSR7G505pseROhmliFMMDyrwJHPeWtn
	 QGbJyaL9fkoVaQuPudtei+bVNBIRmQAHDmbP0cvPGRb5mwxgD6FYG7wgDg21FPNHpSyjg
	 zBk8JX7Q31dazWrNoSNYiqxK2lfn1nfZSqg6w1/TZTjMUl0l/vPEm9jJ4aM4999aaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lU2YKHsev3ZI2ODq34xJSwPAsPVTHQt90II+gEYhLM4=;
	b=pJbtd6XkC4vHQK310Krj20xxrfuq89dHW9jxk9oHNLnpNVMjdpLPUIu2fhIqs26+iVuT
	 791Ez+BdRkJ440hEAEZChj5/L5Xt3EfwScDOIVd+Ee24NEQX9x0YVw+Z6Gf8jdwchZ4lJ
	 unG1O4GKmIbQGA7NYT3Ij3lz6q5OEIYC7tUSFtcaofamRegZPMns/nF3r/r3lKcFlUvOc
	 nYEtRrAaUYEjWeCVlsVVMWrM9mQQgzQVKJ0zwsJvgBtzq2PbLUuP/Ie4up5gIf49PB4UD
	 UZCdkJT0lS268n6XTJrkHZkD4pHOvO/lwIoDPcO8OIXyEVjUZfnNesyegRMFODt0aeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GYgnbZYA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1B5606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GYgnbZYA
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUSTj1472123;
	Mon, 14 Dec 2026 13:04:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=lU2YKH
	sev3ZI2ODq34xJSwPAsPVTHQt90II+gEYhLM4=; b=GYgnbZYAoSnabLqVkx1oT7
	Fp0QkUjnfftXyFMp/gfXfWmAKYHdrFKIO2pg/UQnYaciXzYqAXdOU+X/sU4MPqob
	6jTfUgOF9PAE9UeVmu8i4v4AV/hsd1xFIb+enjBw7Li5l3iYwZGnUu0IocPgR5fp
	W1nZGypqdT7DBtiyF4hTnyiZGZ1so5IFxBxVWtbLqKMGSNXhPflNG1OiOhDxbCXf
	w+4BfY9+cbhXlJPduvjnGNe8TF7OsON1TWoBOMIIiP/aF83zg5C7RYSrLJshLqzu
	uBeQ9wVSD8KrPdn+7PkIIV9MarWVz+zoyVpu25/5DBka69DieS2fE19aWmI7G27Q
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw19bh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:54 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJJLj815539;
	Mon, 14 Dec 2026 13:04:54 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycq5t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4rAX5243576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:53 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F008458061;
	Mon, 14 Dec 2026 13:04:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D3D158056;
	Mon, 14 Dec 2026 13:04:48 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:48 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Geoff Levand <geoff@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/ps3: Remove dead printf() calls from the bootwrapper
Date: Mon, 14 Dec 2026 18:34:46 +0530
Message-ID: <179725330884.40760.203879446968983122.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105152737.359236-2-blum@kernel.org>
References: <20261105152737.359236-2-blum@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fe977 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=L5Uwm86lNGJgRHmXA_4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: yGneRRTU0qXP2JkBGH6QTY7H_0PYyNZy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7dPhEyXRbHMn
 gsjeifEKVAf4ftZBPZBMqE8QYBGn/7cat6cNjxRNmvnx6ynWT1QN8/kFkbHpL6yMCuOee+R8txY
 IMwBHVTOaMRdoUIfoj1pEqkGpbb72PU=
X-Proofpoint-GUID: RsNBKSataw6XrfbVrgiaUf1Tch79y8Le
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0Enzaqv7H52F
 NEsuDB1yxUjhrJudHW8HNWMjC4jRqLXFbTgieHaa03ALbBA/kC2ON9oQg9TC9avm5pYxoqgI2ak
 mMeJbsDHwk0ohJWdGgsv9yRDT3ICglwfatswEnhaAoMDGNO/0BDYx6lJqJZsRYKa/nOFZ7MPabv
 vgIiaZH40AWOGNPXPEz9IDBp/vWTJIFHh+zIYkuo2NVewQU4MgVapdX4MsKFoatPcwI0TOfh2P/
 RQ29+eneUnADpL8ffRXNikA8/a0IZZkKyFahHLiDVbzcxM2hlDTGS6Qsy79WZx5McICmRmqLSoi
 6ALjCV7Ba6OJQ6Xnfh1Aogbqhw4uimGW1U4fOempQbOYkVyMmcol34njkIF93Vff8iEljf+vDQc
 cI6DCgnZdj4IPEC/pTPR8naZupqUFNBHlqSUmNbRoehn9a05XCWD+7uwWNG2415Qjbgmh7l0+zs
 +PLW5fjq/jjwBaODGPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Thu, 05 Nov 2026 16:27:38 +0100, Thorsten Blum wrote:
> The bootwrapper uses an empty console write callback, so its printf()
> calls produce no output. Remove them and the empty ps3_console_write()
> callback. Also leave console_ops.write unset and remove now-unused
> header includes.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/ps3: Remove dead printf() calls from the bootwrapper
      https://git.kernel.org/powerpc/c/aa4738b61aadf513e87bc34c760f52f85e97e515

cheers
