Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253572;
	b=RKAIhtx5fdXoGq9jTgzAqZXxm2+YVJ1XdlfTg67HGBCFnOrqogEgApmD0c7v45U2ymcf
	 55EZ7Xolj7RWkufJdrq6IwPNTrS15RsMKUABZVlcsdCW+qrtuj7BbC80RKTSmeUUXDXAT
	 ZOqcAUK0DRUYiPvEh+5yPcPjKHt9lhdQ+N9RScUNC//v/+NOSOwFypb0kiZc74GID/Szz
	 ZJO+xOpvyPqTK0lhNm5ZdUDi3fM0Md6KN31Gn1gR0oeR0bycJw5hi1pzDs6qmc7vqHPhF
	 eb2X7HOmjvG8tycGKoh9q9oDqsn7aes2vdOg7EqDOEZVZSFHoGnKLOul8V7BOQfO6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fneTM+60CqiMDrTrCUfAzodX29lemg5OKkd5WbYUxq0=;
	b=jIJ97d0xbWKbt3sP0IPww4S+01HW75IhrBegObzf+fhp632aZXnZoM2IAsLeb1fSkNiI
	 DTOx0PMIDvUIcN8YWOFbIDpR9p7ag2MTNAT+Mgv+V/ArgQTFEDXiU1B/7p6S3qiqe65kp
	 eJDtSystmgE4HKyPKJ1Z1ZeDlAOf8Z1mePt+NHo82Ac2gfQW3TbepDdiQnR3GoJSluZit
	 UGkcAdYO5zpvo/sKlz16V5vh8MNLVOLzn6G8XmisDSH/47NnVSAHZkzmS1mJmSa9B5SS3
	 jqtgYy69A+H36qmUyc5B4DFM9b5MWU3IbULPSf/23kywbD3GRatLJJmcMFGmPNBX9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6wY0gap;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CD6606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CD6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6wY0gap
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUBuc3997063;
	Mon, 14 Dec 2026 13:06:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fneTM+
	60CqiMDrTrCUfAzodX29lemg5OKkd5WbYUxq0=; b=q6wY0gapyOzhTI3tRNvEXM
	1p9AQUAQX2efOxJpenTh09RLl6QYOKoOcxGuSoFaj51HSnBgAgBCtV4DHu+wT0MN
	rsj7kWWh0NleAj0Gbci8pKS4VQmG3ElvHT0DCt+BiI3X4Mfxs0YAEuxCSCQ/eZmR
	LcCpjLvtIsYAxyttcTcl+R37jVIHPrv/d0OhqXYD1842MXyT+3fNyYp2BGVQ5Xbj
	IKsvuYAIimBIUxNnAqhi6LC1Zo7lMdwVnHwMLbxL6lqc1m+AYEJjNbGxfrKs0kLB
	TLH9cAw/RsGXQyOMbxW1DgBYM0m/YYj9Y3XhVKlKK1ENeMta/M3YW6bMKnkNNRJQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem9a2q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJfn7083151;
	Mon, 14 Dec 2026 13:06:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvd20u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED56m524904360
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F99658062;
	Mon, 14 Dec 2026 13:06:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A4AAD58061;
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Srikar Dronamraju <srikar@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] powerpc/numa: Enable coregroup support for shared LPARs
Date: Mon, 14 Dec 2026 18:35:54 +0530
Message-ID: <179725330886.40760.3523208435338647290.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210055039.876844-9-srikar@linux.ibm.com>
References: <20261210055039.876844-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5wVAYhKnICJr
 i14nJZImA1DphDv9VLABmooMx3B+lRLEdLjKYQr+sQ4Rtpwsk4p4mGlrk2laKZOnmBDG4XeKIqv
 WSfgGwiod/w2EQqL3XkVZAN6BxHt+7A=
X-Proofpoint-GUID: dXUtJKbzHRw5ZCZG2awOfe2U5U0BZ9SB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe9bb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=Mv6gk2MvYrTHHLz2zuoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: NmxL-B3NuiikFFXH-_j9LAe7IVpsqGEF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2mRzjAedQ/JF
 kunHJpY7dg5/eimEc1wYbgg4nSnFtQG1lpM/QrPxN0G2i1NijvZZ+OfFFcU52UbZvXCKQYJquCg
 DpWwxkgUSu56lYCyWs1ElzLEGNTHty5VpkWhQTsZQj/c4FignXdlBGAFmsDIcEmBofsUsY3rHvs
 6h9DT5KXneYhY5/gj3I4xLEnWWHXJ1OsDSQAlHb3Ag8a0aKbbRDIzlAuHgqwuSp/1qLWjTjK8aS
 fdl+BOFsHMSKrHXaYZucu8vyxwyvX5LrrX27rvgtRqdRhD17Ogotw1vRaMYMIcsL92H3YgCdyT4
 c0/JJv3pqsFhspbZsZPSJz64u1DZsSz2lVZkZrNxV+BcbW9nUy+kb3/f9oF5g4C/dzJJD+yCJKv
 4U9kD7wqvsnhQEWWaazDbHwrhdtez+thoEALIMYPZYrt6yU1Z+ymdgorwy9tciBg96SYszUxVhV
 hx/Cfje68sHM77TxYpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Thu, 10 Dec 2026 11:20:39 +0530, Srikar Dronamraju wrote:
> Coregroup topology is currently disabled for shared LPARs even when
> coregroup information is available through the associativity hierarchy.
> 
> The associativity hierarchy differs between shared and dedicated LPARs.
> For dedicated LPARs, a coregroup level is present when the hierarchy
> extends beyond primary_domain_index + 1. For shared LPARs, the hierarchy
> has one fewer level and coregroup information is available when it
> extends beyond primary_domain_index.
> 
> [...]

Applied to powerpc/next.

[1/7] powerpc/numa: Remove redundant coregroup enablement
      https://git.kernel.org/powerpc/c/c773abb11ed561315a63ed7b22fb88930a957bf5
[2/7] powerpc/numa: Consolidate VPHN associativity lookup
      https://git.kernel.org/powerpc/c/ddbc9c4bcd69fff58349cf883cd6853b20993538
[3/7] powerpc/numa: Factor out coregroup availability check
      https://git.kernel.org/powerpc/c/f1c5bed16066c02b4f2ce1b6b38812ba8782aee7
[4/7] powerpc/numa: Allow coregroup detection when NUMA is disabled
      https://git.kernel.org/powerpc/c/c85110dd1c262171f2c396f8e82f2d133a22d5b0
[5/7] powerpc/numa: Consolidate associativity lookup in parse_numa_properties
      https://git.kernel.org/powerpc/c/6dd1ff21e2f81f2dbbe5f804e2095e0dd9cdecde
[6/7] powerpc/numa: Extract CPU associativity processing into separate function
      https://git.kernel.org/powerpc/c/ba6b78c97bef62d7f3c4a89620c60174c0f7dfdf
[7/7] powerpc/numa: Enable coregroup support for shared LPARs
      https://git.kernel.org/powerpc/c/5daf196f49da6bb50539b609fce12f363f1ff2cf

cheers
