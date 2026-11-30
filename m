Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033448;
	b=T7wU8r3mSYy6we21XRryYn2yy2lOH3U2soaVIPzjyeSCoiMYFfAPcTgSh4cGgi7yRC2N
	 C1twLPv+4s5qu5AsE0FVquwcKSXb0iMI8vMoEcAqQ0GLgwEm3Hq72t319Oqy+Qlg9Supg
	 HGPvrxEHY/jYrvO9BlsUU7wHsGAJ4RvwWlwnZuSn/QIArHc6wQOiN1PkcaxfXnWevbc9i
	 GYCNYepJGXJcd0QGp24vn8YwoTmLL6XXY4sms9ZaX81K2I673lK7KEcPAcxsizJTGlIqt
	 2zGefZ8U7bAgvkUAKP8Wq3/vqMcHmBI9oSGEq+dsDy8G+4gbTS6r0eEHE/5t9wviyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
	b=s/CKfrwfv+aH4nVfVE5qadIrO6j+CNqdNutY9+ivma0PhCj66Lfr+spNN64gtHxNrswk
	 6u4A7lD3LwiD9u/9+ZfY+693ij3LDDoTgqPMVtWTHhhNDjQIwIuXdKsHWf4EZtUkWAiUr
	 z+U8wKdIdxP7R8CCni0dXQ12tzvml0Y1hk/qDcbe2a4Sqx584h0+LR78od7gozTogD1Gx
	 z1QtUZ4Qy/2LSG7ALrq5/VV/cxM4Jy2GUS5eas9+vR2KEKpXuEJVSB5ui3z3toow9FndU
	 744fSYb+etNfoOsvBpcf5q+cs+DtMJGheQ6IrcdRm5aCK372TYOB2aO8e4AB8enpsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XkDytMZ7;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60002606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60002606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XkDytMZ7
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso12005202a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796033446; x=1796638246; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=XkDytMZ7sBZsvSc9mjlh3Z+pINjYoIGzEXXeBl1cUwO0aJbE194+DPEcDhvAhiLsJM
         VsT+EzHndAj84Rd3M0zfwtX3uN/+U/396jHBHBdyAAy3ZuYC56eCzhLIqzajpj4SWrAt
         taAMtOuagxE+JsW+6JT/BbK+MIJlOwC8ny6sOb3UcOs+56gz9zTcp7QiqMa586rrNJdS
         k68Kx70qt2diLvLxVSpYU+Nssd82gTZq2wMdUJ8g/aiUidFBMK/GiV8N3gJ/hUhYdqQ3
         XubBZT+9AtCjSfQTz1NBMGvZ9NtZ23pEsBd9aQgtdr7hhS6NAXwuc+rkY5IXGRztqNCW
         ozYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033446; x=1796638246;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=UTO03rVQdrlWI7Fl395G+bZARKvo4ugUmwYdl7/GgchfO0r2JcP3B2Z4vNXMEdkq5x
         4s9h27mCwBBS0FBzoU/AY9fuPPlh9O5R23K6raVN/0Fi04AeO4pc1vE39hvcTM1/Q8LW
         jDWGJbzhashaCs+guiRR/suUbZe5tlF69i00VewM+1t9RGxnW6gS11BYZilgP9NmXISC
         TnCiVSUepNUSkv2kzT+7BAVpIUM7NKTsiK0Hr/cvwANY+B7G/Zg2mpI0+60VmI8w2p7I
         t3wfw91Dv9xSNd+aSLKFGpgpS+PNmYuCMfLg1QqkVGdvpKg43RrHy1gLszCCO7jCFEx4
         mRBg==
X-Forwarded-Encrypted: i=1; AL+hErFBjlNJNgRj8oJACbJ+OqeIGDqW33aO436PZnGmWiWZissgTuzQLbtCrApjPuMM49NkzWHvjpH4HilSQrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GxbpoPoE31DOX1lvTuna4fWbZxa0O+ZVnJKlToa138y4yCjA5
	wcHAZwx9Kp2XGfAAeEZp/UoEDNgvGE9TsdQKs+T/I7i/yALax/AB3NDGkeA18LJhizM=
X-Gm-Gg: AZFdTZe1L3aYnyRaGlCm39cb9ispXdIPIwZK0d6TXT2LakRXXDoHPgK8f96Me5h+sKG
	1PmQn5gc6lieEv3aEdZnkRpKFxsfaMXkR7MeyrtX+uiZqL2avRYabSGoHY9MN0V/bvdc/3u+PS4
	8ocxNoB4v6/eKU1IxWZf7SSCfP1JgNgPPBmE4x3U+IsHCXOw7NyGZX9Qsm1l0gQa7s4of0BcRrn
	+4x8W90fjmLhJg92xIr6um12qUOf5/MtC5uuwtyQpWi/pnApwyN9BQsw3/Gvql8XmF9REV6QyWf
	n1QTIrDfoSO/GEplblQEw2DQcHJ+vlj2wFBLsqObAqQ5mtImwqwBqCLxt0uQdZRasGv1gW6TvWE
	cdeAXo3wJV8+UzPsobrbUK7uMD7ghQVkXnuV07PR/Pg+W/G2fUkIVmM/oiS3XkRE1yxrzARuubU
	vBt3klTnBZzub+piV26oZHWJ5qHhGLL/T325u2NknFSkSXGtSIsOQxY5JnQ/Q2wEQKQ7BGKslrw
	HgiaZ/jsvTZWsI1gFeUVaMWaBVrYHty6+FmAJDUwTozVnIUBPSjdY6tpBf1PweZB0Mu3qTQBmg4
	5s0KyDZYFp2iwwvgD7GSXNigfZS0gtHIoddF8C5YjQeVidc7Pw==
X-Received: by 2002:aa7:c0d0:0:b0:6ba:144f:ae43 with SMTP id 4fb4d7f45d1cf-6ba37c7b138mr17720521a12.6.1796033445763;
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc252f10f5sm425a12.24.2026.11.30.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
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
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
From: Jerome Brunet <jbrunet@baylibre.com>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tomer Maimon <tmaimon77@gmail.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130090802.714600-1-william@wkennington.com>
References: <20261130090802.714600-1-william@wkennington.com>
Date: Mon, 30 Nov 2026 11:10:44 +0100
Message-Id: <179603344431.3767986.8615044740354238245.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=799; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=W41nkT0FTcjCA0nVBKkI769hpB+FeOX7VazBJcp3gJ0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm83kuW/eA89ll0wvwMmV+nXvZe1kg817HgHLueCbdmy
 Ny+yWdrOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjARC05GhmexJ36fy/BoL1RY
 f6Ty/3fhYHWPSv5CrglOr+Mt9sjJ6zIy3Kh7Xvotr2y/j7b9JVlPLZM5AToyTJzFe6N3dNzkzXL
 gAQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-11-30 09:08 +0000, William A. Kennington III wrote:
> From: Tomer Maimon <tmaimon77@gmail.com>
> 
> The NPCM7xx clock dividers are programmed by the boot firmware. The
> driver registers them as ordinary dividers, so a consumer that calls
> clk_set_rate() reprograms them.
> 
> Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
> keeps what the firmware has set up. clk-npcm8xx already registers most
> of its dividers this way. The SPI3 divider stays writable.

You are explaining what you are doing, not really why you are doing it.
You've got a boot firmware that gives an initial state. This is fairly
usual and we don't lock all the clock controllers down based ont that.

Why should the kernel be unable to to touch these clocks now ?

-- 
Jerome

