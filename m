Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624555;
	b=Ap7U1xpjFsHa4k4XgCnoxR8mX8QDrxs/SluGeNHHEHGAqQJJeBxw9iEb9gGXqz4PknVM
	 z7lFhSq+HSIsMHCOad2YCU9eFUjZVQ5jVg0JgF5saQQ3qzirwIpk0xrFwfMVk+d4xL565
	 UqRiV/lUdEc+VP3HiWGtPHGgEMWLE6f6gT4otsYtn15/6h7zYFZCjVp9oFkylp1xcTSso
	 pJAi6fa6eVfybKmgYs8QbH/76+1E5mWhvuhw3iHyT9UrCKSSEw8HFkTtDodpHw13gjuNQ
	 WELW1m1f6pH95AMvOi5aF7Nw0zxhDQA2QIw16ikeKj7O6FU5yHCYFf6IyDmAiWLg/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624555;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Debian-User;
	bh=fPH6OChP+5dkmlOrA5ABNuWHAWdNZaXMFnQRiCESJQo=;
	b=0CyLuzqMJ4E9L4YYFdShyqEwXd/uWvxD+U6jO/jOg+u7xeR5wlo3n6JQ8cuRuiVpOlP3
	 ToNLJSRoG3kyR8l/VkQD5Ye6DIUQjmSRVphniTuYaf1aKQtkmp9h55VL4Kaal7ROPQLUq
	 wlT48tYn646lwwsyiI3jsXa/hHOJC0g32Gmf0hMdX1LZZQPZh7FBbtHwPJ1cFVTzxA9hz
	 YaXjGUG7xL0cmOqdQDh25O7v4D+WRZlLNVt7rF/DtTnKPl8F3hJCrMpDoS8uEyyqOKLnS
	 sssnNxsKF5gGuYY3LJNvLFO3B7e28tRCjUQKeT41b/QdsOfPJ3t0mZuNSDpBwtiazMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ShRhd0BB;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9A6606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ShRhd0BB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fPH6OChP+5dkmlOrA5ABNuWHAWdNZaXMFnQRiCESJQo=; b=ShRhd0BBr71pzlqqX11POnkfz2
	MSN46dyCNlp1bOzHMX+ti4oB3sFWK0HwLcbXZ0Xs72GU5s/Sdyp2HEKT4QjA+TvHrPwqDI8NAT4lc
	3Fbbv8ru9Bij7tckB+bpcFZEiR46h2Ioks9u2MynkmDnT+2EBBqlwyNtdJcMnAYuXxt2AjTixQ/ZB
	CrQsZ6Q2IJjES7nhvkz/13D4r83Nl3K7307ZodGVZoDIbTPrNyIUiuGXOSpjTSfAXMAonhb1j4fqo
	hTJwMCYWyM30pbscGzpSWpBo4yHVONBpRU6iK5HW4MyICWmnnniorelIa6pzaMamcowd3kG00BOWv
	TqE3EEtQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xeeFm-000kfl-3A;
	Fri, 18 Dec 2026 20:08:35 +0000
Date: Fri, 18 Dec 2026 12:08:25 -0800
From: Breno Leitao <leitao@debian.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Balbir Singh <balbirs@nvidia.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	Christoph Lameter <cl@gentwo.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Dennis Zhou <dennis@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Hui Zhu <zhuhui@kylinos.cn>, Ingo Molnar <mingo@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Josef Bacik <josef@toxicpanda.com>, 
	Kairui Song <kasong@tencent.com>, Luiz Capitulino <luiz.capitulino@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Muhammad Usama Anjum <usama.anjum@arm.com>, Oscar Salvador <osalvador@suse.de>, 
	Pedro Falcato <pfalcato@suse.de>, Peter Zijlstra <peterz@infradead.org>, 
	Rik van Riel <riel@surriel.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Usama Arif <usama.arif@linux.dev>, Wei Yang <richard.weiyang@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Dave Hansen <daveh@kernel.org>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM contributors
Message-ID: <ayWSp-uxTvcJZwR1@gmail.com>
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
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
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-Debian-User: leitao

On Sat, Dec 12, 2026 at 06:47:43PM +0100, David Hildenbrand (Arm) wrote:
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

Acked-by: Breno Leitao <leitao@debian.org>
