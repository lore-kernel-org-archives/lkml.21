Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358172;
	b=jncIHxY+HneNUsWFLc9Af3cOKsTbw9Tl+QXDuY+vl/brluDfWJFACjs0n5sT7l8xAGKM
	 VbH6S9500DWAvap1UExIvk95od+rc7mPQ7xYlpK1K/LUlI/nKZnk4RVlPEHxE1CUtuXTh
	 vvK3AUCyDOy3FSeiFl0P2d4sJTz0gU4355qGvcZUl5yioHlz0VUZMXHWG2YpzVI1N3d67
	 I6Z59gnGYclZcZM6l3ND4B/jKT3tPlTbSpeKZbhLmm/QmXvsXrsMu7nFR1BtGRcwkgBDx
	 zN4iHZO2bU77b1CCf+p9Xbxyu8pILpcQBoBj3tAARWvTsiO0gZZlVQWhYL5ZQDgkDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
	b=5jctee5wnxIQrbmQqnx15BMWJxdtqUcPOx/HC+U1rrYFk9yG83PZmLoySYKw22O0gMX/
	 hLFJcxPnIFj7s2lMAkn+v0himm2PLjxyJ5tlV8JDjJp/3Q4WS9fesVQ+0gDym+ixKc4Ez
	 uM4Ox0wBnCxz1ivgfRkkIjohueLBBkj68YMsg/UOxkCA4sVvFFIv7ELPp0fxXy12jpBTT
	 1tAEESY/sWhqH6Bu71PbwtraviP15HxIR/Xf2mcNgyw0+4c2MhXbBH2m0S19VC9LI7n2y
	 SD37545V5yhNe/MA6WPdMAlMU1BvFt2JYlP5EG6mg/s0PQM7oYINJW8NTf1aCRY3DHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QR//VXKf";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6F060A2608
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6F060A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QR//VXKf
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f429e7f22eso73545ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797358171; x=1797962971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
        b=QR//VXKf45U07pN8cnYjmrycgUyQaTRlw8I9JErxupramNbncoksvCbnUO28iJmdvJ
         i6nifjjFwnvyWuWnavYbwixXkhOL0F6eahW9h3I6qeYVQCBIHpC0CAISGf4EM9znA57E
         OG0YwYv4Ec//giergceC90Ex7CfkFb2Y5MevvDhRsEc+EIv8/dzJevBWZd6bSZWhqTOL
         0GipPgWFp9nMsXdbGyYslnhNCm+2lP7hz1XBB4K+AKPoYUx8zPrseC2Ka/GTy30v9nwC
         13oMOGa0Lx3An9qVtOmQFo8QNms2ZYoi0S/aD++SQvXrbtfsMrDU11NQDw2uFbNtkArc
         bOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358171; x=1797962971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkRzF7HmVN1wwTrroCDL+f4+mZB4a1h0jr+ws11eZs8=;
        b=tZ8uMHcspG/xurOzsPZ2tNgBxtOLugaqduuIuf2z9zJri7GkA7iRgx4quNMy/Jjind
         4lMI0uGDfa2c7S9lPxj4E97oJfy0XI00ghFxNgBvOSmYvDbe40MHdGc15UVIfs+UCtAP
         +bbW5ZFCowCg0sSc6YUFbzmXWndpiy2i6NqUkedSWHm3Pjyky80M49ShrQCBDgAtVo6P
         hYQtspe8uKjokIykzqPOdInZrczpKhXmoYHJ0QFoa0e/qUUXw+Cu1Dgnmpu72p47kGpO
         k5fsw7lNkACYaVgk3WM/q8G1AgBjThKuo+J38z7g2v011TSbkv5Dvz2dU21BwzEbDhgq
         54qQ==
X-Forwarded-Encrypted: i=1; AL+hErFr4db1Uz66jLz7vrgW27qx2LPop8QcnHuYwvqH2cox/S5KImmHRkFNzuNVOmDrBZBTIPXh94s73qY0pT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxReiGmtzFEeXcnPgdJ+1vkPSisuQeuVHPXekVpv0UKmIZ0ouq
	ul5C2w5GMV8uG7hxf+/oPrxKb4i+5YDuUeSkuFzshBrZpArNUsXhdxS2W45iMj02yw==
X-Gm-Gg: AZFdTZcyvsdAljD8U9yTqfCpk/RSBNik2VfULChsMspnsB7jgRo5E77eIPEveFpnmIf
	7UL9Eq7nnpc82FjWXca2YbdY/Ffqwg2ykNRV/rKdt0ZiAPyQRlhvWVk6GgSm8GaF3eodZMIPny4
	BIkcfqoHgMnGFap2kqxDfppAHU6QVyG22lv1Jaew67ar04wtQboOu5jW6s9izHwvR+B4uiG60gj
	PSrdqNwM48NBHVMoGFyVvjJ8RZdLQi1TCv4DpRm64DlcNTgXuZpPBkJRdIIK8XWaMh3XuHMMElT
	dca8WwmEM9J74ytQVqzxbZGJ6UwiUtdotXGV+MSIPJRlOR5p5Zg0aSAZ+BWV23w0GW0vYlEEJMb
	cQZa7sW/Bg/0wBHX0VaijQSsGcr+ahoItJQMOYbhz/5lRg50jCFjmKi7brYfD7qvoCpkJ31JBye
	yy4p171zv8J2ig4h0lhCuKyXs/IeDlkcklbGQsyv7rDW0raIyx2J055YJj06g5ngCsZ7DFX/Okl
	43A+M9J9SgF6AjAzTTeTqPJ2hhbuxAUtxGdZB8bfaaSpLyiu2sPuHvMqGc6OOp9Vux+VWThYs2Y
	wUR5OuNntoIjnIHHZaNjrp7jyE85XlgUSMj3sXjTQPYK6Gq293yfghfrvhgrIZbLipfy9BFINPY
	N/Z7T2L8RxGQhGt6pu3AXePDgUoo0SudthjT7eNtaz8M=
X-Received: by 2002:a17:902:cf42:b0:2f4:7ac4:8532 with SMTP id d9443c01a7336-2f503167ee6mr3560905ad.31.1797358170799;
        Tue, 15 Dec 2026 10:09:30 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm5368906a91.14.2026.12.15.10.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:29 -0800 (PST)
Date: Tue, 15 Dec 2026 18:09:26 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
Message-ID: <ayGBOgWFVb-gjbfl@google.com>
References: <20261214222854.2845225-1-skhawaja@google.com>
 <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>

On Tue, Dec 15, 2026 at 11:48:12AM +0100, David Hildenbrand (Arm) wrote:
>On 12/14/26 23:28, Samiullah Khawaja wrote:
>> memfd_pin_folios() checks the requested range against i_size once at
>> entry and then walks the page cache without looking at i_size again. If
>> the memfd is truncated and the same range is filled again with
>> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
>> finds folios past EOF and pins them.
>>
>> Check the folio position against i_size under the folio lock, next to
>> the folio->mapping recheck, and fail the pin if the folio is past EOF.
>>
>> Tested with a reproducer that truncates the tail of a memfd and fills it
>> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
>> it into an iommufd mock domain. Without this patch 121 of 2000 maps
>> pinned folios past EOF, with it none did. The iommufd selftests show no
>> change.
>
>Why do we care? it's such an obscure scenario, and if no reasonable workload
>triggers this we can just ignore it.

Sashiko found this while I was working on the liveupdate iommu series,
Basically this means that iommufd might have mapped some memory that is
not preserved by memfd as it is after EOF. So this might have UAFs in
the next kernel.

This might be rare, but maybe we should fix this? I can drop this if
you think we can ignore this.
>
>-- 
>Cheers,
>
>David

Thanks,
Sami
