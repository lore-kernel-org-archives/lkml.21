Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266982;
	b=qpJlaPnE3HbGysrCawXQgqCzLYZ9umBnS7D3+0s19mwhT1CzShhzUligoBOM/d2i0SP5
	 733WDmoRBAqJt9YrRU+mYcIn0mSbU8dL1NsFYABlpEwKwwelgPR8WD4SlgVVvKAHW3VZ3
	 Xf/fnx2Rq1d6lrmw2QxE/5810eCwb7l49GqKdgYAg78UH2ZKwDpWeNQ9U9wv7aWG3xdm/
	 lC8zqkjRdfvnc+J2RJrsHyCpt0U3rHKZIuaVE35CXuRQSvGrOmX+yWoc35yZvOcZWEatK
	 JeXYYLx3pTUM0NFuJPtl4czj/ZD/Sj/swdW3HvWuS1iRkrpJWbROLeebe+Yh7UZgsmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
	b=MQIqJgRUpsLe1km23SQQD11UINj04GaouK3XEN031tlRNiiaXQ4JOdAf546ef0jtNjnj
	 stqZHEH4RE9lYKjHca3qS+6iLjfbJBqeepD12MMroRzCKhENSo3L1dl1ztiKtVN+UEKzm
	 9uxmoThHrtXzLcK7YMKLVCiUa9a1o/5ubQ2SARzc8SMjV0MZGxkzhf3m4ImycBWwAjewh
	 Aa6GLm/WOzT4BFfcwAgJyDnIHoG+wNioR8zZGnyPDx+9NuRqeMAOgHZjNqzDb1AoFBhTm
	 y/PGjpT+iA1kMKSVXpRBugkWiQmhH7BHL8D5rx32MB0QAK8Bed8teZ6VevT2RHsUqtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RiJjTZkN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D1D606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D1D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RiJjTZkN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30683195e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266978; cv=none;
        d=google.com; s=arc-20260327;
        b=r2cJl3LTHl9UOAyKD5skrvtjVfwL8PQwYrxI6S/XrSBIlePUpyDke+rQ+1an+y8IRa
         XDyMiRcx39HSw6gHcJQlcq+IZsZe3i3wP7hsC9kmrsMcB+nzebJc5ZHElsYO2Xca62JD
         CAJnvcl66ccKzg6FUF6Es/fNa9VHGpM68KRfz9par0umoSZ7+Zr8W1gKek/oquFXtWF3
         GMRYANwDPTklx3mMJHkROPLYXHTHEXlyanywTUXHax89MzeKhrFrgG6SyuWuPHz8t2ft
         su2X17DBAaX8i6pOiNgtdhdTNec4z4J2NlDsB6G101e1HlEzd31q/GPzV1D2xvwQRAGU
         KbnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        fh=UrPxgv0NTndvazhvo+TUWG8kztLMI8cCi6DYUMtadnY=;
        b=qWLB8wcGo/Cu2BalGyTVO5LXzfsooZJbi4w4EfgaeH549hauEei2X+vA+ndqSwoi/5
         E/1IzzFqsrAG5IWaf0zulVwjEPYSvizlxE6+phwBKlVZVhv2ZnvFnjEbs6JI76CIaJXR
         +sa5p1HeUDgZ48LZcQR3czxqCNXUqsX1r6qhFmDpMOYj7MSoX9x+7gJcEOQ/wVnyNd5h
         yn4C/+6oB9W4MQIc5/3Dd892y4ORvQDNObPrnVoEpmyL121xgvqgEE5bXd7T4Do3uwPE
         SCto3CVFHOr8AyjqRx1dhSMQPOr3qbYxnn0wK33SIOyIVFzyrtuIky4gn5qXJojFs1OJ
         1eHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266978; x=1797871778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=RiJjTZkNH4cMnOdbgMyqA6abLIcPRx7gv76iOlAwhAeeH3G4fJtAz+4RTzDDMymexW
         u7Wsfsg11p42ogpH1d3uLRRHc7lKh9+mAlF3eWN/pC5AR00yYNsz6xvOtAvMV5HafrI+
         G/sYtOfVgDc8Q4oP687WUg7IOjw3ZtQ0zP6DScN6sGYQLzU3rgdnz/MUEN/ydfVA8ebV
         0XCxl/8VY8UKv+Yn/5GN3WZGXOqby3R/hydQd4GuxfNCAurXcqmnqy597yFEJj/Uo+ax
         e7aWpijsZcve9iaoEmrcYP8H5HH6HQVF+Hfe4j75OXcRAK/30WsbIxm7356Ce4Lvde7s
         e42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266978; x=1797871778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=pVmiim7GFzpyfAf9Gjvp1NhMzo8bUL36BsCRFHcE1v5w89TLHIt0Hou5a82QLjddcA
         sV9m+ocYzqGDwA58jtbehb40gkpxjEOVLizm95DJgg4V3VdTnAWhqlA44gMjqTWiwCUG
         /etiWT/RnxuqOKoWf/TP6CdFrLdjrWeRTpqgbndh7NIeZlhoBPQAe66/1vJqSMPkUf8U
         88AuBA4d6DRrnhf5iJa7P3g1JVFWo0WBGqONt3X99k3b8AG76B/BptOZeZIz1cHZWxh9
         C5EBoFQ5qATOMJIwUtM/X2swke01i92UkjCWu2AZ/olSCyEYlMAmvD4YKui7zboIEYfZ
         5LXg==
X-Forwarded-Encrypted: i=1; AL+hErE+tVevaFZUPuO6UxwrhApA3Gp1DNy/VTSPFJTOUEB4MoHqtUdxjvvf4eSmUon+Dkn4+vv0onKF93D44gE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S7VdV5hyGNPaLjN1UVkE4eQqDcuTVv9poyVp/HHo7RBvsVEko
	O9zBQNKCpf4fk/uLZfc6cIhvPgo2Vm5JvkJonct6bkggpfPtJku5XXuNfElr1vIEN+kIZkgOOyE
	+oD8PaY9mfALwxHgXl82h7x7XW1i8+7K6B39y8XPp
X-Gm-Gg: AZFdTZcRTtbRlxo8a4ucO6WZ4uX2ke5wrbsC0n2H9O8WdxnZ1HDdEh6FIJf8L/TI0VI
	ed2KlfxdquPHHcmiLiaU6tCQWANeJOiN+tMH2UN+XIokyVObsqXxOY/Sh6cLhkP9vQNei3a8DIP
	DkWrYu2hvn7+fu7mih/i6qftTJhXXO9s8Wsvo+WG5QXIr+2NdlukPsIolvF54U5T7/QQmtqvJ2K
	nJjPpWE6bGGmetQT2/Q9Enwh7GzN/RILonzf0yaZCZvfVW28XBohCMcx6sR8Y2qiQXZBDJzxNke
	g5a6xRw7BkZKLdbAqXg7VlErVAx5vp3Hxb2pB4QZLoikDJi4j8Z4H6Wcp9lzjyaBW6TeZ5d+Klj
	4HYdBjsf6TvHuJVX25k+PAMhy8tDr7lWUPdOGBAADH8FsiefNC7uaKLRiEE0UZzrUaK3sVNFIfl
	uR3VJ9badpHuLdiDESk8nMqBILAi0iqSc9PnY=
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bc36816e4amr134470265e9.1.1797266977298; Mon, 14 Dec 2026
 08:49:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org> <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
In-Reply-To: <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 17:49:24 +0100
X-Gm-Features: Aa3M54ol95TRAldS8qlAEgigigf7MrLjWLegGhCKpJsgIXN6hTPxiOfzNv2xLAA
Message-ID: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Mark Rutland <mark.rutland@arm.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Lyude Paul <lyude@redhat.com>, Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atom=
ic
> memory operations. This is the concurrent-safe counterpart of
> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> `memcpy()`). Because of the atomicity at byte level, when the copy races
> with another concurrent atomic access (or when a normal read races with a=
n
> atomic read), or with an external access (from DMA or userspace), the
> behavior of this function is defined: the memory is copied at (at least)
> byte granularity.
>
> The helper is the building block for higher-level copy operations that ne=
ed
> to remain defined under racing accesses, such as the `SysMem` I/O backend=
,
> which copies to and from memory that may be shared with hardware or user
> space.
>
> The implementation forwards to the kernel's `memcpy()`, which is
> implemented in a way that byte-wise atomic memory load/store instructions
> are used.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> index 6d27898add42..d25627fa6557 100644
> --- a/rust/kernel/sync/atomic.rs
> +++ b/rust/kernel/sync/atomic.rs
> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: order=
ing::Ordering>(
>      // per LKMM.
>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>  }
> +
> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operatio=
ns.
> +///
> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverl=
apping()` (the equivalent
> +/// of standard C's `memcpy()`). Because of the atomicity at byte level,=
 when racing with another
> +/// concurrent atomic access (or when a normal read races with an atomic=
 read), or with an external
> +/// access (from DMA or userspace), the behavior of this function is def=
ined: the memory is copied
> +/// at (at least) byte granularity.
> +///
> +/// Implementation note: this is currently implemented by the kernel's `=
memcpy()`, which is
> +/// implemented in a way such that byte-wise atomic memory load/store in=
structions are used.
> +///
> +/// # Safety
> +///
> +/// Callers must ensure that:
> +///
> +/// - `src` is valid for atomic reads for `len` bytes for the duration o=
f the call.
> +/// - `dst` is valid for atomic writes for `len` bytes for the duration =
of the call.
> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do no=
t overlap.
> +#[inline]
> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> +    // SAFETY: By the safety requirements of this function, the followin=
g operation will not:
> +    //  - Trap.
> +    //  - Invalidate any reference invariants.
> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` =
is a byte-wise atomic
> +    //    operation and all operations by the Rust AM to the involved me=
mory areas use byte-wise
> +    //    atomic semantics.
> +    //  - Copy between overlapping regions, which `memcpy()` does not su=
pport.
> +    unsafe {
> +        bindings::memcpy(
> +            dst.cast::<kernel::ffi::c_void>(),
> +            src.cast::<kernel::ffi::c_void>(),
> +            len,
> +        )
> +    };

It was previously believed that bindings::memcpy is not treated
specially by LLVM, but it looks like that isn't the case (or if it
used to be, I don't think it is anymore). Should we ask Rust about
using the unstable volatile memcpy intrinsic instead?

Alice
