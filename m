Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958985;
	b=giltGxeEsObjtpIUw8fOP/7w2YLLbi3+ziHpWZdATlIZK+2yrMKVXGXX1z9aB/z1lWce
	 vRCN+yiyks/Wqy/kHzLEJ+l8hhU7hV7P4Y9iQTbcHmR81VDCxG2OoczPJcYCuKLAtraeQ
	 HnnVG3YI8Qj7LJfLZgVohkWjlyFKcy8gbnazsVUsrIUVMDTwb33SUt4U5fsFg7vcOwxPA
	 JNObV3WV3j4Gyc/VLZwKuoxiX6RtZoyfByICIr1aN87BLVaM2TTzKpA3JhC2aa+6vF2G7
	 HUxbvr4AXAtGwJbXx+40lMhHi0h2A5M/FUB78pXIZY8HaEDgbApTxjwT8stFVZpU6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
	b=XVX3fI0zqRjOfuLbJdOkXXHzNFWdI/V94cuNsyV6PvXPSwjMLAgNYqbdOE6BNmKvGW5u
	 JAFwnC8mzfgXBaFn5Yfd9HbyhcmRpyj7U2XzUEt+knZeQo+WS8vP4CAVNBJnoFkuqK7FU
	 +T2XnW4Z69wzctQClzXNrrDAw0kiveSB8nsfcOF1l3W66FkTaLnjMWDV598FD1K0Fc1KI
	 d605jerqeWKw9+zqQH2jufLrsV0xuDYJIjy6fdhhvBvdy54e7XIino/NUWU6AAcTKLBQW
	 aC4dRU6zM5L5/yNIrG8yqoScMCi3RGzYq90CENxAkZPqwnD1pTXVJWg6f60iN57KKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D9h1xW3;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A2C606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A2C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D9h1xW3
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso176614b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958984; x=1797563784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=0D9h1xW37o5hwRWngcqZCmj/+znoCy+Yvpkxk++F83bG7c1AkX5Mo97jQku6uHZ2+Q
         EM+XtmJ/X9M8ofgPZVn3JokQO/rWOLRF6VJvl/uokIz2nrmti3VybfzwnStvxi1ZZyqn
         8nx5NJfziiSvT/eSN9+xDV6nyvk8bD9S2A5N6xZ+hpf0vlAvhV0AYbQKp90KoopUzWFB
         L+2bx/r/hBnEbcmasu49RCcPCFtEYoLG9mwD2bSXcOy7bxjBhUNSb0Wv+ir2kaWk61cT
         Za1duuVa8L3AWlSe/jFVIK2pNQ9KNZdVSwAoI3dkiyPFlYvKPd7wEnMmQutZZcejvQdZ
         OMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958984; x=1797563784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=mdtzgNzMWyjkCNiBuUKUm48fJohfdSC0nMy1Tt5KF68kqN3OvB0dbmvJ0AaGDf1HOu
         qwDbGmCZWaxMFpcXyl3l+qaIIUnGWeRVjNPq019XxXpMOlsKnR8exsjF8kj8Zke4/qRA
         OU36cvxK8ksoAi94zoAD+XeOzXvGUmn6zqmYaqT/0M26UIvIKPav2QNa1xdT2cl5VDxg
         D10WXbbluoJ5BwtNe8cKPYe0M6SfNIMQOwXWlndsqBCMcENFyf9gNnWDFJesMVUo0sFu
         XqSfHHlHWsDppuH9bk6e1IIg+WYU83RA23/NlmJSQAWD+X5rlf9LE7EgxdABTpdLXzmg
         8tYA==
X-Forwarded-Encrypted: i=1; AL+hErHxy1wJ8wqgU6Nhhf/z6UNoW/1Afp/HGlZwgvxl1o5g3p0wQq4dHYlbX0zTCSgpK0fdzbWnnzjwFn/vW/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVVdaEZWFhINVMxm226hZh8pCw/8FZIsis60BwynyRM9JcT5Ev
	pFZF7IdFr4zbJ/SxqW7JKltVCuIUGKW1I0dmbxSyrv9jn1v4LjTCKsqC
X-Gm-Gg: AZFdTZdTlysW9mdYQgPnKBbH2vJms7eznaMrCY5MN5+kUm72wg2VAnDaIv/qTLVlbhR
	Mt4DljWYpijwTHbQ7n/HD1HMMrvV5+IHRrGgCjKrJlWVLJ9rnI03w05erj4+yj9dtE4us2Ba8Cc
	4hPaPFRyXj8L2EM1c0nIhZIT8344uuFSg14tiB0pwRDox/Wxen+Wnyfh9sVBVvaRce0LSFaqvcR
	CA7l17B6GWN2JVO9I+fiJW2XEVwq2F0ChAznwmuN6qGqk+v9MgK45ScJgPM+j+LF8VZZksCH3kg
	elYQlpf/OeRRB1LzM+otg4V3ia4oZGOIltmfvPS9G+dZMoF7p4xKs3Hcxw1GhZrJ1s2gyBDKSaY
	oTRfskc2+c9vz2xS1T8vLeexhyE5pqDoSHEEEKmkusqARDAKaGV+BHPpvsjPlPC3ZG97Q91IpZm
	Thm95ZCnl5dkR5Ke3q74DNjXeLqfLWRM5qq580b3QCjh23sqyHS9XmTDT0OTb2e1NOSzt84ewT/
	sd86ZbNQXcrx2S2D58sR3Zx+EorycyX8uvRyAxu8K0w+af3Bx+z/U63V7yY09dUVHwDd0/KAEBT
	zwpAc6hoWLQ8Jl1yNsytHKuKMv1Hl3IVoZXrpwSTVEvbh+kKgBc=
X-Received: by 2002:a05:6a00:2194:b0:8e3:c869:71a4 with SMTP id d2e1a72fcca58-8e7c876d66cmr1412064b3a.50.1796958984082;
        Thu, 10 Dec 2026 19:16:24 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm563310b3a.55.2026.12.10.19.16.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:16:23 -0800 (PST)
Message-ID: <4f84a0a4-0ac3-49d5-92fd-dd07c6c49c83@gmail.com>
Date: Fri, 11 Dec 2026 12:16:17 +0900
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Same build failure with LLVM as others reported.

  CC      fs/nfs/nfs4proc.o
  CC      drivers/pnp/manager.o
  CC      fs/nfs/nfs4xdr.o
  AR      net/ethtool/built-in.a
  CC      fs/nfs/nfs4state.o
  CC      fs/nfs/nfs4renewd.o
  CC      net/ipv4/tcp_output.o
  CC      net/ipv6/mcast.o
  CC      net/ipv6/reassembly.o
  CC      drivers/pnp/support.o
  CC      net/netfilter/nf_conntrack_proto_icmpv6.o
  CC      net/sunrpc/svcauth.o
fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
fs/nfs/nfs4proc.c:7333:10: note: forward declaration of 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
fs/nfs/nfs4proc.c:7337:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.
make[4]: *** [scripts/Makefile.build:287: fs/nfs/nfs4proc.o] Error 1
make[1]: *** [/home/user1/kernel/linux-6.18.y-rc/Makefile:2051: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2


Best,
Joungmin
