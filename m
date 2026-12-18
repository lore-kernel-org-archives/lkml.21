Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564919;
	b=cedwA0o1Hr0gW+rmJa1P4FPBqVHUNWSW2IgKMjn2GqjR57tbzpM83vy29YxdBaXj2KQO
	 EXFHR/M74wT1vmIvW+xm6jUYGyKtOiJBLs6nd/dAk4e7703U6XcPMhU+NVBzhJEo2XjMN
	 zDr9csr5NFJWDD+PBufV9Al1AZTS4IDiICUwAoIn6tA5IUFc9c1/JbWazz4RxhcJzyHes
	 ED3T2HkdP2trXaYLtcyBZ0pvIA5UD9kpzWIONEQy2QOpDI2Wj361VZctQkiNZj0VHyEJv
	 w3GdLUBRWPYdbDA9Yy16eKq00Z3RLxBWjC3l8ReERcySvApSLGt7/u3XvojIyPyUKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
	b=pAUNshyMHKZhM21eVOgJ5eUfxKSBJqV3pJ720fjZrGiD7sl3QU/qri7jKsqBVTS0n+aS
	 KFUgdapmYkaO3DT5ZNduACtDponlvXkuH7/wpSQ1WZj2KCBAVd8aTV6yfOrn8snnXkTgT
	 I5kpKJLHNc/7O2pBp/pk3M2s8zmRUdLMS1tvcrTLJ8ZJcAVyDpPEGZL1v1IGHwSfLaXJU
	 oQJDEZjoZurFJij1yYWfNSdfr9do+u87NKjxN23yrvRPbqDN5mSjRXZPiePL+TdWnYj1t
	 c31NeYHMSQchm5a9pymraYkU2lPP3eN8XGxmi/DyqU8oW0G6FijfOo//e1L+KHvEofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJCpi151;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E297606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E297606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJCpi151
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc36889656so9573635e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564917; x=1798169717; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=LJCpi151jp0VWGsXOkCDQv/eE8Hd6RRHpa1zMVN6exoT/d6HJbx4DNLQpfLNV5yN1V
         j5ymNbYZwyEjimOyUcX7kMCFIkbQdxe16g+4jg9O20Cluc1DLXtw4LjfHpFm2tiDKVJt
         VJrBfjz9Rkr8l0TW6jXoCZJSvPUi9HYJ8xFWf7n8aHVBqV5b9pzQP+u+B3VKNoIN/HTn
         jOESIlwvoxdAYwXBbZnESl38BjvugHo8MudhLP90TizdqDJVpKcDGN++76NnexZfFP36
         CLLpeHujQXyhrD3j+4wzZts16r5sX2WkKHP8Dq1YtFDhvRBHTqRFjiA0jAw8BTOdfUyF
         4zcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564917; x=1798169717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=OMX5c8tqt0yIVRvycZmhEkhcDrLb/IpmHotbsddruQsmu8eqBeNJoqBnfWeQJ/CByB
         nkOUgkyGDNAb8kimU2/+yUyFv6xoecIbdk+GtA9Ns+eaUN4s5xpDBM920k1min/AHHZv
         TXJ1tXV+XHm9wt8YjtpZ/CMM26lUIJ7zakDqgKEYcUND7K0H+/3iRHTXle85ttXGBt6O
         bS7e8OMBJ3oON0rcKJjO5SIolkty5AZizKmNza7C5mabZU64YMvB+Ydk0UfSdQMZZ9cG
         DKkGMHWD+rO78z06Lz9Z+WHGpxJLYv1iPaddQFgsKgGEHy/f0NV9iLhs8EggZnskLyIe
         PYVg==
X-Forwarded-Encrypted: i=1; AL+hErHxb1y9nlogJEC1/mAPEBSNRCBt3rTAE9sRNTTmciQEYuulIR6jjaQ2IA6GQoBJQ8+t1HJC2TGh00+7yHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZg/HjY62tkRVYNKLHNPiVHn6bGrkMtiqbebTZU0L94lkHxjI
	/9IX/aBNhL4ygJvzB9Do1fqWre0tikLeywuO5QcIofM+nsgwcu6HhWqaf3EegaSlMvw=
X-Gm-Gg: AZFdTZdl1eRccTVGphLemF+bpnVkmYMpR7KtsxipfVJiCjZW3EU7GiXK27WTyWU66IF
	XKoTtOMFcdI0xtAOhh1FlqAJnBTjC89HTnQDZrp5dWYYNpO7LuGkQbv5eDWhcMKto5y1eqjQSML
	DhW55nf8J84xpqpi1pSHc8xIRx/9Ll7xI/uJvwl0D3timtlRRDkG60WnU7YWxDX1TEM9O6CdJgu
	Leu8Acgaa8cXJFJ4AIYH0w5Zk0BqrHTn+PY2H7f5vDch6wy9Ru/S+AFAMWx2mCTj1jryFZSaBh1
	hgr20O1BhHXF7x4HKkd/VxcknjUQ5t1Mp51tmqbY0p0pZWVSQKpWqRhyv4PdDu4/ThgPRtMODk4
	aOL+MOSJ2uETwjNIGu/5l7NN9R22fWf0NzaEpyOR0aMbC/GW5nMPsGcCkuo+rzqkwckL9uPTkZG
	iWW/fDgQiRbYrQ/9FFl8NhHjIjYXAI2cMwmx/xHPZ3/1mJpLwoqmDRehyGPFr3HmHMBsDbGLeeC
	IIo2HlkrQ/+uZleGjSdGFnG/atYq/95/WHJRcZSo6yipymnwE/+g6hvYnKHARNGHZud3/yWhAUp
	Vqr1jXstFkxxB8ggm31LwFttjKSIhyZiaDp+gXWJ7wxr5dgB/tZxkHYYEsXOniJU/6KNJBOR5wN
	310hqxJoSc1qOtwEWQ020Mh+MM5ay+ODIYsfJ3go=
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd9e0b42c7mr68592885e9.8.1797564917509;
        Thu, 17 Dec 2026 19:35:17 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db5590bsm764155a91.4.2026.12.17.19.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:35:16 -0800 (PST)
Date: Fri, 18 Dec 2026 11:35:08 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <aySpeKMo-nG5EtVA@u94a>
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246543
