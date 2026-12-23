Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028065;
	b=eC5xm/qpD0zhEQifsJakpWaxEy56+Hd59nUZ77eHoOcgLBjLaf/nvKdicdhx0CVJWT7L
	 qp1QX7KsruIIIyG/2DWBLG3xZFv+aEBfhG5rvs4J9dZuqjYenNciz9ZBB5LAtJs+rWkdh
	 pjK8+cc4eFbsBk+bv8536AuOmjy77ADQvwFp+LqBeRCJVU+UJgB/Kf85Cz5OxFbIrLQzd
	 i9qfzNPgewRVcp7jnmBS67eOGv7rTrALC1J13vOsfc31DRZsTCFwOwfmTwCHbzUf42OoE
	 ZhYwntHJmRcaJJQY0S7GvETnoMip/JnR5+nOtyZjzOZcMCngao+7FuaeAaHMfi+A4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zvpvwxl9qJlfi2toPlYfoM3H+7+Al493L47Ih91Q3Fs=;
	b=27wVmsfCuk/ZfvIIIRdGeMDrdefVyNF+NZC2KrKAt62f0C9vEoAji/l4u1EbZHS9eLj0
	 MKjo0prsuEShgptu6jZIma0Wd9739E8iw21C09S9lR1ObT0tcATsgiChIgehpYde4Q+F4
	 P9lDECVJTlU2QslImRIsalLr5xR8u8uzC2sI8t2MODrRbOp2jVwmSWbqlQ1sCVqYQiab7
	 mbxCEYtQluJ7zWnuSNTN7ZWXAqTlQ7jBhLWtOxxhF2zdRdPs5ManUpvcJTd1YeeImknUp
	 I9tnekS29HLPiK9SE9FvNB6pQUVfyp1Rj/30tVBYxdundyqrl6xurExJltgyLC4373w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V5Cy4KO9;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BAA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V5Cy4KO9
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC4jfX2224107;
	Wed, 23 Dec 2026 12:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=Zvpvwxl9qJlfi2toPlYfo
	M3H+7+Al493L47Ih91Q3Fs=; b=V5Cy4KO9BhtcPvArCLF1ARJ6cQG9gYVPL1oNR
	k4mV8+FIYjPrX8iWJHXcZBb1Y4yl64jbj91ai02ZLjNMV3W1j7bO9n4bLN2vm2mx
	R/h7z4sTD+fyFW2Bp3dSIXaCIFQucH4aZcAf6vXNljcuQvn+uyPEyWeIv3PKmad0
	RJjtr8T3iTkPaDYsRVgeZc2y+8dJ/SpGYOMfge0HdcO0Ww6bwJB8QBuRtNcA92az
	slWeNUftCCAVr4aflTaL7Zq1FD8Oq8/VOCHc7twIcPOMHw2Ayv1ya6iEQp6DAZBq
	CzwZ+SxmryLdPPIM7ZEjRuHQMTl52PKF4YFHd45+jnuvST09g==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfy3m2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:14:06 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC5Qiw1519069;
	Wed, 23 Dec 2026 12:14:06 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgg7d8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 12:14:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNCE4Qw3473964
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 12:14:04 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E16D58056;
	Wed, 23 Dec 2026 12:14:04 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34F655805A;
	Wed, 23 Dec 2026 12:14:01 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 12:14:00 +0000 (GMT)
Date: Wed, 23 Dec 2026 17:43:59 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, maddy@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: Re: [PATCH 03/11] powerpc/setup: Remove stale
 ppc_do_canonicalize_irqs
Message-ID: <ayu7B17CvIzRIz5-@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-4-sshegde@linux.ibm.com>
 <aytK7tyzYcude9wa@linux.ibm.com>
 <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>
 <2026122326-dallying-thespian-20d8@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <2026122326-dallying-thespian-20d8@gregkh>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: pvjfjMWA59SCr9s7F-1R1zqIwguJWo4O
X-Proofpoint-GUID: 1nvwOG70wuIoRNjwicb7AtcLPRuG_47y
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2bbb10 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=ag1SF4gXAAAA:8 a=VnNF1IyMAAAA:8 a=RXGfJ0mP54cXTTutrFcA:9 a=wPNLvfGTeEIA:10
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX0ZJ9BJFPenf4
 ieQybDEYY6FBTllv4TyMu/Nr8vlEbYdpouNMXEqfKKbyp5sANKr3Q1eVzUkKF58FH6hNjvvigLl
 BUjm+cRKsHTbCW05ctexOJXVcFBtWAQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX6tfCfrHmu0Hn
 vMhsqGXbWcFan0ByxN6hYzLLWXh4hO+i01S09Pdcs7Bv/hW6+uwkXHgFnp11eLdr8nQOzjIv5Tn
 cwcaHFr1Ka7UWyFFL/ahxgV5tifh0KnZ+KvG8MmVFN1w/66Nk4LjiTtcQKvJFINDGmzaEowHwup
 hPLCkau2XMrG0MnufV/FF7APfax37S7AEFFb2JHRf91jPj0OG6zPxV6KQ1R8tOXbJ6tfTCH7+Mu
 +Q2Lr3EPuZJASpS4v+FVGMjpHpcymUGkk50d4G6dui9O3+iAyG/jS4uM98ry0HyuaU5cYMnVd9j
 ZaIAd1enOkvkjo3Ataxo4jS9dlfMhoDWPPsS5RcHJmwvb0HJjeVlP7DJU/3OvboMYWlZcyrWlRc
 thxb1RIXR0vEBlBaXKBiBvD3TM8YcbL8D+6OoI4ii2rBLQ+KVlNkJmZceMFJI4nCX1sEFXWLyrY
 qsO7GoUdBy3yUYVDazw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230045

* Greg KH <gregkh@linuxfoundation.org> [2026-12-23 06:35:08]:

> On Wed, Dec 23, 2026 at 10:12:34AM +0530, Shrikanth Hegde wrote:
> > Hi Srikar, thanks for going through the patches.
> > 
> > On 12/23/26 9:45 AM, Srikar Dronamraju wrote:
> > > * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:18]:
> > > 
> > > > -#ifdef __DO_IRQ_CANON
> > > > -/* XXX should go elsewhere eventually */
> > > > -int ppc_do_canonicalize_irqs;
> > > > -EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
> > > > -#endif
> > > > -
> > > 
> > > If exported, they can be used by modules outside the kernel tree.
> > > Now those start failing. Should we deprecate first and remove?
> > > 
> > 
> > AFAIU, there is no stable kernel ABI for out of tree modules.
> > 
> > https://www.kernel.org/doc/html/latest/process/stable-api-nonsense.html
> > "Kernel interfaces are cleaned up over time. If there is no one using a current interface, it is deleted. This ensures that the kernel remains as small as possible, and that all potential interfaces are tested as well as they can be (unused interfaces are pretty much impossible to test for validity.)"
> > 
> > 
> > > I am not sure if anyone is using but need verification on whats the removal
> > > process for exported symbols.
> > > 
> > 
> > I don't know if there is any standard process.
> > greg, is there one?
> 
> The process is "if there is no in-kernel user, remove the export".  As
> you point out, we do not, and really can not, care about external kernel
> modules.
> 
> thanks,
> 
> greg k-h

Fair enough

@shrikanth,

Reviewed-by: Srikar Dronamraju <srikar@linux.ibm.com>

-- 
Thanks and Regards
Srikar Dronamraju
