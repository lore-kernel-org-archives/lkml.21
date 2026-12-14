Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253584;
	b=XVPe49Y3qUopUFIx/Jq2G7yPL799xlXC8448JFj4sdZXoyJmiPQQYOjNVStn/wZcyQlq
	 y4EQi27V/0GmN58j6FAaeFnRt4k7gUVueptfedsAQ4Yd+X3hn4HtXtrsRZw3BlRtvphDp
	 hbMIIH1AmmPsXYY2cxMkLxQqBvOL/c/AOs4GSRHvoE+9nx7YzgHZZdIpoFHACeFwBhc7K
	 shpb01+NVBy6g1mACBSC8PW5XHOTaLhm67mT6Il+rHj4SFu2ARnjUCb8aWfB8ZRsGdXhd
	 6fUCLq/DHhw3uRn9MHao1vjjVQegEh4tJAnvi5MUf4fN+R8Ah+0jZsFkpZ2UiiGxf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253584;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=heMnqFbA7FB6AkxzzKi3+QukZVs50tTuXzuuqZFln8E=;
	b=LWg2Kc/EqyF3Jam+Wy49OZq4Q6HTSdpHjT5LJB2Ohm8FnYzSoq48/OSVFRmhsek7tY57
	 t17/TQgE4JZl+SO7CkfkkWtRybrFjROGSjvmrEDv9vI72gWIcBqawjEfysGASW00MFJAi
	 +pBgw9ieW73FDv97GIr++ZTbFD27geLvfQVns1fnolEVpmesLrjtWyU3ZOCzR/MfbAvxb
	 VcnpeGi3UYJ9lQRTCj8sLmyJoH8P/POVyWEkOFNDI5gkMYREZwlM/3nt2jnvsTz/3adnd
	 5RcfZqMneH+0VWGliTTf/MA8CZOWup4vfAZQKHZoCsbr9G3FMwDsztVv8QMf0QpbuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ADNvpe6A;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221E7606A327;
	Mon, 14 Dec 2026 13:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ADNvpe6A
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUAPq3997010;
	Mon, 14 Dec 2026 13:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=heMnqF
	bA7FB6AkxzzKi3+QukZVs50tTuXzuuqZFln8E=; b=ADNvpe6AZp0GFyu4JJykiU
	qiF38j1L7AOAa7StKhl9iVDbaNbXcbNf9oHxzEzbaweTHctQSPCcp9/CnXs4Zka4
	2Tnhm5GptBt8m4rpev/vazWWOKzCbDZJgALk1m9/nOYX0y8ODJoSX9QhE88QZOmb
	RKT3KBS4BzA5Ff4mx6lffVM7oMkS0vZqpc8pe32vRgDv5UWQVU1dDJgc7xlE30gW
	JFB18elY85jI/G8WeD2g5MxeCnqSxtN4ymvh20SyBcLXzwJY/3jWwnm+rtbYWfla
	4KxMgApHIbzYlpbqG2jsHkA0felo69ixWx3EVT5nGD2dKUt/XdeVBntm/xmnJ71A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem99s1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:15 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJMHT696992;
	Mon, 14 Dec 2026 13:04:15 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpn3h9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:15 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4Eg754919548
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:14 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 46A7C5805D;
	Mon, 14 Dec 2026 13:04:14 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 504AF5805F;
	Mon, 14 Dec 2026 13:04:07 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:06 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Scott Wood <scottwood@freescale.com>,
        Stephen Chivers <schivers@mandarin.aust.csc.com>,
        Thorsten Blum <blum@kernel.org>
Cc: devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] powerpc: MVME5100 fixes and cleanups
Date: Mon, 14 Dec 2026 18:34:05 +0530
Message-ID: <179725330878.40760.6459494030127765452.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102152957.300019-8-blum@kernel.org>
References: <20261102152957.300019-8-blum@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzuPVNDB3RlyD
 uTz2eugad84to+M+kRuCPJAn2YGamtV+SNtLXUWjPX3/1lljFS+eCM4lJ9nil3te7e3X279sZ06
 UTVHnka6Qh/TaNWfv8ffnNPd77WpbRE=
X-Proofpoint-GUID: dtK6udbekgFAyaG6L8K_RpGu3ZiF1sdU
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe950 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=qh7Wr-vEjLyoULXeJHsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: GNNu3E0HKBP_i6xy9Wn47WFJkjtlLVG1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX1BMHwWDi4kfQ
 2VN5GiSp9H+klc1wrGQzpJd/RRbJRzRvRP2jhZwQZzu+gnvQQLPrzb5CvTknpHn4jf1wl2KlhM+
 hKOI0685KE9bWjACuxAv+L+BWbVP01/96QCBMksWNjQI+6w33xf+j9FiyYFPN1nzaIjxYymlsTk
 /d8ZKuDOuv4ephksTSV0kZx0dplJ2FeHS3O+EkOqG7qrIhX1A/YAm+UO4uIsROIIsvMUTh+xoxU
 OzG5DsZx8/67H9XkkyhCiPWcxtsY44q3ZdJudjOV7r4kvaSiUz4wp7343IWuFAL4x5S5hXHC7fY
 nb3xM1eujMKJF3nkuPTQZw2yTqSAyyT90kIXNIyM5SiPl1vd2q9aqGETigY3PzvasWdQWu0S3dd
 h/xV2sOZd8SIEWhmwp3eZ4Cnw9ebAVqt8VSAAGcG5QZQ/dfqmum/n6GNtdZaXyM2PE43iIBoIqP
 +RvDAuaX6iWV+dzHAJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Mon, 02 Nov 2026 16:29:58 +0100, Thorsten Blum wrote:
> Patch 1 removes a dtc warning, patch 2 prevents an out-of-bounds read,
> and patch 3 fixes the function name in a log message.
> 
> Patch 4 replaces hard-coded function names with __func__, patch 5 marks
> pci_membase as __initdata, and patch 6 removes redundant initializations.
> 
> Thorsten Blum (6):
>   powerpc: dts: mvme5100: Drop #interrupt-cells from ISA node
>   powerpc/embedded6xx: Validate bus-range length in mvme5100_add_bridge()
>   powerpc/embedded6xx: Fix logged function name in mvme5100_add_bridge()
>   powerpc/embedded6xx: Use __func__ in mvme5100_pic_init()
>   powerpc/embedded6xx: Mark pci_membase as __initdata
>   powerpc/embedded6xx: Drop redundant initializations
> 
> [...]

Applied to powerpc/next.

[1/6] powerpc: dts: mvme5100: Drop #interrupt-cells from ISA node
      https://git.kernel.org/powerpc/c/3ff27c9f16e0ba105b1bff554abb58c30dd2c875
[2/6] powerpc/embedded6xx: Validate bus-range length in mvme5100_add_bridge()
      https://git.kernel.org/powerpc/c/42744702facc272562340431f7003b5bd3796446
[3/6] powerpc/embedded6xx: Fix logged function name in mvme5100_add_bridge()
      https://git.kernel.org/powerpc/c/39252f40a509822055003051ab3a2b391c0e08ae
[4/6] powerpc/embedded6xx: Use __func__ in mvme5100_pic_init()
      https://git.kernel.org/powerpc/c/9a49f6486750d2321214ec7476d83d79a5326f3b
[5/6] powerpc/embedded6xx: Mark pci_membase as __initdata
      https://git.kernel.org/powerpc/c/be0104511da456bd3c96355947702232c227033b
[6/6] powerpc/embedded6xx: Drop redundant initializations
      https://git.kernel.org/powerpc/c/3a301389afd4b17ff2416556353cbdb7a51c9474

cheers
