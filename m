Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376244;
	b=BB3sf5sFF+C5fTwtjslIk+rhphsg7FjWEG/9dUBD6yEEd0aPnVH+JGPJTjqxo7cG4U7O
	 gh/c5o1DYJ8zP8Y+pnqIF+CWI76tCHhIpP+Y959MTm7iVgmEopX08OaYTgY+wGUZCjiGn
	 2nntHZ/31F8LFMOWgb6fTHIPeIGQlskirREhV6rKzLhvaqa6jjSpvbBdZIGbX+OVnzJ1M
	 cAZkYmXF/Df9edMZIKnbvq5fHlQEJD2lY/lGHnWLCxyJJHKIdUvrFERhl8R4RhTDOer7y
	 wWgHZrPGjteRg/AR9/++0bJnk3gyYtnZ5DNtSnpFfjCJVT5iQTzPO4wIYXpLArz/oQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
	b=TsNzlwIGPXCPZ8j0fcRviqzMNapUBhoDXQy4H1KAYIufApnOiJvD8LTs6aA9J3mUauKJ
	 7NssHQapIf4LG6PFNs/lRaBxw2EyKf0YKrUP4EixvoUI1hIzAzMrArvSd28BdzGJyRNfP
	 NBTZPrbCBDdJEFf5/CF9Y9+mDoXcMaWIxVA2rRe9hHzhIfEw99+hJdiAR6OB1FSYZ6TTU
	 aRtpcghGjicDijcOyN5Kw2/Yem/W9iPvhwZeHWwdbM6VcMZ10UpcGeJcdHPJ1pPKdeTem
	 hFrH0EgCWzxgfUd1ltooNZBvP36AEjE8nwrry0/6zyepWb+73W+cTkTVHVXTXhsBKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6996B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6996B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923f3cc84f5so10066726d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797376242; x=1797981042; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=b4+ndRH0qAgEuKFFVOyKFNuiFu7Pypw9ooesLPVsx9Owfoy0Bwfoah8z4TMEUZXhWr
         AH2sAANrD2oOVpj/ZWdnLLbyHYn+kw8FRf/cKsZXeesvOA0w23bLPekJ8fuLcJnVpAGB
         HqUNM9WKf5zkLVANXF+0vSA3miYPVbdzghVsSxHBWRryBzpLEnEKZNXjxZb0QseBPM1J
         uONaIinY4voF7a7LuiMwcZ5NYRDLwdzizt6m8lZeSUMVV6j71h4UGg6+CKPmtpEZwTw2
         fgsWWH9IUF4aV8xtk7+moY3xSh9ecq3sl+Vhh0LtC3UWgfpKufvdST1CEYT6Xk2i1LgM
         EIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376242; x=1797981042;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=Op62+UJqMHPf5/EwWXw8J+gOCqaqebahl7a+Wc5X0QYDKh2uyZpPHUIs/qf/0sU0cA
         00zqVa+hZR2m+j+N1iV1Sac8EgDLYrFJUb9aZfkTNgM6MfQHWUljRc68EYedaoIh+duD
         zB8UWSk9u7a726ft/Z5ef0mtTj0Ur77WrLsbiqXK/FHxlxp+ErY9dnCMwCPPZZuA3laE
         XDZN9/SsvMQid7qv13d1fxjD6o/2WO+M9J1JMdvmfZ4LyJLukRX0W8OnJ8SrwTdMpIeE
         Wysez5GFSHWEPJLRNecaNXX2xY6CCC4xFiHWhL5Ju21KrjQA4LOoariEev7Ie8/Fd4Er
         8How==
X-Forwarded-Encrypted: i=1; AL+hErF51u0s3sOcdWVEOeWUis3jF2NaXjheWcXzfYUTqrASsNWrk+p4McbYNnZxHLOzFwhsc03wMES+Xt8JsFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxSH8kWUXALkFA+o+XoubKPhFapW4BJoqCuVaodUJ3ODdMDH61
	3t0NaF/2tpt+vND7AtQVIGPuMtgzCJ+1RkeTy603rKgktWRYzN5mGMbFZigO9iOG6N8Nf4Mrs4k
	qgFbK
X-Gm-Gg: AZFdTZd4O4ktAu4qJAZJqJ+uSkAH7qLaeVBFBhfMIkE259d83CbAwuRHGBYZcvDjNjH
	MyDVsztj4WaX4pyn6sLetVvcqYFohfJf0oVgbt8Y7mArovN22ZHAV8TWupgTjZ7D6p1P0P75jNg
	alSumBxK/YhDz5c986KNU8dQFrklOOMhsXLpm9G0Fz5SL3t1gny45SC3nKUy4A2ZylKjQx18Xf+
	ynh7vZeHp7l+OTB4w69u3X+ZkS/5OzWaof/eH0NUofklUiBrdb/pHoReDIDKCeRLH/a0mPT0Igk
	moHMXjnx0jhuPba4yGe30ZOb3IWHRqp/OeuUawCQKR7fO2M699i329oH/p0D0WnTqx6Lvf2gUQb
	YSquOvhXV09s2mqZgRwj2qSWKEuVWW8VY6MLTTofjTlJmq+dNRw+DP9XM274x3MI2o2nIJ+pItf
	UrtSNFTjKgAC1HjbZ+GYFTUi8gibjViLXaThp8v8a7b4/Gcutfp4LnioLf5Eb/ZV/EdCWzIKRgP
	eDZxldSZLUdM8dluOv/FbJLrLntntpWpfjkfiy2YlWqKwFazbKCDOvIHny/5EJU9w5a9ehgy8FZ
	ppZUJ4GYI4SEHaV8y1JYL16vtXY8cgLnqbRJAAwIIqBcB4jJ1QcGcclHU8uxiOR5quUEiuUdx9w
	9ad1ikQ==
X-Received: by 2002:a05:6214:46a0:b0:921:5577:a429 with SMTP id 6a1803df08f44-924364b1a28mr11177726d6.6.1797376242190;
        Tue, 15 Dec 2026 15:10:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm5650586d6.3.2026.12.15.15.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:10:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 18:10:41 -0500
Message-Id: <179737624109.1830275.8748936692473404601.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> converted /dev/mem to specify a PFN remap mmap action rather than invoking
> remap_pfn_range() directly.
> 
> However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
> PFN remap actions as unsupported, issuing a warning and failing the mapping
> with -EINVAL.
> 
> This is despite nommu providing remap_pfn_range(), which simply checks that
> the address matches the PFN and sets the appropriate VMA flags.
> 
> As a result, mmap() of /dev/mem on nommu, which previously worked, now
> fails.
> 
> Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
> and io_remap_pfn_range() for these actions.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
