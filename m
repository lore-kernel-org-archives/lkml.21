Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256423;
	b=wdWSEZtcR+YPN3rqePxFRdDGoIKGjNwSpTnvOJz+ZyAzI/MxwLZ9DlrNaaGLBU0SACV7
	 4djRSzLBx/rMS/slJHU7XZpJFOpu58HmW2npS7ANbgEMTU2aEPRSFy5Z9XNKK8JBMWaqF
	 A9NJKi9QqIbkttJotBAKi2bnYI1nvdJ+vtrNy/+dh9obJmkQvL3cOt/vnLJ3wpJbrKlU1
	 6IWnbpl1PHctkFBzySUBPZJ7LXgqT6lefV1x50FxDZNzkbQRjBPq7+U7lQ/hRsqI73C+q
	 ylQdcsL8NHiX01HG/2yZCgGFBvSVQvUD05tJwORywtuFKzgLIX7ITO0Fit3w+bqSjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
	b=1iQDStx2BKyC9MUgyHCWfY3v+l+SDRSEjFlvApdRerhMs/JcVskRs2cPgNBzKJwj2DjU
	 DkjYrCaSNqlGM+7bA0LZTxqFBKD7Y9IPJ4AGkQGCYs7bdkNCf/5u5aAZGqYsy1sm4Iw4y
	 vW6V4lSXRZrAW7UzqnYn8We0QNr+vB1gicmqXDgLSw/ECutohGmWRKJ4ijNZiiXBuqMty
	 +Kbj+uw4rPtiWMnEuwHIXFqPC+hmkWoRd/9AaeONW/gb8SQI5qmEmXp5eNJXWe1EoaxTW
	 TkUntqx5HsU851IOOXTBVkQt+6HGB0bihALv9i4qeCARH7cpBaAKvOCyok7Q9F3A69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ripla2jX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D7C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ripla2jX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2455206f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256422; x=1797861222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
        b=Ripla2jXr7osNn/w/8qrRoMPH5YoHfDSyVmeenrNemjT1wM9YZ8gNmmIxMxW5bjOxs
         +QUpGiykU0gxZ2uxDaw0azu2mtKafaZpswA+Kf582cP88qMNdHbWu1OD/8qQ2ToGEUns
         A3PufmHlSUMGGabgI7xrILBkRr9DbD+UKu01mPVvyrL/Y8AqQgB3CXb9tATAtOQh8akA
         NOujTsrInth3BinZn4wbXe9hCh4vo2hPH4bxT1M9k3JMX72e42eZcboE8gFXfW/rlmuo
         YliBC14Ch44wBiLiCBVx+MlgkywhgAvo3ILAFDObIhSkUJT4H4XFI2ZYea4RwyMux0Ch
         a2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256422; x=1797861222;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
        b=CjGEg+QCLRzNQStc6rc20l7h2E5nwC82kv9EHKNz/8xPxXxJJoIRL8Vc6NIulAb/id
         MCqWqc/8buBMc4v0WhJcPOQLpZdGvpmXMPxQXWWQm22EIl1VJhRrRpNnTUVlz2juay+V
         a5O1dojXUmbUlsrXFJbRwwGCmPTkdD+wYoZQGGZ0z9ikEC2GvsdeE101A0G1xihogjCf
         riGFkYQc59A4so82++2sZk5dRLuMsnCYfuC6NFz+RezXH3XyxxSzinXFLtB0jKjNB8OQ
         vvvMnvw8uVo9uM9Yr8MTlStvmXhKd/vNc+lbc3z3eSk/hVGZVGOTvgiDsM7PZyrqxqBh
         BFNA==
X-Forwarded-Encrypted: i=1; AL+hErG2fRhzsC1ujHXB7b8rD0TUzRoDlqwV02kUZGA3MA/uTgENxmM3Y9o1Femu+5gzd/m44RQXYL1oukkFhgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbeArAhXtdiWC4vFIiH5MTWYz+3p1aG0fEIOOIi8m+tdc/SFmG
	UjMnSYl0I+dgjoLatCDMIsnVQYbHckcQYHg5jaXJGlVNFBdy2bGYBr0o
X-Gm-Gg: AZFdTZcxOybnNbi1u/j46bquRFSAFRuTKERZ9DHCczUHbUoRSWH2c/em1+P6k5X2aly
	72k5HJ87mEkBYziyJ8G1tHrt8xEglD4WDQ2EppdFvTrUHMWhs3Z/xcJuhLsVczTEMveOp+hgKWY
	cs5492hIuBEoJzNCSFS9su+EnDC03414suPSkN1eRhGrGeS5xdXj34BMRY0RZMF0vSKkoxxbjsO
	41XZzJEx6vcerA3Pi5mfgpsUVDJsbN+6ZqV6pCrW1gwGy48sPOgXreeeuZc5fyLkW9+RjkIx22B
	qPBc/EUBCq+seDW8gJ3fL7K9vk1XxsSE5R6tMuqSdTEzQheMUf48LxZHO724ATf2lNLMntne2uu
	MjWO2dcI/voEPlnkBUSf0fq+wnnNMai5HO+CSEIpGHSKxQs4ly2hyhWBpNe23kSrJe52VKfA4jk
	cj7fADfzxKB0yDppMIMpsxZUJPQoPa5IB8NmbKtnd10q/3YTMdX2XnIZ5vqTBd5d9vkVmY9zzCw
	uuLR/U5EAHureRar9EaFPDP8m7ajk7VuCd2gbGOgHyXuocA/0/nFkrk0FpGN1f0Jd/AReiOOekP
	obPpaH6kObh9/5k3XM0rhLy/abQMs0jAVaT3ka+xQ2YqYKBC
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr11568236f8f.27.1797256421691;
        Mon, 14 Dec 2026 05:53:41 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10229901f8f.37.2026.12.14.05.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:53:41 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Ritvik Gupta <ritvikfoss@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
 =?utf-8?q?=2C?= Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
Date: Mon, 14 Dec 2026 16:53:37 +0300
Message-ID: <179725641716.46408.14492651010178060718@gmail.com>
In-Reply-To:
 <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
References: <20261213155501.1014-1-kerem300yt@gmail.com>
 <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 09:59:11PM +0100, Miguel Ojeda wrote:
> On Sun, Dec 13, 2026 at 4:55 PM Kerem KIRMACI <kerem300yt@gmail.com> wrote:
> >
> >          // Ensure the `id` fits in an [`i32`] as it's also representable=
 that way.
> > -        debug_assert!(id <=3D i32::MAX as u32);
> > +        unsafe_precondition_assert!(id <=3D i32::MAX as u32);
>
> Thanks for the patch! This one I quote above isn't a precondition (it
> is a sanity check, really), so I wouldn't convert it.

Agreed, that makes sense -- `id <=3D i32::MAX as u32` is an internal
sanity check rather than a caller precondition, so it should remain
`debug_assert!()`.

> By the way, Ritvik (Cc'd) sent essentially the same change some months
> ago, waiting for feedback:
>
>   https://lore.kernel.org/rust-for-linux/20260518230125.476165-1-ritvikfoss=
@gmail.com/
>
> Ritvik: are you still planning to send a v3?

Sorry for missing Ritvik's earlier series -- I only checked the GitHub
issue before posting. I am happy to defer to Ritvik if he plans to
send a v3, or I can send a v2 keeping `debug_assert!()` there if not.

Thanks,
Kerem
