Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747150;
	b=TMh64BgH1AP7gBuuztmOdmGOocZMvWa6t2DXK9IPGy1Rm/RGsWk5BqrNFBJZOj7h9SS8
	 JVqw4YnVvlmE/BdBukEAvAR6CTS0pTP8Ct6OimgDFzSVrzAuB9ls0Ug6x/Urr0UrnbkIV
	 zbo9DiAWMnDsDY7NqEn4TTZ+F0I5QBy7QegGFVTTusJLhefOcwXBVavsX958Z8H7YAoj8
	 qfVJ/AXh7wp6KhEps6ms6HUgH1y1NxKrS9YqAY0Q+hNvyksyyy7TsyuokMQ8sGeGcYyn5
	 +qKOaAMzxfOb6kKOqDA2KKqEU/K0jOIwW9l4dkbOCgTRYz6h7BkLwXX7wJUrXpYLOeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
	b=zEvYSPQQYE/khtwDSx+pzDBPXulyHqiYHOUT6pgn5yPAblc4O0uOD8InQApRGhJyMLHZ
	 qJ87MKTY68PyMW65F7G5iyJ+sl6EPn5go1EMOzuMKf/IYPtLjWiSfysDguQB775gO3qnp
	 2CKoIh4v4Sd4gXwtkFEG0UvKQllO0WXhroy/aoThg0iLkM/lzSq/86fK0OkHN2kTnOcnx
	 Apdc0l6fr3a8D7moYbZyKyCKkFCNe88+qji9lqZP44U0c6hNaZGT+jeJPvsdHQt7wfzE+
	 GUbWY84JWpoKPRUmWHx3l0INiCSItz4XPBCecSOEp1OP8xxI1u2KJNZkCnoGi5eicZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453BD606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453BD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8688eee9e57so412400a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798747149; cv=none;
        d=google.com; s=arc-20260327;
        b=HUEOmdq6BCKyTmw5sC+RW814vqy6CYO6QfgGxeyjU+ZUlniIU2S5sqEpOXp2TzejE9
         FcOf/C3pwCqTO02QKzp8F2+5oxr8AHO5UmZAHW7GL6BbQH9wvqSjqy6kWge3vOTI8oxR
         Q4yQuKfYNKq9teKXo3a0BKkN3spG2X58iHrebIY3IxCQxIbt3wLsy9LdUzco3Wqhu/nh
         MixYXxj/4zrwUBiN6nf6gYBM9OdZd1Yfumlynb6j8vUaXcM/kKg7foBwgCKpdZQ4fTd2
         eVHYzRSL8X3PNcOxEsmTJz2j/tTwz67ZwtkkG1Btbw1rsJkv+c42As+bNk4I2KBPZwak
         bCXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        fh=jrL85fcyBiIr/7l65UW7uCC4gOfw+CXJH0I6iUZXWto=;
        b=j1PV330YoA0NNODw9RPU0mQR7QItCQ9mPBMVzSGYkXFY/l02wNALFqFEmg+u0a0D27
         qfLUhr+xIFfngCsAxTOSlz28suBnPE4og/0YYHKGVtlMv5Fd7StGJT/RY/aPvPMv4jDx
         7yNLw22P+J733hjyooysRnUprAJCqBlv+J9dgpxDW28/kiXA1/8gUnE3RrAUc6TNqPfu
         FkWoSfU4UYewEUkGDNxXFZqk/jkZIWulHKR8TLVzI5aszQxSs/j8tts1qViKeISUVUkS
         EuN7sf9kpJNbtyY1eUnjQTZEQUPFKpgxplPu9gaf3zwTRnimgAGxFeMLCU7eK/6QyDwN
         mC+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747149; x=1799351949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=CDuPn9VGMDwoddCMvP/J7OQnw5Tsa55RvZPrgVowKkZpq+Cyki6jTya3um22/5eTfG
         tqw7XEV1HfpU5Iac9X08tPFGo065T2mJW/+F6uNIC0PQfhuOUDfuwCgrfSdotO90P/Kl
         i3oi5FImTxA/ef8AiyCazfXkLMR8nciXamXrjs87Jl1hO7iYkzgwoQ66s6pCFOBCnw4+
         xLSGqxq8rCRbLwuolC/GSOysnPxPnbfxqUYl1gO9QDZwkYjG4bUlXikHuU4ePgopuaPX
         q5wpVPmcIcuAwaEENR7w0upzUouwbTi33L1kjRTUXAj2x96Z7FhLjK8SLJGLjSpb5jVI
         mquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747149; x=1799351949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=aG/1UeEq9XkPYYFvWKEFf2qDgVKNNvhBnupLt8gsrJo98R8xLGdz1wl0uVT4sMwgFz
         2RiPpgrkQbt/ngRucsM1YdRyLvGSVTW7/YY7s4yM7+0HuX5xomYt75yGHB5XTTZ3epVo
         mfR38jP4EuTMPPSGSeFe3KALBSN5RAW1CstEvnajR08sud5lYEw/jR7OZSxM1ogegkkM
         c96JNHsG+WsLRjSTps6bjNB6r0v5pyLN57xAp+FXYJFR+p/3hqeOy1lZCl0ZgKAnjYp1
         8EsCc5+IcKUQWI03LUycwrOWihTWW96T+9vC+wRs1DB+TY/dHwEbbnBSdphqydK5EEYx
         GFiQ==
X-Forwarded-Encrypted: i=1; AL+hErGCyQE/5PR1YFnCOth2p+NApx178BHFLAVdA4CfaX8Ci0KoCZO8eL+pkWFMBgWnb3YNsEdfUnkDN9ZEK+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf3SG6yd2yeErleJdzMmn0FBFLh0y5B5X3NdfOSB5fm4I2fGoO
	oUflU5NtxUVVUBVIL0BVgZvr5y9wB/4KnBQh1rn0opJ30qbbcRqMzJZne0es8C4RQXwdSQXWNBP
	Gm5jyvZHrXyqjDgftPh+K7ds/fmYXyqY=
X-Gm-Gg: AZFdTZdCUVyQMoEXJEOsqt5vpA2UhQV2CTodO04o/IvPB0GH6qYnBwvBXT77bn0vTMm
	egTMrZnbMkkzQhcBoc8+vOlJCabObGDl/2aC9fGFy/k6UyvQgQ3GVivuxJJukGOUY04NDoHONKt
	OTJHfylfrsfj9Gavhlow8zc8rtB5Bnsdpin8UxRDGOZ4SbcbjJbKzWyc8JADJpnmq+NQ0dQiF92
	Q6f0PGrqpN2T9yLMygFWmhmIQ28lLGzOFvjqXMYzTbjbXu2OOy68K3cJv/ZJWfunLJV5jlMGIXX
	nsrWGF7wR6uJU1stIAQPwfHhYVkh/kKhlxsSmFqwWtXScqH+MYCyofXLxRXn0vXMl+tImGGMhP6
	rCsIoCZHnxgvWFLlkYl60wezBMaqP4XaXqQiqA/R1VbgQue8VpRcobTuiLQ==
X-Received: by 2002:a05:6820:2221:b0:750:41de:2dc0 with SMTP id
 006d021491bc7-75041def8c5mr13636457eaf.13.1798747149096; Thu, 31 Dec 2026
 11:59:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz>
In-Reply-To: <20261228171740.1393396-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 12:58:34 -0700
X-Gm-Features: Aa3M54oSqG8hNwUxZFpblLPJoz_bPo048A6jWSKaNOpmqpCoUp6ktRBKPucWoMs
Message-ID: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: leow149@lucidmail.xyz
Cc: ulfh@kernel.org, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

On Mon, 28 Dec 2026 17:17:40 +0000, Leonard Widler wrote:
> If you have time, it would still be good to know whether Wi-Fi probes on
> your RG35XX Plus with plain v7.4, without my patch.

Yes, it does. I booted an unpatched v7.4 on the RG35XX Plus with the
mainline sun50i-h700-anbernic-rg35xx-plus.dtb. The config was arm64
defconfig cut down to sunxi, with rtw88 built in. CONFIG_RESET_GPIO=m
was left as in defconfig, but I had no modules installed, so the
reset-gpio driver itself was not loaded.

pwrseq_simple binds, there is no "reset control not ready" error, and
wlan0 shows up and can scan:

sunxi-mmc 4021000.mmc: allocated mmc-pwrseq
mmc1: new high speed SDIO card at address 0001
rtw88_8821cs mmc1:0001:1: Firmware version 24.11.0, H2C version 12

Thanks for following up on this.

Marc
