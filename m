Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647198;
	b=YWpiFKD30LvLxlXu+dZWIlgmih7FqVRzIyuk/dnkH49C6Omq3ReY30mEq9fg+wjvHG+0
	 OvxGGMlJt/LygguxlS4c/74dUM9JnTjWvm8uI+R7a2Aah9UgxIXCb/SgjAcAIAoD6nX3/
	 QYCFHbum7EaVRtO1sD9y7IOw3yci8whUn0ZzSvT8+gVgpVmjmvGBIt7rsqnZ0JjwDIgGY
	 1SPvl7sBH1ecVG3kKw02Q3lAt068BWXBT6pgRRP87OK04DbHy6GEipTQS2mOM6r48iYBV
	 kv5Dxd83RUBKcw+xAbW553laUhOFxmMoUGDpOD0P8f6tdTjXKi0Q3YeK4oTd7hdwjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647198;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=pM5Xtpmx3yHc2fYJ6sBNhNzL+Lo5FvX5dvXkUoWNLEk=;
	b=kW1inuh7pLsWWEDmiGMyQP5ytc7ZWaQN7SzTHTnGImvlL+F66ErNijkicEOctOCh8/Ht
	 PKZSbl+4/geSDUHYmQpTL+7aU574VfOXnvCviiet9IpbaqlK4fV3d3k/DI93iieGqWsYC
	 Yz4kyc/StrSfoJ54EcyeRDCwe6bY/ljWRrS8ZbvoNnxKCOcvjJlGUpzlogJGdpPkC6Npw
	 NJ/zimxrd33TxWMiWljCPbd12aXKx7GB8Kl7Rgm2pGI3u/+J8eSrYbmOPoaONNNx+NMPw
	 w8MbhDO3uMuuw2YjHKwZ5S46zGMtPal8NbY9yxz+piWM8NDXuo9PhMH2BDUX61/0MbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhGEYCXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3252606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhGEYCXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2651F000D9;
	Sat, 19 Dec 2026 02:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647198;
	bh=pM5Xtpmx3yHc2fYJ6sBNhNzL+Lo5FvX5dvXkUoWNLEk=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=mhGEYCXmN57d35QPO/36YWI7vyVqupiyqQ1rp2H92QlW4Jf7bkjYy3v38T8CtW+f3
	 li9w5qJ983WPJprs0avbRxExnSBluNNWwKT0YRdrnSOlULwfcD2/JjXbAttSKyvJjn
	 hiDee14c0mlcE0sA3q9aVo0ugHANBH3tcz6VAjMAkcDgdzheYHRDdvhGN42Fl2C5/M
	 8HaxNX1C234MMkwAu//NetyRB0cHeer1v8LJNiPwJmsJ2v5TGC60rHnQtUaVnyxh93
	 kEmouEhbgA0CVp2NhBT74BoF2FsRnMNuLoy/6k1kjYQqEkPMzn36ptNFbf5LQHVl2C
	 zMZ3enfM5bk5Q==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 21:26:35 -0500
Message-Id: <DNOCQWWQ7BOG.3ARMF2DWRB411@kernel.org>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, "Dave Hansen"
 <daveh@kernel.org>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Alistair Popple"
 <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Anshuman Khandual"
 <anshuman.khandual@arm.com>, "Balbir Singh" <balbirs@nvidia.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Breno Leitao" <leitao@debian.org>,
 "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris Mason"
 <mason@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Christoph Lameter"
 <cl@gentwo.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Dennis Zhou" <dennis@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Harry Yoo" <harry@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Hui Zhu" <zhuhui@kylinos.cn>, "Ingo Molnar"
 <mingo@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Josef Bacik"
 <josef@toxicpanda.com>, "Kairui Song" <kasong@tencent.com>, "Luiz
 Capitulino" <luiz.capitulino@linux.dev>, "Michal Hocko" <mhocko@suse.com>,
 "Mike Rapoport" <rppt@kernel.org>, "Muhammad Usama Anjum"
 <usama.anjum@arm.com>, "Oscar Salvador" <osalvador@suse.de>, "Pedro
 Falcato" <pfalcato@suse.de>, "Peter Zijlstra" <peterz@infradead.org>, "Rik
 van Riel" <riel@surriel.com>, "Ritesh Harjani" <ritesh.list@gmail.com>,
 "Usama Arif" <usama.arif@linux.dev>, "Wei Yang"
 <richard.weiyang@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>

On Sat Dec 12, 2026 at 12:47 PM EST, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
>
> This seems to be especially relevant when fixing decade old bugs ;)
>
> So let's try to improve things and add some more translations.
>
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
>
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Pasha Tatashin <tatashin@kernel.org>=20
