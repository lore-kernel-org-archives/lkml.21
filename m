Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538618;
	b=AnekfEmbt/ZYyof6ANJzqlnyLXAcm/wYVn6GtFda0a1FxS/E6cEDstUu25Kima/exG29
	 WCvHaRMN7Rc0XjDbQPM/eECd0keEepNdh4LLvIsMUlyAcsJBtUzh2UhX+YXIZrWFX5Pa+
	 Lq1nD6bP5t8VzBbPlTXKmbkzPvlqIhwoZAcw/Jegnn5hfgMBeEpJu9pYoy0myi4Q/UTNK
	 SHwFRzEqfjpoKjhv07MPuBfetSNxQwIlf8GmdNBYcFQcLeiGe8r4pAOgIwHbxoecBCY+o
	 uVX/vhMciyRzTk4icBj85CgK+mc49dzSrxqLLwi8lQBlc6Jxk7AtBY74ZcTEaPd44iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
	b=ZZiqy4FAVc4unx7TnuhwHa7KfqzFHxq2ADAaecmTxvkj00TRqfKlmAO4aZyN86PgLs7N
	 e47yYivsTZjOtyXSVgIu8o4eSDtyoL4FxYzvRW7kkHGmQ3i0auC3IhYQZ2OPsIWkDEvGl
	 zUg5x/TeEl3qxa4VuVbq1BMJQ3OAnBJHS4NWeLzI9a84A6Fz4MVYf4qPD7KSVepnTqkbM
	 ECtIyTNMvQ7waShwVZhkmGKpef4O3G2TS8iGA4fNnJQydH1zGBA1yYi6J7iFMN3ggpuhC
	 SodjDVi41dY4TmXrYglRPVFoC85TjuX17FWA8cBXs6UqOEl8gPM1exEXEtzxoLuVlzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p5Wf/7+m";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91D0606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5Wf/7+m
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so649623a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538617; x=1797143417; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=p5Wf/7+m3ituEcq9ZtXje7ZRzfhPmnJ76l8S25UFFGKxiVatOFVEmYfyVPbeNSM8qT
         SZld7N8SpZlIqkR8dpI1Dp0fZNeG15G2jdvjBj2v1R1fJT6GpOf7PzJLXpEJBAgzxk/6
         NLRnDBRHIWMO+e2gyoyCixNsCBllVu1M/tXBE6OVMQJOGQ+5RSwN152Yhl997KXLnHnL
         8RS5+EqJAUNsDGUOcIrvHA5MkvG6wfCx/RxrFcGUCFTfX18dkEDDQuUd54mwC5QdA0Xx
         wYZXq3E7RWNRrLZGGUWMqk5rGHPi2LSzpx5lYMhrAe8NTDDqdfIfAqaz3a39gVdaC5sZ
         Y2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538617; x=1797143417;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=xnIXJbJcRLJDCE5arVptyd3r+n0VM01tDKy95vq9CPJ/hy1LX9TaKkjwNxDOE5sGe5
         Mxy0XoDIVBAu5iidNgZKYw/gHvoDzXD5/Bs8kOIwNuTqJb0wCkN9kVwu6FZxyBDpbgq8
         Yb98Q43kZINYz2pBqyRZg3ByPGgywiWFGIWusvppHLG3d4f/nkOvZIelAc21Qf0tBJg4
         1TzmKCKhuph5yDc87tGT2wgUFTKyR3HRTnPKuPYt29tauVA4N9CtCHEGIlvm6fgg8Db/
         +dXcbM6Bz69wvR1qq1rLZ6H1BlXjfUJb4tNv8ta2N3KZam3dAOCSlf6dEGVDKYaWtvaT
         FB9w==
X-Forwarded-Encrypted: i=1; AL+hErFRlIdlURnTZP6h5TSwadbWcJWhbjjvso1x9SFK+tTK/OL6pjHgeemXVBv8zseB0TOY2sJBzTEh/CMflck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5/0GG55EFLY0txwIirUyhEgEiMSpupIoHxk/EoIsJaODAqfXi
	uMsse5y05c7Y2J5VKLTr1YcppXOPbRePSJcFTIuZpPtkb8fVWIwrOv18
X-Gm-Gg: AZFdTZcr2EfOGfqU3b7kGGNKrS3DVl2fLDo8dhZjspisw5iqc5UrU/apIo7fUaOlJq3
	3HrHVm7mLmHA1++t+09LrJFiHL/h1gI8r8+olEVZWfM3QTTjTzAlrtUQdWg1dzDX4FMdoJVNXNF
	KFX+cT/VSrYyxCjEanHPcT6qhVOyposSHLv6xPUs4C3aBnXXFhc32qRnJg57EMNy9x9v34Q/a/r
	drgNxwtxHRyvgZ1bHYKxmRVtySgjrH2QqOFXjvuV0I7HDNhBpj6Qzb0NLuMg1aixKADunGpHGet
	qpDRTO2G0QJA0vXRp/FJ2yBnHIPod/GVIvgYtTNunGHUu6031aya9+2K6FosXMlPjGTf1HjGKJu
	GDOQfVwIgxfNravMvZCG9F1ng+0aTwQKcB/A9ktU3p+l8s35K3V0Vg5eknJPBZssv++QMb9O2CN
	S9t8nUvZkIh6mrrs37Y4EQI48DjEYD2Oe3sBcAEqMg7gBj7DABoceeiU1ptY836AGF55IJICX05
	y8RXMDdx0q0Qi8i4mcK8WJlY3vb7gMZK6uCBGO5RyLOyBznsQlajOAik/DgyU1sRjDEEgOZilws
	UF1u5uGwM4W+Vle1S3a0ZX2PbmN33go9+SV7F3jxyuxmUZznNylgOr4Mmhp9n7adwMO37hS6OP3
	boVkOCvsPIk1zaInN3UhHUkgdU+5m+4NEPMLpowJt0U6qHy+paTG69gI22EXHFA==
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr6653961a91.47.1796538616942;
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm16875360a91.4.2026.12.05.22.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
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
Subject: Re: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 17:26:07 +1100
Message-Id: <179653836707.1483123.8470666280016473618.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <sashiko-outbox-252190@kernel.org>
References: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
 <sashiko-outbox-252190@kernel.org>
X-Mailer: b4 0.16.0

Hi Sashiko,

On Sun, 06 Dec 2026 05:44:34 +0000 sashiko-bot@kernel.org wrote:

> Does this container_of() drop all inode names on kernels older than commit
> 2420067cecac ("struct dentry: make ->d_u anonymous")?

Yes, I'll use d_u.d_alias on older kernels in v3.

> Can private_mappings() walk inode->i_data.i_mmap on the already-collected
> hugetlbfs inodes instead of scanning every VMA of every task?

Makes sense. It's a bigger change, but I think it's worth doing, so
I'll take some time to rework it.

Thanks,
Aveline Noir
