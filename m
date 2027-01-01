Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772584;
	b=onu+LCWZcLqKqyZKa3OLndolo9gNun1I+TXn6KpS8AXN1WAuykCuyhMrOM60uXu+XTZK
	 zFwyRc/xfnlvt2VVTwMMBiSPlEUOarRrdj2PLem7uFOJwBcoe8Go6Q/VAgRXZ4Hm/NAl2
	 9Pf7o4MqzV6oU5KftRqWk9b3jzSWKw3iwOf55Ba+fruyTekLvzZjPQbtpaPudvX4vGxPG
	 3bcm/PBENBBzt3MOfcADwdLzazQrs1yIi1cAYKzdC+5AsdlDiTU/hPUUujruBmoaJnM+R
	 K3boQ5ZZxOwKsj9EIS6Clsk04CvyYEJurn6lkaUPn4WxhAdafuakDKIHpVW1J0EeGTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772584;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k/3+U5LU2geC+ccRKyUCkN4lLgroHJR1Y8gNhwu+ObQ=;
	b=PrnX6DweKpmBYJ7bYpYRhtRFy9ONxfe1LsHe8RqCb/cripF7AR8rUd4FagKgIv65xkWh
	 kxGczCGhHuJez5cUnE2/Gi7EBCAkZzokiXQnGiQq0HvFOwe/tiO/3RhtLWAJj8f0cGETS
	 kohaKig8iNxpuEMoDBaNbkrtcsAhcgMmF1hzRhxw5L8aBoQst9RIJIS3K+Izf4eHb23vg
	 QCf29OaNdCz5HpOGnJ7Qaw00QkVGjPqFGQEnJcQ/zOWEnz6uSMjCPiJMQ+uBlqqT2G9ka
	 hJdAjeDErIyBV29MH1eglkCO3sT6MC0Z7oYZFa3gKL9b7ugxyYVhsfR1LH7CGH668wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JsSuAe7C;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F004606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F004606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JsSuAe7C
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVNVlxW2331912;
	Fri, 1 Jan 2027 03:02:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=k/3+U5
	LU2geC+ccRKyUCkN4lLgroHJR1Y8gNhwu+ObQ=; b=JsSuAe7CFO+4Sn/Sn/T72u
	s38DUezSWnvmQWs6D1W7LkYY2DEhU+pTgnU8FFaEQVcz5ZOKBWCWRFmeYnirgfvF
	5zrhP5FWmZBQk/I6FFDpMhlwe1sLrRxJ1cykF9FGaoxZRmtWGYT+2XkKTK6jv2wZ
	hpH8HNJKAJPtJVGNQoolcu1AUcXNadAT8KHoSuUPSjRBImg8RsXpTvZfTtzDqTSY
	IDNLDMjRGJP4Ye0NxoWFzZjfbs/ZDDpJRFzYTQMxYrc3HgWgY1EWdAPDToT+//Wm
	10uQRzFCX8X8svjNIIjeUAGLYaFSpfzJ1i00H/u5+Hk3m2db+gfCfFRQjHidEoHw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4m1du-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 03:02:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVNJWHZ1390680;
	Fri, 1 Jan 2027 03:02:53 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpquqtkp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 03:02:53 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 70132qVM18678502
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 03:02:52 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BE521580CC;
	Fri,  1 Jan 2027 03:02:52 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 551B7580CD;
	Fri,  1 Jan 2027 03:02:49 +0000 (GMT)
Received: from [9.124.217.165] (unknown [9.124.217.165])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 03:02:48 +0000 (GMT)
Message-ID: <07908855-0fef-43a9-ba2a-5e27b2caf35e@linux.ibm.com>
Date: Fri, 1 Jan 2027 08:32:47 +0530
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
Subject: Re: [PATCH] irqchip/gic-v3-its: Release LPIs with unused PCI device
 MSI domains
To: Marc Zyngier <maz@kernel.org>, Zhuowen Chen <siakmun@amazon.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, nh-open-source@amazon.com
References: <20261231012016.76912-1-siakmun@amazon.com>
 <87o6a1fldy.wl-maz@kernel.org>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <87o6a1fldy.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAxMSBTYWx0ZWRfXx6EEft1FORxl
 vUQ0YN/2tKTAIJb14kWKFuU2aN9fNPefC7kaYx28tSFdU2wTwtkwVlXxSsZyIf145rxPbgrMQ+v
 uY4p2Oh7XBPi8+7ICjVXNW21wnCIrN6xkl3e3JVl3n7PJQVJ/7nOix0/DkwwsNSJNoisWpp5xsU
 7xhRkK69BXeMgjsp+sK1oZUf8YT/FzahRNRvvMacL7S+bjCv9yBFfeY2jnoPSwN5lbtKx1yfIGm
 /4mOdJGUqA8x9ia/EVnn/12u1HQDqWJUNG6xmZMeNlxPqk0xUouXe+CyIkQJwZizd1VtxwIKxod
 K3pCBfNhg+F4bzjMUf6KejxwPgRP7IgaviHNFeVzuRRfRnxvf6EqHxemU9N4QVjAMK1oLFl9Fn4
 KRtDWhjCcvthHyyL/j7sBYjJvJEMx3XrOQjVTzA3es+NJ+d/M9/iW+YhmhhypIO9Zp/gmjYwNfa
 zvOU8BM6gDsNGsovW+g==
X-Proofpoint-GUID: hinVzzLa_EcutR_4nQHBU86O426TlZ4r
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b37175e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=vggBfdFIAAAA:8 a=ewfDf8hqEKdKegqj-p4A:9 a=QEXdDO2ut3YA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: hinVzzLa_EcutR_4nQHBU86O426TlZ4r
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAxMSBTYWx0ZWRfXwafkJ4Jkzni2
 m6y/o/6VZcpPyllUOYh4aw5uaPmMjgqdd/xXYYL1lbTCxHqwbWcBA50871uoekUvpa5q+Cxz3ks
 D9DMLRi5OOze/KUv5Q9Nz3gkF/gtoGs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_07,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010011



On 31/12/26 10:16 PM, Marc Zyngier wrote:
> On Thu, 31 Dec 2026 01:20:15 +0000,
> Zhuowen Chen<siakmun@amazon.com> wrote:
>> The ITS driver allocates the LPIs for the complete MSI/MSI-X table of a PCI
>> device when the per-device MSI domain is created and releases them when the
>> domain is torn down. PCI/MSI normally retains the domain after the vectors
>> are disabled, so a device which stays bound to its driver holds on to its
>> LPIs even when it is unused.
>>
>> When many VFs are bound to vfio-pci and assigned to guests one after the
>> other, this exhausts the LPI space and further VFs can't get interrupts.
>>
>> Require the removal of unused MSI device domains for the GICv3 ITS, so that
>> the LPIs are released when MSI/MSI-X is disabled. That was also the case
>> before the ITS driver was converted to the .msi_teardown() callback.
>>
>> GICv5 allocates LPIs per interrupt and is not affected.
> Is there any scheme other than allocating one LPI per interrupt?
> </eyeroll>
> 
>> Fixes: 713335b6ee29 ("irqchip/gic-v3-its: Implement .msi_teardown() callback")
> How can this Fixes: tag be accurate, given that the quoted commit is
> not doing anything on its own? It merely introduces a helper that, at
> that particular point, is unused.
> 
> Irrespective of that, how is that not breaking the nvme issue reported
> in this commit changelog?

With MSI_FLAG_REMOVE_UNUSED_DOMAIN, the PCI/MSI core removes the device 
domain itself after all vectors have been freed, rather than just 
tearing down the ITS device while retaining the domain.

The subsequent allocation should therefore create a new device domain 
and invoke .msi_prepare() again with a fresh allocation context.

I think this differs from the original issue where the ITS device was 
torn down while the MSI domain remained instantiated.

However, it would be good to validate the native NVMe initialization 
path, particularly the transition from the initial single-vector 
allocation to the multivector allocation, along with repeated controller 
resets.

Thanks,
Narayana Murty.
> 
> 	M.

