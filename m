Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811282;
	b=aAhcyrUry6bG9kwbESUB1Lev4N4VoGYStA0bAlTI/U2Jhn6fzVKSIpZP5+mxoqbBVSGA
	 RKB7blGGmdv86858VNib3NVlst70RPF041YlffS+tlmL1YkHXyfOsZ/B37eLxoIDnfT0a
	 mUWYw5Le3zOo27tI2DcsRK9zh90FAB1VlQLW0d6VbRDeS7Bvm4aO2TeTYC/VhoLPhm6cW
	 S4NgtjAaC6o127OeHImar9EFEreTix6s9CZ6TcCHelXglZDSjolc1y5lyDZrxocRLWsdn
	 +VrljVO9n3OHTqY9SJUxBD1EMtBlhrZvYPsPM/AW1zr7HjN8HD6pZWb5u7124d6/Jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IZOaKs08PvF5RPCkQpAozx/2rvI/1bzQSg2jLKWDZmI=;
	b=bC6Lbc07YKVfjamHDA63TNRFWZug5DO6bjf7WZNHmA7/S+I5r+lhn+MWTnISOfREwNBB
	 Blk9WbH67H+Zjvf5Ocy5W8Lbd3wKpHviTIoWQ2t6Z69dwDQAr8k2O8yKwIo51xB60vS58
	 Un/R6AdnPOpMdy1EMqfoIoZGKGIBzgJrcH6u1wMbyNMsvvq2F8/F2hxzo5UbWH6VsmV+p
	 37I+oNWlsem5jKlyHqbrwwdXFxCzdQlV+odxR74ugwphA9DhwJZVn7wJHwvGKfJWhhKS3
	 YZmZQdiQBt0JhbruE5tky3HKXNxCpJBG5BlolSTFfiTQYB7GwThAXMvJIj6zvpuahAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0etw0a9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C44606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0etw0a9
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980APS3334390;
	Wed, 9 Dec 2026 10:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IZOaKs
	08PvF5RPCkQpAozx/2rvI/1bzQSg2jLKWDZmI=; b=b0etw0a9api1KnK9lzwFLf
	rgi/cu9kqTC/sGy4OM7LUMPTfB8mCzlaaBdTLpCtTTvAFHuers4+KV80mBQ9Iu+Y
	m97PFJmTjGkJVNk/eAy17BHif3iwxqK6DPQaJS9zEh/XGTMS8cO6R1Rr//FeDBAY
	ioGzQGnMQofmqPlhugTgWZF8fOOPt+Xyps6izbfnONcXpHXv6TGzug/HAyyB3XZX
	ONrgURE2LHByT9bThUlYSmUE+/7eQIuGQU1dTcDDUfPAU512R42lWfAz5Xr6H8GO
	VrQ4qDOC+Panf9xS7o++w0+k65jn0ni1/m887YoGvWeQnTmmniv3bSUJeJ2i11OQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43b5fx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgOS1084957;
	Wed, 9 Dec 2026 10:14:17 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjmgbs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9AEEwA32047704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:14:14 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E543820040;
	Wed,  9 Dec 2026 10:14:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 17A0220043;
	Wed,  9 Dec 2026 10:14:12 +0000 (GMT)
Received: from [9.39.27.209] (unknown [9.39.27.209])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 10:14:11 +0000 (GMT)
Message-ID: <bb0dfcee-6b0f-4138-b1c1-6b71eb50e7bd@linux.ibm.com>
Date: Wed, 9 Dec 2026 15:44:11 +0530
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
Subject: Re: [PATCH 4/7] powerpc/numa: Allow coregroup detection when NUMA is
 disabled
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-5-srikar@linux.ibm.com>
 <43101eb7-0e7f-40cd-a49e-c53b5aece66d@linux.ibm.com>
 <axfmOE2FEQ2r0Qtv@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <axfmOE2FEQ2r0Qtv@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXyK0csPobqBay
 xpiXGrXmBPAXSxrq6sAu+pjW/H0BSHh8/9YEBuIxzLRSxee6vs66PJ5CZI90J8ZGjM4RdrVOSms
 aCY6+4hAo6p2VXU+yPIGUcb5901BkKoVrLG5VO47iaYrwCeaJiKQs4IrzA3wk/Cl7jS4khL6EDs
 0G8rnQPWs401XzR5zC/uigNf2DswMoe+DP5r3o0sdftv0jQrhLEav9RrM+Vsngs2g1nDuDWz+90
 LXG5Zck4pFRfoir3EI5+m5AFS7lFdUkEtfVeloVjswlJlq+XX9sv/hMMuCd/UHxYrRJ7JlRBqw8
 4PqrhpPI7Z0NQmx+s+4jBvQgDHaTBUowXv5ih7vV0URHg9BV8vwhN/fqvC453FK7oqLHYF+paVt
 1YMocQVIlzAW5mzsk9zcSg1MBkxuipf6gx3s9VyhQLPQlZEvSuTf2CZMS/hNLeEZEk7iMX9MAJ0
 HmeU3BMjkxQudx8eUOQ==
X-Proofpoint-GUID: ELkT8HMnyrQHgY2pfkJ75oonsu2RHBEW
X-Proofpoint-ORIG-GUID: mO-m55Nic__NpEhgL-EwVCcX1uOn8XuU
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1929fb cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=TSPzZFzYNcxH6NVlmvcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX9iNWj7TkniI1
 +33le4BycKl4oZDqCroXeQHLeAQaDvsw4z1H2kLEeHYljQxc9q32LVtaZLoyYjKYSKru7ERxXIt
 WGiLgivhSZISWnWjOuE9kR+MxU8xDRw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036


>>>    	primary_domain_index = find_primary_domain_index();
>>>    	if (primary_domain_index < 0) {
>>> @@ -985,10 +980,15 @@ static int __init parse_numa_properties(void)
>>>    		}
>>>    		/* node_set_online() is an UB if 'nid' is negative */
>>> -		if (likely(nid >= 0))
>>> +		if (likely(nid >= 0) && numa_enabled)
>>
>> You don't need additional numa_enabled check. On !numa_enabled case
>> associativity_to_nid will return NUMA_NO_NODE (== -1)
> 
> Since numa_enabled is a kernel parameter, passed by the admin, why do we
> believe associativity_to_nid() will return NUMA_NO_NODE? the firmware
> isn't aware of numa_enabled construct right?
> 

static int associativity_to_nid(const __be32 *associativity)
{
         int array_sz = of_read_number(associativity, 1);

         /* Skip the first element in the associativity array */
         return __associativity_to_nid((associativity + 1), array_sz);
}


static int __associativity_to_nid(const __be32 *associativity,
                                   int max_array_sz)
{
         int nid;
         /*
          * primary_domain_index is 1 based array index.
          */
         int index = primary_domain_index  - 1;

         if (!numa_enabled || index >= max_array_sz)                         <<< This is returning NUMA_NO_NODE
                 return NUMA_NO_NODE;

         nid = of_read_number(&associativity[index], 1);

         /* POWER4 LPAR uses 0xffff as invalid node */
         if (nid == 0xffff || nid >= nr_node_ids)
                 nid = NUMA_NO_NODE;
         return nid;
}
