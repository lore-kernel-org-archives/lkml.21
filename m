Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797155243;
	b=QS6KTZ4rvJdj2+JSLswNzAM5LfMd7EwadVyLoiYkz1rt8gRAxFj6VMV2+DLTqoO2Qd0+
	 nIUu35wNsiXah82+uHOiCL3Ehlv7sRUy+dTg4yok+1hMJF1+PP/uuISnwfKmzlLduYmxb
	 6rMtJh+c/rvgFCz/gZJwMbAswjZ/yj+5gO4aSYeoY0OTNiIQD5HZaGWuzKEpAmV54jZje
	 o7lImjJHrmeE5oV0qhowma1LVA25RswaNBiY1tdA/Ew8QdgKFkUc0uSuNJzaQh9lFpd0E
	 uQV87wTQDzsaPkgNiw3LKhUHyS/OB3cq8tDrUv5q6rDcXPZCyKVPBBWiUje3yPVGsVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
	b=Cdz3drB2csxa23IaePy1PF62o/via7PRPClLAwh9vc/Vhf+r7tlmcyE+k3CmhQ1TL1Ry
	 yf082oIycULEVnmSANWrAeHs83/36tbKmr6peBUSZuGpR3X16pXq+loNn3RMkLW9KV4Ya
	 4DnDyEM823bK5ZCU+0p5kmFpif6NQ2OvepHt0ENY7mMO6rke+HkmFBm3SXMSNbWFWHDz9
	 qftU6WRmGIDOkA7njTxa5Oya2bERNJt0Q5mjrhnAezaxH7AANFZEzs1g3rTzqkcqvJlKS
	 QDnuyfDgzZvBrrjvXiTCTXiaFY56zMXSWq7bRyKF9gdZFg7OpLu/Wzw5CLokmAEC0CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZMmMVz0D;
	arc=fail smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E509606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E509606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZMmMVz0D
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1151891f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797155241; cv=none;
        d=google.com; s=arc-20260327;
        b=kkeMg17uE9eWsd2Tm6Dd75Wjm6d3WwWQKocOZ1LyInl6eXxfpCsCmGv94nm7uv68Ft
         AMIDQuAEelIUg3jPX+zLWqnEBprU1ITE3X12IahfCkj0CcEU//7swo3BytSLMxbQIs/6
         YIF5psTUmQ5fFYytIJYKO3VqwFKQH3FtAcgNLwzR+WM8S7VTQkzEE6tsb+quPObeW892
         KnaIMiefDN8pgKqnlQdRwloCqIKZexI6bvi9KeLnVq+owzAynoDhZnkYfgcqGndhiYZg
         6M6yUv/1PsD8wO3wkdX6E+J2XUsUjP1hSFkArRMH9rlBMu7mI7f2AQdz5vtukDqG/x00
         fbTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        fh=vw1rJ6Ks1cPeOLwUQ9es+sEcCuRtvkYvrEUjWRbR0oA=;
        b=YARFQWf9+kpW0Pti9PArkBrrGBGUxQF3lw2b4ADY0i+PQA3NDiNWoQFAMSPxFRDLcP
         udG5+IrAiGwiXaeE0wrdTRPLW8v8F6xE8sON/KcypZUkPBg5b77fqwl3cXT7gVViAqKV
         8EqsWkaFqPqVWVbB/gmRMgG0gvmDO8rjxlxOe1VqP9OFWvEDh1cTP2dTvYwlrmBxRjry
         5v2NWMnyM5iwOtGWPphXT4s6obZ7311bQpzbaw18HzZ+lN7IDK5zakJDjVN6t3igHclw
         jG/g17qVsQwPlC1BS6mFQkxaLgywdIi6ssOiwuZpjZpwG5qomae7Cr9MW7K195KAuuBb
         COHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797155241; x=1797760041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=ZMmMVz0DIDVSICa0ZsOQJfsCcSYg88kJlAGCiFr0olbe3xL5mMx1JA78UWWB0+nJZS
         CfXAG4NdR+PA0LVrRoHWBL5Gi08+vRQcHbNZ1K7xE3b7YwBCqTBsVMoIZSIxOFfGza4v
         HJ293CP8O9qxCwWJAPX2wKCoMXsmJ596G5GK5M+csVIfBBslYtQLrnHpPH3xdRoyi+8t
         8lT5cvoqtBs/hvnnuNvIgIPEx+eMiK4RtTiHzEK3UHKXMkgLgrfuIF8EA+EZ2zbHx9u7
         +dZ2KNhN+T0YYYTzhVNRPzz2gCwYe6voI6CCFCXZk+LES7oUgN+k4ybeqIvXvQArMgia
         Xe5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155241; x=1797760041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cHxa35iZ51XM/5DP7zIGnvOpZOANvuWmE57y9DemLo=;
        b=S4bFiBoXqJmaN+a3GTX9MBIBjMsuQLlcr0T3fCG+jXdwvAMs6Tj8Fom7pXKiJerZQD
         o7b2CE0wYjCmqBVEbLpOHDnpSnhhoR08EI+zLIAlHbJwIMMLzkxtV1hIf2EnPKR5vljE
         UrFu91/4YIqVMOIzNvLLjZW4CqcOwKxG4RcleqcS31k4M4wZNR5c/Bjdw2f3RWDnYIcj
         gBTYAvLAJ1qyCVt3sBOoBCf2BcGY91aVnlpSlMbAn/CMzeEi2LiQHa4l3JZOJSnB34oR
         o4aYS7kkOyLGpP1w7aaY8s6IhJhwdcPS8XR8nf4guJkNZLvQhEvhqR5SFzqpsvs9dBJv
         4K2g==
X-Forwarded-Encrypted: i=1; AL+hErFAXfxxOMzcZ7ulpMY5cq3UC+xi3V/z4rKaAfx8I9q2ICVqxb2c2F0fEVEZTY7hb0lyR6ZhNbkb4/SxxVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2eMNYY5JNp6fPoeJUOvfXR0SMVtq+a4yAim9bzcyLFnMHQytW
	QtbO1ly/zMiSbzog/etfGyqm81jwfKE0Unwo6SbUvMN49RRRRSFIXU5OkLQqsM/Hxr+pqDG2TEO
	xU5kzzElZLuAOpQVqYa4XY/0r9OR7CSMkOKX3Gp+K
X-Gm-Gg: AZFdTZe/pfPXYMq0+vZNvGW3h7MxGlU0xDg70kWVsVJflwFJTCHjZK/vpjY5aYz7sbb
	eqfLYbn5HaInIZqcv6NUievec/IiWjGXUNxm6KuM4sQL4VE6t1JkBufOaQFY0qHXWhS2JrPUJZc
	FkKhURPrTKFNK7YSdamxSwvrU2XCPnV5A8Z425A1zQjdTI4JrjLdi58wyY+JLJX01cHK7TUR26G
	NuxwfOEMh6Amzrm6Bb1RzmMKsRtnmzEHbsK+npx2pBA2QqrL2odHfI07UuVSnvz8+J+rpCXk3KL
	bdPcmWuFVIgJzJmMm/cuVW5MT76PtT5CGWM3wH5dDZSpfjmYm8fBUcoEEYtH7Ct6V+21S8eF45x
	Zzep6eVuRE9FXn6GhRcQ/7Tx4QKrYrQ4rMWSIQX+suKi4BiH1DvWc1qfTAHjlnSBks0lsjAnnzn
	W4D3hTkGMwg3tP2d1krBOzgYB5qRGhwAwiyQ==
X-Received: by 2002:adf:e19a:0:b0:4a6:d298:832e with SMTP id
 ffacd0b85a97d-4e4e5e271demr6609836f8f.45.1797155240490; Sun, 13 Dec 2026
 01:47:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-binder-memcg-v1-0-d659b8ae088b@google.com> <2026121206-helmet-uncrushed-fb78@gregkh>
In-Reply-To: <2026121206-helmet-uncrushed-fb78@gregkh>
From: Alice Ryhl <aliceryhl@google.com>
Date: Sun, 13 Dec 2026 10:47:07 +0100
X-Gm-Features: Aa3M54oiUMAIw0RPwbXZVWYqempElWD-1u9ePZDt2iBhJNZph_XDN6icIj37Z1w
Message-ID: <CAH5fLgiMVGJriauvK_M+4eG4MSCcgETx6iAutabhECxt2mvqMw@mail.gmail.com>
Subject: Re: [PATCH 0/2] rust_binder: charge allocated pages to memcg
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "T.J. Mercier" <tjmercier@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Oct 16, 2026 at 01:30:15PM +0000, Alice Ryhl wrote:
> > Pages allocated by the Rust Binder driver and mapped into a process's
> > VMA are currently not accounted to any memory cgroup. Add
> > `Page::alloc_page_memcg()` (using `put_page()` on drop so folios are
> > uncharged when freed), and use it to charge newly allocated binder page=
s
> > to the target process's `mm_struct`.
> >
> > Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> > ---
> > Alice Ryhl (2):
> >       rust: page: add Page::alloc_page_memcg()
> >       rust_binder: charge allocated pages to memcg
>
> What's the status of this, can I take it through the char-misc tree, or
> does it go through some other way?

Hmm, looks like the dependency is now queued in mm-unstable.

I will send a new version of this patch, so you can drop this one for now.

Alice
