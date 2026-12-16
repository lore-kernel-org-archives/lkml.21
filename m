Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415791;
	b=EG+Osc1ZXC1iaEusKdiXJeI7ChJs97KexpCrmHSqoS9uKcHefUAY6yLSrVyshi0ZFOBh
	 wx29o4t3lo6Md8r715GTgu1fAZGwEvPQcY40UUc7hxRiuYmErdn85lW9s5kioumCOjKYL
	 77hdJNH3Do1CZFP8VhZZaUlPK1XwwCHSwtamVes0CBQQF/yJOU5W8scER4CJ5Bu2eK8Jk
	 5G087IZPLW4Moq6/7tiYtRBajsIopNh6rnl4Q5M9Yt7ffkPocduEnWsv7OWrbBewHd4zQ
	 auHcYut+FEF/CWD6pSt1e+y+mE/bL4gb7sIvScVpwdC8HwNrkuenMtKWb1BCMXlqcOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
	b=utn9eB8CbEGv7H9RBCd8aUQZVAynBDyYOUJkQJAT08cymLJNNYlqf2FBnVndr0FeLtk4
	 e7jQ6sFjk0uGAsRLFsijjgsyZyrQsvc8THoJ/sfS/485y5Gt04wlaYRSMhT9Pi9C0PatZ
	 Cg/odF++uPB6/xOT1c0ATN8XFP3CCm1EvHwKGwGO/NJ43cWwoURvOYJXstopLfUGjelIv
	 MwTo57wOLmXlFGpfvH1U/fOZWOq74mURleBpWMTGHON1ZsAL3P0838+gWP68bD6GIynvN
	 xld/25n9c8VxpfYkoyulGZr9an1O2ZoptnYW59fjwIXg5Q/U3cYjN/9qAAk0jFnAiDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESCqBkjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4179E606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4179E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESCqBkjv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1094839f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:09:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415788; cv=none;
        d=google.com; s=arc-20260327;
        b=IfwFvOUT8x0JhYy10jX0xHSqJbzoY27xfTZBWvmF1bS9i61UbBDdZQ1yp6HtoIWWjR
         Vc1c+Tmmf5JYv40fXFZDZYhkiDGjmS+mf6XY/jYB2LLHUZbxyJ0wUImSm/SNXwdVOhWF
         EpDpfNomn50hk+pOucXRvpYdCLIVhCTGaMVHJjydEuyp1P+B7T+iHAqTKbvxEUUm17sM
         oJbTNl+n3YRynXw64h6tfRAvmp2TSHf91j0ksZntdoLliKqeGpGcYVGwSexE+JR7ZCJ3
         U8RqBhI2XvijBLdHGKKpL4pMYKWD5np2wqNZcdPtpKQlUHYM9BksHCDfJNI3xFxKAdrQ
         /5wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        fh=1RhDmUD1an8U8w2LHb9FxPgDaQReANRStVO2yo5Sa4I=;
        b=OeceNjd32bZS0a0Q6qb2N2TMU+N+SlmISwOKp7xdxYCEA9CDCZHAdGEpE9F4N3UzbF
         n1sOKGbtgYgxMN3jc+kAgB32Y4thR7+eUQD6Aw/D+YN6B95opevS80kmwFGCQ39kGnoy
         o/DG+sF09ZmuoxBrd+VATIY3a635idGu/3XyM89Ya/fQL71tF01isG845dt57scAbXSb
         vd2p9l/87y1PIVnrbDa4ees6tbcnpQG/spxMmNRMGNkQPfCqN+g5Z4NP8Y0VCO8U9JEC
         2ivTH+bAZaWoLlkgCF6Ncmq+yMtPQvZLyIXUt9He61lSzTYPJ4a1VITi4L7PwfCnK27o
         zIUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415788; x=1798020588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=ESCqBkjvy5AolfELbEaxbl+GhmONgV60530dEYAY0ggd17Ytz1SHNHyZAywe3qEKZB
         bNS0LGrnSgSZVJPLvEqiC6SEB9fDviot28iaXdN9IE3UYhX928fg4ZM2xuR+oCi4Z8pF
         GrkLcgXcBcgZOE+B6Iwp7Yfn+e9DZs3MwW43HvYHBMriLOXN22YWtSHYPi9ZQx+dhjY7
         lSN109A2+BsAMxhttUiGp54T3LF6ssV0YRAsa6I0OolrQDnh++nGcslO3L2SfJNpTCO8
         +0rVGudEbGDQuzSF6dh2CDyEgemvHiuK9IsOJJdqR+wYLU/2SkOQY3l9blDSRqeClhdm
         erNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415788; x=1798020588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=v8sPtv7KbWRRIN5mRx/8mUwm2OC7zzDSZ4YTrelUL6xIgdIu0lbEVwjpsRFzxNs6OR
         lboNabFLS0TjqaMfextutHpuNQfw0L7gNoK80O7Gbs+kMLPByzaAl9a6uUq+JD4vHY2m
         V0MdyKdu0hxsfwBxYRPds8OJZAtr733luqgBBEeoAQwV7SAn7tvKdIadTWsKIv7cZJVK
         EsrKWJ5jEGb5tL+QUEcF+H+ksXdPrJzUhXl5Sr+Yo3DoN4ldn8xtS6fU8Z057A/uUfAb
         TkbYYplFjxKCj6M8VQN67uyhEQpYW1SvTMrLyXF1/1w6jBNcYeBnz4Z6YilC+mh4nBPz
         GltQ==
X-Forwarded-Encrypted: i=1; AL+hErFUQKPV+Fnx9iQEa/JnGAEKd8/WesfNIISpz0WBgbPtxDMDvIuT6klilFrbroTe7+gICkudfYILRIhjE4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4erubGQC7O9tkczK72NiNkqF6teaOdwJCpAh8moevgqKMtU0b
	2SfQZc3wGnRTqCbbNGDGt2uvip8wbJbDai/IlELUzICRUwez+gOb7LRN2EfpHeulESEOyhc2nTw
	GES45Em2tUsDW3YzBKRGSVSP85ZJYc9dyVSQ1/6jI
X-Gm-Gg: AZFdTZcVBPSvtQxRsmKuyTRmXCbv4g5FzW9V2k1pWL+7miGk/BIuATFlZrLop5khudk
	UObyQQ6c3UJVDggLVnhdTEnFtPefJNK5KtuRXvpiLGjDg3ZwhEeF8Z4ZFb64MQ1/9umsKWji24W
	xG/GzSF6SDmPRPMGUGYkpy/AVVnd+fSvmql2NleCpfyKmS08XPifiNXKPEwFz221VzGk+M5sIiZ
	6rc3bHl0vLEQbhObLiOGebJ3CpyNBgJ4osluiey756gy1YGaFVCL9ZPb2dvDpttODvVOFIRRffT
	lstS/M0POtxk9HjtZ3Z4cTOMYZ6S7rqCZoQPT4HhUc6DdKBwKrWBd31QNJc3EtbqRJWsSsPFd7T
	YCIKgN9eUG/0con86mx7NaiyEkAo9lkHF7pETQfXxtGewolErdKjHw+DqFdQD01Dz59HGWCidBf
	yh1QC6i7jEps/SjuP5xJU1J1aBd8lAS4Kafg==
X-Received: by 2002:a05:6000:388:b0:4d1:41c0:23ad with SMTP id
 ffacd0b85a97d-4ea7f0a83d9mr3199760f8f.24.1797415788047; Wed, 16 Dec 2026
 02:09:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Wed, 16 Dec 2026 11:09:35 +0100
X-Gm-Features: Aa3M54qRLRaE2EvLLHI7zqoP6ccuxCIRixyoHljQQq7WjtyLo9X3peZw94RHamA
Message-ID: <CAH5fLggYrSxfXnhf18ujjkD+uxZGZUFwkV0pzQ+fdH1J1RX_Sg@mail.gmail.com>
Subject: Re: [PATCH 0/7] rust: drm: add bridge abstractions
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, mripard@kernel.org, 
	luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:44=E2=80=AFAM Albert Esteve <aesteve@redhat.com> =
wrote:
>
> Hi,
>
> This series adds Rust abstractions for DRM bridges, both the consumer
> side (attaching a registered bridge to an encoder chain, reading EDID
> data, filling connector modes) and the producer side (registering a
> bridge driver and its callbacks).
>
> It replaces the panel abstractions series [1]: with every panel now
> embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
> deprecated (see Documentation/gpu/todo.rst), so investing in a separate
> Rust panel API is no longer worthwhile. Thus, the panel series is
> dropped. Panel drivers that need a device-tree handle can use
> bridge::Bridge::from_of_node() once this lands.
>
> Rob Herring's comment in [1] was addressed in patch 1: Rust
> treats struct device_node as opaque from the start, with no safe
> public raw-pointer escape hatch.
>
> Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
> implementation provides, so a bridge cannot advertise an operation
> flag without implementing the corresponding hook. The mandatory
> atomic state hooks are always wired to the C helpers, as
> drm_bridge_attach() invokes them unconditionally through
> drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
> struct drm_atomic_state parameter yet; bridges that need to inspect
> the atomic commit state cannot be implemented until bridge state
> support is added.
>
> Every commit compiles standalone and the KUnit suite in patch 7 runs
> green under tools/testing/kunit/kunit.py.
>
> LLM agents were used for reviews and helped in planning and testing,
> but a big part of the coding was first written manually, based on prior
> panel series.
>
> [1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508=
a31c@redhat.com/
> [2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83af=
b4f1a707@bootlin.com/
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

What is the intended end-user of these abstractions?

Alice
