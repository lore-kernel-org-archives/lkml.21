Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999844;
	b=lPbhCZOg8eVzRX2P1w7Y6vklZI5F3z89chjPyznCl3d++OeYk+pYE/bBBIAPIZIRP6P9
	 a/bmq+VcLVydgxTb+cuIb2m5gfYltVbst0bqvH/W9ePNGWPFQ8YB2QxpImMO6r1mubTDL
	 yZtkAwgMBOSyrpZyyL8sqx3BVdUoWX3az6VdvxvzQ7z13yVDTiL1LX+TDWRm/FmBbFDDO
	 Xfv6YihhNNWLYedjHwcnTW/t5r2zfmbh181Vg3BTgZ1l+AcvYZz4uDgNhX0W3Yf6fxCI8
	 qswwKlmaGhxXUiqetHmWhk2W07GSByYaDT+B19IW8XQqQZu9PBqyJ1hqyKFl5xEDfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PbRtN04Xz5DGiBFzRiKUJP6/AjIhKLL1B2gdtunlpkk=;
	b=FAHZk8Y9rZ552WVSkK7toF+AC6xiWDLq1i9ttA8jsc/S10uV2VJKtwYIgLoPHqrvz0/j
	 7/U59v6VO6eBGdGHfiiTrwb9ngpdwaKXmxD1m9zTVUVFiFZFAlNZxhPoQ+k03dlEkgglu
	 iaGt7oHzzExNcvjeL7GThcl3YIBjTK5uo8/NF3W6WhrJU+5MLlDvvJ5bhELrMaCr0tuCC
	 BfI21+KqPE3n2WqbGII6LMIgJh6KX/nr1W8qjkCEHSjzHnmwvuZ5m7MjaJpKJUbm446ON
	 Ac/2vMglrazsmKh+G5mvNyBkbmFDDleAJNZPjT2EnYsMHOp5P9J2rRhQVZQ6kZTSohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tK6wrnBM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396AF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tK6wrnBM
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41dEL2394193;
	Wed, 23 Dec 2026 04:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=PbRtN04Xz5DGiBFzRiKUJ
	P6/AjIhKLL1B2gdtunlpkk=; b=tK6wrnBM5IMxSCsFqvsFXfb9olj7cSrrzaSV/
	tWlEj/40mvLv8DZ2o3Sjx9xWSdzXcxLm5xmDEGujJcAwyX3er1+mXapWai2fowkt
	ljOZGoAxZcPwx/i1KeMEWRzmSejjX/IjoUNNy9cAruLVFpQiD399JxMdCsi7kJaz
	tVmTbEYaq/MhDQduEjsu7tRcmrAFp9I8bgUp/W4PoG6obia3cEexvh3k5Yc7HG2t
	WBhaEuLZGnIQbwfK2xPvvJ5ijPn6WW/VT7ZR5fy4kVtaPtZC2jonDy0TvfXGujrQ
	PNvFuhAKc8PYnJxyhE2NNKcB8X11GXx/38L8w4e64bVmjyJvw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgf2r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:23:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44LGc1641900;
	Wed, 23 Dec 2026 04:23:50 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtjb51-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:23:50 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4NnnS22151700
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:23:49 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 686F15805F;
	Wed, 23 Dec 2026 04:23:49 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E5325805A;
	Wed, 23 Dec 2026 04:23:46 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 04:23:46 +0000 (GMT)
Date: Wed, 23 Dec 2026 09:53:45 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 11/11] powerpc/eeh: Remove unused eeh_addr_cache_print
Message-ID: <aytM0ZOTg9ARlS39@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-12-sshegde@linux.ibm.com>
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
In-Reply-To: <20261222133726.206675-12-sshegde@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: pti2o0vdyK93Kv7NLV1cpHJe8l5pYlwF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX3LhoaYqqotfx
 eSd9c6cenRrJKQ57/4sZkoKA584HghZzI4yFcpMXsDMIjJGIR+t+Zqsh0DIopp3O2o+42TN1UQF
 rDZzWJ6AtEYG1Hup2sFjR5RKSFNByfY=
X-Proofpoint-ORIG-GUID: DXVZPPW-xZiAQTDaOKOU-_JwfsQdzuUX
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b4cd7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=VroHhIWBnEX5c_CqYm4A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMyBTYWx0ZWRfX7BWuDQwlDWix
 j3hoKSUuUufVTZ9n9DKYTjV/C2LqxuutIla1P5xtLwzcG5EIwXRsZakNuWrN6iJtEgnPmx0RV06
 wEbyeTHYl3jJ617MawWC/YD1jncVAP5xfG+J0JP1nc43dJ7Eii9QH0jeJTAfwsC8ZM18VaHdPSk
 yt+5aAlov+AI/NrKnwRFkrSn0+TPNxyuleN2Er5vSwtZwJQBcr+wM8ZeX6MK2DkW9M6Iq83zjoE
 bTcRvzNVxEY4LePa2aaA0zGn8D3TVdFWGs5UeDFUO+DkURGpHzTMQsZGLABS3Z1Nv4tXB2jv16u
 Ibbz2b8BEU4PHSp4GP362b+e5DijjQ79ES2WNsyurOXXZqStdRgOOqSyAiPSvK+Fjz4xo2EvAd3
 oOmi6GVyxktOT7I3A115GXasWRN/KexcRE3wxszrNTkiALCtLV8AWC74s+jb0l4IplsQ+bybxeG
 clo+R/l4IrHe8r0sN1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230013

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:26]:

> eeh_addr_cache_print() is a debugging helper that prints the
> contents of the EEH address cache.
> 
> eeh_addr_cache_show exists to print based on the debugfs eeh_addr_cache.
> One can write the similar code if really needed for debugging.

Since its anyway in #ifdef DEBUG, which is not enabled, may be it was left
around as a quick helper for debugging whenever required.

While keeping it around, may help to reuse it quickly, it may have broken
code too since it never gets compiled.

> eeh_addr_cache_print has no callers, even when DEBUG is enabled.
> Remove the unused helper.
> 
> Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> ---
>  arch/powerpc/kernel/eeh_cache.c | 23 -----------------------
>  1 file changed, 23 deletions(-)
> 
> diff --git a/arch/powerpc/kernel/eeh_cache.c b/arch/powerpc/kernel/eeh_cache.c
> index 57e5382f790a..d47b16d057c8 100644
> --- a/arch/powerpc/kernel/eeh_cache.c
> +++ b/arch/powerpc/kernel/eeh_cache.c
> @@ -90,29 +90,6 @@ struct eeh_dev *eeh_addr_cache_get_dev(unsigned long addr)
>  	return edev;
>  }
>  
> -#ifdef DEBUG
> -/*
> - * Handy-dandy debug print routine, does nothing more
> - * than print out the contents of our addr cache.
> - */
> -static void eeh_addr_cache_print(struct pci_io_addr_cache *cache)
> -{
> -	struct rb_node *n;
> -	int cnt = 0;
> -
> -	n = rb_first(&cache->rb_root);
> -	while (n) {
> -		struct pci_io_addr_range *piar;
> -		piar = rb_entry(n, struct pci_io_addr_range, rb_node);
> -		pr_info("PCI: %s addr range %d [%pap-%pap]: %s\n",
> -		       (piar->flags & IORESOURCE_IO) ? "i/o" : "mem", cnt,
> -		       &piar->addr_lo, &piar->addr_hi, pci_name(piar->pcidev));
> -		cnt++;
> -		n = rb_next(n);
> -	}
> -}
> -#endif
> -
>  /* Insert address range into the rb tree. */
>  static struct pci_io_addr_range *
>  eeh_addr_cache_insert(struct pci_dev *dev, resource_size_t alo,
> -- 
> 2.52.0
> 

-- 
Thanks and Regards
Srikar Dronamraju
