Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215046;
	b=dwm5R1JzwlFLJUZtDJ3tuqBOu+LXYjDZ2Y2C0R2/8Y8q3go8W7kSscbvmGXwM5kVTIKv
	 VaBCfeaoVktUb/IOsbAvDkXCHItpFwT3x6dfuyj97DGVHA1ESezQuWH6x8oYBrWGuRxFE
	 LYroCrz1QwvSqfeR0kwYdNI2ahRLPb7TrAlnj7E5e8kyPtXfcl+KPcZ81skBFIun+hKTd
	 QkkceExcUvLRn4/hdyllssM6IV0cFEJJh3dRs8htbpsuNMAxPKzOCyYiTI6rqqLxV8v5G
	 krgkT5T3Bza8SoBx12dFaLQ6g8AIyvhWmyouZNu/3Ex2LceGhKuZUQqIheJZ97HIUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215046;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=CRYku+3orofNz+LSfhDiUo9Hymqx97bLGNuayLYFF5o=;
	b=rqQzQH9Pw/TxFkYAJuVZAajHybe1v5+WsXx0UMb28rP/0yp/Mqm/tUVveeXb3/RMNHdy
	 bcc4wOhUzpee0RISxFJoq+1IuHlaqnCdFHqIs/Bk4KBRmRYD1ccX0FwgHcwnwATclIQI5
	 HsXZve2udO0splrVev2CAU//4z6bln2X9eXaLCGK6zirJcOSNnNWtokVlDswD/XZtXxhK
	 Cq7yzsf1+PA9D+rYjkeOlNjD9g9O2biavhALtoZXa5p1Arp6ck/4DpquUmc7+mP1dd1Wr
	 qOl7B3TUMeTDi3nb7S658SUv9JNZqH887+Q55xuQ1IdDuzFha6/+1GVZk17kHJaWvIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IlRHRjTP;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BC2C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IlRHRjTP
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 0C52B20B7166;
	Wed,  2 Dec 2026 04:37:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0C52B20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796215044;
	bh=CRYku+3orofNz+LSfhDiUo9Hymqx97bLGNuayLYFF5o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IlRHRjTPrCGsTLjQiKLUNVqOyheDwubFgZEZLBlGYK55wl/HAh+53lcxgpCBcleen
	 T5NNa/nSJimRIuVHq6CaSuWl2ojUDfLP93nAub5xWwMbVzMWxWVYaBsjV545EamaD+
	 60QgHbtHrCHORpTUuka0HnIDNFD3sX0Jm/2LiJEU=
Message-ID: <487d56d5-c127-44d9-8cd2-025e4d03224e@linux.microsoft.com>
Date: Wed, 2 Dec 2026 18:07:20 +0530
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
Subject: Re: [PATCH v2 2/2] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
 rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
 gregkh@linuxfoundation.org
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-3-ptsm@linux.microsoft.com>
 <aw_3jX3VFxe4PzsY@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <aw_3jX3VFxe4PzsY@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 02-12-2026 16:18, Srivatsa S. Bhat wrote:
> On Mon, Nov 30, 2026 at 01:45:13AM -0800, Prasanna Kumar T S M wrote:
>> On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
>> CPU hotplug state instead of its actual state. This can leave the event
>> manager callbacks dangling. Use the actual CPU hotplug state during
>> driver removal.
>>
>> Hotplug registration failures are also ignored, allowing probe to
>> succeed without the callbacks needed to enable event interrupts on
>> CPUs brought online later.
>>
>> This is found by code inspection.
>>
> 
> Same minor nit in the changelog for this line as for patch 1/2, but the patch
> looks good to me otherwise.

There was a ask to share the repro steps and the failure signature in 
v1. It is very difficult to reproduce in my setup so I have shared this 
info for clarity.

> 
>> Fixes: c7fdb2404f66 ("drivers: soc: xilinx: add xilinx event management driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> Reviewed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
> 
> Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> 
> Regards,
> Srivatsa

