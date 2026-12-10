Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902972;
	b=g+DwxGW7CCKBadWBkWENGLwHa+cbj0Zjr2lEmVuw08ydXEh51naCFX+Y+h9t/b0dJ+F2
	 hzSBu5ps8+d3TOfWrFHd2rNbwxpXoFrBjfrkbOTEy204Ag3BWXv1aJuz1kp14xsZxuUtx
	 A41YkZETsa76G3eXE1DzP8Em7IC8pwO2V7tZEvwaCzmnDI0HvgSZoEHfkBxbPUkp8Qbf9
	 3u6v+KPuuhzlHIlCcmhpbZIHdBaGCMrunD+4LxLo3+Q3cydVqJ/3UvkZl5+ErQW6SGN4n
	 qT551SyQlRrWuIr1EpsaPWzc2bhTlnV5f4tKAyonVRAgYh/Itv/KIRya7ik+QffJW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ie1KJxiX/GNhMhTH9TZaABX+qte73ZSv3vQQ4AkzIOw=;
	b=RoBeo4OfNSNQdtq7RxSufi9X3xHgXIjpHz0TnDDZejKnSaBUmtBJbZ0A4JNOFBtwnM7X
	 czPSbwvAsBePuiWVmNks5RPm/MyJjYRe+TmRBLxN/un1k9aAb9Epxw8v3nLtouTJcbDWU
	 oLaF86ARXYfVMZVcudocTAsm2rBUmkdPKicKc6BodrwQLdQ+MvZWfLDoU0yuXLHscAYKO
	 /e9vbV99tkRvXsh3/gFnUlR+vECYZYvo7IflMGUwuR9D3a49LD2xRnyVSh2cqt1/bDo4Q
	 BuAtd9noahhgsPjJ7By+xM55YOCcuOv7hRsda3Pw2e90EZ8CCVsn/7C2sRPZTTogX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BbIZ02wj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF68606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BbIZ02wj
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LCDH23495353;
	Thu, 10 Dec 2026 11:42:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ie1KJx
	iX/GNhMhTH9TZaABX+qte73ZSv3vQQ4AkzIOw=; b=BbIZ02wjBM1jEksq4+iaoP
	bG+J3aw1esqsBirTz84g3yWAwmR7791vne9+bGa9w9uGgDzvGxrfadgfJ29AzyZN
	Hpd2zAamfOaez8Z3AzfcEdDnXqTy8QdG5SaxXz+QCcXKpKTjKKAqHALK8WGhIT3K
	IGmTQB16trVCRXOvAvZQk8AdPxWMdQEuGXkeqBPOC7YSP/45rBBV2XcHfognA0n2
	uzHImVJvBJSkuRoHN775wqOkwX1gBbXOkEQYl2OimOx2u9tyOb3GdvXwUJAG2OKn
	GQF0hECL6UISUsc3eggQgL/iwcUMX0MfKbRtq7RFFCArU9HUVoUAvxWj86k4FSeg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78umyhg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:42:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnYpN2876903;
	Thu, 10 Dec 2026 11:42:44 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxg4nm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:42:44 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABghsX57344504
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:42:43 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 811B758054;
	Thu, 10 Dec 2026 11:42:43 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0A37358060;
	Thu, 10 Dec 2026 11:42:40 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:42:39 +0000 (GMT)
Message-ID: <d27629ce-f7d8-4421-9323-39e0f6024fab@linux.ibm.com>
Date: Thu, 10 Dec 2026 17:12:37 +0530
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
Subject: Re: [PATCH] list: Document hlist_move_list() behavior for non-empty
 new
To: Ziran Zhang <zhangcoder@yeah.net>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        "Paul E . McKenney" <paulmck@kernel.org>,
        David Howells
 <dhowells@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
        Jordan R Abrahams-Whitehead <ajordanr@google.com>,
        Marco Elver <elver@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
        Simona Vetter <simona.vetter@ffwll.ch>
Cc: linux-kernel@vger.kernel.org
References: <20261210034055.14468-1-zhangcoder@yeah.net>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261210034055.14468-1-zhangcoder@yeah.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7n+TEFachPVe
 dMH5KjBcxs0tHszc72GRV3XAjpHyyZirGsIwOhK6v0XgEpqwpAo/3gL2cSWq7YAPSm1o2fXLfAm
 0rMEipYTeehabLuLC56z2yNxb6bgnZUuh/Znde2k/SpTuKGckkdLw6TEy7wxKXO+UBDyIURkVJ6
 iPxI4tjKn6CBXGctMtgPw5c8Inc25qEG0WrKsCB8nSJ/I9gn6kH5fY8y6Tfyxu7SJeNIjds2bPd
 i0LwhxQhuQ7a4xX9MSKzncXP2dz1CXpenY5oDwDjZ5B6Q7cDFdh52hygOMxWA73PGXQ4ObOtxo6
 1xa/QMCRTIOO5k44h7NgMRP3KcY4K9wjAEepnkgH9/0odF05fw/tK+zG9YIwHcJqHnD9/Km36Ky
 EfmK3VcrJnWmOqzbFAHuC97Ll/as2/GOKpmsNAh7CnYIKfKgubjlBc0tOttODPrVepJ2I/d3xcJ
 YxfcpLB1rZSVdqNTMJw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a9035 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=KtC3Zy30AAAA:8
 a=yAMZlXNelS8LkSo2AcMA:9 a=QEXdDO2ut3YA:10 a=ZiCp3jveahJobFVY1DVN:22
X-Proofpoint-GUID: SaZjSTQw6CZP03VVr9Ulurf1ZD7coAsq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7aDCHanhRChP
 vr1fFV+uy5dH5JW+Rabax4F3t6aMKZ2s3z5bJh6VpavG7ISdCAleiXKr8EMRTi1WEdsZPqdJ20r
 QooWAQIyroBWw59GeCIsOV5rdn8meQQ=
X-Proofpoint-ORIG-GUID: DYQFXFMLGUB5KF01oMERXkJ0ZwdwkP_W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 12/10/26 9:10 AM, Ziran Zhang wrote:
> hlist_move_list() overwrites new->first without checking whether new
> already contains entries. If new is not empty, its original entries
> are silently discarded.
> 
> Document this in the kernel-doc comment to warn callers.
> 
> Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
> ---
>   include/linux/list.h | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/include/linux/list.h b/include/linux/list.h
> index e3753695e..a453dd19c 100644
> --- a/include/linux/list.h
> +++ b/include/linux/list.h
> @@ -1166,6 +1166,9 @@ hlist_is_singular_node(struct hlist_node *n, struct hlist_head *h)
>    *
>    * Move a list from one list head to another. Fixup the pprev
>    * reference of the first entry if it exists.
> + *
> + * Note: any existing entries on @new are silently discarded.
> + * This function does not free them.
>    */
>   static inline void hlist_move_list(struct hlist_head *old,
>   				   struct hlist_head *new)

Makes sense! However I'd suggest a slightly stronger wording
like below:

"The caller must ensure @new is empty; otherwise entries already
  linked to @new become unreachable from that list head."

Thanks,
--Nilay

