Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117926;
	b=4AD7gqkLfHql4ZA4zazOyOo+B+AJzer6Dp65ZT2BqY/k2lIblj/N05prP2FxXeQypk5b
	 X2fhdqXoK4at13YvtwoD78oMpzNhSLNjE+apPC9+8wxxLpqki/K+BUncHfAX/JLW0FgDB
	 JhwICXte82UF2IvfeQdHymNSpMQ7SBPKF00MxM5neWMKvgIL2wahNcoizFCHDRrhj1nqh
	 Gtr0BJaJ1s9pf91AO4C9RWJQepp913m5LBNxJqlAdJZvR/ZB7QbqckOw9RGQejpMwYO+W
	 vfqigWvjEW5T/4b6RqbjD6JjeqX5YtcSdlTat+avvhS1dwQtnvwwI9OpjjaQjFyAD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+xKZd0EkbK4Y9V+5jO63aqnxIYl1HMdjgW11pjBGk4Y=;
	b=fB3GSRDUsO/OYtd8NuoeACjqpk79Z2QHGLucZZzLaoCdcr+PpuwYSG4d4ErN7FgmZaVw
	 gTmXGc+yKa4fyUSSAQ7KeCQ6/WXRLl1x4yjs7rCZGloVehbpkUm3ebDoGSA2/kj6Uffru
	 ppNjn0fsqdxba16akieEueRvKB3T6wFih+2EP7NO8kW/PYeFIXp1SA+T3hT0TOvj7Ulrm
	 3uywZ3jMRbH6VYiwvk4sHAGn2w/R0fTGiU6oqB1AEf9T1lsXxdCgRi9ORpPyH+MerwOv6
	 y81a8ZKblSZK5f8DtknzBSDSeF2SNGRNn3Je3dkSopG6Ue232JP2lK7BCFwlZ98n72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VYUBGP5O;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67201606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VYUBGP5O
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UNq02147416;
	Thu, 24 Dec 2026 13:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+xKZd0
	EkbK4Y9V+5jO63aqnxIYl1HMdjgW11pjBGk4Y=; b=VYUBGP5O+ABx1zWP5kbFm9
	1CkHXRq1r9WajHvB9Gv9NHWncTmZrZDn8oQYcNPwAjbi4gfcM5X4xu5LD7nWET+t
	ZQy7OpJagVVlBfZFiMa/wLHtLEQU1iUtAn1/GWTiGT9yG3x6fQh7yzm+0bRjNzWW
	xhhzorEwjcvvCFLg+4q1bWUzzjRy3JUxqcxN/h+26SOjFELahlvbfyvO6xU9tWIH
	ctadyoX7WFkRMWy73P8TMGWdd0B6YHDZfABqZtBRf2l3nIn4uUDw4/jQSV9jTd+Y
	HPV0ZY0UypkNLspi4g17ZGygQGCzuACjKKildkvvIAk3pb1DZUeKo3Pd3hJXBKQw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5eh81-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:11:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD4Gmx3738106;
	Thu, 24 Dec 2026 13:11:47 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtqbqb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:11:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BODBhoI30933704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 13:11:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA3E120043;
	Thu, 24 Dec 2026 13:11:43 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 59FDB20040;
	Thu, 24 Dec 2026 13:11:41 +0000 (GMT)
Received: from [9.39.24.205] (unknown [9.39.24.205])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 13:11:41 +0000 (GMT)
Message-ID: <5efc2a3e-4a47-46b8-9d97-556fcb1f44af@linux.ibm.com>
Date: Thu, 24 Dec 2026 18:41:39 +0530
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
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: samir <samir@linux.ibm.com>, Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        linux-kernel@vger.kernel.org
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX5n+50y2LpLx/
 TRZSbD0K4mbKCQoUiIbXgUmiB5lhp/XLAYLEt4NXrZexTKXECnmi+TebiR/cbg+Ohkx2yCXTeDj
 Av95ffbOHpBUoZs1f9YeA24XW7H9Au8=
X-Proofpoint-GUID: 1GUga3vrCtaIf8SiUqClxpBP1loGyh2u
X-Proofpoint-ORIG-GUID: Ag7skkm2jm3d_3GucuhrEy1YZ0BlqMWG
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2d1a14 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=c92rfblmAAAA:8 a=pPUeJ8okWmt3am5DzfsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX22z9EOIjnbum
 mPMs56zxXTtqh4XEvyW+nRm9SWUclhMBg+01KVqIEUTx78tmdQwaYScGuVrs8c1ZzW6wk9LbUsi
 SwLZ6RQ9BJ+dbMauX6wKpqO8t+p8+CFyeQZVzmAPwx31Ti9GnUxtuvpgEGy6U721hRPV4demANU
 MpY2agr4aNrLkXfxZU5zhUa+Ij9CO7fKvYAH/fl7nQt6tc9tP0O5OHcqTU6R+P/TLKMVBPyJERd
 AvLe2GijrhDFK8RyOqLex1PWDQHj6ir5q8dj+j57ipBIRwqkcMgrA9iiin4uCpOzW3j55gxkj6V
 0hi0oaavdgiqWKMiKsIfhdXtpc9Xj0bMO8SYsguaBbHxn51bV5MXXTMKc+HQjFkUxssFbx5A9BV
 ygdjmr+HBFf7/72XKdfuj1qN01p7PVPFR/CL+disflTAT9cKumGnnRMK+Nd/s6dgc39BZhjzRxP
 oggWYnHFU2UMr037+YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240051

Hi Samir. Thanks for the report.
me and srikar had a discussion on this.

On 12/24/26 4:48 PM, samir wrote:
> Hi Srikar,
> 
> On 19/12/26 8:09 am, Srikar Dronamraju wrote:
>> In pseries DLPAR CPU add and remove paths, finds the logical CPU
>> corresponding to each interrupt server by walking cpu_present_mask.
>> Currently, the lookup starts from the beginning of the mask for every
>> thread.
>>
>> Avoid repeatedly searching from the beginning of cpu_present_mask.
>> Remember the previously matched CPU and use it as the starting point
>> for the next lookup. Use for_each_cpu_wrap() so that the entire
>> cpu_present_mask is still searched if necessary.
>>
>> This reduces repeated traversal of cpu_present_mask while preserving
>> the existing lookup semantics.
>>
>> Also add few changes to maintain consistency like pr_warn instead of
>> printk, check for nr_cpu_ids instead of num_possible_cpus(), return
>> -EINVAL, if property not available.
>>
>> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
>> ---
>> Changes since v1:
>> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
>> - pseries_add_processor() now returns -EINVAL if property is not
>>    available or or not enough length. (Shrikanth)
>> - Use pr_warn instead of printk for consistency (Shrikanth)
>> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
>>
>>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
>>   1 file changed, 17 insertions(+), 8 deletions(-)
>>
>> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> index 640f52b799ab..7dd44acf9a26 100644
>> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
>>       intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>>       if (!intserv)
>> -        return 0;
>> +        return -EINVAL;

As sashiko pointed out here, this is likely the culprit.
Once srikar is back from vacation, he will take a call on the
fix i guess.

https://sashiko.dev/#/patchset/20261219023909.859278-2-srikar%40linux.ibm.com


Does returning -EINVAL when ibm,ppc-interrupt-server#s is absent break
non-CPU device-tree node attachment?

pseries_smp_notifier() calls pseries_add_processor() on every
OF_RECONFIG_ATTACH_NODE event on of_reconfig_chain without checking
device_type.  Returning -EINVAL makes notifier_from_errno() set
NOTIFY_STOP_MASK, aborting downstream notifiers and failing the attach.
In dlpar_cpu_add(), pseries_cpuhp_attach_nodes() attaches sibling cache
nodes in the same changeset as the CPU node.  __of_changeset_apply()
links all of them into /cpus before notifying, so when a cache node
triggers -EINVAL, the nodes are already live in the device tree.
dlpar_cpu_add() then calls dlpar_free_cc_nodes() on those live nodes,
recursively freeing them and walking dn->sibling into pre-existing
/cpus nodes, causing a use-after-free and device-tree corruption while
leaving the added CPUs marked present in cpu_present_mask.
Returning 0 when !of_node_is_type(np, "cpu") before validating
ibm,ppc-interrupt-server#s (or keeping return 0 when !intserv) would
avoid breaking non-CPU node attachments.


A proper fix maybe not to call pseries_add_processor for non-cpu type of nodes.
or bail out early for non-cpu types. But that needs more investigation
and out of the scope for this series.
