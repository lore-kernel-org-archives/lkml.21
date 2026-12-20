Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768320;
	b=ZML6c+Ugm+Y3+EwQHTImHhURGlbhMJfL3EeAatr2Aoik+/xrEiz0jyWu3wHMnikkoN4V
	 DF63bT0AaqvjMu0PlGz+xnJuWIZXPy/BrAPPtH3O5l1o1R2/qGWktZAmcenKcdpswA6h7
	 3t3BeWmGkSiCs4s/Yu0T3wmw6vRBB/ofHnGuwMmNL7ZbBeHOfTnkD2ca6iTRSpfqKsRV/
	 W5+NmxYPYC5naeb0BSI+i037JFz3S9HM5j1LLVwj/WwvHN3olujMXM8S4cPdctGCD+uRe
	 A5RIK3byEW5WzZV54UGJ7e144zKpUQT94YUPeBhq3B+Mw8BAEl2SkRZs6CXx7UFJmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768320;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sgoAF9nf6q4jaeU5t8lVxckwapDUr5gWEUiXTnUcdQE=;
	b=4IVLpFJvspXDI9FLofYmnYXYnH2FibAUpz8B6syiZjQGwheOe4c5byPiOIk1vQNXbqdI
	 BC6Pk/TNj6PJ6v8g2abu0POi1V4rizXWP4M+LVPW3XRZnOu6Fu9vn02+aKlYA17goYVCd
	 zJJaP/aG/afQS5HXQEXk0y5IQobAiYf78RwnU4HsWbum3rMnGtECtGoC4jAnG2Kb4E13E
	 64aO/EdGkfhAWXwK8tm6MPOzXy6iJ5DvPm0D0GUGYff78c03QZ+/rFHQ4yLdLH9njVfys
	 Lt0KLiduapEEU50ftyrnswgsD749Hf5lnkmi9tucikA8orP3lVUW8QkiMKaJTBE1J+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="u/dNa+gR";
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477A8606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u/dNa+gR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sgoAF9nf6q4jaeU5t8lVxckwapDUr5gWEUiXTnUcdQE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768317; v=1; x=1798373117;
 b=u/dNa+gRCwUe00Zlhih7z8TnhH3rvMoYMLoCPhyLq4vGq6LU8AYkIXeMO+ehOGZOXxxaghQI
 9A7RHyfz0/2Mzq0TcFDDryMwMwRXCbJWYysYI0s5tLcEiGomFCoz/jxGNi9+sCwrOcweHdUOPaI
 qrFr5/ReO5RhRPnvfgLRZNxs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54f344bd985c80b5;
	Sun, 20 Dec 2026 12:05:14 +0000
X-Mizu-Trace-ID: 54f344bd985c80b5
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Rob Herring <robh@kernel.org>,
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org,
 luca.ceresoli@bootlin.com
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
In-Reply-To: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
Message-ID: <1797768307583.5a566192de92469db819056e8af53da5@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:05:14 +0000

> Additionally, `I2cAdapter::as_raw()` is made to `pub(create)` so
> it can be passed to the C side.

I'd rather this be `unsafe fn` instead of `pub(crate) fn`. The pointer
it returns has no lifetime tied to it once it leaves the method --
nothing stops a future caller elsewhere in the crate from storing it
past the borrow that proved it valid, and that's exactly the shape of
bug that was just reported in i2c::Registration (UAF when a client
outlives its adapter: https://github.com/Rust-for-Linux/linux/issues/1282).

`pub(crate)` just makes it reachable; `unsafe fn` makes every caller,
here and in the future, write down why their use is sound, which is
the bar every other FFI boundary in this file is already held to.

Cheers
Igor
