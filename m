Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351735;
	b=WufMRgmDjVAaAuxCMmhQO9aUrM51Qg82YobzgH5A86WrkyjF6t3wDxfjVvW+TrJ06gqd
	 ZEd+T90fifQulCuyvhmqaLBhlRIX0xrKeSC3+n1Hso6V06z1iqZ64UG4L8qVqSHgd+AfP
	 v3soSUqkQ1UoyxVIt4tF2KaODOW+DxiWsxmWaCSP+56+CFdJUQCBbw6J1jYJGs9cZFMX/
	 JNVuUlo6OdlzuXekJd8XfrpNjXa2J8/fDZ3KRzbxvLepLcnDrznskAp4PBbJR6zKHsRoI
	 jIsObqC/RHkhm4RZKlPQReVx0M19B65f+7G5eF7/lr/8/MUM/qXtMFC/R6oV7uoaT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351735;
	h=DMARC-Filter:DKIM-Signature:From:Content-Transfer-Encoding:
	 Message-Id:User-Agent:X-Original-From:Content-Type:References:
	 X-Lms-Return-Path:Date:Cc:Subject:Mime-Version:Content-Language:
	 In-Reply-To:To;
	bh=j25ZnPA2yqW6cQ+TP3xBzLd3zxT6jTmWZgWCAkE0cHA=;
	b=DDkH0R0+RGWCNs1zA1dfMVBL2ouUICye2y5w7brllP7lfs9KhUjh2jMi3AHrNlnbIXMQ
	 ue5Pce8hiNAAWnOA0MMJVWfD0ihjf8+UC7mDYxdj9MrImkdUFyNO82TDMPnP1OoOGzB1k
	 XxyFHzgSLVVH+KN8+R0PfYfqtA+aTTUyFwKu5ydSvmvzmABzGoL7lbiWLZxVbQIWDbRNL
	 phgxM+T5Jc+5nejrRFdbBZaRNFGvR/vJCORnektTEvzrhHsLzoNwNFlByyyOjqFOV7Bx3
	 u5AxwQmcQoKyzRmsF0LlkqmbYvbgIqSdWcpVoqmDAwhG5JJRbFR1E5/anXnwjLQO0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grxwR6Xg;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E21606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E21606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grxwR6Xg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796351729; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=j25ZnPA2yqW6cQ+TP3xBzLd3zxT6jTmWZgWCAkE0cHA=;
 b=grxwR6Xg+7s65ZwwtTDWI3Dl+V/O+WvGywlDOJzS8NLo9N0ZqKv4xVai5yPgBcDjLlXSit
 Z3QhEH11EF2RcQD1llU86H3sSo3piw+wgxkN2aZI+ntkbRugFu8pB71PPr52Csu7YfjLWp
 KRqLYe6WJWb2dvN0SwUNp3BTA570kSA2HuvtEX41RB1SShZnjpVzESDzdEam2DwZeVhlEh
 wZpaNXCM28KDeoZKtuisX6yhR/a+EhA7mD5Aai1OhRSDrOCrpZhVZMDtkub7H+8n8yo877
 ZCVgruGN5L/f2j/9sGqz+ELE3aKHOF3+2JnJYnGQSOMLEUYD/X6Vsz8dCXgmaQ==
From: "Diangang Li" <lidiangang@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <e2d9424d-37a3-4d31-85d9-141e93fb0504@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset=UTF-8
References: <20261130072837.4191677-1-diangangli@gmail.com> <20261130072837.4191677-2-diangangli@gmail.com> <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
X-Lms-Return-Path: <lba+26b1226ee+671451+vger.kernel.org+lidiangang@bytedance.com>
Date: Fri, 4 Dec 2026 10:35:15 +0800
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is missing
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Language: en-US
In-Reply-To: <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
To: "Pavel Begunkov" <asml.silence@gmail.com>, <axboe@kernel.dk>, 
	"Anuj Gupta" <anuj20.g@samsung.com>

On 2026/12/3 23:07, Pavel Begunkov wrote:
> On 11/30/26 07:28, Diangang Li wrote:
>> From: Diangang Li <lidiangang@bytedance.com>
>>
>> On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
>> available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
>> an RWF_NOWAIT request is punted to io-wq and can block instead of
>> completing with -EAGAIN.
>>
>> Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
>> directly from io-wq can still create the map in blocking mode.
> 
> I'm curious, are you using it for something with nowait? Async with
> nowait is a bit of a debatable topic, so I was wondering what's the
> use case.
> 

Hi Pavel,

No real use case yet, I just spotted this while reading the code and 
writing some tests. We're looking at io_uring dma-buf for GDS-like 
workloads, though we'd still need ext4 and nvme-rdma support before 
using it for real.

So it was just a consistency fix. Happy to keep it as-is, fold in Anuj's 
change for v2, or just drop this patch if you think it's not worth 
bothering with.

Thanks,
Diangang
