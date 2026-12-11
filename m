Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950361;
	b=g3eI1DrUDMVa7rpKBsvYbHu3su3mykCc5355GX6Q+AH0LKXg9AqUKRXalVHFeru03cLD
	 pi3ZeBCetkwCt3rhUSsZdcCpYEkU4dMs0TVTEyzonLpmZRe1lLwDIr70x9lg4mmFa76ds
	 jhXuXZtPl/aRhAovEURupRruaLtebmd3u++5iSODJxtYEu+BQVupnYGntkm7g5Hm9hPYE
	 o8geKhPiwlWX1XQutYeCFt91MXikjqrgon8/FLqlS5bzNLhOitpLbM5iDuJrXZVbPbMO0
	 7v/SQlb9AfCfbkpXHX2dkFGm/WVW2V2PxSHraaKDHmblObeSrfgNRITu0QA8v41BbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950361;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID;
	bh=5AyAAZ8k536tTEgraYQHjA7rsyY+GNqPdHRuVUJ/tLs=;
	b=IjGdEaiKZenXHZ3A2C99vSAYQ+k2ahOkB6l2GrNvmrH/Aj0dYHYEn72ysVjyva1Jt7fF
	 XYh6uyr60FX0D/W5B2AB/ebKkj2i/9O1IXtpwfSbdtHsmJFSPp2jIcCkKWWLBLhUf9PCU
	 M1wEKkzXMbRsk4yLlGBomXhYq0xnTnKvxKiokA/okUmaZ8Bq0OCDJow4eZhc+jReUOp8w
	 c7xYC/176+QQTEiojuaTwdj2+G7zdoTMciymsnljbA2NsHWsRyG1nPYItXmvuVL6RGYsd
	 BOeCQ81qFn5kuRRo+QnGh13NqrFGfRgsxbU8/4c7a+eKqepD7jpPXLDNN5eNamyiPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=soHlMpR2;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0A8606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=soHlMpR2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PuFGpOrxdl/xKo0BP9Fp2r5Am6T3NMsbycKsv98HOQ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796950357; v=1; x=1797555157;
 b=soHlMpR2jPCMdUza1RLbJ2yivwahCH1U3kiQq8LZSRGdumaZVI78Dzg1B+u8ONA48Xz9uWkm
 Jkc7z6X4VDARa2X1J05e432iAv5PH3UHY8HJKCwWly03Op9tS+/0XahzSPQNipC2kiiH2upn+FR
 Yk9Rq3N93vFgattBhtESHk54=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e0e216b8aa219e4;
	Fri, 11 Dec 2026 00:52:37 +0000
X-Mizu-Trace-ID: 4e0e216b8aa219e4
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Alvin Sun <alvin.sun@linux.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: drm: expose pinned registration data
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
Date: Fri, 11 Dec 2026 00:52:37 +0000
Message-ID: <63ead6cf8cf536b2.1796950357@smtp.migadu.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Wed,  9 Dec 2026 17:10:17 +0100 Danilo Krummrich <dakr@kernel.org> wrote:
> DriverFile::open() receives an ordinary shared reference to registration
> data, so drivers cannot use pin-init's with_project_ref() to project
> self-referential fields together and preserve their lifetime
> relationships.
>
> Registration structurally pins its data from initialization until the
> data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
> through registration_data_with() and DriverFile::open().
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

I rebased my Tyr VM/BO ioctl series onto the latest drm-rust-next on top
of this patch. Tyr boots and passes the Panthor GEM and VM IGT tests on
my RK3588S board.

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
