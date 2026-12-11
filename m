Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957132;
	b=msZW5s5NMBzLXvQNfJYPXpai7lZRaWFJnkyXnl1jQI2hhi5S/d8nOyYI91QiyX9rpBYR
	 kFT2O92cIcXEfpIGunE3ALcDyMu/81FZFRKrhFZ6JFJavQn45rPe1QoHHFbMcC+fPLxOd
	 lXAXlBzphqjrAWbgeyn5PPSSny7Dpnnc925BftdTWtqOhUB+GiB//O7iDb7WKulDNiIPM
	 CtsUJ8+dvnWcA06/wgrN9SA8FxnaWT0Elv2wS67EeL2DVIZcejlLg4Y1Qcc6bPHRVOHGg
	 gUzkJ1WYHic/wpaWz1kRNxkbg5QDiF7+sbP8+mztx46HWXVBqJgLCUlmPj0tGqxMaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957132;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
	b=z4sgQGwBI+ceA/RoyIvmBU3c6Z6Tbdvyq39UXUX3KV9x/1blD8186X3IoMrmxopxbiR4
	 C0ezIl3aofGo8ytbJ9Ko5kKtTstnjEo9FSM9H9BU/x7B4RvmtzOPdPk73X7emGPQFi4aU
	 iB2nfyi4rh3NRnbr5mVqJ7FAoGKAGFKXjDZi9OM0l5nD6qM8hu96/Zo7R9NEOQsgWmKoH
	 4sVb+a7pBOR0Ergd/RY4wL8VBNUq6IUwzFuSMgOEwKKtk6tEon2yRMm5LMGFTF4xpzfwS
	 S5yNh9O6h0Flvr8YJAQ4eSYPigiwAPWUcjUNaxR/YkWGrIrTyg9/Y0hKfu4VCpJNHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="YAY0v/6T";
	arc=none smtp.remote-ip=91.218.175.217
Received: from mta0.migadu.com (out-217.mta0.migadu.com [91.218.175.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F28606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YAY0v/6T
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0u4uijjyqsCfTG7Le150Z+BcBkjXHCqU8SZti2H/d+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796957128; v=1; x=1797561928;
 b=YAY0v/6TF3+XiN9BHoRlZJdEHK1ZnW3pxj4GA6faKuGwX8/oSKNuzT4zAH307fWjbxT34kwc
 9SZ8YjB+Xn52J2folLVwXVeBQdsSvs7T3fvSJP/bXjvbfEySRKf8CzsG/94jU5N8bJwlI9LNzc9
 k58ESZz+rnbFCwCp6mM48VMo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fedc50542f9b7d62;
	Fri, 11 Dec 2026 02:45:23 +0000
X-Mizu-Trace-ID: fedc50542f9b7d62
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
Subject: Re: [PATCH v2 1/2] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
Date: Fri, 11 Dec 2026 10:45:08 +0800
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
Message-Id: <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
References: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com>
 <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 3, 2026, at 07:13, Konstantin Khorenko <khorenko@virtuozzo.com> =
wrote:
>=20
> Every memory cgroup keeps, per NUMA node, an array of pointers to its
> shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
> the highest memcg-aware shrinker id ever handed out; every superblock
> takes one, and it never comes down.
>=20
> Keep the units in an xarray per memcg and node instead. Every memcg
> then holds just the units it has, not an array sized for the host,
> and growing shrinker_nr_max touches nothing that already exists.
>=20
> The units are still allocated for every memcg up front.
>=20
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>

Hello, do you have time to respin a new version?

