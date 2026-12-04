Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384607;
	b=qfPE+CPBIsl2taZBQPfcwYm4IBKvRBVCw0jOWS14hpL88y+Jcgt10t9XAqtXXLRuiCkM
	 1ye+5tHxfTmIAOS/4XD1vycI1Zrv6g9Evu0rMO0hHu1HhVa+VEZ2755ipAeCgjV3afDCJ
	 9xh7inoIpdTaZW2UBUCtmuYFvVT/Q8BW35jvRObhL1RY7ARDaCDF0nCtWVvJCiUPsgGsy
	 xv+YnoI5H8EDQeBOsXcomYBUbnSUkX4aZPDkEapBSsF/d0ovynAYO771T4ylqJdhzd3qU
	 VrCwVmrTz1KeMk7fXp6e+Qi7VK84PhTgioQkS0fR5zWsS/+iqNg0IwK1UdjlMzFRNBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
	b=X0O5dEOb5VdPWTUR2Jt8pFNWMx8naye69mzUTbsSBhbKpUgo1YhhMfALCg36iDa9V0A/
	 tFjTjdnacb+z2yZC6RERZUQrKTHRB67CWAoPZTvEd2c9b6OC9V8WgdSdkl+PT2jWUQfsN
	 ea1IcFblFbtk19J5j6PekT1vSPwT2abNNg8TbY/STYqQbdElPd96DnyuWP0FDeHw5SEU8
	 K0ePcc39Wwq91sYtvoXpsSJNmaPqpB7BwxgfEUqG2tw76BplDTszau5tIbzwq1a4Q1CAG
	 TMoUNqkveq9yK24Fiw5YxxjR7JSttbJgcEjN1kjRH9R5z+0ijnMLHolreq1G3RjUBJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1lrvrPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0647606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0647606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1lrvrPU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4610455e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796384605; cv=none;
        d=google.com; s=arc-20260327;
        b=WVZ3n67iITys1MKFa0frwnCLoV9518w07E/IMJJ86Y8i7LugO8Cpa7w/BlNfacD5Wh
         C1S5hgc8r1bC0WHwnp64iy3MqQtrWlkL27eU1IT/pOGsvbT97frz5/3UUZOXlcEyJeMg
         nuPfO169X8xoOLxuwvZAQf1fbnOQM3tnjFNHDdlUhn4iIr8mNeyECKEgSjDzRt2b1ggh
         lxO++NBPf/fb0BwqPsQk8b559MXT53D7yDxQfhAPgXDGYCC39RdudV4RD7bnzZO22sa8
         7sdIQuPz+OR5y5eyGbX9N/8knSk731qPJeG+c1yPTJ/Vw6mwzCumjs+Q/AUD6WO5Kg9E
         icbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        fh=ZVaL0aW/SzFWVkef7AO0GHqg8pz1KCrt73C5cWAsoLs=;
        b=P2X10r6v3MNuzmOr1+XEOxF/4K25EGBskX/DxrHp6s5kgT/J9YM8lN0HJu3bC+j6KF
         cAC8Dm5aSjUNxfoCzrTc3+KA+H/BwSoxopThfNJvO4f+9dh5V18iJv+UcDHkkwIuW+nM
         Mhd70FdCP9z82CoP52TmVkZoifgXJslebP/2DQvXYUPJduYRMMoQb01d9Xf9PIEQwX1X
         Vi0Ho13jLMB/VnpEU2fsNHjimYZNnte9q+1CL8a0Veb9mbUOmUHq/zjEHnMWGExxYT8O
         XDYSP12c1Mnqmlu+OzWFzrDs/UQSzLvr7WvkLioa21ak5N62EAtJxfu/R1cNz2irE8G8
         Azzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384605; x=1796989405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=V1lrvrPUdADI1HGVaBXddpq4xKLfJRW+c8szaqoyf75DTf1/N+hgyRofCRNm3iV2Qz
         HRtskD0vGj+ROiT23Ns8zchhz/upsCwhKN19IQOdzNdzk7aE/qrw80Cv1bYu9Zo7vZxv
         GcNym7cCHRnvFwTD36YBW0QWVk4e/vZxvflmFkLfxtURYUBBe3IxITzaaiWRO7FMUN2V
         yqHyYPOGPf4E0zNNsn1pinVaS64VxRbGYWidnGDA+vkWAtyWMf7ZVzlFyBSGD6yMzjmP
         +/05JvdvtPnJwgW2Pigd0LcknhpbgiY5QeJlgEtQOSeXumMr/b6VYDBjbtm7X9fKKSWs
         SR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384605; x=1796989405;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=TJDG/CSHxZyEMNxBiyaS/NtFDixf+I3JbE18/16Z/5zrmkN6EkacpIXri4ubIMwfeT
         qaq0e4V3hYO3x47DTuadHPdkhx7zmozKbK9T3K/OFI0PEXFSO6A7LjSfgQ7GljUSi3Sg
         fMYYxVwzlb66Fz7+wBuovmL2fNgNn1Z7sHduPyh709lhHJXnP8L0gqCf1PGG5BRM/Cnn
         WxFn313BNA89G6R80fkp1XLwjBrE9/5wUhYS6sJBRZwLAUsXJTe3sJl082MAvDBY/ak8
         xwp2eGFmReErM0a1ZIwizH+0LFoMoxaHhdr9+4hYJnQP9F72F+ymcXJSrSQmsbIsMakQ
         X70w==
X-Forwarded-Encrypted: i=1; AL+hErHfgm34095V0BooeHrbfLNadcU5VhZwZFYjItze60Zy+ycq4rOIiLs6PEaCjQGGHob6969YRHaLST88mTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9w3DMP7oOKkSjZrBduejG84WE044+ZQMQJzXD6rCZMOGGIMkoa
	GVTVKpSAhjUgahiAcEGX6gX5FQySCsb4iOjhcVR8Hy44ddMjkhST/zMxJWhBgsH/ALXE/tErJwa
	pJ8Dyj6m3ya3Qx9LB8sBvxdu15XYlO6SrS5lWaG2v
X-Gm-Gg: AZFdTZeEFP9m+8sI56PQC4PfxI7dzb+PfNVAmvD1JPCp/qzwie4IS3EJGO1hty4eJGZ
	EQMh3mykl2RRgL7f1yvMumZYmRd7Xpk10oE1cgybQiG4N433pg2Rl2kbA57owWZbqFmjcGwWtKT
	lPG6d5u9AjCPzeAu3Glrnpav3cR9RVMGN17SpyuZt3Aed4EdbcTWEONrX0NsXVQyg5tEwhTbN7x
	xhtnqlivG52hCj6UIo7SoE9VHoDS69XGOevcnzOVo8jnpa8j2MmN9gDG8aQuYhIxd8IYTZCGE0/
	esDNTaqkxB3KB3egPTScHWMgFR9V7NMd/aa11+qkw/v+n+1WrIvSHZnOY2X7GZBrDApCCXzXMif
	95BMOq3BethGqKAtoueBX3Olk6IDiQMMVtBhDwvcKuS5zDKXlgU8wtjNqEBpDV2eSHheRADAW08
	MaP5anGEnHeHpCQ2fQRC5oTOVkNxE/9hCHeT6+kKPt+zLY
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bbeb8d11b9mr21268165e9.35.1796384604636; Fri, 04 Dec 2026
 03:43:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 12:43:12 +0100
X-Gm-Features: Aa3M54oqfQdsw2ZS4sEcrCRr0IeVP3OgDpC9EKWU7CJ3Jz75yYjZS69MzhaMB9M
Message-ID: <CAH5fLgisvG2_yS5yf5msA3x3+cg7PBmNuthQ5AL7Ke7XAE58+A@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	nova-gpu@lists.linux.dev, stable+noautosel@kernel.org, 
	Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:14=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> The C drm_gem_shmem_prime_import_sg_table() helper function uses
> `__drm_gem_shmem_create()` to create shmem objects. In the absence of a
> `gem_create_object` callback this allocates just a `struct
> drm_gem_shmem_object` resulting in buffer overflows when using it as
> Rust `Object<t>`.
> Implementing the `gem_create_object` callback for RUST DRM drivers is
> not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
> paths. This is unsound if the DriverObject contains fields with
> non-trivial `Drop` implementations as noted in [1].
>
> Imported BOs have no userspace creation arguments, so extend
> `DriverObject` with a `create_imported(dev, size)` constructor and
> implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.
>
> Tested with the asahi downstream driver.
>
> Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-alic=
eryhl@google.com/ [1]
> Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstrac=
tion")
> Cc: stable+noautosel@kernel.org # no in tree users
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
