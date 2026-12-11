Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979547;
	b=dypDhwkajHUKXHUGyOWKAIkSM42ct7levKDFqsc8qucR6VoBknl5XLyUUgGAE4JhXD4M
	 1pUFL+G58qlBQhkZWwNZLqzjTChxCZDEsi18DBFK2CBi3zffy9GvJywHChb294xq+b+tP
	 FJd1cdEzCBwg8EwyNbWMPvEJWHunL+cqDHk++i4B/q11fk4g1NNpUUvnQTJ6fBbn4xeii
	 Vic4wiAHgRlppGnEQanej92Y0k6gyTDzuWsE7z0b9ywJRnf4cHqt+V/k0pH1gH3W1NTSq
	 O42NwrXWzefNpZo097ji8PCQ863d73APv7ZtiTbW1qNuXH00UUbwMNYTpGAFd2Okqrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
	b=0cSIebdXtIB6bArVEyW503vSjSYzxlq1z5VXmmZygaqVFghJiPOZLhKcjyqoI3r/KAA4
	 z9oZhpD3ZioiCStG9WHVWs9YvCRHZYiPI0BCx6aIWFBiXPwZKL7QQEdAD8Jueh2nVHxvJ
	 d8JknRyctqcWLh4G+TgJ35ZiSW9edQx8WiFyuHgcuPIfCtQ/rrxIYlOhHyNcRMMiwqsPo
	 VKt6AKncA969pRd9Pd4n31+IbzQN71nKfHfPpC/9+vWsZOoBu/EAHxIeAsXhMOMjCAEHw
	 piut0gHa21dBjCk1c1ENi6SVhDqPtJnsJ4sI+BPRTDuDL8tBO9NImPh3/lKvW2GqtsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34581606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34581606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so606865c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979544; cv=none;
        d=google.com; s=arc-20260327;
        b=Fmg8kkcHSBOyJYfCJ8Jj0+SdxgbCMFxHYactDNHaYmIJkG0edtQWr2W09mrlCEL7m/
         k5vWSq/f218vSxmSjRniohR5tML900pArNCuMgxkUpCzyZp3655kubMW+zf6rUb5jPZQ
         12QfWtukIPxKmduLPu8YQaNass8U0NIJ6nfx/7rnHGXxVTXX75TX256MvwnZ6jf/YHrl
         VETP0/FMHqSakobZmrtiY5F+Rp69fuwf8ll/xHoTVmUWKtZ65M8t0kf4Yz4of2Jti7+D
         EaG507uns1Cf1yaml2Zkgkuwtu/ex6uk5mEy9irrbsTz4bCmjftOk99+8/FzWXiVt4e0
         8lng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        fh=KK8oNX+oZHbAmNJYyD+Ukw+ZaGead3o04Gt3QO8p5bo=;
        b=ieSfH/bqUkfiFlIXA2141CDTCe1uwRRx7frhYw2LV9omVnS4TYQEOsUCKJ/N5WQGB5
         9hdKni6LOa00RUfgFSH+5jmrVvrJBGRxBuAylJ+lFqALhzL7YsPjNey/VYs5e+zfZ6vM
         7SzTfcpoyoKi3R1HWL4MRGn+7t0s5rFNOo4E6UYXgwUQfKOqkW7CnuTgIdmYtNJ3LbI6
         n2xJ1lb/FceBR8DXiqG+uDtZMf6k6Shgpj+itSLEOlDXr+qu48K0S4geuOyM4zjOE67Y
         YeJWfjIdZC8nkYDrnBy1oJ3KJDSbuSVXfvbkGuHZpxObMG3WLLPqPPghE4kc+FRYw+E1
         aUVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796979544; x=1797584344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=mUSZrUtTB21jNVuuTzZSB0TGunMYFSRLWUxAu/3cejBEm1jfxsaEQ7cL/3e4wKCyUJ
         31i5Mvu2t6Y4DLotb6peFAZFpBH78u8smYsNL/kEFUBTkRFgdtHlQ77CS4tFValV52zw
         7KjOIHl/VqMcpRzRgbeefxNH3Eb99o5+3neIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979544; x=1797584344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=HneptUh0hnG2xnl3esEK1G9IxWUUMhCDPTmeCMT16WLxbD/5vNLkfUn/UtD1I1UlkS
         hhffRRgyAwvDLRL8fytr4Ki05eLTBRYykzhohJ1pZEr/e/SnNY96qrWWLfBEbutphKUe
         NWfVnCRCBkuHbaSVK/8UHxRER3JCILsKOmvDnuFWB3vMpZRE79eV+t1rhVIiYg8Dk69U
         9Nw1m5Z1JE397t02IdYsV6+XLT6WxyRR6g/fcrJCnlGV3ReLuckJ3UUOxmRySbGcC49C
         DVgHxhaNiTmgLFnHebbNqM8R92jACBO6UTdekYyv4d8963T1Cx1jqCNhJ+sWstbNmFZo
         6zJg==
X-Forwarded-Encrypted: i=1; AL+hErG5re7jxvq/hQf3wAklJAtFTthcMIRDJ3jOYiPE+AcLr2Put9MahUBYQPLMG5piWWjP4X6JLExw6rVhNVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z82uPqfEX6CmEow2rP7OKuE0vWSq3c0ej75cosYqrjPyZ8Ud8me
	37kDPVC3vo5ZLQBg/tJrUaPuPTLgzJi8eUo0QQTwgNuOTi+S7a2D1NyKeGDytAKOwHrYO8Hq6sQ
	UxpRoIhHzSvRiEacnb9GNOuYlqi+xJYtf8RNYDl/jLA==
X-Gm-Gg: AZFdTZeXh0suwLkd6wTA+Dr1LfCut5OWCH0PmyX9nLlXnsheYER2xFc6Cci/RD7mcxQ
	iWbiYsSWs6muLb3E1CrYm47PwvgH5JMliXq6IdEUAB2OvQau7hqKfCa/IQZaq70Rl9y++6WvMDP
	7PBX0gB2Vz9yBpbnycHTLQ6LKj4Ve/pB85QJ+en+ijtcMLvifpjwKn+acbJ8phGStHGENHh+qI5
	vwXFzslGZY4cPzZcKwgY8HOqugSRW8LZoWVJwowKrzfLclQ/1D3uucMLVp0T980wibQ/sEqCbTz
	7jGjb4z01iw8pJ/oi2QqKaEo5k9Zub5Hffo1nxWB+qTT9K66udClEnf3qsc+k5asIi3PmLZXrLQ
	kWY/2HwobHVRF1Tl9uARqnAOSQOwG7OML0VfR4PtSsgizPReqJlOfDYHjx7Ti
X-Received: by 2002:a05:701b:450c:10b0:1b5:ece8:4a48 with SMTP id
 a92af1059eb24-1b614e1c806mr1719913c88.15.1796979544097; Fri, 11 Dec 2026
 00:59:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org>
 <20261210-aviation-catcall-6e911dcccdd3@spud>
In-Reply-To: <20261210-aviation-catcall-6e911dcccdd3@spud>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 17:58:52 +0900
X-Gm-Features: Aa3M54pkwMQRYKYleiko65RKsDUZ5cQDhoPGUMwUdOijuF1ZiLEmDUshMqVKVmw
Message-ID: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
To: Emfox Zhou <emfox@debian.org>
Cc: Conor Dooley <conor@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Fri, 11 Dec 2026 at 03:54, Conor Dooley <conor@kernel.org> wrote:
> > +
> > +    emmc-pll@1f247e00 {
> > +        compatible = "mstar,m7642-emmc-pll";
> > +        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
>
> This looks wrong, probably the "gate" register region should actually be
> a reference to some other syscon.

If this follows its predecessors: There is probably a power on bit
somewhere (pm domain?), then a gate between the main clock/main pll,
then maybe a mux to select which output of the main pll, then the
clock itself. The clock tree on these devices is pretty hideous and
wasn't helped by some of it being in the devicetree (so I could
decompile a devicetree and work it out) and drivers manually poking
registers for the remaining bits.

Maybe looking at the devicetrees for similar devices in my WIP tree
(https://github.com/fifteenhex/linux/tree/intern-miyoo-master/arch/arm/boot/dts/sigmastar)
will help?

Cheers,

Daniel
