Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143592;
	b=wOFjauO7VAQXPg3LwXnTn6MaJNMNH2qwR09Vecve8dNu3daKHwqznyn6x82EK/HatnG6
	 RVNjWNU7M4BrmWr+E8WhlT5+UdGXVPx362ZSxL746/qSx3mmvobss6EEqUuOe6KFovnIj
	 L5dgUF7NJ4/cKLOqpwNQ7/uoOkZigJOJ7ot9Tpnle99FcPhmwJl8TOeeCfTkYNw7ygevi
	 5M54nJlx/FC5d8cYS/wmKIFtNfQgpQd3EG12l9PiZ30llxspq6R76FicPy1JnBeBCe98y
	 zoSaYVm+kxc/2ob2+cDaxmP0jurJ0QpbmNp2q4T6ihPDpKwFjkOwn4KayWAVt7oFzhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
	b=q1ipJaTEe1c4MNgFWCN4iQcvOnraM2hi+rrFqEOGsx7zuYVRg5bPcqoB+tGDSYQY72oN
	 W4OhsAAqDf+eXy57l1VDuZKU+KimU0YvET4gN1DIdhV6A5Dm+ysz7M6uSh5GOyBwwpBy9
	 XcMhhYXoG6C5/CPtS1jTcwnGyYSnPwNlOiARLe3ppfEhb4qPlKo1eSoxruAR+2nmC2vqy
	 Kx6G+SjzJlmE4/NHnDDUiCKJInNITa1lZsML41JkxFqnOS8u+ET+79aZ0JsMKOQqipPxx
	 v53xcS2s+RRczlyLhzkgql1aBIxWSkZK+h/IZxQ9zHmcRMFYUPuk1UJD4UNK7skdVDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599F2606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adb75e65ecso8207261fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143591; cv=none;
        d=google.com; s=arc-20260327;
        b=HSd/7GeJkKYuzRgJy/lhIzaRfZG5YyAsOBLkFgxpkW8Ln0BYDRYdgOmwclJzyOdfby
         NyMjuHTVokHd9OkTD8ZbGkhzjXpaH/PEn8dyWufgVB49OiEmarNKsuOXaEE3WXn5mhSU
         YKzO3ZgiEpCXLq6CEeoql67NYW+q7dyqzWZa4xZhmt0grceVeB57oc0hIGCtOdsFTomw
         DEmdm3AjyUs6dXgjEPasFrZTp5f6wlmOf8oTpdwhS/DJ6Ji/T115GZIq94xFznCgsNCw
         ducFPjtqRBzZ+Osp8p1uq3WZU1aFaDXaBIeQWalEFzXNz9Flq7KrrvixqNiv5wbClGoK
         wA4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        fh=lCrDk7X9AUxNWfNtCm5D8Jf7f/cjh5YjXiEBhCPXitg=;
        b=DgbrVU6/1gKG5qE8gUdPoa0Ai23IPf82u1JnCpQok34XlSPp0xRohZSP2acqU2r+2g
         V0HUP6VKTkTlkqz2Rq1BoRqm4EnRPwLPjd5fwEW8B5YZQtqaaAOTNofQExJ9ElvLH00Q
         w+ZTVbai16vtpEIsmtWcAq7VFsm+HKOWQwBQMQOu3/oHsnJ7ZHasZT8ZT1Sl9ggBzYDw
         kZXWoDp0VY6wvllqLsiknyZWJ8WNIH7LbvBGXDziP2bgkpCruu3en92rq/4eWLevi0V1
         NS5pj441rkJ+dwAsXHbcj5KSFJca37QPovN3PrV/KJnImfsoqWbs0YiGGaVWlM+DSf7j
         BpaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143591; x=1796748391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=JJ0ZdLRI8vFo2vbTeadBFhIc0W96YHk7r0r4xvGZhKbpGEC01hMQIH0vb1PW289Vq0
         ZcIoxWmfWb9y9THboGkfguBiu2FN+irUwxcrK6OdKw8ket740zgxa0oBYs3Kw42lmhgm
         HsCh9FhsslNYLjd6DAmKRwlVqypHZa+0PV6WgPH5/yKiWg5nuuJk7WmeJzZkly08LpRO
         uFoSUvp0rwdFs2QvU3bjJ3iVGQeUAof1IbxCOawQIciEHSQaJhDPYiGEYURGLg4v0wtI
         qWnny+G/Pktg18k38KRSV94dO6+fccn04HL2qpg5f3EJ+D9Y2BwcLVus5faZt7GEJjR2
         O8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143591; x=1796748391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=olRksgIVjOcTXAPCvqqt6dF+PzL/5DAGRVZW2uXFWW6mqBZkiYo27tRbPPliel0HHT
         FL9UUsWf3jIIFQzuCXiHsv+ZurqSZh4EWMulrN2Z/mEVn0G/7FNXRUuuTJ5xq5WCQjCM
         zqo/2jXKyOVPJ/EpsB/W+TBEN5WSsXVotcvAzsUrdl1zueS/HW2b1u7byGZdwnDAz50d
         v9KU5bwz1IJutZR/zc/NTbHbPDTCWp3x1kJxsSZzv4ihjVeSOnhqPx+YLymOFC51DYbb
         m5FUnlzclt9AzAakOKKKi6fpF+OopfmooA/XZl2Ns1w7yJDXy+N3Gfs19EJISSSEHfja
         3bhA==
X-Forwarded-Encrypted: i=1; AL+hErG8K1dV9+HNaf9j0FQBpfnM+zxgyC/G2oykNy2th3mKkH93TpitGLinO0zg9+kraE3ZWuDvvFYR0mE4UQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8evI1h3Qa93ryC6mxtSBRgx8y5/EOnefnW6EmtT/3JXrtTjWMz
	aBWvjEAkoPjfdTlenWmWc24D0asjHAKu6uyk8tYN+39RINioZuf67h3u6XGsHUNBqDMEDtDYfox
	w1TOxPjnx4MaZZHSe4imXdEKJrue9HLA=
X-Gm-Gg: AZFdTZceRxr3RKADChlyUDvlILKw3fjhV6+PEFxDNbE4NF6ejxzznRUo4B+6mJeaMsc
	gFblX+1FpF+wwgVvDzdYgPMmSPTURCA9T+264pitI2dVUtB6j5WZ+c9XMQirLo/W2OwctSjTHlC
	Tmbx6OhtgIgnu2FiFVxROguzuyzKJ6dQ239UrNyikzCqhezKYG97YglAn+Rs8VwIIWenrptXK4b
	cbC9m81Z7C0jlWlyMA7wNE6B0oVMGCSXqLZlp12mYJQjX6013sKbEdgU1SC1xou4fwZmbpPD+/x
	NtyoBoEX2itkhatsMRBZdpBnarcg90N5IaFgBIEUDpxbdQWd7K1Wjp76lnB4doadniXooMT93XG
	FeqfoB7HkEg9ySPLjD9PsoY0nVhgIjNEd15peLFAuHJX1j2LoS5xYRxFFFwA/4Y5yd5jZ59zhsR
	NR4Soswn2QAwRHTTuYWWmrhZFM7SltK57LIHa0lmeP9Jq3GycaPeARNa6xPttx75XMDJX0Cmk8c
	rLOsDYt8n33UcsPUZc4hXUA0ScvK10SC6qqr6jlTBhLX6DrUGm3IRGCJEJWxJN3Dl0IbYw+uOTW
	zGv2WzwFpucHtY0S9OY=
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12075464e87.3.1796143590373; Tue, 01 Dec 2026
 08:46:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
In-Reply-To: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:17 +0100
X-Gm-Features: Aa3M54oqdM93e_u9KveCQpIxVOInGJpHTFQX_c67NJjO7V-8Hl9B-CvS_eK6TqY
Message-ID: <CANiq72k+XG0F=Gs443eX-zv9N9U_zXKFxh+BDBZ3uE-UAUZ5uw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: drop the obsolete libclang stack-init probe
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:32=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> For Rust-enabled GCC builds with CONFIG_INIT_STACK_ALL_ZERO, the Rust
> Makefile runs bindgen to check whether libclang needs the old enabler
> for -ftrivial-auto-var-init=3Dzero. LLVM 16 made the flag usable on its o=
wn,
> and the Rust toolchain check already requires libclang 17.0.1 or newer
> (18.0.0 on LoongArch).
>
> Drop the obsolete enabler and the bindgen invocation that selects it.
> On this rust-next base, median warm make prepare time fell from 0.72 s
> to 0.49 s over ten runs per version on x86-64 with GCC 16.2.1, libclang
> 23.1.5 and bindgen 0.73.2. For both GCC and Clang, the generated kernel,
> helper and UAPI bindings matched byte for byte before and after the
> change.
>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
