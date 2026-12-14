Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253527;
	b=AWgqsWDL2RJUTc77fJ5L8ayGt0nC4/ViVMiqEPS5/tGWumKf0piDPAD5JqmZb+TrPQNK
	 tNTmgs3Sw/bV7XACvpFsmygvXqWAsc99+U2ZgMeV16pH4ibqZIpRcbx0NiBM3ucM2FF37
	 3M1SPmlhxm8RIK7LLGwo+tXcjnjvzxIKmD0VzgMMlfHHoqNZ3E0d8e5UxsP0P/Z5poNiv
	 uIyPB4IAL8vsJ7hoKF86xyAWX0Le5eiOOOztDduyEHv/MIH80BUY7nNne0kn4ycaQNCNi
	 xxswpSl5lBpfNsa7ZBdjacdg1uWZ7eJqTnoAyRTgr1hMvwVrWpq5cU7+8olGxJ5V9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gSyX/blFKrevR5iA7p9WsWFI+tm/goVjvQ64b2neEe0=;
	b=cpF5cXqDPBkTLuJf/vwwzm1U+DBniinjF+fKDH6amILhwF1Bq+3gegbkfl33szrRrFMv
	 0Gf1fItLmLYaHU+sDxVIcLipbI/4ydBOj5IE3A+xNd5t7ys3iPB/p0BCGHouqWavV3FGy
	 vGB8dUrlfpr6Xsneyr93szbkD14MXHFascNsmbvU1v3AWYR/gza7r68vNpg17bOy5W26D
	 qDwzwAQ6EPSviZgLht5lSQ9PboBuHC7OVGZ/Di8C/TdTEEndDpqXRhjnNX28Av+622zDw
	 gtcLezkOoQ68npFxwSmm1PxXvdkAa4SsLIBiIihsff9dSpjrDonzLKPTnxEgP8U9YFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W915U5jQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F15606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W915U5jQ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUbLG3997428;
	Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gSyX/b
	lFKrevR5iA7p9WsWFI+tm/goVjvQ64b2neEe0=; b=W915U5jQppx808AigwSivZ
	hEqz2EAyDbfAUL6y9RMVngaD9lBxXQFK3mYUPnz0t5XtV2yTo7Y4ZVvDAKM9BzaT
	8djMUfUTsiFKv9oo6U90akMLKuQFVHeLlWF8Kv4VR3B46GHw6ID0zbbHkenE2+AJ
	7rif6sg0PwhWFDPOI8Gc+1dYtcXcG/3jZ0qPK7aXosLaHRJ07jguD3hX/3BOpdX2
	ixUzdiGIVfQcQzEl39gXl/L51oJXO0VNl+7GKXrynSp+60xRkUUT3uWUQXH5iXAk
	UOGl3d1RtEX6AW8varnSAZUnhk+QwnCiinE+XO4kfyYAyaw0ttWmfCc5Lcu25+pg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem99wv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJNdG815566;
	Mon, 14 Dec 2026 13:05:10 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycq7g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED59J41966830
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:10 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C0EF458055;
	Mon, 14 Dec 2026 13:05:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 982D55804B;
	Mon, 14 Dec 2026 13:05:02 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:02 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        "Rob Herring (Arm)" <robh@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/wii: Remove redundant 0x prefixes
Date: Mon, 14 Dec 2026 18:35:00 +0530
Message-ID: <179725330882.40760.3448630863122641004.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103170305.455444-3-blum@kernel.org>
References: <20261103170305.455444-3-blum@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2m1NkrmOvsIL
 E4rXb9ZYrK+6Waj/gSkxqWqdtdqpHEFOmSnDv54F3VU0zkVBQqR2OAAKfJQuaYuorqh5LFz+bpH
 uy+d65H+ydxh8qEUq+7KdKmpF+DILsE=
X-Proofpoint-GUID: wPsLsddjLqf_G2uF9SUjqLB7pXUZ6IuH
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=LclfTXndaNzHOPvC3mYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: hJNMzJZdC_LeFQyNRlynwcIwbq2Dtpfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX9LElkUm0eUFg
 wiHcRYEnZEA765ghhP3klSDnbk+A08lEAbzf6heiNP4DrVaBFIWIyTX9w7sIKFg7cDBkcrgbPxF
 1k8cD+qcLOmfDx/zSvBElKqj2zOm5oE/hjvU2qF7UplHg9gSAp6GZspBl8Uodwn4EjHDmpSLMF8
 5sRf5UHZkCo0ZPFyfJq24OlDoOHvmzMtnQeaS4bym58c0HGMwv/1MWRy/RYt+8LhC9K+E5IbVmA
 1p26g3hLq7rtAPQN9tPILBSFV7Uxy1TZ0CU6G448yjdigbUrru/yyGTWbqr/DMoapfIkzj465Gi
 n7maeWiTxejrLujLD7q0QOWP9aqIPjgvJSp/7P64rn9RB+PVH7Xp8kxeos0SYf8Z4ppvpG6EJaD
 Nx6wPkH+CvoKCvr/Q2qwnOJvzY7H3W/r+8PF0YuMCJIpeOa2YdeY4LbqQSHpOolNiq5xWVrkHjT
 X0iYHRO48iLlNSK5jUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Tue, 03 Nov 2026 18:03:03 +0100, Thorsten Blum wrote:
> The %pa format specifier already includes the 0x prefix. Remove the
> redundant prefixes to avoid printing 0x0x.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/wii: Remove redundant 0x prefixes
      https://git.kernel.org/powerpc/c/2cd2fb08ba168e4f3ff28cc38b9a9f20539f9273

cheers
