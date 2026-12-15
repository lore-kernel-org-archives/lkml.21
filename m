Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344387;
	b=Yn8wELtoDS6V/MVEJBufDouvlb/VnNkxC7n0BIhBFwYD2SXMA5Q7JOSO1ZitIZFex7pf
	 7UgPL5RQ2D0iHo0g8mFzTQOkvhstox/7dWF8mFOGnPBtoIutaq7p5PnravdQ1S30ZcOSz
	 BY0Q4QzeDcUALNZD4QI/hNoIG+xbflw5VgiyrqZCnFtGvJ8eSIjMPC7uMldCK1dWb6uKF
	 1bDCq61tuSEQaIE5LLA4S89z5NgbW0crld1tRschg1RY8nSyV8ltnPNUFUVFrmlmzI7q5
	 tLKSGbKZjxyXPgLOpPwNv2eSWFNBsGrUt02lqYygNrxwnvKk8oDHWvO7TK8bvOOiKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
	b=qfUZPvL5oNESdOsRY9No4/aGozpq8KCayiEwB8f2NvnqcfoP9nAkxWxSa9hrmuTEVdTg
	 ybeRG0TTR/rnELcUYZ4ySHSFPzk+mC/rjsVlJufx8afWb52HmZ74SSfoe5VZr93RHAQbA
	 F1KIUKaX6LS1DqaA46VVH2wAe1GwN3KCzQgT9vsx4redlfq8gheo6TP8WcMH5qtv/6AqX
	 yV8e3f85PrZ+iFCzvkriu+iH/TIlYzb2gCpgnCKQ2XccaE1LX1IleXW+V0oXas1aakOBV
	 nIqpXas34MOCKZyRnAyM0cEnHPrykPqrZvCu+szR0IrQ9x4K1WN1p9H8tyW5e4TdbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyhdU1LS;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA0B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyhdU1LS
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso388628b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344386; x=1797949186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=zyhdU1LSXD8d+6kf48e42sXTB9OIWlKSU4G296l1s4+zovn/KLrV6g0UfhNhdpObhf
         KNPDIB/yZ079YaGb1lkMKMRYqX4/h7WV4M6MjPWx1EFBoGKkKWyncynnkYlyBKrWs+fu
         JwLHgKwt4IBiu7+/uwi27OrVs6uaU8DDE0l+6kW6chkI2qfbjP2CQ5H+sPPra0oC3YyE
         mXst3tOcq/xBh6RYKnMsxSaDCr3EHXYpZmca5GlJQca9Hbc+Ex7tNkqu5eCtCH5rNP9k
         68ZR44Nm9KNXekmnHQjix0fa9WXr3pGPKnKCyFDyXWu59XON51whYi/TFbYNLO8Adh8u
         v7Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344386; x=1797949186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=bvZRHZxUcju1MzVI4G8+glAd3ijpQ13vzyCypmaCsi8m8iuQThUhPjre03XuA1raoe
         562VGBIAoHOv3buDJNB+4V0wKHS+XNuSMr4h1J8a7TurT5CHjrfvd634fJ48FDuHEAcO
         5GErwSwa9kJqREIu7VJbY8l3RGxBLQ+ZTRqTgYwLI5hwIY6wCzfor9HQzSqK1ol3NvDL
         Ovb2rdApDEJobXH7GGU2v86jwPG7oY6xd7SBhL7S8G8I75Yty6qTjjOBXz9PHcvIYptP
         KhdluR5CryI8watHHQrrNMwHIZdPT9qrB5xTM7DuPZJVTQbD6aKfBCUWJUY6IT8zlkbf
         vCkA==
X-Forwarded-Encrypted: i=1; AL+hErEtqVlxfjj4HFRA+78Rbl75KBFBiw3wSPabMpqxqtNW9gBz5RgIcsNIANnojBKyVPZbk+7TexTUVPJQyMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXVvrPkniQZKcKAGF0q8BSvPmLbA/+25F8muL3Iw4Pf5ZCugS4
	3UDZIT6M8Jk5uj9bqFe/GZ8mZ76RXTfscNXvfw3CIFEFydOutSxwOw/R
X-Gm-Gg: AZFdTZdYeQwU0bV7XejKSMcXs4QihakoZX3OrmeoCW/I/0Cl0ZlFoQhvbxDFO/L28bL
	aMjfDJsovOdFMPqBsMt3HPOvxZxCRNzAc50QIguJwTwv0PQmkDTYTVO6LTTaSf9Nrb/cVBIk+As
	LceqNUAsOgac6CVIJaIqaQPDRWCBPUHUAkE9nre/MZEoARinvhfF5HMPIJ5OCBsM88KKB7KLwRU
	WAdc7J2ifjnKFtMA4sIBtb9A74NS7UZRdCw5r1/A7UzzN5wiJNBQkQfCppr3a+CitXpw1Ak0r21
	8YEFgElKKjT3+G0rtELrAJ/gtOMUKI9+AwVS+ytcAoPdAe/6fYnG2vKJHe4J/Td1hjEpYMISnv7
	AR0bWqk93QTek9bueOZyPHGDIUckQrmRPDxUJXDSL8k6Oz8dV8T396JrKA3RTvS5dxLImUd0FQE
	THDzmQd9Kail91e4/5GdZxMUm4XAllDNHnD+ExIYYpQC+5OtSdk6MjYFASsVNMTUXxqXPvUc1QQ
	ngR6qVQD/S3MvqUodvo3HfDwGDxnCpgAswrSyUte8nd+AU3VI26raB0oXu972TYrN9NjqG6bmxk
	j+sdM43kq1gNxqYoEUDWDn6TEMvRKkkl7hb/4IOwQwm7Y6uAXg==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1972311a91.20.1797344386119;
        Tue, 15 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm14301244a91.4.2026.12.15.06.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:19:45 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:19:24 +0800
Message-ID: <20261215141926.23005-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
References: <20261213005548.9685-1-dingf3ng@gmail.com> <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
> Do both of these interfaces allow for passing in a read-only file?

Yes. udmabuf checks the seals of the memfd but not its access mode, and
exports the dma-buf O_RDWR. With an fd opened O_RDONLY, for example
through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
mmap() of the dma-buf stores into the file. iommufd accepts an O_RDONLY
fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
can then write to the file.

> I don't quite like the WRITE indication, because it gives users the
> opportunity to mess up :)

> Ideally we'd just not support read-only pinning ...

The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
Jason is fine with requiring a writable file for every
IOMMU_IOAS_MAP_FILE, the flag can go away.

> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
> spelling that out.

It does not call memfd_pin_folios(). It takes its own references to hand
the contents to the next kernel, and nothing writes to the file through
them. v2 says so in the commit message.

> s/will/may/ ?

Done.

> But also, why do we have to specify that only this flag is for
> memfd_pin_folios?

The comment meant that the flag goes to memfd_pin_folios() and not into
gup_flags. The type says that now, so in v2 the comment only says what
the flag means.

> We should probably have a dedicated __bitwise type for that. See
> fop_flags_t as an example.

Done: memfd_pin_flags_t.

> This function is getting ever longer and uglier :(
>
> Any chance we can move that into a helper?

v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
two checks and raises i_mmap_writable, and the wrapper lowers it after
the pins are taken. The kernel-doc moves down to the wrapper.

Thanks for the review. v2 follows.

Ding Feng
