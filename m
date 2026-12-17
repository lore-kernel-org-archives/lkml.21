Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522583;
	b=lWu2jDNWfebDxv4I95aPkjFoYsBxYaGRMHRS1zyx4WunlcBi/N3CAvbJGqWRd86nPcs9
	 xFNc6hIyVt+79r+BbdNyyUZvjmiLtKP8vyBuKwuBZJFp2PYlUpU/CeI5GPY3bFTgkPCxq
	 d0vqsV94Wsxs4mVUfqEHSnazXsbFebYEZbBYR40VV2SAJNtpHmiTWxKkZ9uXvW8zfyS/x
	 JKXraIcvYVyn/yw/jF521oyj/gECszo0mxS84r1aXA1J0MGruZXpADRBTyzmuWeOatA+9
	 uxwzSDsQLOX1NKz9w1xxoDlTz0j8Mgh3X1CBpGwbmVxbL3/9B8ntO1uPEAnbkhXGYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
	b=PWaMSG2trQWcoFfsNCZgPUMBdTCtlREekqKSIizubpbOYu/qMfRvNipR/Xdt7UXWwjsz
	 urTr4g3NumyuikukOUF6Gubnkc8COh6S7LxVoC3Nrb39TxshsASCmpoac4FY08NyPQKFc
	 lZ4/WAxlPOPYtYhxCgoPIaV7ekg4ygJ5d0V/wE1d5c16l3qu47D4a+OIVsZfknToiWTjE
	 6zmfFCIXVuXPQHR5YrlyDPCI/pLm8hOgUzdysshyHov4ME4DjRfE8orEKOAVm8cEMAAzT
	 BcG2Yo+3Z6E0VY1ANdxo6RA8WHWL87DW21GKEJK/5P2Bmeyf93NHU+KRD5rqXN96qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w9SwnVvC;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B52A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B52A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w9SwnVvC
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57ed36fe509so497579b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797522581; x=1798127381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
        b=w9SwnVvCbbQk08nPONyRTluShsn4qd1D/HqiYXraFMXsBDt4c14lTkI5k9DDAGK7Yf
         nE2sao4B5kDKCgQTlmkwZvaGCeYEkwCS9Imnxu5z54N/51ASD+eRpc2ylmFdTKAxqJKq
         I8cRu/EZeFEhT02AsdyCrgB+K833SsAgkZg0llvfMsuuXLIUqVotQXGpsIvvqwpDnkqu
         Fd/5m4Y93RDS06nmwhPbTq4TNSeszrhNJRP4uDzdySiIs+fZnZK3dNoa3t+gyilQPHRA
         F3Xe9zwvXtxcVjEhLz2jnm3vyScnxvMW4ae8eSlw3XaC+ztPa7kRKwmvtyi85wCIxLsd
         Q1oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522581; x=1798127381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtCvmc4hqtZfl5wJOiC6FMnmsd1vGu6lpFBHKmP/YtY=;
        b=Oswf7/3Zt8GV8f/h4GormiJHJdS17NmKdAYmIDibNK7NODL+PbHUnuSEFys79mIha9
         glXLIWhz7DqIH+DGB2y1WnHkaxcwpun+hBLgMzPMlPdJfCrKC+YHPWH/yE9oaloTQ9nK
         RgcYRA8QKmvgu+uE6yMKzHx9OHhCKJ4n3rnXpM2iRzdReLWsyilcpVyRRjoan9r9uFhH
         4rE/91NiwhpOcPb4REqXBxbA2dGbBDFMCxpuOXAZPXWtCa1aWkxCUE8PrLBUpykD9LPF
         ktjo/CSeOpFTwkQl+qmynOuciZti61kFdNn6NH/jwztVjJHsGqk//WnH9ipqgzo+iVsA
         hgOQ==
X-Gm-Message-State: AB4q+uF5jM0J6CIXJIj/GMYHoNvQRbwsqbSmRb80gmXkrX7ZpdhYW7Vc
	DnV5sXZ8XwrjHm1e1assTreDK37AURrpUPQkixmqWC6Nsm4dQQZ9l/4ZTOlpIZwvxfRmNae9K7u
	2vTOVIoo=
X-Gm-Gg: AZFdTZf/gV3YRvGLkG1yD2ae1Hh66pDut1iGmxMJXIdLrZ9ZT/rlggFdpGeuitP2IX1
	tdlm5dTVxFRuUrU6LKxMN6diQepc5Hojo2r2dlxplC9GN0ZK26Ux6cyCSiSRNPlzhIgTDvJmp52
	sNT9boInxETwyGjdHPXjaAKOTjA3TivIHngm8fu+TxIP1D/nt5X9c4ldCXpoN+acDy56cygZ53Q
	3PrIUGlG93Ik4GLrMl0M83NO0Rb1ayAahWn22OTZMlvTh2XTGoS5x6vvHi0iQ0kWILBsRH7rXDa
	lP2UXKfxp8NXRw8PzX/Bjn+41jct1Nzk7Sf3YbmuH2WWEWyYv6JdrU3ikrP9MDEHTJvR1cZpcld
	Qrwl9CX/ruziEK20H12WmJBCur98xS30ubZay/hcLUrozZJeYoUjRJlis3E7MkKxmLPhm3Pye3R
	ijgloXjJUgnJvDrfDYWnzQsm85Yz4y6kNlcL2/Y2iIrv4K35mIPu+c443+59+4d3Wzs+vrueRIZ
	/AwmrF9k+NT9K3/p2xHXgdQIgP9qBhDbUa8LIblndjTvsJMhMvAcrHkQ5fxytyZDUl6mMOjtV1O
	sGuI0E8HYzc6bt2jyGUQWm8E4vVD2vPqR7szDDI+dl723dqq6huBUIHtme2Y8DZoinbH5oml6Oy
	tw8TO7wf1TzNOMBeT/4/X7H3Glxdo+ZK1kD1/8sb0nbcOGLp3JUJU8zLwv0nW4iJtPzbXRQ==
X-Received: by 2002:a05:6808:f13:b0:572:e0b1:18dc with SMTP id 5614622812f47-58272c9df03mr1406352b6e.22.1797522581297;
        Thu, 17 Dec 2026 07:49:41 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm6876072b6e.12.2026.12.17.07.49.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:49:40 -0800 (PST)
Message-ID: <3ae72851-1df9-406a-86e2-4edb35ef5645@kernel.dk>
Date: Thu, 17 Dec 2026 08:49:38 -0700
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
Subject: Re: Missing signoff in the block tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
 Yu Kuai <yukuai@kernel.org>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
 <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
 <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:45 AM, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 08:15:40AM -0700, Jens Axboe wrote:
>> On 12/17/26 7:19 AM, Mark Brown wrote:
>>> Commit
> 
>>>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
> 
>>> is missing a Signed-off-by from its committer
> 
>> Would be great if the committer would be CC'ed on these kinds
>> of emails too, as they are the ones that messed up.
> 
> The expectation is that anyone who can commit to a tree should be in the
> -next contacts list for the tree, that's who gets these mails - if
> there's people missing for block let me know and I can update it (or
> send a patch for:
> 
>    https://git.kernel.org/pub/scm/utils/next-utils/etc.git main
> 
> in control).

That seems odd - so if I add all the sub-trees that get pulled, they'd
all get notified, whether or not it's relevant to them at all? Seems
like a much better idea would be to:

1) CC whoever pulled that tree (that'd be me, you did)
2) CC whoever committed that patch and messed it up. That'd be Yu.

Then people don't get unrelated noise, of which there's PLENTY of these
days in general... Your scheme either sends extra emails to people that
need not care about them, they will just delete them or be puzzled why
they received it in the first place. Or it creates extra work for
maintainers, which also seems like a terrible idea.

-- 
Jens Axboe
