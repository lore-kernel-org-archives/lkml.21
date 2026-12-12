Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084831;
	b=JggoS9pbU/28Zdf1vZmkDE7hoz4BMpTE+ui47l2eylAVxa1c7AmiEG86vdckPchCRYDt
	 /cbp3owFYAM0l/TOe4UPsPZ1ZT8Z/ik8Sp9EYXDJo59EaW9XbSLnnPe6iOUvygX4Bxbmy
	 EYmyUQU8QSlRrIJae3M/IvQKp+7eWsH4y+D+58uqHxR1HQQLRShw/PP1+TIuQmbLt5AUi
	 ADOZ4zaT8r3ejsVfiaiSyWkyreM3D51BqmW00aBhzgGRg1fIn5zCia1FPqcwZIPmxPEl2
	 aDbzolwGWFEQerMRBCntSn4Ba+3b5+JEngJCWF+F/ZL9jnBahhP3cUyWk56VbUb6rEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v/wVenB+ma9cIHjNouSKOyUSvq5abL4Btc4wGNSZWhw=;
	b=LrIvBE5yUwtn5g0sNwyNeH0QNWTvVkAQOOee2TRe1jAF0yGaFTJWG+jprjMg6/8+FCjV
	 Wts5YlMjZEZ4HA0Uo46/EQ9YNDnEADomI8aWdIcfZN0oJ+9v9dZrCxHKdk1OuT6Lu8sbt
	 crkVt+Xknu/T6WmVDezxcrg5q5u6jleTHYKZqYLOj2wKOmxq+UAQ0lPAkMrz3gp7MBxSK
	 PYZIZS0+XdxyACO4B8lDkb48OEWuUf2JBATIpxQ5JijWST3vXuCOzz+6LXmzX5dJgeV7k
	 anGt1zK0IihX0O5BIVFHViYyA8OCbw011NcL1INCUg8XXUUonO6s5DEf+vnw5loC3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XoZpd1y1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269DC606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XoZpd1y1
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC4j0613328030;
	Sat, 12 Dec 2026 14:13:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=v/wVen
	B+ma9cIHjNouSKOyUSvq5abL4Btc4wGNSZWhw=; b=XoZpd1y1KkmXvtI3hJy8dG
	WM+EYD8orH2Iz6JVZJmOxwvH8y7/7lcCNRwa9WliawSOXlrubajlDjuvDxmvytDs
	zMK1ES+OdTs/93OQ7hS1hN+rgp6BpLZNxIaI3EYo1xUe3bTLGGOMrqaWT6m8Icn8
	OYUJ7V6oD7/JMESL2QN1Jn2ZUywUNtJJyB4idnih1jHS8txSgttYxMhb/eJvtCSv
	V8Bcf/9pANH/T+vKu+m+WmYvH0bG1rj+X+vHVyo381t2wCVIzo+EKxmFQxVFjMcL
	4lvNbmdP154SGHNa/ymytyJNH4P4eYnGBI1y/wWNtM1hfW9YwgTCwtSwL2hOHd6A
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm1kjq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:13:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCAOlg6426997;
	Sat, 12 Dec 2026 14:13:25 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgym91q41-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:13:25 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BCEDOl157213390
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 14:13:24 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 859CF5805D;
	Sat, 12 Dec 2026 14:13:24 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8EED58043;
	Sat, 12 Dec 2026 14:13:20 +0000 (GMT)
Received: from [9.61.177.59] (unknown [9.61.177.59])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 12 Dec 2026 14:13:20 +0000 (GMT)
Message-ID: <df2e27a9-b720-4461-a9a1-13e32ee8bc9e@linux.ibm.com>
Date: Sat, 12 Dec 2026 19:43:19 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        John Garry <john.garry@linux.dev>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Daniel Gomez <da.gomez@kernel.org>, linux-kernel@vger.kernel.org
References: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1d5686 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=8Ldq0EhYzkhZFH4VQ18A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ZFCuvEgW191zXg0WAnZkpEhY4ebwCl_4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfX97f0dCsncsBM
 tZcDm9MWS+A7vMLtrOpzIJHckHhjCJ4d2LsPhX9xqUdtR3uB/EezyAdZ2jSMXro+3wigr8m5Ugg
 d9NnSqCuwf7MM42aPJ/TcD2yVa7tES4=
X-Proofpoint-GUID: yLChOjn14AxQ6PF4imJr-QzrotZtua8r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfXwqswAx2iFN8m
 vo9dp7xHqJ0PF72CWWaACpUus3WJhRLmgNRtF4f5IO96j4+QFJareHxOuIN6iRWCAToU03MjaPC
 q6tyVjtl1iy633JLekjhILAz81KUYx0MnGl5vyAHWBXQLBwHolotz3+/REstZGLYvyVq6pE8RA9
 JX/G5BZZZY/hOCaEwNcqjJXs8jBVHnR5liILnx4xc1008MD6P/YAR7tEMl72Zemx6T1xdBn1GUj
 TUdOB9AOycPzUh9RTP8yM8S+EyAS6cTwDBi3Qyr1lo07rkr3UmRDu72P+dmjk/NgqBx3hr85/g+
 XIoYSu05CWDjujlRtG7RSGI8yXUa4pJXcHGdkAS4iRwfcBR92Lp8tNb0KPvwViuk879gf4YIC8N
 PDEk8eAJ4oesal1fSVY1jF59Vb3njfTOLupXnpTmXPksyiASauZcooO5K7FQdLkj0fNG/xCUaP8
 ai6upatDT685YVGXiWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120055

On 12/12/26 5:40 PM, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
> controller AWUPF, and said it would "log an info message per NS" to
> help users. The message uses dev_info_once(), so it is printed once
> per boot, for whichever controller is probed first.
> 
> On a host with several AWUPF-only controllers, only one of them shows
> up in the log. Under QEMU, with two such controllers, the message
> named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
> trace.
> 
> Print the message once per controller instead. A new bit in
> ctrl->flags records that it was printed, so more namespaces, rescans
> and controller resets do not repeat it. Once per namespace would
> repeat for every namespace on every rescan, and AWUPF is a controller
> field.
> 
> Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
> controllers: two report only AWUPF (one of them has two namespaces),
> one reports NAWUPF.
> 
>    Before: one message, for nvme1.
>    After:  one message each for nvme0 and nvme1, none for nvme2.
>            A reset and a rescan of nvme0 print nothing new.
> 
> Not tested on real drives.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) found the
> mismatch between the commit message and the code, and wrote this
> change, this changelog and the QEMU test. I reviewed the change, ran
> the test and checked the results.
> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan<zwwe1f@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
