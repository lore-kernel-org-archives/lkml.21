Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906064;
	b=kWAUwrx1IRXe72BCS/WutEOLwCskwR2rxwphySxZ4EWbKZaggf+sCg1KnuCnIuNSTnLN
	 dht9AommPuOko++rIMIs/uK0jVmVOvzr+M28pBLRirvasfLX4iM5nncn1b0RZ3g3/klW7
	 lKT7KbgzSflL7by34S+zNbRd7kpDiBvt50ziPfx40yvRT6mf9AH+2S/qMou1KJNqb2pNC
	 x7HfbpnBKmowYAmoVdsUKLNX5VyFbUrGY4UphshXaRhBl2hOn7I5o3Ntdn4iQzB7INgvl
	 TRT/dRDLbnsouQhasbdGfAsMTTVRRxRY8GopYxj9TnG/P7Cxnp4Ft3z1CwwZHq62XDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
	b=GUY8lzcoH5NDfw/2Tig6ML4oq9kN5G6j8EWuoPKJ1kuetZUnI+orgpnZ2Nm5ojuiN5ow
	 E1c+MRB7AIcRnKPA8POeYDPQEnrYo6kiIySRKA49MPrQ0ANglkKqWQudvpuGSYdbFOqGR
	 9HDNHnxbW4DAD1v/zOaFCr3/YfibtJW+7PgMSOmFCc9HRv+3nASj0ZeLCYMuehXVkK+Jl
	 BpEzHaT1KsFz+YPtRKn5R8QIjmXIoUf0BDZ8PQ7tDESEanJnetktZ7e2IH5Jgw6bF9lxY
	 CZEjeZ6nsoudKNVAXjsX1lMbLOyPDCxQPcLxa8f9AM43IqdtrgpAjemA88OxBTkXnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZzDAsU7H;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1065A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1065A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZzDAsU7H
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so110610a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797906063; x=1798510863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
        b=ZzDAsU7H+s2DcV//4SN4gVlmliC1rJbbqgecHtpxJBQfALBjfhunvN2moV7HMYbvL4
         fPSrHqNifCvSv8wcXfS1bqEZZdepU8wnUcjb3fLx+pcw5nhAgaWDCXE/7YELW4txmdOb
         Csd2CxPSknrGwL6A1OqHcAUV4Oj7pFxOT/5h6iQ3moE2l2G1cwAclm/z6a3YEa7H1xsR
         rJ8E/8CSUtc7XxZFDDhMtnZJQiFsuaghNGGNBxf2DbqgiimHlNgt1iMzDXg9JYSZyUzy
         HeshTutYsRwki+ZMxVkRgvk2/iJ+h6Cs2E36eIxeetixn7FgNbnI+/NH/VATWOuWQtyv
         zB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906063; x=1798510863;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
        b=j1gtr6kMmBpf4hxszcPK8HHqmuZ8PYCm49jP35ddSatubMg62Xa59HmH5b3J2n9bLw
         tqD2hQoSGlH0BJPsNtJ28bTKDlEc0rcRPqUvaqCxjmEj4XeVrg3ekYQ5xdL3yFasRXac
         nC9/AxdVXZNC0TFbTdP2X+kJDvWRq0Z2x74xVN5nxnfjZiIvQn7iTjHS6EaPyiIMr0/d
         EMnnYZhS9srCZNMWTR7haEPeoDmNs+/eC/bSXIh0TUyteAiU6hQrh7JHaGBPYO7k2Vk3
         r/G0oGfyS23xEJH5LZoX8EAZhBwKFqIsxKUfbFqIjEThnPBqzKryLZV2bwg9bAWqesu7
         lYng==
X-Forwarded-Encrypted: i=1; AL+hErGn+i5yfvDDX4xwVI8AvQ7DptZ1lhMX/Xj+jncYhHWeq/IvsX4BLVL/mW5wOGrUkG+v3aWmbTzkBuz3n/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhm9xfXoQA9AHBNswrD0RYzHU3B7kqpV5CvXn7GPtsfRS9ry0I
	6k1alAIFPsvwOGCq58U/2H43nCWjds3LEuSQ5n5IdDolTvyENSL5wVm7tlt6h2Fxvt0=
X-Gm-Gg: AZFdTZcI45GrfFEcZ3dT6GgZnQx6xnWuZZRItY6Y0nnqd9EgOHXqs+jCzqwaDY9mYz+
	gLkz81qJYBmIXr6fHPIyg1sysrZw5w1YmoVUhXi0CAYJFaJ9y9wnsPGS31hWTEC1PG7GZobX2SY
	yTNcGN+CdOXz8EjFaQ/nWqtQDOcv+cAVOWSUFuw0vbX1EXEMLlC0IVg0dWZFXNPMdiGVTrlS3I5
	X+h6mtp29WZgJz+up4fZCR+HENBHfsg9XgCwy3R9xLNsyR4fdC87+8ezp+Etr0//d9Uclhvd4wO
	hPZRAQAyyfnNm0qabJD+VmHhFohJeTa6ZXzxabzGlHyOKIsUex2q5Pcxc/KlOB44oSV6EKH3MGk
	AXRFI+zC5YO2FmJ9TxCST191K7/jyL3H9QrbAczQ0bdxQrao94OaX9boSVcadjcP5VDs9099RKx
	ahC/OvWbTRDjoJYQHEsTrJygXGUsUTks4EKysPMGcOX2/KW8gQId39OnIUGBKwdz9Qymppvyadq
	0oVYWCoN0LZk8sdofChp3y1nhc8EBQl0rMFO8jrUY2ztVc3HCLiT4p48zo69yhyM6n5KQTYsBxD
	pxpXNkEyUPGX2cccSPTFAfppD1SSsyc3fjOUsldgcjPc+BjjZx4K1L0Kex+9PlV3mZ544r1s2+P
	ZhduzL6P/ijHxTJAUhQ==
X-Received: by 2002:a17:90b:1847:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bbbbbca703mr540683a91.61.1797906063207;
        Mon, 21 Dec 2026 18:21:03 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm14052872a91.11.2026.12.21.18.20.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:21:02 -0800 (PST)
Message-ID: <b6247df1-2781-458d-9324-73ace59f25f8@bytedance.com>
Date: Tue, 22 Dec 2026 10:20:58 +0800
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
Subject: Re: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback
 in MIGRATE_SYNC_LIGHT
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220131526.3409794-1-sunjunchao@bytedance.com>
 <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 2:27 AM, David Hildenbrand (Arm) wrote:
> On 12/20/26 14:15, Julian Sun wrote:
>> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
>> MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
>> folio_lock(src) on !uptodate folios during read I/O, but it does not
>> check folio_test_writeback(src).
>>
>> In migrate_folio_unmap(), when folio_trylock(src) fails in
>> MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
>> on a folio undergoing writeback, only to immediately return -EBUSY a few
>> lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
>> not wait for writeback.
>>
>> Check folio_test_writeback(src) before calling folio_lock(src) in
>> MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.
> 
> This is clearly something for after the holiday season [1].
> 
> [1] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/
> 
Got it, thanks! I will hold off and send v2 after the holidays.
Happy holidays!

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
