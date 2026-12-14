Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253595;
	b=eGAdE8om8RMt4Iez5aQe6kb538Fb2YLJkzBg+gGHVKgMWi5t7qdn/iUBNYVgcyRgRaZM
	 p8tvIch7SKx2xQLDkvGmk4pamv6ORlEstnAGsvOjoEy1QviV4SNAGcMbUEvx7a4exrBUC
	 mJWS31eXjIFzlWj1viR0wgJ5stxDyd9K7ohiF2WUyCxGX+AnaOrnH7HlJ+mf+7Z7C+Aas
	 QTyypRQywSmvFSFnHd3aVPFau2pPhg2S4GpKQGMgez1rS0GS/bMnwuXapoAN0OLySzop9
	 bgrthzXhecA/ubSH65f7DVah6FU4vLQo5EwEPrcluAi6Eviw26fZyceemJ0jLRjSIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WYOtTeiV7T8ZHcCBIl+et89mI19gjf830ZYIxaZWfR0=;
	b=0FhtIojQjIccMqPbhZOfobMIWaTkLVdsIfxeFGmoCajlTfC8KC/bMtKGhqk/+dTYDaly
	 SUKCo4ZBXl2XAWy61HSBj1V+LtBzCjb3F+DXw25laCJ2TTSPBhfsLqNqDjg97Bi9OJ2p2
	 KFEgqB9O9UXLneNDl7NBuc8jSWOSSLzhL8kWo3yzgXbzia7AqK1mDCG7bd4mbpCyQ1qSC
	 fd65lljoEUXS2wXqICuWXPgKgu0psIgWEKWtCMlrcU18tzSXnC2jUV50xTFdQFblwyR1I
	 +xQrxyccXs47m23hr+22Dtc352WkSlaY+FdTJmzUQssunbt5jsTyLreUj677cYI4YOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tgaTpfuN;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D658C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D658C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tgaTpfuN
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBULPn233385;
	Mon, 14 Dec 2026 13:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WYOtTe
	iV7T8ZHcCBIl+et89mI19gjf830ZYIxaZWfR0=; b=tgaTpfuNs3DOOkG3VmVBTz
	d8ky84gqrqVkRS4pVtbdQkau/DSJO3qEd4BiF+8vZoReK7xIcA/7Dzy1yg508HMP
	nBT3Jmy289zfmKAPRnRHaU43X6YnHlN2qrhu6Uj/ACLsHri/d4BU/MKxi+0d19rl
	ZYp71+517hDeEPk8Un4mhxpob2udr2X6/VKz5qp7/jowZo5fmMzOfT+MAQUq50JI
	agrsQJTEwI/Y7NI/dx7bGra1gNfLwzkeUlgFDOcF4ifXtJKthKwLAO3TcdgST99x
	YMmTLkkH37LGkykV8Xf+hUMaznXiExPjib6yxr909xGfz9Io/yZf2+cZKVInvm8A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfgumy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:56 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJM8m696989;
	Mon, 14 Dec 2026 13:05:55 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpn3vc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5spc45351244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:54 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1814358062;
	Mon, 14 Dec 2026 13:05:54 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B06D58052;
	Mon, 14 Dec 2026 13:05:48 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:47 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        Shivang Upadhyay <shivangu@linux.ibm.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com,
        sourabhjain@linux.ibm.com, rppt@kernel.org, ruanjinjie@huawei.com,
        baoquan.he@linux.dev, Anushree Mathur <anushree.mathur@linux.ibm.com>
Subject: Re: [PATCH] powerpc/crash: update fdt on cpu hotplug remove
Date: Mon, 14 Dec 2026 18:35:46 +0530
Message-ID: <179725330892.40760.987428856241922966.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103085319.51480-1-shivangu@linux.ibm.com>
References: <20261103085319.51480-1-shivangu@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: nz45ILdRMH57Z7HAwmOWwAO1LUNgdPsa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0Oz85lWuSiyH
 duOv7nmmSj1yoDndJWf3Ykr/4AQt5upmyI42zeS6ElYhyhXHbMxKiUksDJXLjUlnsNvXw72yGTe
 FL0LxrB1QeKgqjQORJBrEDB27dwnuvc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX8zE+of6aWvld
 3vRFNTXg9dE46VPKIwsyFNq6bb8ZINNfxOIEaL+M1lXtEkT6MmR0eYSu341G1W9YoT6SOPIBloW
 oZAvac8z6siiV8I6anm9NTCNzFk+6Gxyfrv/Xhm6khZPy7FmQnjZFD5PYAPCOP3JdaPE7U8gHxy
 2yC/qzry3XXDZm7LIP7YqCW4qGgVnhHgdChYcZhVLZ4FQWTMiWGw/iHfj38zEo6AifFG2baq2tY
 Cqb7hqJu9GApsUKTWJ/aQ1WmRJ9bTZt0tfVaoM32ysg6F96V8+MyPje/KvFK/dE30nXHpvvyX0Z
 l29z0Gqs7UYIk1ow+wspCYiYII9mRMjB69O7mLFpqc566wdWIrewjcL7DMS8xcKtttJqwmbizXM
 E7xQlduLvQD8LYjkRDYUrOcqnqMIFozx0le89nUOvJdqNgkmXCQq5+i0YlPBECl/RZNf0YRkEZy
 2CF7Io1FnNhV3KZ+sFQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fe9b5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=XWsQ8LyhaV2X9p3tXNsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: _7S83AYjBRi_5XVfCx17R3G1hyMNKZe-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Tue, 03 Nov 2026 14:23:19 +0530, Shivang Upadhyay wrote:
> Currently fdt for crash kernel is not updated on cpu hotplug remove,
> which can lead to the following XIVE warnings on the crash kernel
> bringup.
> 
> [    0.630795][    T1] xive: H_INT_GET_QUEUE_INFO cpu=16 prio=6 failed -55
> [    0.630912][    T1] xive: Error -55 getting queue info CPU 16 prio 6
> [    0.680899][    T1] xive: H_INT_GET_QUEUE_INFO cpu=17 prio=6 failed -55
> [    0.681000][    T1] xive: Error -55 getting queue info CPU 17 prio 6
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/crash: update fdt on cpu hotplug remove
      https://git.kernel.org/powerpc/c/a56b942018d9f9d95b272edd288aec1e4c37186b

cheers
