Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621002;
	b=XTWzslXUPHXo5MtgmG9koWc//87Let1xC+LSf+zVgwfRbIYHkkVRVmaMhuErV33VPIDo
	 smbv7S2j3QebwxFMegHb5ohwNUoOJe1l5izbEfsVJlGp7DOA/rOXeZLkrLQtfIb8pwK3c
	 hpIPjMImDJSubmCvFT/VEetiP8wutLkwepQruQqHxXiAVd9xsDjt9zQCAE30bp9ngFE6v
	 8YDjQnSFD87RohAJdmt40c7uaCQQIumzdWReVftucGzUKrhZGtgADDmtGkC+BjPYM4rNR
	 7eJwGyXVjqBuwLDZ7QgEOouOMXYZR7yd37qLmzL2W3lJry0hu+d7N9BirMJLXlZzgeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621002;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=DikMFxxPLfoIgi8X+wOaRqaloAGDWZxtTCHZa8W1mWk=;
	b=Vdbdz6QzGs15BxYW9Xu2VkR26ws/y3lZcNN0nagLKou2ofj4ky0/J8sCA7ot9bBHcEUZ
	 Q3JvaERegAXHIBCNODm6eE92mbQ0yNyAGZog7Lr89jL1jpvlXfIhdiDO63KiIo7AVnXX6
	 e+ECafMdtT/yH9Hdq8/ShwayFwcdr6zMtKCE3k8WP2ZsWTICyZyDk5BHd8wP/ftJluJ2l
	 DmnrrV8wMDHR+rCgqTzWDK1oOcSN7dDTwgFeIVFxAXbmmnNIlRiOJ8OZ2cpfNbw1+uyUm
	 Xnp5/hDv83J40Q8WYOmw3K1F5Xl2jh73HNPDUCV78/lXorY09eIvzU9PcziAdzdl0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PtULdTeR;
	arc=none smtp.remote-ip=95.215.58.113
Received: from out-113.mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAA2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PtULdTeR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DikMFxxPLfoIgi8X+wOaRqaloAGDWZxtTCHZa8W1mWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620999; v=1; x=1799225799;
 b=PtULdTeRKcmvgw5F4Rsx/5VAZPpQJGwK28hm5CzcrRAO+8yhALf/irszEcOxGI67mcyy7F6u
 ZiBHddx2AtLbN0PAcegR90dJSFJjkr6LEudr8SO3Ky1IGp3+EAr2zpD9nQyqLxVmyJjxGcbSanh
 CqeVeTEIv3GuN1yVMFLGn6ic=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2300ddb1185676fd;
	Wed, 30 Dec 2026 08:56:39 +0000
X-Mizu-Trace-ID: 2300ddb1185676fd
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 16:56:21 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 pjw@kernel.org,
 palmer@dabbelt.com,
 aou@eecs.berkeley.edu,
 alex@ghiti.fr,
 anup@brainfault.org,
 David Hildenbrand <david@kernel.org>,
 jszhang@kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 guoren@kernel.org,
 linux-riscv@lists.infradead.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kvm-riscv@lists.infradead.org,
 Yunhui Cui <cuiyunhui@bytedance.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
 <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 29, 2026, at 17:32, Fangyu Yu (XuanTie) =
<fangyu.yu@linux.alibaba.com> wrote:
>=20
> Setting the G bit in a non-leaf PTE makes all mappings below it
> global. A page table walker that caches intermediate entries can
> then reuse the pointer across address space identifiers (ASIDs)
> without first walking down to a global leaf.
>=20
> Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
> disabled by default since the benefit depends on how the hardware
> caches intermediate entries.

Do you have any performance data to support this? As a distribution
vendor, it's hard to decide whether to enable a build-time config
tied to specific hardware behavior, since it breaks the generic nature
of a distro kernel.

If the worst case on unsupported hardware is simply no benefit (no
regression or functional issues), why not just enable it by default?
Otherwise, if it can hurt certain implementations, handling it =
dynamically
at runtime (e.g., via an extension or errata) would be much better
than adding a default-off Kconfig.

Thanks,
Muchun

