Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327564;
	b=3I6lDsVeBZAKdLWFD38y1fY1+LFSNO+764LlJru2i92+XteF3uoFQ2OPO7VQrGIAj1Jd
	 Iiahm5mAbMLV42Om/cdF6Wiimr52symtCIwEcUi66x+WD2PvM3x1QvaS0JKv7jjlnsMV9
	 MmOSuCwI4BBm3rMAFa9Wa0exeVeGVyLuM6JS8stIGB9OighjKyS6yxwciUJvFT6siA/m3
	 An/EWB+hvwjZ8UOLNPIp1zLXA3dA48l4ofZPfZl9HWRqqYDsT/BkT1q5SmueMhDT2KSgw
	 0yMZYqyVYcebglG6FPvAHwhoowejWOmFGXKTcPAVP+HUK74+UQhl9B/kCdUNcV+BiyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327564;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
	b=P2TCLPeWu8Xo+Q93Gq7hFzDQWEcECQAHHmAflAMw2HLdBXdfQMsvJ+6z6FhfgDG7VPET
	 pknQtXkVRvYXKB+hii+99qywb/PHCczj5Rev59ad/DE53vzfaakHbZKGOYgZEeUidQv9K
	 yrd7tnS1QlYpz5y58nXuEsNzxDVq48jk/osYoUvrNXFOoRKLA0t5btwJ/4dsNC2ru7BKO
	 MJd2EZbnudKKAPNJPP+7YNQzGvTkN8FlJgLwD1rCGUZFuHcX7v2B1W7ASgduM8zliISTw
	 a7YJXiVmSQeUQ/xoC+ZK3akK1Dg6Gj2XOMoHaT2yQt+lQ127IT0s/F9iYOKY6YMZUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ek76zVTb;
	arc=none smtp.remote-ip=91.218.175.133
Received: from mta0.migadu.com (out-133.mta0.migadu.com [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D28C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D28C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ek76zVTb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aBtkxvAUNPBt+cOjvZ/ZFZ9wbeC9ym442hIq095Mp0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327561; v=1; x=1797932361;
 b=ek76zVTbDaZ6y3OfP21F28vUL0u2xa8CNDe3MC8yDkcprFZ+z5gKhPNn0PpzXrMzbPMuO7y1
 qLnDVMv/M4WEY93R4PHy342+vQoNEvMuxlprRPKR7G4TcXt9h7U2LC4nbh5qotwQDI2yW6UlAGE
 QNJfl+iUdDuQKYuzR6hRIkxI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4d83efbd49a6c58b;
	Tue, 15 Dec 2026 09:39:21 +0000
X-Mizu-Trace-ID: 4d83efbd49a6c58b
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/4] mm/shrinker: move struct shrinker_info_unit into
 mm/shrinker.c
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 17:39:07 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D69E6102-34C7-4953-BBE5-2374A67C7720@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> struct shrinker_info_unit and SHRINKER_UNIT_BITS are used only in
> mm/shrinker.c, but include/linux/shrinker.h defines them for every =
user
> of the shrinker API. Keep them next to their only user.
>=20
> No functional change.
>=20
> Suggested-by: Muchun Song <muchun.song@linux.dev>
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

