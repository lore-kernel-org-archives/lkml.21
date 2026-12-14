Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253561;
	b=HqqMM4wLdJeYSIQ/KLWqvrPE2ybso+F7ZXBQJG0/EEDXvuDrqp+K+sOP98iU8qD7r/oP
	 A5x+IVuuP5KwNgxhqF/PQJOfm3f++qhPpZuA1zzb2MbDkN8J9W7BObfJLh5TVJf6k+Mhj
	 LgJOIrTusybn1Nk9lG3j5IgLjPvqSTSZsZ9mf+kRR636jm+4dUWzBr+Xi5T1pT5DKAdFX
	 3P8nJQ8EPgM2jyU/sYB+W5/lxomt8xutvcm0JS4YAgiQo/ifSN+J/aqHjdyxZPs2oaoxl
	 SvoTPgMigEwfHKnjTd/J6AVoeYZWgAHaBhIcAL8SS0tEps+LE1akUxitDt7pP8W9arA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=unxWHio2f/lxj4WKfsF7/XOuqeevnFu3In0QQuo8/FY=;
	b=Ufv9MzfJVO98Q3B73NYrIPcYkGV9wViyMUYmKi23rGeLyBOaEGuEsSIcfUOGHdc9VHq7
	 ejnp28jgEW5PyQli5YYaRtjSrR2CmfYRCUUfJyT35NGPAjLS5LXcgx95ggMkyhHThkMO5
	 +6//MRyCFL58w/3llXlK3ehm2gbKxwPRH0+xf7zTSeHg/ArGVvczQUnOPNr+Y2qI59D15
	 apOHmdhlUuCNTewelBWmd7oA7ZHXkOr//FySKGVr9ITk+sqjxNE92yF4E9oRTlwaamUqd
	 cDXv+n9lz9xiB1DYGgAh5LaAVTbxAbqH2a7/IQmyBQI6shNz6UTvdNE8ho1XBdiD7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TC6b138G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DB3606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DB3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TC6b138G
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUDRN1471725;
	Mon, 14 Dec 2026 13:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=unxWHi
	o2f/lxj4WKfsF7/XOuqeevnFu3In0QQuo8/FY=; b=TC6b138G6814yR6XB2Hvp8
	rVw6XbzUUm614kFoZCXio9uMmArhCTxJKOc6xahkECwQoMhVe9qOr1DdpaG/0kGj
	tO7fY8ffnTwnVbWZqQ6zCMLvYN8VwXYCZWll2YdCfdpWVJEmPedykieRp1o/1xlR
	c6kYdVEr5sjsxuww8teSiD+VOE2jvl4Mj0qzIZJDP/sGsV0N2GPFF8YYIrZnXi4/
	e8Vw7jatpq1/mKImrzzft6yy+us8qgBAP8DbuTzyUi3ElX5pBLDi11Xds/O+IPqb
	n+DAecBuMQq3IMlI9EorSTqXje7hdVf5ymix87BodglvK1HJpciEYsenKCkKkkxA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw19fy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJQ1t083042;
	Mon, 14 Dec 2026 13:05:46 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvd1xr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5jO29306938
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:46 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 970C458064;
	Mon, 14 Dec 2026 13:05:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E306C58062;
	Mon, 14 Dec 2026 13:05:41 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:41 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linux-kernel@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>
Cc: linuxppc-dev@lists.ozlabs.org, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v2] macintosh: ans-lcd: add missing MODULE_DESCRIPTION()
Date: Mon, 14 Dec 2026 18:35:40 +0530
Message-ID: <179725330888.40760.15729825911010920857.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124180642.2867269-1-rdunlap@infradead.org>
References: <20261124180642.2867269-1-rdunlap@infradead.org>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fe9ab cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=xmEULhts9_lC31Tqxd4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Y_tGMfPrRJXiztom5s_lvAQkSj8J4FpE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX3z2gziuaYErG
 xHyfnfUU563cPeRMMatJAt9XgWCrnd1FbSnfGJHxmDnhfgBi7IJNRlfFcmSpy1nwgQ4gBL6fQ26
 oEsPZtCWO1GOW2E/qTar1F1EtSrBgqQ=
X-Proofpoint-GUID: vRjwln3SNkVTBTsKO1yc7aqcpVOTjaFA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5U5Y6AmmpWo8
 G3jdpf8UmQGuZEjeLAnS/TbJcSE0ziaMl1fxIO/Zx4RMoAff9tQ2n6IUy0Kf9qW0PlSVnf/xvoP
 JOHi7IibaI7PL4VdH23SsInFJgQBZZPQ4w7LpIuh3KgXPT7nqGsAkv7rdnMv2x1munfvinxO1DC
 1wn+ZU9Etx7rnLWVLVPy8mXJsCluFpBqS0hRzpVXSPSjWuNnMpmDA6/veRGLO4H8j/4aM1Z6u3H
 ULNPMoxeBSupjeQzj5ZLH35xphES4K/JWvLcRimGi+pYg9K7/lpzpKTRz0zrZO1Wf3ZocMOnDVJ
 T8EUbY3PvU1Q2zeag6a6dbeSr4w3Gp0lbAhHXHBjbP0wwsDh0cC9Kfr2BchEl1hVD9hrJ9/wa1W
 N0yBBegB26OUfSuEpe8lQ9NXsZIkpKj8OP6nca040NeVpoRA52Zwhx4L7fzIUqBBKznloj01lE2
 u5BF9ghktaN530+ON+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Tue, 24 Nov 2026 10:06:42 -0800, Randy Dunlap wrote:
> Add missing MODULE_DESCRIPTION() that is now required since
> 6c6c1fc09de3 ("modpost: require a MODULE_DESCRIPTION()").
> 
> WARNING: modpost: drivers/macintosh/ans-lcd.ko: missing MODULE_DESCRIPTION()
> 
> 

Applied to powerpc/next.

[1/1] macintosh: ans-lcd: add missing MODULE_DESCRIPTION()
      https://git.kernel.org/powerpc/c/827a3abe32e1ccfa93bcac2ae83443d262d02138

cheers
