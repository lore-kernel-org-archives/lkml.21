Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391081;
	b=QZkjHXwfiHkJFCCZGn9Z+FaG7qDJ6qQSH+HpMsUzeUzI86AhyadhV0xIOb7AH2shwYjL
	 rfflYC323nshhT5hF9flhHoV9BPLBsfKICtlJtUpUxIpPkgYktpZIBi2hv6q+Mi2B3vty
	 2rxeOuD0ud9EN1/4re+MlmWiXMb0OK3KUvz6srXdTvLFM0FFZmZoSZap8Xymyd1toRYUy
	 hbsTYSHfTXeP/b/Nln3Dn1JTQyXWQwZgomH0+7RZn1GaC4m1eOqf+0UEKBg4V7w9odLlg
	 fl4Z30Qx6LtfNoHvcnMIwGDoLSQ7e5/VMjsd+WMyfZzcHxYOuDn1FuACwvbdsIZd/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6Dt+jegM69jRGathfPEAWQVSGedkq9fUuGuOjUBrJpU=;
	b=Z+gxnUK/QgrxlXLm6yHaw/1p9LwZt8mPjdRwn+ss0fayiIr9y1NpdtJxMaNDIvYmqMN3
	 HcL8S8dDusdB17Mi85dnk//57NF9BxxHPGQqvEJXRZRFmkctK27TDqr9QK95mNlammMRQ
	 bw0XCjWkwMCzvPcqbie916XJq4+FGBSbNO7T1BBqxUtnbwbXR6n8mOs/yUxKp6FnRoPpT
	 +HoqNboWwZolF/akO4HhhgRS6Id6O9OO95PEImCmjrF/+j3R2jTr0r8qGBT3+EOf/da+e
	 22NP8tRwN0tQu9Os8RSG4T1M4hV+4UdvaARFD5ZImpc0AOwCiuoCkIkKpvbXQANyctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO0cxUTa;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305EB606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO0cxUTa
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20HMs2476551;
	Wed, 16 Dec 2026 03:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=6Dt+je
	gM69jRGathfPEAWQVSGedkq9fUuGuOjUBrJpU=; b=UO0cxUTaxij+hBC8gqPvub
	QCoedDlw5Xa27VTcG1m7Ps9uWdlxv6leggizgG5QYhgc7iiSBSg6g6XVRVTKFlVu
	KT4l1NT2abTlKpxxQ+ET0i4c/Km3vayhUB7rI6YPM0Fz80ZeJ8wd135JqqvzRoSC
	cmQ3xKVfF0ndmO2kVoxAMDRD5QLgrTWtAyD85f9Tpunu5vIJgGIMXraRGoH7eV4e
	H6+Ch8bqvCuCtJhFse3o+jvPmfnkbyz9bUSeqILQyS03eAENBrdlmstljmb2Dsgm
	qwWlbp8HeADIYfOcW3QMKoH95EYbU/rVZuT4fyb2x75HHWbkRDSCTroEzgARxeUg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjprfb5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:17:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nT6w3384242;
	Wed, 16 Dec 2026 03:17:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725tyft-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:17:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG3HmsL20513394
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 03:17:48 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A31958055;
	Wed, 16 Dec 2026 03:17:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50E1058066;
	Wed, 16 Dec 2026 03:17:44 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.48.174])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 03:17:43 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: gbatra@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, kees@kernel.org,
        Haoxiang Li <haoxiang_li2024@163.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()
Date: Wed, 16 Dec 2026 08:47:42 +0530
Message-ID: <179739038676.235156.2220653626058438847.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260623142918.2287696-1-haoxiang_li2024@163.com>
References: <20260623142918.2287696-1-haoxiang_li2024@163.com>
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
X-Proofpoint-GUID: prTbfpB5fOec23Q9Kdu2FC8c-LY2AZrH
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2202de cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=1yXmEDdQBWuWtFcsh1UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXyArvDbEQa3di
 YKCq4F4BizI2xu7Q1FqDe3VhAEQLIfDhQcBeYyP8gXSdS2fbfqUPPbAl7GkpISUp+E0rUmZ00YM
 GT59PnkJCRB0TJkm/okdvVEeTJy326Q=
X-Proofpoint-ORIG-GUID: fbPQlBzJot8ty9d8wiDtxI9AmjJ1ar5M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfX2sC80R43ocdk
 1DToCQw6WACcBeobQGODlxB80QbumfCzg/0cHz2m/ggYiTshWkM5O0JDPY2lICTi50GGFuJtqO9
 i9dFPCpQgdem85LNP6AagBN/0KCYHEQASuJFmCANghw1lBcAMUgD2LZHyLvYVA73/PhpSKZjYr3
 vAli8HLBdLP2QyMhO9JSQLkwd7OXVMSkkaQ7v7q5rxoct8yaAwXfVueAYWy56oVHsVu8u/4rZRa
 0fcWKAvucU8Q+VF7g6503y90bsGJfsdKwjZovx49oHQQWO2NwGPOIPz0MGODV4fafe0X4bqSfr9
 hL6K/IZau600fbZraRYtVsa6S9N1S4YoyQp8sxnHLl2NYOfhpMvPAKtjp/vgIpN1N42dw9eqrcb
 7zwdXbOkiR/VZJ7WA0pJNumUNSFYfR3/5/XBW83gW0Wg+Oxsvtzv6NvbT59UotKM5i+Ffo7NiuV
 /bSFJbajf7nSe5trQKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160011

On Tue, 23 Jun 2026 22:29:18 +0800, Haoxiang Li wrote:
> Add check for the return value of iommu_pseries_alloc_group()
> to prevent potential null pointer dereferences.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()
      https://git.kernel.org/powerpc/c/4aafa512fabaa72fcdd4ad30a3b301778ace1591

cheers
