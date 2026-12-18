Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580915;
	b=297NTODkuAd0VQzu8NYnewgnYGyN9kCWj50u8EqclS1i6ja1qMVls/zAJsFx14JHsA8f
	 sdROSyMZDqNXgU0jGCYnCDQkQUU0x8V2YdzW/rQrYpS5P7ZSH5eqb46JDXppFrS1DI0H0
	 4nT4t5veUHQv3JCSFC43k696gTY4QqUNz1XNyVbXA5kWzvngK+b/Do90kVg2uP+zpCxFV
	 uFzlK4CZY5v0BN+a+rSoeuyTsgkdBbxTx+isloUZuvTolUBYTJaxyi5i9MvYPL+Mafdi4
	 aaZeE4o4dU1JG8UUWqjfnxs0JI1xpOB+QbIeH2CBqH4W0QiyBjgr6AlFrvp7Qr9MaGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
	b=4Y5zoPiKRu4jqhRsIAMPuoFaDu7/hZzJ+IWLPicM5pJkR9GLW56eOXRjR+X182IX6497
	 dhCiVcVUzzT6YVeQGpu9klOw5QF8DgjXWKKaWn1DteTTvZZKibNsSfrQfB+HESn81C/+f
	 M1rW6POYrCZswFM6M71iQkMkRAEXJalZIu5dZtVzmvCTCH9RuLCdONxFwGAHxdslRkhDI
	 HN/ulyRcf6flXRyV21P7Ptg+IGnj+8q9CGJG7td1hfL3m8U8uOOKqlqfW0/oD0W3F2AWo
	 1kCJsM0vcXlgt+o1JiTH6aWTd7LHijvJ6Q188ZHx4xWteAXJMeV2VBgDiLA0tZtkQaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C270E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C270E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc36889656so10655275e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:01:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580913; cv=none;
        d=google.com; s=arc-20260327;
        b=q5LKCWicgByUNwTcoEv5HMxU8H8e/hY+YZFNeDDlV1F9841K0ZvQ+ruVSiYG8p0seK
         3pjTveaiw1yJ0BJap7IzEp8dizlRQDI/1orcyyMUUCF8hEPrTJ5yIGkMBka68lF58aqX
         W5+7LgI7f2n/I9tEmiyK6+n39kr0LvZOaawFTUKS+/yLu/Nb/A8J1u5Erl9cwkcpm/cv
         +esdGAlfdHWzu/3cf2jNe+iS6cl3QlLty2b6ge52K0wLEZjxVxG/pgyQARHSkWVcv7pe
         6KfDe08YYGdGtOqlo7FO0sjmrSzU6kqh4zHx2BMb6egGFd4VsTcdSnt7I2QKDbBLVGLw
         O9hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        fh=ZE+Xc7LRtqU2eOw4K1P6kFNVlSaIsKflVCA1WpeRd3U=;
        b=m1LDCmpeGJAqTVV9LodQ7wLrMUVO8WqOX4f/fkOvT68m5uKG5gyv+pkOQTgJ8wBj4w
         GQugUNqKaIJkRJDJ3+zoYlA8YaQElDvFn7JU4ryeYdZWbStXDvD3xkyhvovMsbw9UeZU
         gjmR9DvdXCF4cwacpLieS5TmkCK6ZDMELCh6at3//94iGXYSMQ9l1qTbY+o0DsuTfL01
         Gq2W4NdmxvkqrVpOc1DuNNlnt/zOj2Y9nlqms/oU3by735c4BEGCeTmNhssweOfZ8y6g
         ZiG/7OO6kP9P9PutcGyfIcidngZ2r2C0kuxHs4ASmace0zLRHxDEM+6KG7X437kfmict
         9UxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580913; x=1798185713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=HSFiDDGsFIHOC97JEKBuh8eRn9Gwf8H4AJu+yvko+Rx3H3yDiQkauXK4fGAJjWArtI
         Cwjy+QZ5WX+Tf1DUmPwawMqbvnSQdzKYDdcbCRS3EqWTqdiYbXv6YqqQjGIioGKm99Y0
         E6OC/XyAE4AQ0w+gvreQu3lrnkKOWCW+p6K8akW82wI8MwdDTdvbczwat6zU5Mai3ly9
         244xjv5kxo6AmWcvGnv8c+qOv7uv4QE789MjdWm1UQY1ZhaRI/+j72Yl071aSsJRWSrp
         2lA4e5Av2zb65ywYDUxyorH7m1CZmVAw0ebST8k/IAvWq8c9TLiYMLHpJx9J8emq3fNJ
         IxjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580913; x=1798185713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=kRZi9dsgN4n0kHIm+qNVi4vo6y2LJmgs4Ax3gn/OKf+jnu5eSDgJQDeUTteOjSWJk0
         vWKF4vg3oRepZU5XT1/LB41cbNJXjPhqhABIEpzkKRBlfZoaySk4Pzbr7LU56GMuhofs
         sSbKIPhjzGf0wp5UD5hKQarJUdfU0M7YxkWHcB6dEuSIziykUaVHo9eAC3vw5gRFKtyk
         2Yb3w5udl247gjLzbmAuiqgVv6LiMMI0UbsLOaNWND9Lno1ddz5PhuXRJVDTgUw0X86/
         XX4W7o7J91epqKMB8a2cXWxlggWG1Lix5+nblyGsdws+W4pmb1DS4938KTjA1WAuenVP
         GF/g==
X-Forwarded-Encrypted: i=1; AL+hErEoJn2nZ8XcX18a/1XDudrvsGkicvx9x+eRtSMtqZvB+kxuivaffoLFc6//P6suVRkO0mJT2Lrx4BJy42o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrzpVsxBJR4PTa2R5LE94FKwZ2n1URKA9lA9KHELzmr0Z1EYlk
	Rwtdyq8z7e7rmqHJ/AEQGRlNb3gyKl0WwlBcAFbEY/s2t/UDtdg5g5/ZeG+QGK9Jy40zMPlWRk1
	m4SHyffwzaR40qO5IrgTPs9ar9Qn4578=
X-Gm-Gg: AZFdTZe2pOX1CpcMMVaHSVsJaUgbx0f7vGKoEBdqIzh4+MaDP7llDc028pZjueX1luk
	oovlBQ5duputbdSbCzmRJuqcaBFJYu/2WSvTcDYR2eA0W9709yf3St9vxv+oxfTXy0+b816rhyT
	oQ7vn8oqvLXq6NWCXwQ/XiAK81pe6J8S0t6GLQEJSgh8110Wcjz7tfBokVNdG8RBSfmx0QAmu9s
	Pp2zEes9SbA2CuH3ZLwcDvG03L8HE3Yfr71S/uoAlSfgQRXLLrOurvwVKd3EbdQz+6Y+ZvYyHpu
	W5+8EDKwYMZUELp9IrnCw5x3XAmOadB4m6ygGS3uXIvnk09x49BLZEa71raWdq/JgnYQAxLBS7m
	DxXpuhA0Xymb43NQnCTcIPl7dLtNxedKKaHfOCtGQxATd5vfJ5kVEuK0YHafcvueIExTWUAq+DD
	ITiH+FSffu3raBMLvEjUjK0whmP4kbGw3+jaK+CvbVKuKn1IbxZQvNnhe0R6A=
X-Received: by 2002:a05:600c:3e83:b0:4bd:95e5:da5b with SMTP id
 5b1f17b1804b1-4bd9e0bf07cmr72376535e9.18.1797580910835; Fri, 18 Dec 2026
 00:01:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh>
In-Reply-To: <2026121856-landed-rubbing-0f34@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:01:39 +0800
X-Gm-Features: Aa3M54rMgYzwQ540zxiGKZmQ1yO5LFBAM8lyUpBWxFwCt-RG7B5eCUBLqW8lu-w
Message-ID: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng

Greg KH <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=
=97=A5=E5=91=A8=E4=BA=94 14:49=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 17, 2026 at 11:00:43PM +0000, Carlos Llamas wrote:
> > On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> > > These four commits align userspace-visible identifiers and error code=
s
> > > with the existing Binder interfaces and corresponding C implementatio=
n.
> > >
> > > Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> > > Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> > > validation errors from set_as_manager().
> >
> > Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respi=
n
> > without the patch prefered?
>
> Clean respin please.
>
> thanks,
>
> greg k-h
