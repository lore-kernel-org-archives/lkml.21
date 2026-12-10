Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892074;
	b=2hfU60wfosm29B6+N1nbLebCYt7qOv092PFfu3r2C94fOFDjDc/qWpEBcwenP1Tb6I9O
	 KPcR5YaJrdeuejd6FfVtQ6hSIVzzPr1d6wtHxRBtsDxX01WpA9Spd+XhRVDsXzog0d5JW
	 nTLqVoA03ZPOcI1QOiWgZ0JKPgipz0gxv2S4TOL8IMZeHcdZB2tCc+AjDmRk5xQlfZVu+
	 srYJnXPbQaCmEROWUtEy7T5ZntPKmgNU7Q+FO9//kTV0JN9u6+peKnw5Fo8feV2GqO0I/
	 ihwAiT5SdBb3nffnc7JjyGVtT9IN51PLBjxwbCtTIovhO/40XpAygo8yPj8bWMWIkxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
	b=MiJXV6gzCoThdjM0jhzOctNn2mgzcyFYcKQ7OCBNXuyYLFJ9uRJYQpeo4W35F7aZ/wu2
	 yzF3iTuHrqqM15nAqDkgaSpsIUcyUt3awVVgOS0yYHCvIJSvfBdeCxlOY7g213tipbfVl
	 7rCxxh+V0xXkxQ5FZw/7uu2dp5vwU7H/5GI/t6+6JGLdSdMFnZ2c/cEO7loMkmQzGGM+O
	 QabXPp4IbMokLrOoWvf0UYyhO/HKYeQopM1WcsRSoGv1PhLhU3QP4A8TCZRD+CBcnzMXo
	 reiQ4bCmLfC+f0K6hwuATWYXoY2WXSWax6jJipCOMSS4uriFsYaKjTdKyDA27inbwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8A7606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8A7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so15028135e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892073; x=1797496873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=ENzW0eRwtfbJFyzCoCOrBPrccop2u9Ynp+KSJftDlXIV7enqVfk0UjtSsqnEHmXie+
         cXm6j3FbK1tSZ89w0N/BzjilfslFOYtpRsBj2gy9kSGel2NhZijfOWLrtPC6v24/Qhj8
         S5ycmw5Ukyw73oLjVRLfiV3CX7LA2FXK0N9pU4f4Vk9U787JqYjk8aVgrwTnri0VuG60
         dsfcgd5MzU/Z3Acz4fzqk0qsjAowW98nXat4a/M0ywTHjXXWOxrfdMFW4rqn6cPJIX3d
         9VpsvLC+8FpgPu+oY+DOP0Di4/M3/Kebag2Had9OLP/5XuU46L9OkijXIyM34n/9aAiz
         Yy8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892073; x=1797496873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=jPK7RxE+qcQ+nqZBAIuTfyXfVT+d/qSpnrUX04nOT9Mr3747GEXT+DGOsRdxYn+7ib
         jfTuKbwwIkopuPItsCqQdL5ZWoaiw8bpl1F68dUkfn6fz6QF1JwwDAxU2ohX4AbkRHyk
         e7BkggVQKMiy8XtS87BiIMv7yzRheSlGfewJ3T20ly8lnkwdVHJmtU2vbDdSxMCadqGM
         QB5aT9HWMOHM6VQkCF1Psub+74jIll4YnlAg0g54+BWp48BpHaSj95kHZixBwhza5UNI
         einXBvkC9JTRKqn3DU9Sh5iNLvBdOZ7vOln8bb9yvGm83BbPXH3HZubZjcQJqxslFedE
         mTKw==
X-Forwarded-Encrypted: i=1; AL+hErFW7sTJ3ZHumAfZWyWzq3GB5SgUFKIi45MLakQ2ZZqM7AaDgkdnNx0O9i9NYXsZ8mHKDXX95EdhtCIjJUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x1pdK1N27zi70bjK4iwmzXG7hERXo+GqKgyO8TwACNPOsNsW3
	YUeibc9tp/2eplvB2Xjv+dw/IKP0lotoiOi9YCsLy4G4mZDnaHdkP+cSU4vWrvuLKhA=
X-Gm-Gg: AZFdTZc/TdVhD+ur9fsa356dASy4Ekp6itZTtO63U6SoS0ogul7G1UaFqTy5prRgtsk
	BW3/1U5p/WZCqQeMwiBWSKojWJr/lAWpxzLOIwCA8qGJ7psnkz4CiZDUvugOeF8q+hUsvRdbgeh
	2gcsNS6PFmikc1BG+QANeiX1pIs8yvY4MvQj7Vg8szmYPOw/dm2bfqbnCuKDJDfnWvh5eIYXcL5
	NTcWI9HIkAEiP38SoT3mbNROOfqWr7qcbgaAUbfIxZytpXnJ8gOTlgShwyYks02fjTZNDAZkFHH
	sJ3y8PEuRNH88MuSf3cfKy3Z7QfAoHGo7M2b1abasyPaefZMhZgnRMjDv28saTG9g6TDIGHGT+4
	a12ia7ZNLnWDQjlNw1DxmZHShJNe+aIjw3zpAge0cHAv9HIyXXFKFdZvGcC4sJIaeSnvcIMTtGW
	SmOGgx9SeqeoyVikWaRCgJ0SYQN3cSijpNiy9Tp96WRTicqUOr/qvjUScyqjHRsTPp4hR0t57h1
	eJW9swi8L3xlX9/ypN2mU9N7xkGt9l6awaDOEeruRvT8MibXAKAZDVlcEQtUI0hKH7fFnRMKXqL
	f2TWNjrGlvblWp2PePXjt/WlYJ/DiIwlpv+Q9ttQ/s6PeLfYmK0eEGKlN8ZdyuuXSfZPkg==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770;
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome

