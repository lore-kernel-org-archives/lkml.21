Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880772;
	b=v4MwrI71k6NQZ26oSG9/CZWE1HqCbLaxTIUDvops7sfT02ECbt1q2HCfVzMU7+PDQjnX
	 k+g31HUSdecXrYBwavBnCBiCHVu0soFRoZVsiMM4/OWmaTTVNO6bzZlPZuQU/qrrTJ3HB
	 lcAYkhTpg2jESiQpvDpxCAZrd307BnpwZPA1ytFQD2tVP2ktkEMNnwXJr46es7/EHNv1L
	 Q35M9rKgU9lEXni93kwEAFByfPmQn1kt4K4JVLyJ55Ub9iPuRZbnag6vJhYivlSZEMrOZ
	 GXnrL3M9trLLwrLdBY2mUmN4jT8lVKWo/Q17WPRB8gz/O/ROPIC0bhFuVwanjTX4caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880772;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=4p1FEE2P7CnqnPHnE8KXd2029WTPnW0ZHkgVXmnfDkTnupWiFaiCgHoAVTIOvQ76rBOo
	 XLgmvkkdIcXCqKLkskmAjYMANjh5WuOTvFny47JaKZYBCP95W1BFUenewJhUjtNq5Uzds
	 +bXA+IyCAUNiaG8PPBR8yGL3ux1GNkK+HsCnF4R5X2zuV2WWvnkezIZwqLGUZWfYIIhe1
	 2XqFIgw+lZPpkSTFWue0dy2sdmhNe9uRv8aaXvKybYTjy1A02ZZSqF62sbn0Hf2O4YRhQ
	 1tH9XAw2OF7bJDV75quJ+UIr5jTuKMEbewABTXUkP8gXY0AMxsFvvZqbncyDHA0COHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f333r1jT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WL5zOKUV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A28606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A28606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f333r1jT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WL5zOKUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797880770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=f333r1jTLaZR3nspHrEI91mbB3RRljg2/UlTaPUVAU0doGUPT9mfxRk2vJIm8C6NKcdMfU
	y1nUoivwJ+W2lIL+NIijVo7hhoJR0TvUTTLxeB2kTXSKfPJEN3fweAWDiP6QDAkzmeoANv
	K08HT/SzlF3t6axlhVIR5AiKQOAa+tk=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-uu_8gbkQN6aK3AvzwMd-OA-1; Mon, 21 Dec 2026 19:19:28 +0000
X-MC-Unique: uu_8gbkQN6aK3AvzwMd-OA-1
X-Mimecast-MFC-AGG-ID: uu_8gbkQN6aK3AvzwMd-OA_1797880768
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so956378785a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797880768; x=1798485568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=WL5zOKUVNEM/V3IsyqXR9YBlvm32oXrzICFe1YJxmCK091PTdUL0fnYTnEF+HJ/HCZ
         cTwatlZOHV4x3dPadpvDFJQ1+qQ9jmyIWvlQvMAzG+rSLAVdsUOsIuGCDqO09ANXXaQi
         vnPX/FKEk9DNlvedWY7UB9ODuHNEsbjoZdAYPgBiWLpAjbIvahh1z2Lqjrm08JREMPXF
         LvZG6lQe6Fv/6DkCXjCm3lKsHPvFxyBibvcIkT5kwzHe1eXK1QdKJanjz3MOuJjjUda0
         s8eFyY6BmoETCFcodF99sA2jqwuMaYflo6T/nm68ozB9tnYjodmUYoW6YKYVqOgKKVG2
         Ldlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880768; x=1798485568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=yV2gK/+VYkIgyk5eNTPI+NdbbWpf5pN16COfq41SjuLvzgNgge1TwBpq42xowHaFSl
         3wszfLOJcTomWCd3vmmOE8W3q76AFBKYISYM2HoFAS3us3N08ZdNqjkYjG0RP/JZZrEk
         ABK5RXKpbMvL8CY79rfqTM/cnTLKy1SNIEfVf3sQrJZaz2ETchcyxEzUO0D53Bg4T50z
         8tavnRAncTUUJdbslMJ/T7VCYbl02do5mVtPkLUze8wsREGH9+u8ninuEqcXhdqycF2o
         9mnbNHjb9eewTu8yNcM7jeOGEnqZtM+D1+1EMPXI27Zy4Cbr6LaqCqbCXjfhIcyElMU4
         UQwA==
X-Forwarded-Encrypted: i=1; AL+hErEdbu484CykQpsqhPLBVVsBuJemBjo1aXQzjOZBZX9ni4KhyaEhoO2XbN+kji9MTPw93bShhQ4G4cmCgYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1sYa1zRVzLb3D/NRrV9RzbqtoWGH09rx9VkRiGBPOz9bACdML
	S+pGFfYaZxiBh0Rw1QbEpN0NsPFmY8IqPm3GG9EOVgGHM0naNx2jbKMh9BNQ668LKT6f4i/ZMjA
	Z9nBPaGSs0GiWxZtedMJDwdPmo8JEDAUZfuWi/BUPeNnz1C8wAVi4Ky3bEq7rrpv5rw==
X-Gm-Gg: AZFdTZdYlQRM5c+Bj4xx0mDYwqq1695puKrOT+roWPEULmTNUN2GJ1YkZkv20Y3DvXU
	yTFdSJnoZDAvzDoTyiGexCKoJO5etSCkhkw507AW/k1SPqJGZ5D4LVuvjZIP2kUtEZMIUWRoL0m
	VwXSBEAryMYxHC6ttuLo924MmgnqITru6PqKVWyaMQ1o0eyk4kZXiCfop/BkKUZ39qvoYPWQFdW
	RcvKT0G0l/mczb7pGnJ+e2bsoK2aa9x+GUvrIGzu82FS3Q17k2T/NbcK1MRJGQ/fP2NQIcYthmd
	uPjGFS2Ou43SeS5pNumwEpyFogjsgntUzXzfot9g8mNRNQG2VO08CBvp9I/jc9wsxhzjXK84a4n
	klm2zGpcY4l0HNb0OlXJ1TN1ouRi37U6g1XaW/PUUm0arWqzL41pPGSP/OWOlchpPFklzJw0G0o
	kooheb5gjSGWQ1
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490566485a.11.1797880767733;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490559485a.11.1797880767084;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([2607:fea8:9625:7700:a169:39fb:dc89:866])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm631090785a.32.2026.12.21.11.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:26 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@redhat.com>,
	Dave Chinner <david@fromorbit.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Kalesh Singh <kaleshsingh@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Nico Pache <npache@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/readahead: Honour new_order in page_cache_ra_order()
Date: Mon, 21 Dec 2026 14:19:24 -0500
Message-ID: <20261221191924.2189682-1-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
References: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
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

On 05/05/2025 14:00, Ryan Roberts wrote:
> On 05/05/2025 11:09, Anshuman Khandual wrote:
>> I guess performance wise this will be worse than earlier ?
>
> Maybe, maybe not. If higer order always gave better performance then we
> would always surely use the highest order? Order-0 is a bit easier to
> allocate than order-2. So if the file actually isn't being accessed
> sequentially, allocating order-0 for the cold cache case might actually
> be better over all?

Testing the pread_t100k and unmap_rt128k libmicro benchmarks reveals a
regression of 10-37% on x86_64, across five host types. Both tests
re-access the same region (under 128KB) and never reach a readahead
marker, so the page cache stays in order-0 folios.

pread_t100k, 1 thread, usecs/op (lower is better)
unmap_rt128k, 1 thread, usecs/op (lower is better)
good is the parent commit, bad is this commit

Host                    Subtest       good    bad     delta
----------------------  ------------  ------  ------  ------
AMD EPYC3 Milan-X       pread_t100k   1338    1840    +37.5%
AMD EPYC5 Turin         pread_t100k   1338    1840    +37.5%
Intel Xeon 8351N        pread_t100k   4025    4765    +18.4%
Intel Sapphire Rapids   pread_t100k   3587    4206    +17.3%
AMD EPYC3 Milan-X       unmap_rt128k  5411    6618    +22.3%
Intel 2S Xeon           unmap_rt128k  9632    10622   +10.3%

Note that these are microbenchmarks of a very specific situation, so
they amplify per-op overhead and likely overstate the impact on real
workloads.

Luke Yang
Red Hat
