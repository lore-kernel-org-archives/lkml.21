Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295001;
	b=zZH0Lz0Hx0gBITvrOcY9cdy1btpDAoI+hJ1cRVMAbVO3T3JpVt+kZcU1l3YB/HYgdrET
	 QfALs/a1WsfFCM/92a1oPqUJqxx4kfUyP7+usA3ZiHTzgMbEzLPgiSSbrI/vdRIZJQNxR
	 6cGpLSKvUROWVkQ4KK7g++BhdInEzdiC8rhcsWH4b1xPwBJ22IRLXyt+lS261CUE2LOWf
	 rlYpEXvWxtxnOFOTRPIcUOniVhP7sv0RSJ4OvBlXtEkx+pfdnQ0Z3S8dYT7fb7OJnTMlM
	 8hkCyXog+gHipQdZ6yOOBalbeCgjOG9+J00Vhe4HKMUPX1whYUE9qdxxlzHNpUtDucA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
	b=1s1mXlkINHunkHtQQW38nYsKhUZy3dn84IFF4X86imnftuwBZFjMFFOfTUlBvSLmuEu/
	 Vsz72MRJ9eym9uF+HusCdwAPzajqlfZod3JMoZjxuKldKerXEFJ35dqeB0kKPs0tONaAf
	 3+Nrb49H32Z/5sPsqPKXlISmL806xdSa94AW4D3M6GCOjinjdEUYKAwfgDzRFiBT50shn
	 QfmO/z0SmkqmgeHirQ8bXKRPtGsK9DgIe3ZqcCXOFEKsuezBt/Zr7JDR8Yt6ygp+Az7l2
	 9vO8KIdTt7uPSZC5mYXoyhE/6Z716e/NvCXCFI+C6QRwfD05BDysG5yHMcFvLrSUKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A80A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A80A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so410326e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:50:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294999; cv=none;
        d=google.com; s=arc-20260327;
        b=pqW7fyZinxTygXIFdejbY5GwZAPgaBdcKc9JAGUD9KHZcQ3xTTBNqY4yKFxxdBs+6l
         xrouETf6IK+w2cCWYsXEhr//pY2fGECjZ7KU+upsx4ejEWZpJcD9Jl2P5OjeEtXo5YXm
         vFiAuCQ469cdkg/tszw0BrmcIaD7Gc/cOiI6gFPYjPphEbW1pR93SdrRvmZjp+qbfeuL
         QDeUPtzcq4d2M8OgmXnNlxDqkCSXBMNs9efLY8FtCMqVxiFomZbLvox/mbocUgJdL+PJ
         rm5Cg+bb+G+jOtSDdJwsXkhy0Oaz1jz+J0ievKREsVO3tEufSrSE42eCXPryGSYYCaiu
         FFDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        fh=8wD+gqRYbNDGuqkeaeV3cXgKBj0k+Ekp4Sd2syOtA8I=;
        b=QZADSH2P7nt+ubeIqXLqI8FbYzBda9JmAsoi+gUBUOG4wKj4OlSXG/oW77DMmbTWAS
         6Pr5/dVSlp32OAyTihwHJk6DvVX1NeGCgdqlCOdt8cMAle8A8txKAhoE84hFM4E8u93x
         S4ChtAgA/avRmV4l+51T+9XRjiakb0LFCUrTfVoaHTWeW20hoVzRhSCvzxeiVnBdK/8m
         RwK2sDX53MnNIAVBmp6yNDDw6y8wCtvY69/lU37BEuDJyy1nok5pyN+V8vZ/dB6TNmhf
         K28vp0/d0sE4RuGPugd3QflztX/oOv9MFyE2VMeSwvvih/i1KGZu80anbxu7kMeLDt2i
         hqhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294999; x=1796899799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=ND2yDU9JgrAWBDkEy5IXZLSUMILvMn6auvzp5PAXj1wPwZhrq7Q/cLOyXDjg9yQDvd
         7WvBChHPkc+wNymQbrnHP9Nv/Y2hOBNEtzh1I84GgcXWwBI29Usn9dtFKOetBpdi3djj
         0IFdWc8DQhju7Q3P+r92E7uPA8C1SHwcdpx+b/LGqla3QnAWBowdMbzERmsvIzcWja+S
         RZec7XbYA2quAlDGDaubOppqkYcG+YU1+rdtE/opKc3j+XxrfAcIVIRY6yGVJWAWo6KS
         xHnBGmP3sVpWEmqGlwslskigSRJNNaQxmXHCiwczbYHwqzezdv7CQtxQxBGCItml/8Zs
         tvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294999; x=1796899799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=TuoEvXbA04gku9UshO6xmNP6KNhGByLFT8Q2TXF1V2/6NdLRFisGFfH8MhA3sa/qYM
         85+0xD9ueW638eOSNTvFxfhzJJTK+jRtXiR9FJoNxCGdhJZ3VfpLRpdTN2M7K+4lbuaz
         H2QfI+87tgBe8yat/4JyICcxq2ni7subY2vdrV+AnogHvyK0OKgwSZxtlo7sIPr1oZ2l
         89zdW3Dlv2gB7A5z9V/TXUO6AA+b+k/X+uDh7MYOMsc8ucq7Q9c9l6Db5MaKAf5cnxcW
         0qfL/+xF0SLz6xgglt2BUx4uOB98ilSqXbheDXY59RojnEp6VirqA5ZQAfcfN1pIfS5Q
         71Og==
X-Forwarded-Encrypted: i=1; AL+hErH5tCRM7YOS8lwsafg7JvHoLFFvantB3CtAZdrlYaAdhMiy5WUdwbVaxhodisHkLCqLoKTrJ76nZtzulyI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yEzib2JDNLJ0FmW59/Pd5kVIauqFHeh+MC1BH6B/TqTMcaC8+
	C6oi0w5MNLGjhzc6cGkNCRKQntjAtyQFDOnXTpQQQLkOV7eSlV+TxzZ7W6pxr2Zzse63U6HK83B
	lIGNN3BvSwN1xrFNWmpU8RLrCY5Dpgjk=
X-Gm-Gg: AZFdTZfwWzU6YdmGodenjIlsslJDli8ERdphXtk/2JgB8leJ+NO/J/1Ny/lT3X30zff
	V2ERtEwnCtfyBvNjL2vRqB8fc6jLeoFOXR6sFhTTan8eXd5HjzTCFwtVpbNz7v9Kt3I2sVWQrSn
	Os6xzGhQG1eDmRSadTFkt/uf2IX0MsFhQ2UM2QlPyAl/mJJ9anMTYwBJSBoh4CN02c8OeRoALUP
	uuFKgUQSrSGPDBCBcSWMA2iOw+U6eQLSS/aHwCjnnic1vSt7l16SffX3XKEa2++l+jhHvyNi6Vw
	9RfERQauL5R4HkSUikW0KouJ7Oog/sNNqV9P1s+ngdXYBTGGkQ1/twSYCzKsTShv/5eSNUH9BSn
	XgmTlTrfG13a6UHc7StmESmG4J7VRr9JQs+wERpvkmceEAKRD/XGjsMFORHoTLQBCgknZuK2ZbA
	EE46JUzzq8l0QoJxwskT7qJAnEyr77NC6ExOz+p/O3oV9H9a6fc7xYjXBRq8dTBxCQ4R0e+0eKq
	hs2ZvLZVMz1zocU+vfusWo8NWi+dM+Wl7EhdckgzKAU5N+Tc/kqVowWaLfhb380qI8EBq97
X-Received: by 2002:a05:6512:608c:b0:5c3:2506:4c1 with SMTP id
 2adb3069b0e04-5c37b31a6c3mr391925e87.4.1796294999172; Thu, 03 Dec 2026
 02:49:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
In-Reply-To: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 11:49:47 +0100
X-Gm-Features: Aa3M54qnDIKihrkskEsusZ2RfDZ72DBIpBwWyUq8zh-RlELQG6taddMopIpNzM0
Message-ID: <CANiq72=+Y02RQXgxSSm2T_TqHYdE7r=TWVnhbxQgTY5GLsk73A@mail.gmail.com>
Subject: Re: [PATCH v3] rust: bindgen: Preserve sched_statistics alignment
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Jules Mercier <jules@les-mercier.fr>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 5:43=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
> still cache-line aligned. Bindgen omits the alignment of the empty
> type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
> fields, so fields following stats can be misplaced in the generated
> task_struct. On the reported arm64 build, Rust Binder reads the wrong
> pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.
>
> Make sched_statistics opaque so bindgen uses the C size and alignment.
> Rust has no callers that access the fields of this type.
>
> Reported-by: Jules Mercier <jules@les-mercier.fr>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1269
> Link: https://github.com/rust-lang/rust-bindgen/issues/3549
> Tested-by: Jules Mercier <jules@les-mercier.fr>
> Cc: stable@vger.kernel.org # 6.12.x
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied (it has been a couple days in -next) to `rust-fixes` -- thanks ever=
yone!

Cheers,
Miguel
