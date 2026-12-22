Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900362;
	b=hcHRjhuD3BDFfTc4FHpwaa+2R838B+PWOoL7sJ9BecDaDqE5kYnsR6h8CZ1k217GKKEz
	 ZWYzKuktqJuMc56jECypCclXgqqzuVCf/xeFelChwNMkzctvpdzmkni700iQB5IQPUznB
	 9sbKAj+zcM7C2CnItaDBgnZrkOIy7x6xTic4rTUFzEc8nq6u63PfidHSzYECcDWP057pR
	 YAvClHQeMVxsW7HNENMFxEhnLBC4z68Or+BiNSUBCNcqEjXwi54YZ9XhGvkgQt+oJFM3L
	 WNjkoi/d56zdnb+ug5pSPBlW9tSvx4k/26zeE4d2DSiXQjj5eSRZQ40YPX8W6+tsgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nqR8izVTdWyV7zyJU+C40GocEbYPbDPAU/Lvf0w0S1o=;
	b=2mK82KoX4ci9mYH0S5odp48YBdO5R50J/oTYEX1iI/TrGKHb8dBJMqZMlayFe6jdSdTE
	 h92F0jLdsUpbh0Nbzinhz/vROSS/ckoneX9b5cjoriA2yEvsqIotRkObzz9xdCfia9S02
	 s6Ph2/tv5Vnr0VvEaxW9o4HojOvBCqCTike6W6981x/3ynAGlWDVE7oKW+PTO1dcsrj/7
	 BiXaxmmtEwh1bhIrTRL6U4Q9fSTr8sr6V0KbdjJQd+LqKMQqK7Kpq/pIMNsl5LdHNmeOF
	 6UALni0gb/aNduP4aU7VYgINqM1A82bXzXWJ1Us9uB2QZ7+Phuu7gRoFlJJCPrxWlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b2BRgYC7;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D40606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b2BRgYC7
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLK0AKP2649468;
	Tue, 22 Dec 2026 00:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=nqR8izVTdWyV7zyJU+C40
	GocEbYPbDPAU/Lvf0w0S1o=; b=b2BRgYC7wocgHqJLyIA+3RQKGzeXFSFIeFZQ8
	7rPAAZ3jYMbbLvLGpSEVpE0YDGw0eXSmCpJy3fKH+Q0mKgTCxjHyuLdRQ+9BwueJ
	F/ACb7vNx5iMYukl3f+t8TsA28DJF062L27k18synRZfLsLr5pcqd8E/r9NMyyC3
	MRdzxAYd9lKIq1yWaHN8Jgnlt/lDtAjb+w5DxQHQdjABaYiFMG1hratUA0MXdQuh
	Ypa1SEXwmE+09A/wJHuuUqUBSDvzrJx0lL2+AhuF7z5w5HO/3kI1Nn91dwJXwtQ4
	kZurYQnW3i33k/jWbzPWj0A50pJYksKQ6pX55yBWNkX9AoOXg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp53w2c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:45:49 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnI9P816250;
	Tue, 22 Dec 2026 00:45:48 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgxsy7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:45:48 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM0jkAw21561998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 00:45:47 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E04F5805F;
	Tue, 22 Dec 2026 00:45:46 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A48C45805B;
	Tue, 22 Dec 2026 00:45:42 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Tue, 22 Dec 2026 00:45:42 +0000 (GMT)
Date: Tue, 22 Dec 2026 06:15:40 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
Message-ID: <aynINAWpCpqSeYz-@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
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
In-Reply-To: <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMSBTYWx0ZWRfX4v/ZG2B1S08B
 5ChjZFbGbraqac2UzQ5XwS4nw86OV8+0wcAJI69HwhAaXdlrF4hjbMI0B1ZDdJHEEwerVtilJce
 pYTVwQcq7s2UcmolDpnchGIT5jsoy3I=
X-Proofpoint-GUID: xRNCVjytKl29KitCBtgVxspaQot9aqji
X-Proofpoint-ORIG-GUID: KNpSi8_IqpHqkahFKV-oSmonZ2bm1GVm
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b29c83d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=IXStJYOW4ieiCWx1w9gA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMSBTYWx0ZWRfXyzjmmgTD2/1E
 2WXB57fGqpeEs30r67jnZEA8FVdfjN0BYnJO71IBLmixV89PxJ9k+Abr349iji9M61LIkvnc6LU
 5j3fdoRwWWO48nSvls33eciYmN5GnR2A0wKMBQBg55fBOW87Nk30gZOY/Bn0oevruRdG8ZPna8V
 wTQrkSkMSJJjzKXzX/B6OGnYAOwU7WhdsHJxhNzEoUot8MeZ7xZDYXFOM+C3g5V9UKa5Rs2l1dQ
 oVmaX9qUorEvDuAOFunDadhvxT6KSRDeWyf/VgizGBCiQTOi3gcTAZY3SHJ9bK15zgnfdURAWo4
 fGL2qw25iRxSBCKeFP76YcK2Nw/f9GzLUVUUntwr2+Y4o/OPI7HsSEus8Rgx2wVxZ5hRy3nz3cR
 Mp65YGfgZvDx+nc1qhc0RfnGGfGCuqjoRKQMjjVMc0OSERaRFanfLw1o/Zty+q3A+km26RfqGL1
 O8wYNpBy5/3NdniPYIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220001

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-21 19:21:59]:

> Hi Srikar,
> 
> On 12/19/26 8:09 AM, Srikar Dronamraju wrote:
> > In pseries DLPAR CPU add and remove paths, finds the logical CPU
> > corresponding to each interrupt server by walking cpu_present_mask.
> > Currently, the lookup starts from the beginning of the mask for every
> > thread.
> > 
> > Avoid repeatedly searching from the beginning of cpu_present_mask.
> > Remember the previously matched CPU and use it as the starting point
> > for the next lookup. Use for_each_cpu_wrap() so that the entire
> > cpu_present_mask is still searched if necessary.
> > 
> > This reduces repeated traversal of cpu_present_mask while preserving
> > the existing lookup semantics.
> > 
> > Also add few changes to maintain consistency like pr_warn instead of
> > printk, check for nr_cpu_ids instead of num_possible_cpus(), return
> > -EINVAL, if property not available.
> > 
> > Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> > ---
> > Changes since v1:
> > v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
> > - pseries_add_processor() now returns -EINVAL if property is not
> >    available or or not enough length. (Shrikanth)
> > - Use pr_warn instead of printk for consistency (Shrikanth)
> > - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
> > 
> >   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
> >   1 file changed, 17 insertions(+), 8 deletions(-)
> > 
> > diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > index 640f52b799ab..7dd44acf9a26 100644
> > --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
> >   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
> >   	if (!intserv)
> > -		return 0;
> > +		return -EINVAL;
> >   	nthreads = len / sizeof(u32);
> > +	if (!nthreads)
> > +		return -EINVAL;
> 
> The same check could be added in other three places.
> While there I was suggesting, to keep the code bloat minimal.
> 
> if (!intserv || !nthreads)
> 	return -EINVAL;
> 

nthreads needs len, and len needs intserv to be proper.
Trying for nthreads when intserv is invalid would be wrong.

> 
> Other than that, rest looks good to me.
> 
> Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

-- 
Thanks and Regards
Srikar Dronamraju
