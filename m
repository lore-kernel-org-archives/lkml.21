Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256198;
	b=0VdcpYy9833HGXDUbi/GZ7Tf5UA2ri4/+6No7LZFywO8IBmg62LRXh5DpfeTJffZDus1
	 Wzuvj6qYeTHTs85v5TO5Y5/khV1mmbf1GH1LZy2P93bkos9tqHoShJLQjbd4IZ9kRoM/S
	 ZmVtp5rtsrxMDdMVEmGp2NYy51PtL1OTOFklkiuIGnxMny99iurnoyK67e+eWzTn9u9vT
	 zb2pu9dKadhgIwE+OV9LkyfcWkRiqlhfRB2U+8htUs3x/cRPsCDLX3DgDRRppZc/mgulw
	 TR4JfY6XR6VRplJCt3/l0+89WGYFalJKkkdTeVwJGe18hXcbZLhmqkc8CFMK70lMyaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
	b=2mVWH+HRRtpdlwywAxJKN6HBW80+90ItszO7s01gxk6NQ17FA1Kqb83w7B0sZZkAhBLl
	 n1sGA6GrgBlMTG09A6mcudTdYlolJSe2T8qcNasm4o7/P3IsaSJyfLouVZxSQ/R+1OOnR
	 hbeY0fxaidjYOVbkmujbZfP03hmYwzQ5HUB0MIQ+GCFSR+nwKY2KaMxdYat7zvGwsV872
	 ICWkNdExXT5QiOZl6I8iJdrkRcjhenzkIJ0x5/zbaqs5sLRjNQSwc3EXySIZ7UFUHMlWY
	 wikGKk7RVzqL39syh+jYmb2+hAmiFnWyVilw875ZDsfeKs6sZA0J8oU6OIiv4LF4VWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDz2t8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89A2606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89A2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDz2t8+
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39ccceacfso276100e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256196; cv=none;
        d=google.com; s=arc-20260327;
        b=Ert+kHP+kdZ8+XJs3X/rCflfdQjs+H1HVYCelPMkzvPStI9JckoYRR1yYf3yVuJywO
         Sdgwz1eFHB7pxnsY63qpRLUW8veyzSTykMroaRCEOK2lkdSAs4i1yQGTsAPtw2X9bPb1
         VCJQ6d2jd/C7BpDoZCI35nGGoKhXta59eT/NXrpPUxf1hnMmWN07QVmApP8fVi8RD8yH
         btxfdsi0+0uhENRB4A1V+TVucjZLjDnOmMU+E04ouTRN5vymeMpGs/ZQCArOQuWWn3dW
         Jt0Q8x27RVTJME04qKXxkG6pmCmi3G72yXns3yJ7y6D3+tgv1EI+8JNuVdYamiRYpwSl
         Q2vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        fh=GBxJSfuLBInDm4DmUMiWd/o5UYZFnFeM9FZuAv87Cng=;
        b=YnGOSN51EvcmtaUtaFGmVpDGtuVg55S+OoGEB+1pjdxyCowk0tant3LlqJfMsC0suT
         +8DtX5YRF9PamtBKEqvCFFv2A7OCdrBg6+XwwlgGctWdX3hcYvrTXXtobDSWWbEWgmvA
         n9g3HeDvON0WeeBoFhWVwF+26EJvcBbHmGBK48VAid8wG5bFSxdv9JeQv9d18CgfhgiL
         nDq2oZl/jGksvZe3hKu4VcgxfSx+cRteXBtqPY9wC+GlT1gnffmYsN+XeOfy3baps0Aq
         ySzGGRHWn9+ogP7lmjCX/JE9cyEpH1lujhNJGhbygIqAPnnE3OTV/PycYVeqAnmj7BzY
         DA+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256196; x=1797860996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        b=uzDz2t8+6kKjoO6a23H6gFxaJnsUHCnJH689i5l4PqOMHZsk5+Xui1AwLXB3q6SQEl
         cUWgeIRNiiF0TgAWy7efLC2gVPxDloUX/xNWjpYE1m/ulueuKR+1X/jRNC9L4QhmxEVP
         MFTbjOaZfxzEg1yC7ji37E96WU1uhywBbfmjldlhT1wW8h66Gd1DZiyDVMmurlNqFDQK
         fTK/oSzo5gINGw/DrMNLWWnh5u4Ba9wcI6ec1pZurPhsuh6TcBduFVyL/4DcQ6prWfHS
         VTKvqNCvgpH8s2IVTS+k5Mmeuc0kWoz2R17Gug/6p8LfIUfksxEOkn4H1jx3RDaWiSh9
         rLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256196; x=1797860996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        b=Z65As+AMgr1/jEjHNL/en+g+u8CqdgbJCJ6F18T+GHSqh5ZmeSJlga5mVMxjosxflB
         Fx2XdYYUFgvmX9McI9HgNanjHkERpmWEh+0Ur2Rzir7S7a/hfJEXKDUg7N4iYNYZBNEB
         D7IF4ipYnG+mQ5Hk8ZAMb+vlaB2dbAa4u83TgxZLBF+3tcCayqmvpKDaMFjDLQgHEwr+
         RIFc9sbucZYks/tx/zcibL0TtcO5hlnNugYFDJqF6wWDW+NefxVDcvGTApN0an2z1JPB
         jRcCcZ9K06twFx+B1t6ElU9ThSFI9f/OmAlIbsq94x9H7LXvVLxzsNuZoJMAXLRSXLuY
         GZuQ==
X-Forwarded-Encrypted: i=1; AL+hErFtRVxo9ZHx3/IOnO5aNn3vuR+7F9brkbLxiShYxNQqLf1OZybIiqkIUy+UuYKjroNvzwYV8SfSD4Gy1Ug=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYC7kmotM9qDTYc9IWI04o9hwaeU/TqJbhyCGarhF+ydRsFd+s
	EIxbJ2nQ63Ox+UsFfV02JbgitK2N8JX3fOZKq8ZhWOH6PewuUKMvyEkWbZoqnsJnJRNXVItHkvh
	WjSUawXYOZapa8gFJKIrufazJMtANio4=
X-Gm-Gg: AZFdTZcp64mpRLV/k43CH1zhQFuhZn6ASOxS8VYu8GBl3ljz9qhYNs7kDHkyA/6CKVW
	Mgr7vuQ29h0CkL1xdhMFca9ZiIe83YYopMeuJ4l2cD8cLaTFU6XqGQX8FQyLEnB751jtHJqzv4E
	JEMKliSv93S9HhZ3SUBkYVsgKT0P6Wvqrgysfq4iF5bfU6XTlToVN3xpQBGlo9CJcv6K4i2v15z
	7F5YcbUzt2GDCwTuOoI6s39Br1pvjEB8B/wmfOBcPpNA7tPC2ffxLJYYGYPD5Cio/FwsIjIwEOh
	9JU65SOhgmpnrIQmujV/UbK5+X+5LER7ykeYWpmrAJJPi+nKnqnn+7T6n9yez4swRcyi/SHGFgJ
	nq9wFOFB/R9dS7ybaGet0OT7/i/8Mym6K1c3FGqnfZdT+uQB/+/Y9BnR72zzV3BwNkMUm4QSLxv
	R4+krr96XwV8TTcJkE0oBrq9nempOouuL0jyD6u/nrF224JeG7lL16h0Yg6/qY8L/t2AWLm37/Y
	Ok/nQLvDRJSxvM7X1zL1Z5LL0aQIRz0Ixdfv7dVRzYLQUAFBK/+PdyCzD7Rpm8d4ku+zFpd23WE
	DktzQ8g1usPmhyer
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2459775e87.6.1797256195856; Mon, 14 Dec 2026
 05:49:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:49:44 +0100
X-Gm-Features: Aa3M54r_vDwXuyjj1ueDzF47e2OLNUrqSi02dhvSCVMzqNa1FGpVYEoHqouSH64
Message-ID: <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
>
> These conversion functions are useful when assigning flags to C structs i=
n
> Rust abstractions:
>
>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>
>   if self.rotational {
>       lim.features =3D Feature::Rotational.into();
>   }
>
>   if self.write_cache {
>       lim.features |=3D Feature::WriteCache;
>   }
>
> Or when providing flags from C to Rust:
>
>   impl<T: Operations> RequestInner<T> {
>       pub fn flags(&self) -> Flags {
>           // SAFETY: By C API contract and type invariant, `cmd_flags` is=
 valid for read.
>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bind=
ings::REQ_OP_BITS) - 1) };
>           Flags::try_from(flags).expect("Request should have valid flags"=
)
>       }
>   }
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks everyone!

    [ Used `?` instead of `unwrap()` in the example. - Miguel ]

By the way, while reviewing this, an LLM pointed out that `all_bits()`
(and thus other methods too) didn't behave as one may expect with
`cfg`s in variants. My first impression would be to expect the macro
to behave as if the line was manually removed from the `enum`.

Cheers,
Miguel
