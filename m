Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018357;
	b=mGPOvhckpEgGxWcAZglNSyCXFgz64tMrg1Cc4YDKNM7hJWJSY0ExwkzqntO0voYAws6f
	 KEdG+f7pb/jebrx0wG3rsTylZxkyxjbo+W9kIlJzs8heaXshcbtcoVSJK4U9X6lkAJrwh
	 nMh9Yft+8eDQGk2ovJVIDPk/RhSNT1JZEPG1EwVT1gdyGQhf2LLLK+xU9EdSiBzX0VFHU
	 zKkfzeb9kccR60aHjCTPNgw5ZEoMLkjuWCcA5vyiijA64m8yM7KuofSJOA0qczfxFk26W
	 u90Wb//m3QqoB2tOT5DZzEuB6ndhoj/W3+sMTI+662NKazRugNYWJ552na0Py4XP88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018357;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NpgThPSmAN72f3CTy9UrMpTO+UdYRdm7TIyxa4HY58M=;
	b=xR9uOV6wW75hwwEuTc+Wpw4KuZisYazP9jVTjv2ttXo28gdqCB7xnWLgRIvMuyvjw/DV
	 X2XXxHv6rZzI7xMhVSANJMNxP4jx6/lKkcwfLHR/dF1StY9tQBBLvJPi02pGpUelXd6fc
	 BQUQoJ9P4OaYVbIDbLJgM6BTyWjNCe7vT4mzo5g8xmfLRr9M8PUTGom8T9HqIOZDdAGXr
	 tNjytPZn0dmnpHWZMoxHK5ifMliYcgWKLRTf+taRU7XVu0YgRQuB5hT1YaZQamC1bEt5X
	 AkfhYUmgoxkSRnsCpgQ3Jo5HMxTBhUHzCpSyQPjBJRHFz8NzOU8xL7u7FxX//o1x2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0PsZU3m;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAA7606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0PsZU3m
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lKiOp+PUbZAkmTcqP3jI4HnmjpXbLQiEe/IJ8/R5JSU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798018353; v=1; x=1798623153;
 b=p0PsZU3m8jy/2aplbFsoKPvYf8TWfkpdil2joOE1UhxeMECLlC+aq/HmZGSzDzbPYUWMfCmz
 vVcmrsRhmsh/z8cflc5ul6r4xKTVanG2h7Enu3kMxP+h+Bm2Xp3dB6DXY6kL13hs3Slj/tHWOdO
 Q0HbOMjh58WoD02Xv3z1ZPNY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea61159877affa1e;
	Wed, 23 Dec 2026 09:32:33 +0000
X-Mizu-Trace-ID: ea61159877affa1e
X-Migadu-Flow: FLOW_OUT
Message-ID: <78ed457a-ae2c-4e07-b409-3294d5b8e748@linux.dev>
Date: Wed, 23 Dec 2026 17:32:24 +0800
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
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261222114329.2019762-1-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222114329.2019762-1-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bibo,

在 2026/12/22 19:43, Bibo Mao 写道:
> kvm_flush_range() currently takes a parameter indicating whether it
> should acquire mmu_lock. This was needed because some callers already
> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
> the shadow-flush path is invoked when the VM is destroyed, so any
> savings from skipping mmu_lock are negligible.
> 
> Drop the lock parameter and always take mmu_lock inside
> kvm_flush_range() for simplicity.

As documented in struct mmu_notifier_ops, ->release() can run
concurrently with other MMU notifier callbacks.

kvm_unmap_gfn_range() walks the GPA page tables under mmu_lock,
while kvm_arch_flush_shadow_all() currently walks and frees
the same page tables without holding mmu_lock.

If I understand correctly, this change also fixes a potential
race, which would be worth mentioning in the commit message.

Thanks,
Tao

