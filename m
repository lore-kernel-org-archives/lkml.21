Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075023;
	b=lhk6iYMPvXa/bcUZZuMZIvCv5lRVN9MVaXOQj0/A0wJTr2SSrEh7a13xUlZySzUOUWJN
	 0YkkiLj8VX7NZBAa6SNqfud7+t1Px0zNdxOzKqIFqeNSp5xAT2DwuKBgfnNXPbunb6Ewe
	 wKF83XLW8+ZuHuJtCC9rVWZEdo2BBHZ/Vb2XuKVpjYb1mYqKL6SV1f5UCnkx5o13gLx0h
	 2vuh4zxt5gSuN1QdN9SeJoxpLlms5nR+jgKjxvQKYywKXxV/pB+3UApPl3QBdYz6OVq7K
	 23sqer09daLKIgC8/+sJr/mBCayiNxxZIK1sEjQzI2DvQgvMtRkc+mza1SeIuQq/fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
	b=XnL2uuhq6UjTYtzI4JX9BQTSh5NOUvk9htWmvdwKYzIAF2x5zIBiMLG1XML6q//zzqeH
	 MsmNsfKdjLVUfz4ebiXWQGda2tM1uIdu2C/beuhWC3o3vxgznyCe1IaFzUMbHQ75GxgGP
	 uB3f983yaV7qandyswUolv2C2llUmAlCH0xvgxdBmU5P7wLMLb6NjdY2M8Qbkh0CsSukF
	 mJvXZQLcmfDnzj9e7LA5ttnmEwfEihYX9v730GAJEaqbODUpB3N17IwQ1nBUIdOeG6eAr
	 v1FIvy2n4lbpsMsPbhbdL5WvoZOQhxpZfcmSg5fjh54QvTZFkdoMJzt13TabfX8hggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dB1lPyKX;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159FF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dB1lPyKX
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1550309a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075022; x=1796679822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=dB1lPyKXuI1nXozawio5nQmc1Pw9GLju9iPbiOcayE+Q5gAvq9bEth/j2O3dLsvsNV
         bis/ETsQynHBYJEq7sMzmUxpOKIHBfIBFErpTmNNu/KO5YdJQFwzIRv4Qkkh9E9O5sN7
         RC5foc3fvczKPN3vXCpSWZQaaF0o1krN4pqvbMtJtckqe00dbXAm5WA6FEBlTMFaR0RD
         s0ZEXnHiq08V3LckbSspVnsm6Qozp5ex6+dcWZQQ4AAK1W9kEZcFNJQFA0zUL/I4qX4h
         VEuRvsYKEecsiecKhouVuD0lQ6bj4UFjiLjFB8JYKGxAVW/t5H8ZeErjGe+170JG1n6M
         cvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075022; x=1796679822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=S6ksWddTWeD+x7ZlzbRq5ODuI7siAECA02hpRJoShm33DUMNU7D/SdQ7QaJEIVyRXG
         dhNK3HLxOoM4/81oUcUEZ1Tcjf/d2JqmgZmbIDeFjz2EiprKdWZ+lnEZ1lDv2w1p87Ae
         xm78CCrsQW0dGxQSFm1bnY7/63NZVvWdriamdqBCpVRL1ZmA3pTAe8X6w4sxB9mpJRbq
         3YWz0EfLa+a1Bdjxd/Ce2rP/UvkS4x9WDBgeknMZKJFiALKd+GAJI1/V2Ie0lNZRgy7H
         5wvp+mLFQxahemfown5e+LP45t+A6sJ6iY+ts5UMM/Ci0gd2xntf2EmbAR+C0mVMk9of
         FJxA==
X-Forwarded-Encrypted: i=1; AL+hErEp5vFmJb2GxhUstF3FgLYe9YjnOQ27wJPME+x+U+qI00SA9zloNdbeenZkJ9006o5OYPDLQoGFIZWt4ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zvssj2t8xEeunmleNp9+F3T8BiXpMZDiskdJJASk+z/fpccEg
	jGu7SB9GIw5/iaBeABbiYnBo0CWRvSMJmJNQJSnfhTwsONB4YQH3jHIRvnJVYGqo3x0=
X-Gm-Gg: AZFdTZfPL4as7NaS/Y9LW47CgRAEGXfnM124DYi3ciQb1gb75hXZ9aVf9CjRWskLbbn
	uHPHDJVyOObQC+EKl1KEbknIqO79QV9vzfJ9Z2JL9lKsUGap47HqSpURsO7Uptdsbjn8Lvebhxi
	3LUY6UBc0Evv1+g4U3US+hSpNK5E7B9jlo7ORAZv9dGCD5vVEVFylQvT1zr6U8jNU2wW/i7jN/d
	t55oN6YRYUEoA1ljvyc+8+s6WP5W2ecrd5tS/VtHhnBDANUHunXEGiBLBu0RXXKdzArquqlct9h
	CyiPsoYvuonCi7Rz/VRGZShxivtlRj8DTSw+2dhsf14n21GV/JNhcHMX9ycOcubyNlAeunQ9NVR
	oS3jrqZFeX+EOe5NqCBrivZ3wru1jN8/x3y5r08J9WhXUqoiSdj9u32fcZfMjZy48LOzP5yhpKm
	Oxm0tIKO5vSRND5+H30nltahFKb+HKxZZfytQga8RweHaBEb5sI0vZUfb9Dej30XQk9ev0bxGSy
	mLtix5gQTjgAEZ/ao1qV2NaaiOGCt25PWeuU7Ead+0yNu5FWr49zWgFLKjkSbJ0PXP6MpiqAV3G
	HYzBTnRQUJJXjcIIIQ0+xIlSHx0Jo2QPXyNWSvOiC2+gpueIj8ooFCcjzbrwPHp98BUSBdA8I0X
	hCaYTOyeBCdifrDHy8/tFti7iboqgMNaewDzHe3W9PGbWvbGb
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr30300853a91.34.1796075022474;
        Mon, 30 Nov 2026 13:43:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm57072626a91.12.2026.11.30.13.43.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:43:41 -0800 (PST)
Message-ID: <d6218363-8e67-4c85-8572-c86c381a005e@kernel.dk>
Date: Mon, 30 Nov 2026 14:43:40 -0700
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
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
To: Keith Busch <kbusch@kernel.org>, Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Daniel Wagner <dwagner@suse.de>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Ming Lei <ming.lei@redhat.com>,
 Surabhi Gogte <sgogte@purestorage.com>, Hannes Reinecke <hare@kernel.org>,
 Nilay Shroff <nilay@linux.ibm.com>, Frederic Weisbecker
 <frederic@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Maurizio Lombardi <mlombard@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
 <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu> <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 2:39 PM, Keith Busch wrote:
> On Mon, Nov 30, 2026 at 09:20:00PM +0100, Maurizio Lombardi wrote:
>> On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
>>> On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
>>>>
>>>> Keith, Jens: any chance to get this one picked up?
>>>
>>> Hello, gentle ping: any reason why this has not been picked up yet?
>>
>> Keith? Could you pick up this patch please?
> 
> This is a block patch, so that's Jens' territory.

I picked it up just now.

-- 
Jens Axboe

