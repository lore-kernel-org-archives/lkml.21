Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892066;
	b=AC8abfKQ9rRDCw7vysfDzXK32PQpRS1zv6nhJiW0NJ5Aw/hixJoEyVfvwRvT5GxcdVNQ
	 p6tEQVSQ0tVVLQPvIO7hgoSAGtNZefWEDvjQL0yqhD0zLt/sM4bQujcOkTOyeOWdMSpAK
	 N3XY6fMEbTVwJmFmapsjRRfS1VA7dB/KBkFAWmFWkmlwiJBEXjgKzelU75Odhsuuxsya1
	 BzjrazS2+ZfWrcX1ydjzl6R+/Gs/ypn7ur7OG8AVjz5WP4vx+DEjwxtEI6gSQ2IghVYX0
	 bbg4k3ku/wLd8evqO9aMMgo772+jJmEKWQ9xAQflCQSQyDCExTDRXgv7jsEYY1/N/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
	b=y3fLWTWJs7qwdmWmCrMmIqmRDYFgUmcUbxxE7rHS+jAP94UXiF4G9lo+VkeS0q/tiY8d
	 oFp9MEdmxOoOA6iWrQ6ZHby1S+3B33Ll4tHEFlfqf3YkKfNchvxKL0weNS/j6VIGb1nzU
	 ggJwT41gYLJAfqlVhlgqLTgpD6aUsWtgOwlsTClJGkvTaQ+sgJaTz15klRzcJzhF2RWe4
	 nepm7nqYIwNb/2C/8vaBpLsETKhcgHM4Jl2N34sNC6Jk/teaafSx8IdDv+FmT0EoRYSwf
	 SC0x/c54seESeQnL98ImhNEsCAyqwk/R+RzCsIgGWFUnysYZVUOznvyJrsGIb9uo+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ED8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3327925e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892064; x=1797496864; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=jkoIrORidujcwIxrFy8laD8FmqA6IKskNLzMup4dpvnD8R7xtJy4sjt3yWcpEZKVAL
         U6aqOjfS++J/K4S2tkOsqMuEzOdcjvudnVwKBu3LUj/HFDpUvDn60nUiBmf2UBu2cVTf
         DMXjXhvqGLL5uH2jjSjzM4syJuo7yA4L6ZaBseIkc12UypVjNu6lG3RYksDjFs7V8Pe0
         EEJW7LHs0BuzDH4L/c0XzKLpQSmKaePS9mCK4ao0n2tODdFa3VK82i5bBuLpT+Qp2SkU
         HQvUGw2+Y9fcYsroMx8CFNmmCVWASaxAH8m+gtZsrsgP1nygpF8+6ahZ6Onb+Q9b6Shf
         I6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892064; x=1797496864;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=nSszbGJfpaZ0G/02L4I8zFkasBmbvYapG3nnnOrpH2NAmqr2qk+MKhGBEbZuXXWuho
         uv1gRza/hJ5Npp1MjxZ/LixeaxVRh35R9xn+3w15QULrPapIuos/Ie1tvHjORuL8Ud4C
         29RlQJl3fCLq6J6CfuQf1o3qsHP4jUfxO3Zn7mZPOKTIBLmjd7ZSku956by0/67vFWgi
         4IFctbsat05cAM9O3o98hCZwwVLL57yDDR5nAw2l8aXZYDypCzvGeN/yfkU8RAWt+vfj
         /eB0U2UelvfsheSq7wRV1COlK+jIqqndBa6HJwY0ejYvxKZsC69xU5EzQPhmlTiQA0w+
         iVqQ==
X-Forwarded-Encrypted: i=1; AL+hErEyAnsZZebUCU1QPJhicc9fNCRltq9ZL4C35vos68l1hDeCl4kMXIXLnY85hTcCji7tyaW1Fnfml7+XK4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B/7qcwKPQJT80l8ZN1lWIiwVV3B8h2XgfqecJJoO5rnjzCd5w
	TwWPu+yrn4nRn4mz+hTv3O1BEB6KS10p00Rvv7Affa5FI6yKYipOQUXcPYODn9k3pJs=
X-Gm-Gg: AZFdTZen3siE6I2ZrV/CpfyyTm74NYtzPiOJm8MaMQoEUGzZUuosDeNLA5r03dw5kFQ
	kjkBXYQixdoDKZDreg7ScsTgqXeKVypo2mMouR6laYUWYIyN4La2TlJveqnZLbg4AvERcuV8u9+
	2ae+H5a7Z4zi9wjPqwMl3wIS9+1LrJ1nUZkl+MrEtG4n4BN7wmwqeuan3U9BM9wazVSylow656R
	CX8CDSrF2kmMXfLMquMjLQa9V+mGqaSO6y8RZyqztJYnhpbzyZpiiy5I6zMiW+E117QDl5HtrJD
	0cIovLTPNVw80EDOCvhB3rpcIAO//xePwLaeZUATU9H3YL8puaKz1njqJh8oh89JBGhIBq0iM3f
	C7cQeGVRf8reyZ9EdEBzBIXcUpNJeb1lQIOP1phx/L7UVJQnho7rz/DzRGA7qFBJCgIMe4c1oJz
	T7KnfvY9ctnk5iWiEfdVlwHEUia8Hzzdswc30ZDdnYdGl/gRtVYfGCeThnWOwCi/yHA1qDYjune
	Np1v73X2p/htGUvDaknNgPVnk6Z/kcOf6UUdEV/zQIKZ0sdvoaxWJtGTJl13p6m0aTEPqjHf7XZ
	CTvzzyA9XwDH+u+xdlSn4LzS14FEPYCAhlJhOOCWuO26Ehnv
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr70225935e9.5.1796892063402;
        Thu, 10 Dec 2026 00:41:03 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm6314985e9.3.2026.12.10.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:02 -0800 (PST)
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
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Jerome Brunet <jbrunet@baylibre.com>
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: Maurice Hieronymus <mhi@mailbox.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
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
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
 <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
Date: Thu, 10 Dec 2026 09:40:54 +0100
Message-Id: <179689205427.3916230.10839602287104560653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=mRbJQHdN0jYEN+1ouhXtqCbntdwQIegw00FrmEWRbCs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqdNK4lleWV+aZvlF9E7CNNV9b+KybtyWYVeTOFbKe
 //wrAuCHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiI8H5GhuldJsUXz02Q3ryn
 mu0vv6py5EuWGZs/qG+eZWW7wEwr0o/hf7Tkmjx9jqVlElY1/n8Cd/csK7zzU5edlVWqaRHfQpk
 gTgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-09 18:37 -0300, Daniel Almeida wrote:
> Jerome,
> 
> > On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
> > 
> > On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> >> Based on a patch by Maurice Hieronymus.
> > 
> > Sorry, your question on v6 got lost in my inbox. I'm happy with the
> > Co-developed-by, so feel free to restore it:
> > 
> > Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> > Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> > 
> > If it goes in as is, the "Based on a patch by" line is fine with me too.
> > Thanks for carrying this forward.
> > 
> > Best,
> > Maurice
> > 
> 
> Can you add this on apply? This version came out today, a newer version
> would be spam imho.

no worries, I'll take it

-- 
Jerome

