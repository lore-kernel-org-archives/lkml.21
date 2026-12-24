Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091946;
	b=MVR0h96a1Ip+Tl0TRAt0UDx4jpGG8TTLPZj/Z7nGJCJ3b5I1w5XEuqcXEoEvXZoLoC5r
	 SjU/jG2Pq7V6KRJxuW5V2wu11/2DdnWH+cSkc/xY7Ou3xf4eY+CLqQGccKqWATm+ND9f7
	 6EFTA1Zlq2SJ92Z1LvzdCnWkz1okELjKDXefDFU83XFWeDmq3BwNTU9o0AdmN8mv2keTl
	 5NZKPBsLvzzmp1U7CClGahynFZ/V6l6P78sTTJ3m2+k4gK38+kQJ/c2i9eVjQyRxotxM+
	 GMkWmoyGYGJuhcw2hVPvWqdZXD+ofVXZJLeogP6uIvxanPbXCHn90+xlLtyHtoPwBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
	b=aJRpWWuzQF6OXs9CCvrffosb0Tw0tIkpyE03Z/T+MIFdGHQR49tLLALl1sVvZeN1MIoR
	 0X+wzDfB0+gQ/VsvUjflWEBB4k1x9tpYpTWGshRsj+q9SujiFqiciy62AsDiKoHJgvrZ4
	 SUgPDHzJqSkXqZ8E/zGnBgIksJDFSaTNTEV8b9Dn/A8ph677dusU+oLKb3lx6s2uw0P+s
	 typDa8z4slKKl8qvwlgUl3lU4c8fOYDNF1wrnOBlmX9FXxYidh3Q9UumqQYg2XR8+ov1i
	 UkA8fsMeVzyqushhCVGZc2iYqnjRALxKkLhOg+Im/v3H1KdFQCA2dJhyaDqHrCzjDEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48368606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48368606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxkQgeAZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so194483f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091944; x=1798696744; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=AxkQgeAZGGweKqjJPoDZH9TndQoe+eF6blD6tOayYeUcCKj7TpK9uevFbx39KJ+rOo
         NIbPPj+QIeUwLRBH8la+KYVpxMRUQqNGx69vdJwhDweoftcYfbDXEhYCXyE1+pjdRowU
         ePVphv0FnkO77Skkwc8ZrUI0iS+TJQa7bYOiFt8E0yv0AsvlrOvKU3ecIuMMzYPWpEGL
         6pTKiYqdKtYbh+CMxC8sdV4AWYoPNOeCA+mpSa0y4GiQlFbcRYv7s8p3dX2rxcm6JlNl
         ioyNvD6XznrVj2GrfuJniOo2WgwUo+IUNq2shRvk4Vuyq8eh1Vjd3puFOWl+bSzXL4LU
         Rolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091944; x=1798696744;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
        b=t/rnAbdg+Z+ClRNn02/4Y0m7eBvg/xwBNIWcbyf1Bd+d098uxfxlhZnhYMVPWVB/9P
         bbzGS39LiC2Ftqm8lLiUpN/DzFZylL6Ff/u+8VMCibRejz5G6zml+eYE2qjbqvZCmQVp
         LRGNvpxtPO1FaM8Xphyb2F9JjocvOOAEaQJ3/S0CbmWT53EdinTpfCDR4O3r9/VIWFQd
         WZFA8s6SFF+I3qji+DkpreGvUoq9pdJu+wJJjXr/r90X5uzgRDn8w7zun27KsmWByfYo
         Y/ITy9AJ84lFxjrDTz5NzCjYswtjyB5ED/IOEAiiiiqSA3XP3JBUgE+w663khPSbOj55
         kvPg==
X-Forwarded-Encrypted: i=1; AL+hErE6FZpw8wI0EoglcHnm431uiLp6sLGzVLTtNkIPUqsvReRFW+ea9I0XGGkfkbBXg/XWh2qoGD4e+zQIBZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7nKZzMNbD3ifHQoM6rHlnDc9+k7IOCD/lZFI5ENyHbvI5qSaU
	wefmyx4s5SzrQRdGTvnZadtyDu0XD6s3iyPYtRzhk+1k8p32Hhotsw/S
X-Gm-Gg: AZFdTZfUSaKQlgoA3R4XCtqBuOUyw8npPE2evK1Uw3VdN/5Kil8n20Iscja3zJwT3hf
	iei3sLMjAEr9v5xy2HXa7bXnJEHl6EDjjyARql931uOnoGfPKndKjUbQFGVmFrO3tWV91wtfsUK
	BiPCHAaofS1NxfAgYDe550e+EvRuq9JGXrHAcXFhk2Kr63R7YN/rSzKs+D/eJfN8xMEOjs8Yi+F
	3XwX7/aDUaH7KdiGpkw7N9u/UKLLCfQbjuHA1Lu2DejN/EKnBD97UFoC2q9DWB4uYv0i2sOAIEC
	aixA2Ne4P2B9cgbNXiyqZbH62mfIRgtqBsAKRxQ0P+1kwECyz911j0HiZ7uxyi/NdFuVa97R2fs
	KTq7pX+bW7D2AaR3BbaBgd6CU/14pMXUF273WgLf7V0cGKtxvg4zv2m0r9LFa0w7HkRzJQg72lR
	0ymSL+zn8a/qtFSksBYGfXF1vFKL0hIxSEHnyKPZUa6nB9/8LlwjW4uIPRGrbgTDDFFj5wf0XF0
	/PyTLYTSr7Ix7UL6TQG5zadCmKCaIVOAMKY8LJ6X7TpYgnKKgRaMjVFkZCzXl8VrQo/Vy+hAEyo
	18g9StXWeWlahwr61oRnaeX6CegGT6yiTjSFez6IZoRzWvd037+V4Q7O780+S2hsOrQl66nIPr9
	9dNKN
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr123915375e9.25.1798091944282;
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:03 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] rust: drm: Move DmaResvGuard to gem and use it in
 gpuvm
Date: Thu, 24 Dec 2026 06:58:54 +0100
Message-Id: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1olJnSq5QuRpPaCNqSqAji3
 Z22y7f4fwcXU3G4FTuYrOr6njKqSwHdK029oHI2UEmhImqQbUQeE5r4iv2SjDFSZA7NNcQ6Qg4
 /Jk/dftP7429f2kG6+XuC4zgBCapMonYAAAA=
X-Change-ID: 20261224-drm-dma-resv-guard-727dd6486737
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (2):
      rust: drm: gem: Move DmaResvGuard to gem/mod.rs
      rust: drm: gpuvm: Use DmaResvGuard in GpuVmBoAlloc::obtain()

 rust/kernel/drm/gem/mod.rs     | 29 +++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs   | 43 ++++--------------------------------------
 rust/kernel/drm/gpuvm/mod.rs   |  7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs |  9 +++------
 4 files changed, 39 insertions(+), 49 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261224-drm-dma-resv-guard-727dd6486737

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

