Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886061;
	b=XRb89thTFc4ceYr5Vx0APWnWnEKkH05BV2yo0hl4eZGGyls7YxzfElJkgkwiyfqwIlgk
	 0BpoIJGK1PQMkpmT5q2+XDvPuVMlN3EnQsFMnBdSbW6j1l1ZnHI4hqCEkplXYn5v5c69H
	 sFwrVRH5GLm2JZdAd9l/S9G5Nw47JRIsMrWpOtX4yAPGkC+JuO3yIUUyqwZhyhCIneBmf
	 S9uIsYOi77OuwyF3AOE5W8pvM0fYQyMZ3uOEd3MzeczkGJjjjjFVgl1yADY063VGH6bvF
	 Ab8A9LPaKY8bPUvdhx1IlplUIgx4GKcEprozkRIavnaQNED3/p8QmMg8YNBH5LDQoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o/UQiS4HO/DQVK3JbrFSECJgekGymfiLqhQXTT8b8sI=;
	b=xN7HfTyLlAbBuK7k4cPQHgOsw95Cjo7n8m67htW/uSksyCOVpNYsV2eRH+2kYU8O6gvJ
	 HBHc5VulR3J90cYXGB400WTsEMQeWCCmRiPa9kF3IG7N4S3UYO8l32oDCTQ/6p67DvYmY
	 grMUlyl21ky/sb3v/RFEDGRb/FDRQroT7JtrqpG47UnHVPTmMTiJrlEuZ6KG9HlMLKnbh
	 ZK/m9Bn2sehKKgZKEeqxG5hUcBany+BR6qp9CzuZ+NaL/VQE9MzLjShwDZkMp1xoaLoQ/
	 gyVf2CKJF/YOeUKDvgWJ+E+OrpsD2sdPMBxL4+CJ1S9nh+rpCWiPaJOGvJ+CRRiz1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsg7ZGU1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440B1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsg7ZGU1
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KO57s3495380;
	Thu, 10 Dec 2026 07:00:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=o/UQiS
	4HO/DQVK3JbrFSECJgekGymfiLqhQXTT8b8sI=; b=Wsg7ZGU1FCbJQhu84snesR
	+tS34QG1vsPWlu7fmuZPnxJDr/h1MT7fM8U3vYQcAxejQOk5ryo6uQ6nojse/PJg
	lfnidujHOEvqS17XDPyWsduQR3BAMxre1Yaa3UN+3WNQf+Lwkg3OzjBp30f8qpwF
	dVMZAOIFI97tkG41iVFtJwz98KTTWPTMZ5pjjBsFrgb+Xqo/UXYOYL+cI+X98//R
	o4yj8K3+HDRTo+Sm9pmJ1XZp/fVCz1pVZAjMgpq0HHpk38WOtK7JYs9CLvUfpv7R
	HZwGZ/O8DxGEzXGJvJLJp7f3v7eA7vdLv1LlaIk1dep74z/+8In4kScogyUvm5xw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78um063-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1xpJS1052906;
	Thu, 10 Dec 2026 07:00:32 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cr00-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70VNN14746308
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:31 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 81E6358064;
	Thu, 10 Dec 2026 07:00:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3820F5805F;
	Thu, 10 Dec 2026 07:00:27 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:26 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Manuel Ebner <manuelebnerli@mailbox.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
Date: Thu, 10 Dec 2026 12:30:25 +0530
Message-ID: <179688591772.472712.15773797324300138681.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX0piAWYr+/gV2
 e5F3Fr2LGSPwkJf9WBAzGyK0OqO+g9rEE10ratjWuqHOlpfGSly6qLzw7ooiZViqw5/wAyOtXm3
 pQfgHHGm3IRbYcyy6ftZ3Dwp8jfhjtvOLI00P/eyEwFFahzvF6lxepFgvp/pKD3+onUgpYvYU75
 0UvWDNZkMSk55cX74ADYC3dC8SlsKCL41pEIY8GwZfmuZoTLqENjgrkxTJI3F8beOlKuOg+D2T/
 XgxcCC8Cxsv11mp9SQQUT1sRXrbA65v8euGJjZWsmyQ5DCtaAC00YpD0sfQ9xmLImrqN89lQ3DA
 ysMkbxI5+lgzihA4jDDIAM7mp4UAPrZjN25JGn8xV1irhZ5sR4feivG+zF81kxkapH+basRuLIj
 uy+RzhJyf0iEkf9YYCv3HIjDlKzFC1+lN1fodsi7D1hkmrvUnJBaDg/HHiEeKICM1iJF1WlkkTr
 VVVztBtqyIPYlQkcVxw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a4e11 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=xGu7Eh7ps--j4mfFvigA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: TbHgefHoBxYJ8DMGBcuSHfAh6VokxhIs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXx52r7te88erM
 IUmBUkhweNdR7OfWF4xXxjbBFYRDcL/dsyhUP3w+xB/27po4EW1REzHn/lxnOVGVK6mmrONhsT4
 kKL81X0a+bEOzd4DEwjpgwkxj7PRh1M=
X-Proofpoint-ORIG-GUID: ANemPy9ovRwNZ6ogOB0u5AEgxZ50HkLf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027

On Sun, 22 Nov 2026 19:23:46 +0100, Manuel Ebner wrote:
> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
> 
> 

Applied to powerpc/next.

[1/1] powerpc: fix kernel-doc warning
      https://git.kernel.org/powerpc/c/80bdafc64130aabf2436d97b9cec31481a439aca

cheers
