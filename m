Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531295;
	b=yYrR+LEFADUGOBkuxVxQZCgs4jrEKXXabJX+UMbKEHMK5JA2O1dtksa5GS+EFJdIu7RA
	 ctjNdm3thpGmpluSW5wH244Andxkxd050HBrQBEHTpn2f6Np7vm0IuOvBD1fTXde1RBjH
	 Zk02EuO7ukQX9+Z8jDec0E+wq4i2GHZVpbuWUhU/F4TOqyxebRhnGmWJ+PW1HwO3h5oUk
	 gUAgOqdwj55JzGojbeASV8oFdEt7Q46LBgou2iTrQ3bCoWxTnM6qqQ/ZALeSbdWJ6DooS
	 i892sLwXBcsVMTgF1fC7RwKdkGnyalBQclFqyfKWe+adfxgtumQeyKFiVVwtpxgGeXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
	b=B4Dxz+BeuSpW9y5ZVMdYgZoUsN+qXwr6v1rouWGWWp6HdIsrriwQhUhJTjqVzrrxmXoz
	 Kk/uyEyYTqdXdkyGJfe1sAkPIgI2VNnoc430KgfRbdUP9ulvI28XZ5fy74mybCG6DiTH/
	 qJSxNDygh/FdNqb4tXubNbpVCAQHOwL/MOi6j09c+UYRoQNuIJw8eNo7gAW0NlpUHIAmT
	 xNojglDw9FLukw8rj1q3fmEZkQxMk7jLR8HvNnIiOKx2oqJvZfQyy/Fal2d+h2rk9U0PJ
	 A6go5p6nWh5Avo2uKalUv8UdDRaIKcV+SWL3KOBFcw4YocL2mlFKmlRH9QTmO9INJDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pB/kI0R3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49211606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49211606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB/kI0R3
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7ddc89edaebso1437983137.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798531294; cv=none;
        d=google.com; s=arc-20260327;
        b=iVpw7H2ovYLA9pP5e7/btL4DR+bYDIEao5MEhOyNtUP80BEgjk+wbxuzeAMp03XtoN
         RO5KndtbBn9wAquvLUAr2tpq1FNnDHZ2cgGtY83p+FwjOBZMEDpXWNm0LOjOdTOaxTbK
         ZI84mbr5y0wfIekA7nwPXUUnq9bfOzKvcIoOiZvzMxvzqiLLeMQVeY8S11ECP4K0fH3m
         y23iJdAVMreSU676lBCIWgR0JPjignmKP23DhWX8yqT1ij5Kl8zbFX92hg8Uc+TNuORr
         cHavQBT9E1cRRkQEMbLhKd6Ahyo56cKgIff0BtoLM/MRoOA9Tq0DopeHUdkYBNw0sG0D
         jv/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        fh=jr2PvS3sCXvBlLIEX0jf3ZfsGf+vG5eV8GdnxoUdIk0=;
        b=NUQpJZJ+v21/ONeEVvr/woHvHMZLkxu78V7n60oGX8agI24l3L9U/y8V6yE7AkfYTa
         VDEw4grogyXlCCVOqJjO+nhMln/CHmIjENB7CGlgZ11GMbDbe1nzqv3Deh6q4sxNJrCi
         0HxCXymMpCebDzalUoStGYFzRUZRgpZ3jUW971jo0C36uTOumS3BKQlajDDKW+mT/0UQ
         Rz1h6RxqsAfT4HuLeGC8IF58AvgCvQN7iAYkqACqvT4mxG4GYaoLW6JdcQ56103H7sSc
         xuGlJ/B47IOJVuxtTYJ7n8GOArsCm8eo5KP/2Rp4WLaOW7cEfi+JZ8LjqbSQwZQBsIqZ
         nMjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531294; x=1799136094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=pB/kI0R3ks7KupS8xDbn04moV7OeVNrheSuY0XmCZ22plLxkpRhTJHVXEiLi3yVyxP
         sdmmDHgoLQlcduYkxIXX4H/2qHyfuzhtlYaSzUx7D8PqkdPFZxu+4bw3DhLxfFrj/F5O
         X+7ft+QaFVJMsh0vF6M1CpNOjNQMU5mYSJNwTcqDFLJK3x4AgsRjToo9a0x1hLpfYpAz
         5/8DC//SeEKuMQwJ7i9BP2OeJ/P7TJzxdfjKOLYWcO3mJt2mD+5IOycoGfRk/V8H/bbX
         7S+4yBrRvTHsqvvKIDUFCSYvTbKrxV2AXatjGxUCqUiWcF1caj2sk1gmE11mDgZTknty
         K11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531294; x=1799136094;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=MrfxkKQmwhRKeTpxivHskGCd1//CRpmfl1tzzuP69I25KfzAl/SVWFwl0oHW8q/Flp
         82Sq8pK/Em61RcutEMkr4lnzC2+HTqIdRVCYQSHduznGqYnzyESJr/MHTPpbT4nhdqAX
         uImilyoHmwAgC28VQ0biQ2DfODlMJopD5cYcsBe9j3L1FbCfuB3Fir44YViuzVB+MTWF
         Zre9AWLFrLLriQnGYH8l6HZvEWudfh5Zmy1YhKol1jWhprUjv698LlFOkTyNN4uKSSX7
         PfELXTThlTDvvQfuS60rbteo9/xjIC+0IUxFkzzmNTGccfKKjvqM1ylzHtaaXjdjAxje
         xjSA==
X-Forwarded-Encrypted: i=1; AL+hErH0yv6FWaVucSYPEozIasW7rKB2lebxzjHVc4QpqFTR/cGT2WzaRB4URdGJSST4NcnJLLak1/RLruMb2t0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL81VQiCOwvmAKNFwKOG/1oaINrVilRd4IX37GtZ34+A9F2WHR
	2oqNgvZRuRD5QM+koC+oh8rEzqFxCFADfEiaCIiHgDw2zpa75GO+XYUWoMTCHiMShRWEadjjECO
	zOmDJyMFPyPdmEA2WcmNih1RHYwGEbVc=
X-Gm-Gg: AZFdTZerRfd5Iu2gNJ9MJr5+XKegJWDCZEgiP2wf3ypTfOvzHen3mvEmrTb+unMdAtN
	Z91DJ+HkGE3YHlwSU0EdzM3+GbJ+osUaIc1e4O1MvEQGOTN5FV6gyf8+RqyyqXRYg57GhWaI+ok
	Tz0OouZ+VahEbS6qU4W0rHvzV9dNPi7G1990h8zDrd5Gb8GDNrwzc52z56SdV+z8Gv3ungVZQ9o
	asQJ7Dlaz+6aqTRb+oI/KratptHYHIvfI/3nUeQNEKSjd00QGvNxgDlvsup2xa118u67jBqc/2H
	WjMu0PEN6FkjeNBVIlKVTbXm/e+wLx3b9epDN3s6VYP9uFB33m8s+eUBZ2JFexwo2lRvY7x6JZD
	7mI4fkz2LUGtlPV+fLEbDrk8QyzCT5M1puFP84/fcdpTAYF9xF+AgBQn1N5ogpvFiDH6skVxPq1
	7gakJwhul7cQejA9i4uJmHV9jKgFWXXE69KCwfuOHJmIAQbcFyIL1jKF90vgkrqUYQl6Dp805jp
	fVrmktlb8pdu3Pn6NNv63qDCw==
X-Received: by 2002:a05:6102:5112:b0:7be:37d8:1567 with SMTP id
 ada2fe7eead31-7ddbffe557bmr5624591137.10.1798531294144; Tue, 29 Dec 2026
 00:01:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:01:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:01:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:01:14 -0800
In-Reply-To: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com> <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 00:01:32 -0800
X-Gm-Features: Aa3M54rZj2w7EjiViWnWnUYrTbrgPzzbcIPwe2doaSOuyObPzQJ7qyPcvQFHTtY
Message-ID: <CAKHwh-HAbyM9TFbYS+nVp-Hj_8DrvTu1eac2S8h0WmMKjLhmbw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Wedson Almeida Filho <wedsonaf@gmail.com>, Giuliano Procida <gprocida@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Petr,

On Tue, Dec 22, 2026 at 11:13:58AM +0100, Petr Pavlu wrote:
> Is that of practical concern? If so, should the logic also somehow
> distinguish C and Rust objects in mixed-source modules?

I couldn't find any in-tree C modules calling these helpers. In my
v3 test, modpost rejected a C-only module for missing the RUST_HELPERS
import. Linking in two Rust functions that just returned zero was
enough to get the automatic import. Both helper calls still came from C.

I don't think it's worth tracking individual callers. Matching on the
namespace alone would also lose the diagnostic for C-only modules.

For v4 I'd drop the marker and the modpost changes, and use v2's
imports on top of Giuliano's assembly conversion. With out-of-line
helpers, module! would supply the import for loadable Rust modules.
The only manual import I needed was in kasan_test, where the C file
provides the module metadata.

Miguel, Petr, would that work for you?

Thanks,
Peder
