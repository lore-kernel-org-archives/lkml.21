Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989795;
	b=X7JnOYFK9Wg7axzD9a0rWwrikeABGON91aLBQwt61+mnLzRYZIScx4BzlbgG9qR9MFQ8
	 AnIvRC3URvE9aS6larYyOjQEgpk9XV/xJcFN4+4tF9/DGgoFI4zEctK+uEjFzaKctRbKB
	 8awro5BprkxXDjQu8LuEUQUIiIoqeTo4HMKLGMseJ2wlTNVBG5IiL464Pv7PnG2QPLy8O
	 O3nellWJF2m1L4bs5F8ZW4s4pqLShs1GTYetlS8Jq7sPhFVdTRTt0AxeJRjf5bPXU6lA7
	 5ZiQHv8/+soNWL41iFggNICwrGeietir/CNVNyg8cPQZgd36vdhOEPeBTpy9lTopHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Uv32GjiN1Jq3eo81F8+rLDU9gWCyEadSlAuAaRewF8E=;
	b=PtvXxL7kgFy898NlGNvWONu6pFCKp4i8GDTomfYXfDuiTni4wpgyRkv5neqKds3qzlIx
	 +NJdoa1/qx68IK6r1xqFkAuWwCwi89kj9QPb5M047ofsd060AsV0sD4k6M8mCjd8h7CUg
	 5gxq3bHfkyT6UCpBdfoeUeS2AOM6K3GrWRQeYG9w9IV2nSDoQUJT2PeSRQP79HlCk3WYt
	 MRk833SsIZWtOr29t2hgQ0GuEfOoe986EKZMTXnXxdmRjsA2MMNXQBEjzeY/07d9NprJV
	 eF8bvleer6O/r3Rma7O03p2a++YsEfE3/ng9nqr81Ac6GVX2MXGY42iuMRw6ihPvIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sBU6YUex;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA476606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA476606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sBU6YUex
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90BV31076155;
	Fri, 11 Dec 2026 11:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Uv32Gj
	iN1Jq3eo81F8+rLDU9gWCyEadSlAuAaRewF8E=; b=sBU6YUexUgIbxybECZN24u
	kmogQw4+Z1lil1qn3qZuSmP1o07tAQFacIrboY62U0VkGQjV0p8VLYNR36JebBXL
	PJBVoDUeRvPnPVVDLi6Gxb2HSjvU7sNUBTOCrqQSI4I1boSMbeyQsBF3o/L2nXZl
	/5p/rGJo0xGyQ/K1L+tkSBE5iM6HXuZ3uvxg2ilbL2oohvkBDSJkjkUYIZdlOTlC
	WtjvpKu2G/OBAb1aOb/eoltlxaFeZFm3mHrY9+oVcnnbq8kduYGnfrg/uf5PFKx3
	fBJM6DQ2+ybDAFT+OLt2maj+n4KlbO7yrzKILN/Eulq3zp5BNGzbfyWuKbvbnGkQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43py5m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:49:48 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nNKG1361402;
	Fri, 11 Dec 2026 11:49:47 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuxpsm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:49:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBBnktM22348380
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 11:49:46 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BB1058056;
	Fri, 11 Dec 2026 11:49:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E71758060;
	Fri, 11 Dec 2026 11:49:43 +0000 (GMT)
Received: from [9.61.105.196] (unknown [9.61.105.196])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 11:49:43 +0000 (GMT)
Message-ID: <949dbee3-36c6-484c-92a4-2d1392609bb8@linux.ibm.com>
Date: Fri, 11 Dec 2026 17:19:42 +0530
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
Subject: Re: [PATCH v2] list: Document hlist_move_list() behavior for
 non-empty new
To: Ziran Zhang <zhangcoder@yeah.net>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        "Paul E . McKenney" <paulmck@kernel.org>,
        David Howells
 <dhowells@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
        Jordan R Abrahams-Whitehead <ajordanr@google.com>,
        Marco Elver <elver@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
        Simona Vetter <simona.vetter@ffwll.ch>
Cc: linux-kernel@vger.kernel.org
References: <20261211113303.13848-1-zhangcoder@yeah.net>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261211113303.13848-1-zhangcoder@yeah.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX6/Aec7el7Sn5
 m2QsrYytNbWwO5hWXyebek4Zc6zVg2CkIYLjOnPsN7xGnltvGibf1PNyxZNDIK7LDPsOhk+NCTJ
 PaqtVYvlUdLIf6viFCLSXXT8siNIseV/S+647lAUZomA1SSoO9I3fr59fus/3Q9BoxhjqezkSWb
 aJTxnKJ+szYGgV8WVn+4Cy9D6lWOI9uMiLTvFJykIe268k0KM2nsXJJON5jRdPvVXHfECGIbaE1
 +cOmKPKXg0Aq4cJlhCeQ9++BDrBY3+SVpK5f/T4Esq7yb8dfmF9NkeryeSAKHe6tA6h6yLYQkZb
 OB4Vg3hMQloTOOyqTGg87MRRENbtan9vWEiOWcyxCAPzHUNIQiqUAp5n85qck/wGbuLQtTzrve0
 C3Ho9lOFY6unDN9rz/8EZAzz6WRxrGpt1a+AX2rkuYPib5QjBokGkrR4uxGYEL1FLaUbW1O/TS5
 Ta9EBZaqN0t3o3LURSQ==
X-Proofpoint-GUID: JMCotKHW1F8Il8yCKgVLtWS33AIS6BMc
X-Proofpoint-ORIG-GUID: 5gHtTVX_IhA2KkqmJm5T7P8AxoGTqc-e
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1be35c cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=KtC3Zy30AAAA:8
 a=VnNF1IyMAAAA:8 a=Jo3GhI4rI_MThShOYecA:9 a=QEXdDO2ut3YA:10
 a=ZiCp3jveahJobFVY1DVN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX8SosBR/HSkB9
 tw1Wpaq62zz+l7Cc6uhUuWPbO5yYiZT+C65oqi9mtHCKA0yj+4Lbf9xJW/Ki9vNlHCmU/97XVjm
 aa1IoVjXcnDTOft+N1B05myBf6QDOXg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/11/26 5:03 PM, Ziran Zhang wrote:
> hlist_move_list() overwrites new->first without checking whether new
> already contains entries. If new is not empty, its original entries
> are silently discarded.
> 
> Document this in the kernel-doc comment to warn callers.
> 
> Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
> ---
> v2: reword the note per Nilay Shroff's suggestion
> 
>   include/linux/list.h | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/include/linux/list.h b/include/linux/list.h
> index e3753695e..70b35d968 100644
> --- a/include/linux/list.h
> +++ b/include/linux/list.h
> @@ -1166,6 +1166,9 @@ hlist_is_singular_node(struct hlist_node *n, struct hlist_head *h)
>    *
>    * Move a list from one list head to another. Fixup the pprev
>    * reference of the first entry if it exists.
> + *
> + * The caller must ensure @new is empty; otherwise entries already
> + * linked to @new become unreachable from that list head.
>    */
>   static inline void hlist_move_list(struct hlist_head *old,
>   				   struct hlist_head *new)

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
