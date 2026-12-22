Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904620;
	b=1UT1RRayzCd8lnGT1FN7WB82vWykf5N9uqbyxfKH74rjTP4iTg7FwNkGtxYpgEbyBaOE
	 MCUxZKJhAKu28fG8QuGdx/NkhGzfsASIWF2SJetBU0Gh/iYdke+d7KmCSn5vocUQqxpRA
	 H/k3C4WahNDTtbhRFGKynm2q74KGwjnNOpsOj5TJvnkQOEaLpph77PuKCwH9nVLIpo+wa
	 6wpBls7gD5H9yb+nFYcff2zPeOrC9ljoVfjw87FE3lviLO5z5oZZbGFViy7prRfz/VMA8
	 QXxOkHS3c6YyqhAhxPwSMthN2Pe8h5hK3uB70Vm0pXfmnRr6aOu7MjIpwgkg5x4BPHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
	b=5C00N1Roi56IDj+5qoYlzCSgCfAzhxyli6F3sMoZadCJZeCpvUuitJd6sP96EaAoRoeU
	 frz4UqkctbSeatgs+nlLQyR4fn3cA2FCex7VMcNdXCm+K/fIQBCFNhYXNlIEIIttS9mhH
	 3rgNEU59Pn45PHV7J4BupD0sPLKi84b9HuWwBMWwP9k4R7bA4Pixj3gkO444BF76C+uI7
	 IHo8pvtXL8fkLiJGLupUJvo2qPf2uAHtS7grG2xQfs6JxxIsDkZIjayHenSSNQQfWtHKI
	 V1LZhJExgCbL5vEKvib4MvhDbN4uymbCjrW++OYfxa0g97ZcnSxUv/2mvOMdUeERHRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lMUO/k27";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534DE606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534DE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMUO/k27
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3be315bf329so3028571fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904618; cv=none;
        d=google.com; s=arc-20260327;
        b=Kx48dmXy3+DJW7MbTAf5t50qUTCLBReHDKwIJGjqukFEBx1GC3bR94Rm3jXwU5KDCa
         DU9g7I487mZuLju1rsNnU4EreRTgBq5c/XJF//f3Ov8M4QPmILLEAEdtRG0qgiz4pLmZ
         MzmR2iN1y8+T4KnbkY4ezPuiYSvEGEjsZDyRObbnfEhUCNCw6GlPDzAcwrbPA0iz0E/b
         2eqiPSbfxuxMjKmivz9d4wLzJLIQxJGvMmjwbcDeb80QC6M9fiYJJGuT7HwVBMIYA7ma
         BRfxuI/w3c1YvrjUbF7g6YJHHoySjs63PA5FN7ns9UAUZTYfTEXmv1gKP7Q3YcvqjNMS
         rVWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        fh=uuYN2GqOWJ5XX1rs9VivSPESxqM48OtlRhyNfcPGV8Q=;
        b=nM3aed3YOQHNnvln9mhol2IZh2czcjW6opk2Lhgnb7u0Rv4cmAO9HWr1/MeVPWhl3t
         nVtpPUSeT/9Yb7MwDW7k6C1XOgwwU6oYTlltAaO7tMTfJzIy9fZaxYogQ5qtC2METDLP
         pAEpPi8AiaLyNYujQBtUwSUys7ryiQKtP8aRJRzyrI6n5TU49H5JZMAn7DMm5oXPlTKQ
         bGk7ClLcqAnAgnJicsN6LkD8Kfstle5RV+HxM9/Ku9Hc17trGV1JWX+tNKQtfw/h7wb4
         ylKeLGk7ytbIeR7Zy9Gy6Tr5NIpv1kUL8vYJpEyWsz0y6JX0g7qPgpxD+UzjavQzqDwW
         5wFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904618; x=1798509418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=lMUO/k277H64/FleblYqpNtBDBphnFiDl4yx0cizs7qRDmCtcXuoClNKOiMT03qXlj
         mSV4xCdtUnamyC4+HnhsIyszfHNioD9Lx/oLBA/VNsBTK6saVYT398/llzbxf6R+5Z+6
         xNds6TZxJi9eKZIOEYnHZWpfqo5BhwVT7NzAg8d9aTj/7Ycqt7C8cUG1Cd0E9Ia6JSRE
         EeDip1zIo02POhm9OnoMlgziK8B/Dgl4nz5dEdtjr1xJnNjzdSoyx9qKLZtYd4a90gYW
         7XQ1aToRU4DmCFl0hozmjk75wRVxN5okjHlC+eiANyiNNFLUAQwwA2y96ZSBIFDA4IhA
         UgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904618; x=1798509418;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=FPxijnKO71kWL/ipSfx/Mr1zZfXfRQlKh6ZtnyPRO6abZBdOFHp6UvXEqRvwTOvLGu
         qKjDQAoI+BCNGZZ0C6NptUF6aT6N4o0Wc6XxNeUNxQkHTw1e7mtXvO4vPWb2AtHKGKPJ
         LQMeIQJB9xr7b8dTJuU6SkSjFAlpmXygUEZzshDZzBOx0PXaIkB0ejiZRU40V3UpbtKs
         2wIYAyrscs+R2Z0LDAgpToGTfm0xBLq1nGrSirg8LIjzFH1fIKVoKdsIaeg32rTbPle4
         Mlj/hPDil8C/U3Tw3/RClzNGoOB1j0q5TOvPp35xgOr5d0GpP/i/G/erkCGaacqVSslU
         jqCg==
X-Forwarded-Encrypted: i=1; AL+hErGDJi/L5gQaK3m10jxR+p+eEEj2A1GZbU5xmYUj4DJu6SwnEWGCCox6IzxDzluW08FiL3Z2ZoN1Fgg1aLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOY2T39kq8jLK5dkVrSTo/mefOrnDWr6EuXXYlon7aVJxEtmbM
	WoodZ5bvo0d4Zmwok1hc0KD/ZoZiyf+zxCh71GKfeHtM2KiAyADNWB8aEMaAmpHp3vFxlln3ZTw
	zw2rtJqLAkj1jOKftvXszHCzmucCVUTJvqxSv06A=
X-Gm-Gg: AZFdTZfpXQaRZName3fIB5DyrGvr3oLEmCXuMwkv6lOIO42bhFiaLc+sWp8+8HwBEgn
	HjEoNmHpk78ndINcZM8rf07MZM9rWbbxoLp4CkfkZXk38uI8QGujRjNMddgSgShtY/x0wzvDi0b
	3VmBydzo+U7kmhJPlKa+XGaqRWmLb9ZuOcuTEElea5l/aN7EXvUl5bPYFJvRkcS1uFkF3lVhXn9
	Kpt1ePQgpcQVkF3GlwjZcPfnHOQlg1Jdu6Ffg/XhO7cnZkMdf11LL9GLX8M94UnSFxngrZqRRaQ
	x8LQ5frFsg/GZHQUEaRq6rzRQyoaM4NKQsbObCOYrpWbxaF3k+7p7RJ/4bz+kciRgnkwS6frztq
	J7+8Of2g9N6dGGeybXPLVwoUyCj2dYE3LkE0vHkwek9GiqiIZaYFdWa4V9pC2VuTjNtRogkilkq
	p2J93BLCfGlWBZUEECjYY43elsWlXUPhTiVH6/
X-Received: by 2002:a05:651c:1613:b0:3c0:dd7f:8a0c with SMTP id
 38308e7fff4ca-3c254e04dcdmr1388491fa.10.1797904618150; Mon, 21 Dec 2026
 17:56:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Mon, 21 Dec 2026 20:56:47 -0500
X-Gm-Features: Aa3M54oYGvFjuQ3lpcBs6l63NuHtoV1Qwgc7H4q2eMLRPoBKKWT02pY6fT8PMkM
Message-ID: <CAESH5oc_rVt6LBOiY1-C-06B2=h54zVCX7KP1-mSeWGD=a91QQ@mail.gmail.com>
Subject: [BUG] rust: opp: duplicate OPP insertion can cause a use-after-free
To: nm@ti.com, Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, vireshk@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

The Rust OPP abstraction assumes that a successful call to
dev_pm_opp_add_dynamic() creates a new OPP.

However, dev_pm_opp_add_dynamic() also returns success for an
identical, already available OPP without acquiring an additional
reference to it.

Consequently, Data::add_opp() can create multiple owning tokens
for the same OPP. Dropping these tokens can prematurely free
the OPP while an ARef<OPP> still exists.

On 7.1.0-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
through safe Rust using the following sequence on a PCI device
with no existing OPP table:

    let freq = Hertz(1_000_000);
    let volt = MicroVolt(1_000_000);

    let first = Data::new(freq, volt, 0, false).add_opp(dev)?;
    let second = Data::new(freq, volt, 0, false).add_opp(dev)?;

    let table = Table::from_dev(dev)?;
    let opp = table.opp_from_freq(
        freq, Some(true), None, SearchType::Exact
    )?;

    drop(first);
    drop(second);

    pr_info!("Frequency: {:?}\n", opp.freq(None));

KASAN reports:
    BUG: KASAN: slab-use-after-free in dev_pm_opp_get_freq_indexed
    Read of size 8

Dropping the remaining ARef<OPP> also triggers a reference count
underflow warning.

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
