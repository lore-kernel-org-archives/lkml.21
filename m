Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309446;
	b=VMswJmY0Gg8VPaFQDV4ek5B5et7cwmp7o5Bp0fXYYMWNseQ5f/NPq9mk8CISB4ay/UU0
	 pJma+zyCBfKVUMONDMJogfb8aEAXdzw6D0b80LGi/W8JiUD6zr04+TgYQGT9CR5CFw4DU
	 B15ElTtNJ2kRrBnbwyLXF9HUUvrKeG/LtofGhlGm88/Me8J1mDhrJ74mGw89oPh0Xg/ep
	 zRTTtHExJCUDbM5E6c8c12FR5DhwB2ye8hrOKifwwEkM31m+KLjcQRQH+GwLjRFAZr6N0
	 8NMrELTI3XP8h8ikGiiBy06AC4O0vzUpDlBP33K6XTfvABZLXVY5VjOeu9i7bo2Srng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309446;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
	b=sGfbSQt9DHu3q1v9K9l/0C35I25Akmz3/7O1I2OJG2JwlgSQSgGWd/46/MtHQNSDjt0n
	 P8MScd1eNsYlx68ZZLsWXTEusSVmwc0SFR0etiHebf+aX4t8mgKOQUzyOtVV/nqUxQjbJ
	 PQK2RekjDRntUJFH9fym2Xy7bgzlLw8dsHCdoQq4ix9OjA5BXcpqAMF2M2ZlyuIttWuZk
	 4Phz9npZziRVmsR2LQajlVXuKkpEZkVlDtSQtGsYqAH9/d4H/FWcU3T0i0dc7HDJuz9ib
	 9hHUilbjfmIRD0lmxaLAW5Yg3Vj1ig4G0OodewDcqGW9vfTBtwusOxynDpZLpmd95Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YqILNHdf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Tx3PutX6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1373606A699
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1373606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YqILNHdf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Tx3PutX6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796309444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
	b=YqILNHdfZAI+zD4IG1FkWcDM3McmzoFLNckXC77Q3v9zDLCbrnx0acSb23mf+X6T+seW4p
	CnzwyTx6paRU0KZJz6ZHSDFvrefF7xB405mmPMNz4JptQKvzmDOh5AvzwVdiF7SSWcAT5s
	VgSe27FEZImmN/bM31VwSZQ7a3VFIZ0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-7-ESc83GQtN8m5_GoIe7lYpw-1; Thu, 3 Dec 2026 14:50:43 +0000
X-MC-Unique: ESc83GQtN8m5_GoIe7lYpw-1
X-Mimecast-MFC-AGG-ID: ESc83GQtN8m5_GoIe7lYpw_1796309442
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so100969295e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796309442; x=1796914242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
        b=Tx3PutX6O7eSS458OmAbwAOJb+5C07WWff+C/eGQa1mH6a0vLIGVXAXNoxqF2z6X9e
         4aLU4Hez2Ek/SmzmR7jwJ64mxPfLRSYdLGKb5RkypU/3dDSFTfG8OmdBR2WHQugnjjMp
         LPS+HUoPz1sQkjSpx+R1HHejeOb9/u+aYmx7ifs0cCu0oRwToFbYf/i+SXVfpF0Djpjj
         uDO0aSIVr1CiIOb6Uxe6WIZKHheu4mpOkWl3fj0B5U+eNHbnPrM8wqkDrRCT0O19RpsK
         XCkhv8WP6WKCIXjNF2BDfctqxiwhW6QfhWEWDGuKlasz4v8L4/Ef72Vqi0DDdsKOhTaF
         NhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309442; x=1796914242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
        b=kFfEbLKbE7U/sGMMOrOGdYVZppjhtNT/wyJMJYsHJfdHQCdKvLt7V1zW1fXInLVvLQ
         tWi5h6P7rFF9JUYLym6gS2akIdt2DDGHv0WwspJ0HHch4HaAfZ9YfNVVpe1HgPz1gQTO
         xhLSwsC7zZshZdsThcaKsJt2i2hrN7XEfvDcgs5BMa1RTa9abLdSVgGmF8Tybcfa4c4m
         sA73k+kFkQntTj9s5NZGLRxkCbf42ISSs0JnSuCD8sjfCOg718H1L+FdDLgd1Ug5IXQ2
         cx1Vz/z20f1NMNrFwprRLejMq6Ux3/IudxrK+IcCHssErN3p0HXcduTktY5bpoKOvFta
         maXA==
X-Forwarded-Encrypted: i=1; AL+hErG266KN0efzpBCRqd9ZhdmCgG608OarXoDk3nxSB5nCDnfB9a1Hd9l4ZXG3dX+rNVFlxHp2KGa/EyfSFRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aozL8Y2tXJV/Rky8SCSIuRDjXMY9wBT2qyCzeAF/KNfYsh2WH
	vgfpTOYWVgoFQColol4kARG8REY8SBmWc4Vf3l2r9lokHRUfSd5bdlVbGePC4UMkRA4HkMW86H+
	Ht7EgYFUEj3mMxO0EDSjrEwleNNU5+V3gqlRt8lCw0WS1sGzADGtW77KpODjOcmCmbw==
X-Gm-Gg: AZFdTZcHlE4lq37xP8XEVMdwnkoZsR2zb3vs+G2oyvIPVuWuzRmJ+UQRqPuda2ucQgK
	u5jRR6i24MGI7F6gYspsZJ2TWwwD6acZQ5Yzgz+syYGehu1AHvp8zbpHWOzlTUyFRU8t4w5XMEN
	u98EK/tgMk4RKLi+2UThl9xKG1Q+Joef1KBqkQ+2ZfNlSIiaHAPuXuvAag/qjSqsd/m1QThod6l
	bFUCi2RIG57Y2PVUcw9b6DN6JyYnW4zYX5glSX/ZfyCaEeO84p3nc+B92scBjJfPMnrHe2lX/9M
	AXeLOwMBvJz6EFHFnsla99eFaW1NwMwwDqqwo9tdf4KuiM0VgBoDJuamLhdQ/5tMIw3WAZZ7YGc
	0raZbnRi9sd/nhrHpukvv0i6eK5g+H+xitIWo5VWIUnG3LRA7CgcUGL8QYli9IkYec6/yDVYixw
	yfq9jTtTV95UC1ImFEdJo=
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbe561de52mr32078655e9.23.1796309441846;
        Thu, 03 Dec 2026 06:50:41 -0800 (PST)
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbe561de52mr32077965e9.23.1796309441159;
        Thu, 03 Dec 2026 06:50:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9? ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm743836585e9.0.2026.12.03.06.50.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:50:40 -0800 (PST)
Message-ID: <7b0e7343-67a6-49c6-9300-b1cc33851b83@redhat.com>
Date: Thu, 3 Dec 2026 15:50:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/panic: Speed up QR code encoding
To: peder.bergan@gmail.com, Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
Content-Language: en-US, fr
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 17:53, Peder Bergan via B4 Relay wrote:
> The DRM panic helper encodes kernel log data into a QR code. Speed up
> encoding by searching alignment centers per axis, applying fixed mask 0
> during data placement, and simplifying exponent reduction in
> Reed-Solomon error correction.
> 
> I benchmarked the extracted encoder with Rust 1.100.0 on an x86-64
> Ryzen 7 9800X3D. Across 12 paired warm runs per workload, median
> version-40 encoding time fell from 1.778 ms to 0.277 ms with a
> 2,900-byte raw payload and from 1.782 ms to 0.284 ms with a URL and
> a 2,800-byte payload encoded in numeric mode. Both workloads produced
> identical QR images. The timings cover encoding only. Log collection,
> compression and framebuffer drawing were outside the benchmark.
> 
> In the differential checks, each patch preserved the returned width
> and all output bytes across 6,002 raw and URL test inputs. The mask
> traversal check covered all 40 QR versions, including the remainder
> modules.
> 
> I also ran the drm_panic_helper KUnit suite in x86-64 QEMU/KVM with
> the QR URL empty and with a URL configured. Both runs passed all 45
> checks, including 15 QR cases.

I pushed it to drm-misc-next.
Thanks for your contribution.

Best regards,

-- 

Jocelyn>
> ---
> OpenAI Codex assisted with coding and testing.
> 
> ---
> Peder Bergan (3):
>        drm/panic: Check QR alignment centers one axis at a time
>        drm/panic: Apply the QR mask while drawing data modules
>        drm/panic: Simplify QR error correction exponent reduction
> 
>   drivers/gpu/drm/drm_panic_helper_qr.rs | 59 +++++++++++++---------------------
>   1 file changed, 23 insertions(+), 36 deletions(-)
> ---
> base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
> change-id: 20261126-perf-drm-panic-qr-58b69ed0f455
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>

