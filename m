Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294529;
	b=pzKm31k7sIhpyaauC1Ac2XP10W4ejLdsDzE8PobdpFft9FHZtLMdAm47FkydHzUc0oI7
	 PGn77GCOdo9vTWp2sG8BpXAZKMbl48e5sm+runKESKlSnRHM2eUTyIFh8rFJGliogRwt6
	 OQEnqLJADyNJwLm7cF4ifFoVl3wsM2G6d8f34Bfvi6+Hkg//uuu/PyPfgHn3bGyjobtIP
	 rN0FhdzBgo4JbGFq7t9ihc0xJCWxzH6SQP+6ssrm4ho9X9qUF4dQWo/88EnrZ5DzoV4RE
	 NRGswunoW9BAuutpt3+IG10SJ0sGbVcQlt7p5bMGp3DgKEW5XGoJbE6rEz8aLJGUmWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
	b=ut98ztSxE50m9lXWoGJziFinQ4TBhy2SQMyT88bBsabRg1J5bzIORrkJuOcikUbG4UDM
	 JqKnKE3M1Xsur9sNMsN3sCJUMLfn4HnrrDOeE0U/q3QLxhQdYiqCbw3L1HGxWNMpgWsrU
	 OihIFyEHx52oyYTVViDRUWFPXGgozTCzqidj0v0f17AD7L46rbz6uKbGJXnN221JQqiq/
	 1PuhU6IVfv4ulvo2qztUf9XNqwLKFDxlrPNyiF4Sh60f9wusmP133/NAc35YRoXqki/tv
	 lXe8TQxDtM4+ubGBhMOvtpN9lbEze7EAHrop8WEXIj+7R/uLgn1M2Vct0fsdwHbzKWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XtfNkw6F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01565606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01565606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XtfNkw6F
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so130630085e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294527; cv=none;
        d=google.com; s=arc-20260327;
        b=bVTpMCB3luMxKX4E0xx4NaeID8DUqSVzRoks2L5wqQ07RVUElwyv0Tlui2pWdrgpJN
         E1rl19SqUzWs8LVzCxa3vETjk364VEmEVhe0GqM76cNSAtdrRSwzfZZO/zvjSrMzKSHN
         ACr165V0P58veghfxcjGSRxuehqRa3o+0C19UrF4ixZuk4CHEg/gyP30y5SWlbyslixv
         fe16AgXw8G81vW6OvEhyJobt8IMOzx1DS+WHmJI8NbolYZIGWdDR7X22i81iJVsJI1yt
         CVP/foEeVVZk0SjPhiyaNCMm60Z5xQ8Zk+dEDS0nMQdEkDz2S1WoWczo7f76izuOSPBE
         qVGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        fh=ajhkTwoMnJFpOuuTUXm2gZoW0A+rZcerzLf1q9w46Bk=;
        b=FyGw+nN1+5bg5GlVYXwssmfFCZE3Sx8h43vp0VOV/FWj/pWiLPh1pqXekVEnQFYR+p
         TsO+fug5ZzI2MUPaqOXFpfSHOY8aospwZGCYTRoGOqc45nfmZlAL8wArYmO2ZcefUatc
         NsJ7fspfy88Bmlo+hmKDGuCDk5BkDCjjWrrT+yvibQG4yeJR+H4P4nLveecENnF6kRwD
         2/2qdecptPOI602rpjQuP+aKJxGpHByAXnbFFhraHxg2jGbpZkwMivqTuy52/U34E11t
         9UsqvJd8Ku9H6gR2GUtFwO0S0wwEjtzr6WatpxaiRDTK1+cmGC6RrAfA+0oTXAbreBNH
         rIBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294527; x=1796899327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        b=XtfNkw6Fi9fhqnwptg8I2vygxtmw0IZFxjCbLL1G6KG4S0CNhmOzFhMxnRgebHedHF
         k7pDJYM4BgYb9fZ/vlPiN2tLQYL5IR7FZsw7zzUB/RhPJi33L8K91vbrRjdNgWlO33ls
         SHlTERpvEPZTm5oDJJMgPzsAAN98sPRKiqZbJmIBj7MXiFXfCPSBF8+S1lZwK8FmM3zB
         ERtYdfhT6/k2hIaGv6nMzCCDyrTlrVJSF/5HXshH6LSPDQ1V8AhM7QsUwqUrFbqVTn8k
         G5ua3PNZTbB3M8O2BP5t6MFP4nW8GtKN5jJHLReK6u/TBc5lvS7TtC4fnMC/kWJi6/y4
         seyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294527; x=1796899327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
        b=NyqQo5M8bSgTNPnqfCXy/dM5TkoTB6MpAxvrQviBBaEpb8tTm/Jb7ZLHNiKX6bXVVO
         kXQIHphN4fGFJdFIPjJnBL5YKVeTG0O36NzABsW/a9OVTsRo8WBFwFt3x+nHVjX1dlhk
         88R+UWVkHnZaJxzk9H//3N+LLOag47JKAYeYl7BWT1kKx7ChHA1aqqr4Hd2eaxAIjVNL
         9kbgP8HyCBHKsoMn7pah6VXoIBgVeoRI2S+eS0qbrNOxj1n0gYoNw3w98MTlGukDcSpT
         VdfnSGXo/2S7TZvNyZvCXmgjildRGNxLXloVFp3/ar0UJGfrAUlA9LuCmaJxCi0mK+fQ
         Yk0A==
X-Forwarded-Encrypted: i=1; AL+hErGLXBrR0NnhA6DDHL9X1Fp6E7V4qFQUkBNiVrc6CWuVNK9f2URDAK9Xc9rbJLsiqP1XXndKVd1v451Ek5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gYXVSRleqTfx9n5M98RD5jJQNnkY86QpMAhwCRGoLE41v/ty8
	owJTIMzF06A6u6gswGAMFdja/XOVrf5AalQHhkze/DwMQV0gXQUdaWxksHrVmAL9ztLfMC4Flkj
	Ru0WYky77ZExfBRzrprbSobTTyrbxJxB/BGH6ZuJE
X-Gm-Gg: AZFdTZdtRM9RLTxqh7rOHSEmWjsDWRPTBT9st5pO89URYp/44GSWjIcTQSa92pZQh2Z
	hxQtQXcTMAojD6VbCpZ6Wch+mP/bfHyZRBk7vILsDlwiITB4oGgIfdNqXDn2p7mPssHAciHkJsO
	A7iqctv9H5uELBLlw4k/1iQ+l5njw8+cnpqec/bgllduOdvN/xLogcPhXhQL8G8xoIYJiK3EYpr
	0pkLX2tay3vJzGVok+0fr4sGWEjrZhWUkd0adpfmnNknDZMgWY631fnkwanp1WxyciZIYtcEXRX
	j2csbiHLKtUEZMwPTxUvUjrTEdh/kGN+gOaXiqBVJtxRvP/Tv5UIbbWHJyP3WtxNt4QcVgRLypN
	AgoIyZ2eb82PgBwAVNIEw6PPTaed2+xc/vzYRrTD2aKGcfnGvUT6ywIOAxhPjVLWTghaej3gJeT
	dmUna9F7OXdzV9
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bb8881c741mr1009602525e9.6.1796294526977; Thu, 03 Dec 2026
 02:42:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-3-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-3-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:53 +0100
X-Gm-Features: Aa3M54raIfxqcCS0A-9Zle7-O2J5Hq-FaaA0Z5yZlGKHZVq6Rcwvcq6Fp7aXd7o
Message-ID: <CAH5fLgiTEonvwcAw_jb6X1CaHPJz4E9w8zdD5NOVt1br8P7rAg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/tyr: use pin-init self-referential support
To: Danilo Krummrich <dakr@kernel.org>
Cc: daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch, 
	lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org, 
	bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Now that pin-init supports self-referential structs, Arc is no longer
> needed just to share resources whose lifetimes are bounded by their
> owners.
>
> Use pin-init's self-referential support to share the MMIO mapping, MMU
> and firmware VM through borrows instead of Arc, avoiding their separate
> allocations and reference counts.
>
> Hide the invariant resource lifetime shared by the VM and its sections
> behind an existential lifetime that outlives 'mmu, so Firmware only needs
> a single lifetime parameter.
>
> Cc: Gary Guo <gary@garyguo.net>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
