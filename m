Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897385;
	b=p++vdFX7+673W1ir0O2gTGB0z1kK2ofO4KC59F8kdrBVikkoqPw1n30nmo8x5vAINkp/
	 Ucw4bPpvwuG9CiI2mBGocZCDOTB2NxYxjQX3Y8JHg78deXDXKR5+vmHkuOaqNliH6uH/Y
	 BLsw5et332E/yLLhv5ZYm1xJDyrf+/IKlDAOKrQBjTYqdlwob/MtcR/iaKd4MK5EdXXnV
	 CrhcupZU3vLhwy3Fg8nhU59Ldwwp81YqCKGrxJDlIFITOIzdLUxT9j3RRZXfF8BLvIqw5
	 9RHUyb7UzvYYKn4DcuF+OCaxwg3IUP4uKSFWAkAHVDnfkI1GsjdopnsAqxCyJ2bY9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=INdkjVd8NZY84L6iz8w8Lb/uvVQrnBpls0eStT9whqReVDpCV3Ux4SM7wkv4SiBOiGLM
	 yCFtj2kRhhsgg8W1Bu2DzpIrr37rUyfZbpdV2N/5YmCWUC0SVf1uHs3/aYnacMqOqyLnI
	 T5fideHATg8MNxCKEvOSoDl8ybCJpkjojDuFRX0isivbUsgsNgG89TQxHhbJF6uouKyGx
	 tYlUQYnmogAypShEIWckfphz1DEsQ7xbzf+0cq1NdnVn9FP9wTLGL1Ga7kORX770PNvAw
	 fLE4cnbqk92vVMtQthUzgRqG4tLNO7BGKJEwuJod0cHptm552wbAbxR39ICnJBrPuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhRWFdHH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9DC606A6A3
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9DC606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhRWFdHH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796897381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=WqiULrLd1DrjvX3GaVYtYHvN3jE4BIxX3iB6yEoB96Zk9Op+FvjPX0C03VKhoEWFLBmfJ7
	3VuXBFdBBB/V0tJn+/Ag/ltDURFEgc9KF9HQeUQVZdBV9NS3nayOYvzuUzvLf3HjwJU+c4
	rzG3vyoa5qinF7uujzX8yxS+PamzXHc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-0usgooRFMi68EbSrcS929g-1; Thu, 10 Dec 2026 10:09:39 +0000
X-MC-Unique: 0usgooRFMi68EbSrcS929g-1
X-Mimecast-MFC-AGG-ID: 0usgooRFMi68EbSrcS929g_1796897378
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so301257f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796897378; x=1797502178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
        b=KhRWFdHHQLci0l2H2s+VLJ2QM663d0Xzfg3+7zbRV4kAdFF/DbLbfK+S0ewGNCaFql
         M90BajbqK0sPL/KVGPPNzLdnW6Vf6Ad1OaMnmRdNow3/jsnWHd3Pvzs6MzM8ONk1b+q6
         REl0hZVRz9kmWpYe/Be/eaWJcMvYlGRQdWvL/Xb3tLStEONovlT9+cvpp60pGwNo1a3+
         e+mT/56pXk2U5yjVoupalSTdZPjWI2yKgnJgyEiNy9/fj3zltT/i4G7QSHCPjbtcewlD
         7z+DXzERRjQJF6zDxFsFZstOCT9h7K0BgWmnUOSGTaUmTwv+++Pyrz8BrSLXdB7wFwsJ
         A9jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897378; x=1797502178;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
        b=fnLMhjkCO3F8Se+dfgV0Y5vdKjJSbAnXmoWBIPBN2SgYwYEnZbrLJgrGCXy78Xryaf
         WaHoL6oiFCTNuLDXVwGuekgJ5N0KFM2R8yGrlVdDdQdYsikeJsO7s7k9AW9bpdzUV5GF
         wP+g9D/5FbG4DH7wrq95zq2MFWvI8/RArB0bbNQEBE34bA8ue0P6QGl3vVDD0GMfu5gY
         MkXT2mTMVeSOvIg3mlz8r9+vzzNybwWUb9Uhejj7OxA82LrtjrH6Um9kGhhxZTFWAUYu
         DTPbvGUs1qJ7w3DMHUh1WxE1iptytWAlaKr1r+CU5YEOV0V1jEkZK0ZTWwJi/PnePwiO
         2rtA==
X-Forwarded-Encrypted: i=1; AL+hErGlyoiLM21DpzGscs9MfVdzR0JGfwScNGQRIDfbYaEf/9D3pQK8Hj0300u5eY3Lxq+288hl0DoC4bmhZuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6rDkOe7ZXas0R/2KDWvdfbJkrEwd1uD8eBNPkKLF6K0FoDsa9
	+RZ89nhfq452A3lqT2TcqxT619t7q6U6FDTx//GbGKOPHAb0RXe3sFTOf68Z1jqpiCXoPOXhU7g
	YRZCCVLpPm060Lj1NinqznTOzRwHGExS5FFk5kDnuQgq6BmANfWKvYGpjxTdew8aOwg==
X-Gm-Gg: AZFdTZc/78SQwXF8hvkGFXztFbwj0fE6OJNTwYSCOiPiGIszQMJ5Guw/LDmLOFhdvyt
	sQ6w6QBvJVbOHZrcBUXX5rq/6BIAJvRN702GbU3OGVTbcSGRVTcsun4JjGd/h+61hg/8OtW3GDC
	PUyc6UcY4aRBTQKUgdrfik/u3fSs1QlGa0NDMeExD+2VGiWu+7YVj9SYoDHK3rPEdnG4VEKrDk+
	2r/M2155U8BNEPNznXCifPC1YjibD8LjReh/dQxLR6/KTOA5aHmnZKu7ozeD2+CA4KLKSiadGm/
	1c9KMlzuoF7lT3rki1Hesm396aJyI9NYl7mDM/LmnTLRd73597X8agt5LI3ARD7Y73VORVBvrKm
	wepok/o+udbT0Huj3cqt8TdawlU3RY6L6uxIiEzOm8G8MkJtvFldUImRLwLYvus9EPcbsP+DSBb
	CRgUyMtyQbN23JrNZkfkp7vhvxC+xj5dZgKY/wAmFiv/NO
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140839f8f.31.1796897377926;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140782f8f.31.1796897377420;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm11281311f8f.35.2026.12.10.02.09.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:09:36 -0800 (PST)
Message-ID: <1e41dd9e-640a-46ec-ba14-b31c5fdee285@redhat.com>
Date: Thu, 10 Dec 2026 11:09:35 +0100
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
Subject: Re: [PATCH net 3/3] selftests: net: test that RTM_GETLINK answers
 from the target netns
To: Chris Bannister <kernel@cbannister.uk>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261129223628.2167924-1-kernel@cbannister.uk>
 <20261129223628.2167924-4-kernel@cbannister.uk>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261129223628.2167924-4-kernel@cbannister.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 23:36, Chris Bannister wrote:
> Add a test for a property that RTM_GETLINK replies built under RTNL
> lost in commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
> rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"): a request by ifindex
> is not answered with a device that has left the netns.
> 
> The test does not need to win a race. It holds RTNL, queues the netns
> move and the request behind it in that order, and goes on only when
> it has seen each of them wait for the lock, so a kernel that looks
> the device up before taking RTNL fails on every run.
> 
> A SIOCGIFCONF ioctl holds RTNL for the test: dev_ifconf() copies to
> the user buffer under RTNL, and the buffer is a userfaultfd page,
> so the ioctl sleeps there until the test resolves the fault. The test
> then sends the RTM_SETLINK that moves a dummy device to another netns
> under another ifindex, waits until that thread sleeps uninterruptibly,
> sends the RTM_GETLINK and waits for it in the same way. Both are then
> on the wait list of the RTNL mutex in this order, and the request has
> done any lookup it does before taking RTNL. Once the fault is resolved
> the device moves first, and the request must fail with -ENODEV. With
> a lookup before RTNL it succeeds, and carries the ifindex the device
> has in the other netns.
> 
> The order relies on the mutex waking its waiters in the order in which
> they slept, and on RTNL being the only place where the two requests
> sleep uninterruptibly. If the request is nevertheless answered with
> the device as it was before the move, the test is skipped.
> 
> The test needs CONFIG_USERFAULTFD, which is added to the config,
> and is skipped without it.
> 
> Testing: on vanilla kernel.org builds in a VM with CONFIG_USERFAULTFD=y,
> the test failed in each of 20 runs on that commit and on v7.4-rc4,
> and passed in each of 20 runs on its parent and on
> v7.4-rc4 with 1/3 and 2/3 applied. None of the 80 runs was skipped.
> 
> AI assistance: this test and this commit message were produced by AI
> tools directed by the submitter: Claude Opus 5.5, Claude Fable 5.2 and
> Claude Sonnet 5.5 (Anthropic), and OpenAI gpt-6.2-sol and
> gpt-6.2-astra via Codex. Claude Fable 5.2 designed the test.
> The submitter read the test and follows its method, and has not run
> it.
> 
> Signed-off-by: Chris Bannister <kernel@cbannister.uk>
I'm sorry for the latency: the series was dropped from PW and risked
falling off my radar.

The fixes LGTM, but we are trying to keep the net PR as small as
possible this late in the release cycle: I'll defer the self-test
to net-next. Please re-submit it after that the fixes land there
(likely this Fri)

/P
