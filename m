Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796135354;
	b=25cw53sp6vz1K1wwZBRnpuF61ILuyxz0/REdgJgzQa+uT9iV+JY+6JcHPPY3Libws+rS
	 WkRH5btSOAM1XlJPnFsFn7FUdMmR8DKFdVGnK1lnEMkqe26wqfN9T0Qe4G8AY0p0WsAIu
	 Ai9Apkif7dj5KHHuBZGUWP3hqyNnGRHDM5kMoWNk6RzU6zLO/xgmUOWXOCE7awYZwmqlO
	 XcPAUK4NqXuKPCe6PIVYtVYkPp9ruWdXqjRIXc/Icfc35JnlV9hwm1/zyieWHsFz5itN2
	 RNXxXZL5eSZBpCb9X/aoYEhBorj66vtc04jpl3HshKMU6GDX2IXYX7rPI0PBPV5BoqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
	b=CXv4zFLvjZPqm44KasDnnIqxEsej26I6Nn+fBMg8Ilzb24w4BsoxzXVJfIBsQ1fnRW0V
	 yuFv5A/CYbt3V5beNIDIp1STfRH4Uwl8ObvcHfWcDs9jLD1AycyW9TlJPMc4dJOz6l3hp
	 s3ss6o170C1jI2zv2V/aD9Es3nbTRlDx9QMQ9JPHSqF9K1ZqqQZ1VVxxNO/cm3cPQuuFZ
	 NwKyQ2YXZq7bBaKrfcXU4Ltv6ePeAi/Dp0kyNBPbHba04smGCjEaXHADBaBfAkLGtNRBQ
	 tyzb6orN6TRji7RvT3hc1aVwbYlqPUWMS/Kq/5oDjiTUaJeargsd/pDUu+P/vr+YYUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNV1gtOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB19606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB19606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hNV1gtOo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7229687f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:29:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796135350; cv=none;
        d=google.com; s=arc-20260327;
        b=Vy1yh8XLlzRN08P0ZOo5s/b299gJhOqMkNvxku84/oFmLQkYyK+JdglRYc/v/njyd1
         kCycGdQRUGwgWdjCvw5e/8JFwfXq9iNiO92FI3t2mb8sx6c0k4tnEcjBR+P9Ozde3tZM
         G461IVggV22z9k/6EgeBfAsSVONwvrHSKXHh/qCoz21grneUl04HuwasxoNp3I/9GKNU
         muxw4n2qiL818bkz2bui1EhdQTNdoeLqY8C2IeBXRA1quh9nrWSkUP2istKhSelYbMdY
         tFamk/Wm3TDoR1IzkJUeLT7afzAFVRH4mhhBRLG55gkNOT6di94vaDS/kZgn0nSHswSW
         J8EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        fh=FD9UCXA+tnjU/7VxH1Iwe3IqFGobKPVtZbS1O2owSLY=;
        b=Su92UOx2I1SAtucFZ3pMv/4Eb/mh6lbloEuS0qHvdrfp2CKH7Rdzg8lxsZIiWJISWP
         HVwZolzKt9r2NDNkx/MZKa6hHMuqpd/ZtAbVNCld8eY6C/s391NORT59KxjF//qVaqO4
         bNSyOhp29JtKG1YMrzTHdhab1aX7FEI1asW60oZfxbFsNdHZKel/7+Gh8Oaa9ugvBGfD
         t3vLWMsB13EQ3tHZY1krojLdHDV9sEYcfnzu6wuPKHIUeNLTlcEoOdpr5hIBMptxEq1R
         F4E9rMTh/m1MJfjoEOksT/9ACivpP9lCRBlXGHZ8PvZrZ3h0INV81w+4JTX6hLMoa835
         bAUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796135350; x=1796740150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        b=hNV1gtOoA/fj7/fzNlerXe0HYzEpHVNBDsRCQliRmSu7pgG/sq38BbejQ0LVQO+5/G
         IAYbaF6OA+qVFacGz5RLzaL+Lb2AbqpqqOL/9k6qdIy63S8lOpjN9sN9+PvvnPJ2Mfhq
         4k3ImlI83DR4ixN69eX5aPB7GcuIOzUSO7tWz+lVVYkMggmzE4MODqZSnaFqXFJTNNVo
         o3njZEZs4s4WuyBVV8LmONW+GUrHgyNSQpzXy/PEjJHBqv6MXla1GkhlWh1IhkCjcL+T
         CtH1jAz202Lh3mDMcD/9E79IUrDfydSf8Y5OpSqayB6D0aEL26puOif4pN43QrKhsbbl
         a8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135350; x=1796740150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gKT/3ggy0WBHjuXGUW0fGihv1bIyS8gm3k+0En8Jag=;
        b=1ihb6XoQejp/4jYEngGYybkJKlsRbMeP8y/0xOhMJMKabd3BVAnWqc5VGWod9tEpaZ
         tEbVWZ3xr02lqIZtkUVbHtlmmBzIKnDSf/TWfx9ro3Db6opwpNL1BvobGtA7q9mUzOPj
         Y1vtWa8rsFBPKyZidRD60XX95T8Y0qnciQBB6Gxx1nnBKmsF64vklrWjiwpx/OtSC/Ax
         00nj26ZTATtIoizp583oRb3ir/5fg9H9fXK1bk2T1qJXuvRDcg2ceJSDL3xCkTskVpnA
         YmNtBq7HNy5AofHApmYE/yYsjXwC41TBcrcze5W1iJ4cqeQ4TunRAyguXuXYg2N1DaEx
         rJDg==
X-Forwarded-Encrypted: i=1; AL+hErGuFR3zcjPALIyUCfwv2FL1k5dClIvfrNldUrGjxuS81YT4prduNEbWsp6AVq+lIENwO1iZlOjzR4kwpeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z55dW1eEnPgWEoUjM+Hf9DyXmTjdvvJBhJNmDLR3KCD3FezWY
	0WxazylHOcA+U85dMZCFZYUov+cQdCB/m4IGd5U7Khf6LP4oVAQhgoo/O71Zg+jbPGFmRRmB9za
	ejrtB/f0U50vjTl56DPQ10mWMDFwWSO9BEkuvTCOa
X-Gm-Gg: AZFdTZfwsV0uplMWGCwfV6lgLnenyAKaEgAo1JcnXBO4YGrQdt3HwE95pn8yU8DSHmM
	b8T0AqG85B9dSYhpjLqFmrEOyHDGbGjbV8xteCl7VxzLzdYMDXLaCDT2FkZALqw9MzqUi8IWfLA
	a7c8pf7qN/t/0eS8PfGJ2kX9A/e6/8j1aVmFEmI7ZMOvqHB/n9H6C/D3qugBEj6P3OQrc03H9Cw
	x0eTcj0m2pGay/qFfi0h/LW9pnbBRmKKrqahP9IOHLcfVteNH5hUxNotsKU3yTN+sSfbMdyAUMc
	WrSbQavFPCMZiKvPuNNiIojlA39SZE9L0O1qeTKe1gPn80dpP0OdTeJtKNQPmkCTJ5sP0pcgHsn
	CexpnGWuq0ldVWl9wT3rc5F60Mr0MbVEh4lk/ggg/eFMB7vqPII7YJ00M1eX1jjNFHni7jx1n3y
	aaT+iJRWcvYP3Ssw==
X-Received: by 2002:a05:6000:29c6:b0:4a6:56b1:cfc9 with SMTP id
 ffacd0b85a97d-4abb41f4e0cmr54543626f8f.22.1796135349470; Tue, 01 Dec 2026
 06:29:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022204924.230453-1-enselic@gmail.com>
In-Reply-To: <20261022204924.230453-1-enselic@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 1 Dec 2026 15:28:55 +0100
X-Gm-Features: Aa3M54pmn-CsAFWUO0bKsrqhEopd9SqevkYY7Qi3ATY0FsNNjtx3mGDdLIdBv7E
Message-ID: <CAH5fLgg9m-H3mc94Sh-X=jdJgkWLij9wtTPuQf-Cv9_a5=ut-g@mail.gmail.com>
Subject: Re: [PATCH] rust: list: Improve `List::remove()` SAFETY comments (and
 remove TODO)
To: Martin Nordholts <enselic@gmail.com>
Cc: rust-for-linux@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nikolai Grlica <nikolai@nikolaigrlica.dev>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 22, 2026 at 10:51=E2=80=AFPM Martin Nordholts <enselic@gmail.co=
m> wrote:
>
> See the comments themselves for more details.
>
> Signed-off-by: Martin Nordholts <enselic@gmail.com>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/351
> ---
>  rust/kernel/list.rs | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/rust/kernel/list.rs b/rust/kernel/list.rs
> index 0f367264ee2e..24f2896feff2 100644
> --- a/rust/kernel/list.rs
> +++ b/rust/kernel/list.rs
> @@ -599,11 +599,12 @@ pub fn pop_front(&mut self) -> Option<ListArc<T, ID=
>> {
>      ///
>      /// `item` must not be in a different linked list (with the same id)=
.
>      pub unsafe fn remove(&mut self, item: &T) -> Option<ListArc<T, ID>> =
{
> -        // SAFETY: TODO.
> +        // SAFETY: The user provided a reference, and references are nev=
er dangling. Additionally,
> +        // our pointer will not outlive the lifetime of the reference.
>          let mut item =3D unsafe { ListLinks::fields(T::view_links(item))=
 };

I don't love the wording "Additionally, our pointer will not outlive
the lifetime of the reference." How about:

SAFETY The user provided a reference, so `item` is valid for the
duration of this call to remove().

> -        // SAFETY: The user provided a reference, and reference are neve=
r dangling.
> +        // SAFETY: The raw pointer is valid because we just derived it f=
rom a reference.
>          //
> -        // As for why this is not a data race, there are two cases:
> +        // As for why deferencing is not a data race, there are two case=
s:

typo: dereferencing

> @@ -628,6 +629,7 @@ pub unsafe fn remove(&mut self, item: &T) -> Option<L=
istArc<T, ID>> {
>
>              // SAFETY: We just checked that `item` is in a list, so the =
caller guarantees that it
>              // is in this list. The pointers are in the right order.
> +            // Mutating `&T` is ok, links are behind `UnsafeCell` (in `O=
paque` in `ListLinks`).
>              Some(unsafe { self.remove_internal_inner(item, next, prev) }=
)

This argues about mutations of `links`, but remove_internal_inner()
lists no such safety requirement in its docs, so this should not be
mentioned here.

Alice
