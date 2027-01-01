Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795635;
	b=W89sF0jl9gVyHgzJbQhA5X8oTAj4KPTEhuMhkbratokDC/1lKxFkcT2OOjvk2a72dm7W
	 VPAvfeGkJpe5d3N7LlmPzF/Q1KkdtxGm0guxlsqETYyqNCpaetaQ4gNepn9FoEYlF7x9I
	 NRaU1ETn77h8JXJxdbdx1GvsG3Jxw7g+9Sl7z5d3t76MXL4jGshLTeTOXKKPjp+BXlF6L
	 luPU6nm5rC7UYquM9sbLeerib++GvZ+822+5VSqcihouLn5S3Oguh+XSAjtJPHA1EE/8z
	 EooSIiYsMq/o3NMjk5sINiaGxSnNEO2pJpMa/L0x0SEBuZ/WEqyCZrZ+bJX5AMJMRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S9281MOUFl7Kh+Q3EAXMjUil09KMQ+3oAcuBbnU2hHo=;
	b=clGCgems7nok55kBHDugBoCfihGWTTIHCNXtwJqObZnq6ImJMW2Pgz2HJdb+y4x1M1PA
	 6s09QOn57RKHAMnUWs2yNGvXgD2dIpKAdi7+Advj0Pmjgja1pykeaqEqLxJH0s26O3PjH
	 Php1PXVHiOrZ6jPIrmKpLoyNY+tmnxs2WAQ5pBJyVwtnyvfRfxFVj+XGnMoT3TBOXBPU3
	 bSRdHHKr4TkKh963CA2v2LS3pGyPqN0Wav5BHJ9EIM+rXhYoSDSyVUAA/3yMBptXnlunQ
	 AA+sK6kwvGZ7VgGd2ZXsX5DnfSGZNooZACOVHVJY8yhSwfuLqJWyl3CM2o9z6VkCQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="k/SQdEby";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D38606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D38606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k/SQdEby
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70170HiG1913071;
	Fri, 1 Jan 2027 09:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S9281M
	OUFl7Kh+Q3EAXMjUil09KMQ+3oAcuBbnU2hHo=; b=k/SQdEbyB+v5MlXmNIKyDH
	BdIw1R6u3tNsKmMp/ZQKzqQbWZgkUd6DJO7EmmM6KfDI5vafUpuwsTF9oxsbvMh4
	ouphoAg/vfuh2a8+5z6lypEbPT9epcWoXH6iln6ICat2sZWT4ALiI2ndS4g4iX1i
	QD0rAm5BqiP5PikWLoiiF58r6SmibRxHd5fZpYg10h8QAPl8GGZ/bqalY1p4w8Yg
	UK6gHfVIN11pLnYhM6hPeZ3oRx1eYT8ayBc2CirJF33Z4WiB47ubYBvhOEnm3MGO
	4bLs5J+pw59rKhgBSkp+wmwYyVAd1I1rS6K2FrSsDduSc4IOzW1l3Gu54RYUXc2g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ecg6y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 09:26:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 7016nNQ2295849;
	Fri, 1 Jan 2027 09:26:37 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yr8q0b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 09:26:37 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 7019QXD948365928
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 09:26:33 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E84B20043;
	Fri,  1 Jan 2027 09:26:33 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BCF8920040;
	Fri,  1 Jan 2027 09:26:17 +0000 (GMT)
Received: from [9.39.27.106] (unknown [9.39.27.106])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 09:26:17 +0000 (GMT)
Message-ID: <2320221a-6a45-406f-a932-9553ec573fb7@linux.ibm.com>
Date: Fri, 1 Jan 2027 14:56:16 +0530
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
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: samir <samir@linux.ibm.com>
Cc: christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, mattst88@gmail.com,
        venkat88@linux.ibm.com, maddy@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
        johan@kernel.org, driver-core@lists.linux.dev, mingo@kernel.org,
        peterz@infradead.org, tglx@kernel.org, sudeep.holla@kernel.org
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <50f00140-7dfe-4b85-864b-b834c103b2dd@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <50f00140-7dfe-4b85-864b-b834c103b2dd@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAzNSBTYWx0ZWRfX1mKbBIYh7JrR
 /S+z3nRANFSCjYzoNnnMEbUAtREltIzMm0vDAd7g3KmyhSD0NrWhvBbDYx6PFSXwNNFsy8WLGEi
 EVuXcXAz2i8WxZgnGlK1ZU9TGhGX8d4=
X-Proofpoint-ORIG-GUID: UfgvsVkRnauTVVYjSE4VldiqSLqQrsUX
X-Proofpoint-GUID: VYTs0ErOY02Y_3GcoNeokaoPjoLdlBUg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAzNSBTYWx0ZWRfXzamhFtOazE5B
 qG1VcZlEQgAV2xCLs0AIsvim5JxTh3Yd58GYL8DOfpTxTqo7tOJi+yi/CoowsKFOH/zC39qEB0M
 m7gesVnhfwUtLD3E2pqt8YpzbJI5QkyPFd+Qj2osaHHFmEgeFiDMgHQ97NvlGG6ByBM9uzPtlNw
 UVz5l3Y4u/Ikvr0k3hozrtbakvOb5q+zXa1TtL3t0uH8UoIeowtttK9m6558PwbjampeAGFhmGH
 S6F6QWUi0+fyJ9PI5JnjJLJcZTkrB3HoRHGit2MblMMd2AxyBeNWdOJrmA+FyIed/hwrskOsg8E
 zsRdQAFNMlvD9TvyqD5IDwSDV2fmZVKGPppwN0/R35vdr8PiUp4zVwMpQGiNM2GMkID3GbDRp0j
 SxDmz7qjar1eqB6Onh5H0chypZxcro+50Rha9TIYrPM6Fz0rDRckMToSU0CaOAYMk0z63hqBPaN
 lPShq6TJ2YT6//xleFA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37714e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=tqzrcHbF_LedwTUyNW0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010035

Hi Samir,

> I have tested this patch on a Power11 PowerVM system in both dedicated and shared processor modes. All the tests passed, and no issues were observed.
> 
> Below are the system configurations and test results.
> 
> System Configuration
> ====================
> Dedicated LPAR:
> 
>   * Processor mode: Dedicated
>   * Number of cores: 20
>   * Kernel version: Latest upstream kernel (7.4.0+)
> 
> Shared LPAR:
> 
>   * Processor mode: Shared
>   * Entitled capacity (EC): 10
>   * Virtual processors (VP): 20
>   * Kernel version: Latest upstream kernel (7.4.0+)
> 
> 
> Testing
> =======
> The following tests were performed on the Power11 LPARs in both dedicated and shared processor modes:
> 
>   * Normal boot on dedicated LPAR - PASS
>   * Normal boot on shared LPAR - PASS
>   * Shrikanth’s validation script - PASS
>   * Cache ID and shared CPU list consistency validation - PASS
>   * Cache sysfs values against device tree validation - PASS
>   * CPU hotplug (offline/online of all hotpluggable CPUs) - PASS
>   * Boot with maxcpus=N, followed by onlining the remaining CPUs - PASS
>   * SMT mode transitions (1/2/4/8 and back) - PASS
>   * DLPAR CPU remove and add operations - PASS
>   * DLPAR addition of CPUs not present at boot - PASS
>   * DLPAR reuse of CPU IDs from another NUMA node - PASS
>   * Stress testing with concurrent cache sysfs readers and CPU hotplug
>     operations (10 runs) - PASS
> 
> Validation script reference:
> https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ibm.com/
> 
> 

Thanks a lot for testing.

> All the above test scenarios completed successfully in both dedicated and shared processor modes. No issues were observed during the validation.
> 

One observation: You didn't provide your "Tested-by" tag. I see similarly
in few more threads. (You have done the testing, but no tag)

If you want maintainers/authors pick it, you need to explicitly provide it.
