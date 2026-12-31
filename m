Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681491;
	b=bVO+BOWNVw99/pLbCTFqaG/4RUn89BzosQ09TE88Nhs+j4wSz2kXef1SHAjM8uXCUiCP
	 /VscamUgm+vWWaIbQHsmvWgBgksxX7rWs0JhjRMiw+3vCcgdy+QCBWeriBnGAHXMOQXo9
	 sYkSLyM3kT8ckTKDP32DXSbppPillcP14R2LRM9v8gPver7oJOHfXaHg+r19MJzACsVwf
	 jDopxe7Jn0qkrYgxRS1RaF+C0lTOl4/laBXODynCSpmn0TsW587Ii8X8GxE12Xr0JrC+X
	 3H/AUi98KQU7KpsgbE5Fd7MlVhV5avNRra30g6lPcrPYbozsbcmwZuBB9/D/ayJl8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681491;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-Id:In-Reply-To:
	 References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eGbR2bOxFBSiu3/NVtAN0vcRrG7n2TO3Ro2We2bM7Ec=;
	b=2elAO2pPH4eGtCrL8gXklUUQZUP2mL0wcxCCaaGXOsCZeHu8ln0m3G0sp9QnchQ5GQ/m
	 o7M46yVSWMsQBuF9/DJAvRrhNGJFiJ7hB2LgmK0UO7iuLMe3vQOUnvvrl3rG+FpHEnrNE
	 hOZ6PKxCP7yWeKBWKqjBHfhBQP5Hsoa6SEuA+Vmn//zuiuiWOYIU1AJBHed7deiSPBQnj
	 mvO4xczscAHPd6uN1cn1g7PxcLz5YrCBm877e4UFLEnRB8H8QIzDc7qA1J1hk8XzXIVJa
	 FwgE7qecs85SmlrM68VOIBQw/PW4fRpLUJaseylRV5sAmJybGzDy/azBV1Z1HSDdE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="OQRWO/U8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D49606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OQRWO/U8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F221F000DA;
	Thu, 31 Dec 2026 01:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681491;
	bh=eGbR2bOxFBSiu3/NVtAN0vcRrG7n2TO3Ro2We2bM7Ec=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=OQRWO/U8VM9lcYxqkNAVMcOKW8za11R+c7x8WYvHs2LQKVnM9t8EvrgTEplIbgjzb
	 Lqe3UAs9GRlclwoQj9SLQj4v3QTegmEDQHm7/pdSy9qiotFFvHKDuOjfHrL/4bM2vO
	 eFw3RHaZRJN0A5UbIeSYuV17UtPWP11OUoSmDV1I=
Date: Wed, 30 Dec 2026 17:44:50 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Roman
 Gushchin <roman@kernel.org>, Michal Hocko <mhocko@kernel.org>, Roman
 Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 2/4] memcg: make memcg_wq WQ_MEM_RECLAIM
Message-Id: <20261230174450.8b13b7d046f4b30995922e17@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
	<e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 17:38:25 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>

argh.  cc:stable on all four please.
