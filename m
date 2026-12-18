Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575227;
	b=EvPMddCDo5aurYYYh5HaBR8cpfG6oEAIzkvMpSRi5xbxnIa7kS04jo3rfqfn1LIInOO8
	 0WbqXLoXyE9254PMrSp+a+DihI+rX2BtzvJRpZOqyFUpiJcSkyWHHuBg+S8FNphvoNatY
	 tkY9RAGCe3cD96NJkGge0Y+iz+yt9Ofc4D7JP7mLshhJBXq2KFSt0SGIPon6n0z3z7krQ
	 VzX+zqipiACkxXjyloTGRsS0/6epY2qx1AcGD++3s1U2fXzffWLX/pb2z5+mA898LRLeH
	 ucDhzohI7Q+9XwGfhI0bDLtPTYBw+7VNVbLmbqw4JFeTE0OePEt6tq0ZnogmjXymUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1RvIwVPsrApspsOXwGCIJ4q6RWI1+mSnVpxfiAtDRek=;
	b=tzQjyDxvXm0PFVfs4TccwOEYJljle0SmpDIWcB4E+qZJ6/jlxwaem1DzgikiGyCnq/gj
	 q6mXcVRWp+QO3nNc4B4xJ96YqCgzbUOJ0TWtEJ4MxeAg3clydzIE44qyWzALaLErc7D59
	 r+Fx1i9vEOB6ek0zB2iL5eIIN72YrCa6mUA+fw9/Gb4KHNCWBdBIgeiuzSNvm0lRBCea8
	 XcYvzBx71UN4FbRJgjpNzmO7b2ffr2G8eb9LydZY46ouPo3+BudE2uOANq8W8dWiIb/ll
	 GXTJFOpzBBYS4RtNJilQ4QZatuOlWrm9XPHH8f+8aye3O1QAsfalm4Ibo3IIwxw8sgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QWs1Wz0R;
	arc=none smtp.remote-ip=95.215.58.158
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B2A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QWs1Wz0R
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=G1vZRlvb+QPOaykZbp6RW5BL5FbePI69txgTjiTdljs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797575224; v=1; x=1798180024;
 b=QWs1Wz0Rwbut+wda83NzAMX67IaqzuvVmqRg7/bJo0igj0MMKWgYK/0Zy7X2AnbUKbHelQ9G
 fss2IH70sRzGCCJy1idKAAhio8n0s5167fl1pdV8B3T/Y2Le73zaU3GIA1jM8/mWgThEjOG5/dr
 AVkYV29xnFgGRmtV4Z5yqn40=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e4578bd1be627400;
	Fri, 18 Dec 2026 06:27:03 +0000
X-Mizu-Trace-ID: e4578bd1be627400
X-Migadu-Flow: FLOW_OUT
Message-ID: <2c18459f-8606-48a1-ab0c-027d5f6bf665@linux.dev>
Date: Fri, 18 Dec 2026 14:26:53 +0800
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
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
To: Feng Tang <feng.tang@linux.alibaba.com>
Cc: leon.hwang@linux.dev, akpm@linux-foundation.org, pmladek@suse.com,
 zhujia.zj@bytedance.com, mhiramat@kernel.org, paulmck@kernel.org,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <6d0d73fe-c201-4d8b-94a3-8b57b1372385@linux.dev>
 <20261217032133.37751-1-lance.yang@linux.dev>
 <aySFbxj-5ECyBsZI@U-2FWC9VHC-2323.local>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <aySFbxj-5ECyBsZI@U-2FWC9VHC-2323.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/18 08:59, Feng Tang wrote:
> On Thu, Dec 17, 2026 at 11:21:33AM +0800, Lance Yang wrote:
>>
>> How about a single sys_info_adjust(mask, extra, exclude) helper?
>>
>> void sys_info_adjust(unsigned long mask, unsigned long extra,
>> 		     unsigned long exclude)
>> {
>> 	mask = mask ?: READ_ONCE(kernel_si_mask);
>> 	__sys_info((mask | extra) & ~exclude);
>> }
> 
> This looks great to me, thanks
> 
> The funciton needs detailed description about the semantics, and
> maybe the parameter 'mask' could be 'user_si_mask' to emphasize
> that its a user-input value?

Yeah, let's go with user_si_mask. The rest is up to you folks :)

Thanks, Lance

> - Feng
> 
>>
>> void sys_info(unsigned long mask)
>> {
>> 	sys_info_adjust(mask, 0, 0);
>> }
>>
>> That way hung_task could use sys_info_adjust(mask, extra, 0) and watchdog
>> could use sys_info_adjust(mask, 0, exclude).
>>
>> We could keep the existing semantics of sys_info() and leave __sys_info()
>> static as well. wdyt?
>>
>> Cheers, Lance

