Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899453;
	b=IyuGUeSIMGZBBP6LcYlPWaU0ZUD0rHYOs3JYPlEsFIbkyM5nliCZa1I0GZDE3NVKhV1y
	 /f9b+vhs3qe6yrZiWvBACmSLLs5Bjs1kJxw0kDUbqhETb+3yG+3DJ3ajKFZaozMbv6Uq/
	 AVKyPSIKne0tsDCZYkMlQlzEV+r9oMSvj/ES9+g0Q5TSqzwsn0byJX6mEgIk3Tr2ROeFT
	 Q34pG6o5v6+ZEopEI3Lg3sTfOD5Re46pcHIs7SEmmHuhe2PEFQdqnWxCPhBMyn5zWyXAk
	 dE/KuwHXJSgY5j4vS0g9OVsFBq4RUlqrKA7xka/G+I8qEI4yRRUl5Lr2DYCuuRZlIOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
	b=QVJA1Wcjf/iyk2aAyN8NjbhKHXxwtCRKjnuBHUj1nGTSkD/sax0ebFqCQMC41kS7zSOZ
	 k3zKOzjVdgom8JEdY6YWHBsThDCpx5ZhQejSdU7Uw7OHlK/4kZpvLPHQeKt++KKPwNNRc
	 3e/4SSo/AJnWQxs78J+cJb4SIkhEBqhIaXrFgTJ4xZ4buguPwFfU0FB62imfErFK0kuQm
	 wtNJ7Zufr8cKeA6JF9m7Bm5eyPOI4wKYq0WFKOOn71MGjlTPkTy0b2OLgnut2iCxFxjvh
	 mfDBaAgRc8PfeX6rIrLAaAqoh/c9wZMmNAJX0O+vwz+JYEQJ5uJgqmXtWfhSbQPLibg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1Kr2APs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD35606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD35606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1Kr2APs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12262845e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:44:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899448; cv=none;
        d=google.com; s=arc-20260327;
        b=V5uChwzZITx5aw3atSSPjCq4b/jE0s+llP4+Nsfnl2HHvoRT/nWjY9M2KKCl0tac/4
         R3heVEUJtk2k8yuuHPxDyOHCiQ+RVO/3nMN5KYcZpo3K8SUsmfOxxAXvZNwXmk/U8LsX
         I9wZHCN7snxnjIb6KqIBY2/9GoFPxyDKxW2qk2H2/0Ge10P43BuC9ReFKCpEhFiRxs/1
         nZDP4GnjsJP7SN5HINcKqc7sfKchXpI/ZaYCsD6iWTBMfj36AT7bmkAdsmz0XyZpAlxn
         qdpENoygFffiCeE5mfsGjxze9HxVjRLhjuKGFH5DBVsRc0s8eSAO4N3w1ZySzHbI4cBj
         Lhuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        fh=wTBY9GYRpzvdZmORfQt5zgFwrqzEYn4tf15aJXct/qU=;
        b=J8eR1riODksQqiG07307u4pw5dgyAEccZepTyvmY8RINWxYwwS1ns9NMT6KelXVI6S
         evGPye8Dl+8y+aDKeDpx40ZoUh8v1UWVNICI+29SHPAjp6QGmOJVBaM1EPpTgOE7bfWi
         d3pB7j13aEnIpxpO+mCd1z2uGQzMDdvpu0T3cJ9Dpr+mV8jCF2VCsO7Fs+I2s8HMwwqu
         6tUThFGTJg34AjXzC/0PqVncU+j/B5yne5pH8mgaNsW6EgncS3rSUUHCuXBXbTmmnzF2
         xUFjG0ICKddckIoYm2puDTLrqFgGo/IY93lxtwAWJEJB3B+BsRm9BaoUCo4d+rLvPJlZ
         aVPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899448; x=1797504248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=c1Kr2APs+mKj9QryYTgOntrAj/m2AS2nHz0QAfePMaXaBdANrm71PrVi95Z64N6crd
         Om3Tz4q5708h0DrfSeRnGPaiY1o9scF6U3n0JeIHKWwRxKX9JdbL8CZUci9bqc5qoj41
         W+7tXLGwFeV/JRPTAAFWRsS5EkEyBFwqGCCq2Ze3vgvWJhLodyU/eOvaGEKFjxNhG69Z
         NtKKdSh3VA2oQiymVzpOPHI4km+4rHDJnJZzG2E72OPCMJay2yxHho3z9XPRJt2G7Qh+
         pkGa+FodEvqUdqXsyhFfhP8GmN1TXM071bo4uRGAJSpyn4eSJiWh+w+3ntFabyCtOcs+
         Q7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899448; x=1797504248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=y8+SCf9jZBWpElrgYJx9NJ6/3xVSH88t0UGUrTVrscO+FNN6a7+UMlpzqK4mnQwSTX
         duZJh8foTp37/7AbFPaJaY0aSY3zi9qaW4mM8deiI1tsk5baiRYS9UR5U16VjEi6C760
         uKKcLFaEE/Jj8WGu63A1ArXfcEjxr+/bGdqdtofD7fICxKzIa2P+qlPdzChibJhUeIyW
         LqOfvYuP/UttD5tUemjC74NY1cagmv4nzIzlMK59kPhvO1TkgWkLV0Wyx1/Ov9SG5lA8
         wiuW3Tm4N6S2/hEtZJjzmv7MHCl9Jb3EXdUAxoQn9AHfaGAqGL53UkvYE1mjoeRCWXKL
         4kbg==
X-Forwarded-Encrypted: i=1; AL+hErGdZxFPa0gtzz177OgtOU2i1Wcwjeiva+1hKtO3EqbiVfRAzk++JaMtOszWIQbz1qv36zUv0ZjuDTcORdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d8SrQmV4Zyy4p/v7erPnfP6JCZnk8HB7CfhMjPHjEzcRL5pCj
	JkqRPk9QHLoGgCJa5G19+WGD+qRDnfigOj1sZVMOHxywNwSctQ5CuJEDT+fMLVpd3yRtAFCdVtW
	tHVOWCRXUfQd6iMoZ+EsRoYHWCyK7jbjjh/QVDBV3
X-Gm-Gg: AZFdTZdBwSLa+AsSUvsdfaLhT8DGi4NxKVaxorCK9MvEHKGFsCAb872SeaPO7eyJEHY
	zwcd98aTKa/5c5lplsM97tvtp3skoUKo8zm2dO5VA4PuhtbfkmCvcyI5hbyfGdTxSlstPi236VL
	q91qBFV2F9pEJoX7xJ+jV9yiHeCUhGWNevYc1roEqI9cPAsUX+/Ztp12sJCv9Cs+gHkStf/YjgI
	Qoh07p27h6qDCb9almqmN+5ajuwtUg2d+PP4JGsCOUq5AESykekRx/4j06sGHSXfNVgHdZ1FVys
	dbuCH/hRvWUvGk6+t9gChkNI9C8azb5WlZBPTn3qJPrQd1uEukC5BafrWJzGOkyo0Y7IIGeo8u9
	VjMYHKMcaFsjbl1b8amlSDzm/bamZkdXu3fKQVEOqESxvzpLYBnNBMsA57+URejVL8OgBZoDVwN
	EW1u1AU/gLCP8jUBLjmoIc/BpabX2aoXJB3Mw/x7xZEnk7n+nqZcE3hjY=
X-Received: by 2002:a05:600c:8b85:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bc0ed3100bmr94078435e9.29.1796899447246; Thu, 10 Dec 2026
 02:44:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com> <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 10 Dec 2026 11:43:54 +0100
X-Gm-Features: Aa3M54qM1QYoE5ddsssoQSVJLDQRfKJoHKLUKj0nXZl6BSVvVO1MdJwXIdqPKCc
Message-ID: <CAH5fLghhLL_gx64-G6gO5zD3Cr6KomMucS1KMO1NZ8kMA-NiPw@mail.gmail.com>
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:10=E2=80=AFAM SeungJong Ha <engineer.jjhama@gmail=
.com> wrote:
>
> Every callback gets a `&mut Device`, which assumes exclusive access to
> the device, but some callbacks run while another path holds
> `phy_device->lock`.
>
> Make `&mut Device` mean exclusive access to the state that
> `phy_device->lock` protects, so that safe code cannot use that state
> without the access. The methods that use it take `&mut self`, including
> state(), is_link_up() and the autoneg getters, which read it.
>
> Document when PHYLIB calls the `&mut Device` callbacks without the lock,
> with the phy_mii_ioctl() path outside the guarantee, and fix their
> SAFETY comments.
>
> genphy_suspend() does not use that state, and the MDIO bus lock
> serializes its register access, so it takes `&self`. This prepares for
> passing a `&Device` to `suspend`.
>
> No functional change.
>
> Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>

Unfortunately we can't make use of &mut to C structs because the user
could call mem::swap() on it.

Alice
