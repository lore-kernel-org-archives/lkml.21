Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871176;
	b=hudHZW2TgqeK2ZJXwvWy5V4mYpwowWIiegSlvoniAvoELB3P/9PiIjuovv9iW5uKe9yq
	 j2celsbXa9wMHXi6Rr/VEqFpT/YStrZxClmFV1N0wgmh64wb+42LCjgKpKom8e7nQa7iQ
	 TV28WGPlT3KI+KRn64XTnuOeEn3Cd1WMf7K3d78OT4/BXDAkz+dw3QCx2Ly6fGMedt8cG
	 yozRotX0MgwUT9I9QDbbCsoJLSh7+6TkCWajrqInv8oPbywupi7fYsBQPyxPool2XO6dP
	 PsOiuWl+dODViPbkWevy0HlrN0cAYm8seCUcSR85APYuQQLfaYY4sjFu86mPq+o/hNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f42BGATUfOvzGJXLEoY3AhB1qcoOKzURjXJptU+OqPE=;
	b=is8MPgTBqzamIdyLCOgQsCcLB2R+zgm91txj25WIm4I+zjQUIpiTVGVx29NzbJ1xauFw
	 6rPLicjjYjb0kFsoccbSKVa9xbK13YnUOz15BwIOR8+uihJ03TavYTbPP0uQaYc661ua3
	 nZKjulspmtxxHMDQvbTBIdcVTMjoCZ2u7vaS47I7dSPDBUu9fp0LZb/B2Ct6Wkpa/mOeB
	 QfFQki/U/tnw/Wdj2YH7CqnjAiUGFYAzClk3KId0dneaaXDwSp2wvtRR17t985Gm4JTjS
	 LXFCzbQVEXIBUdw996QSCjPuH/Fhx6fmylNt2XidR4e71DDb4Nnv+BwwzlGlPk6+v5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CfisP8nT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58053606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CfisP8nT
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5719656c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:39:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871175; cv=none;
        d=google.com; s=arc-20260327;
        b=FKeV4J/d4YoZN6Bey9CLopXJDFzwGlWFdbkmcsWt/fa/ndt7sLATJJnOIAly5i/Bvy
         V1OHayMSHv8RU71+4DV8zKC9Yqff7G0g14hQpiF/amRSrLWlTu9APNfhOsFK6BvhOqeL
         ZhUAxGuIuXQPbDZRQtbv9k8tv2uy3wTOY9G+w3EGBXcODv+MWEiKHCT8jKhYO8cau31z
         9o1maxL/q9C1q2WjU/NZ2kKakEsXk8YqkuqkOjxSrmf3unjXp5ViAZsXppbc2yK/9I2w
         6F5Tzko3WkCeRQ1RYRGdWcrx8RVpQqD09GqTDIK/tZEQ/o8AUd453rhbbGsbi6NphSmu
         IMeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f42BGATUfOvzGJXLEoY3AhB1qcoOKzURjXJptU+OqPE=;
        fh=B7kLaAsSV5Z9haun3rXQRB8PCLTi+OxQDX1MMuPl7+g=;
        b=Q9pTQfe7ZYKXUbKmP83leSHUQeVoAheCssKnmmh1eZCQkCzkLYSCQ/oSPtQjHemsTl
         rl3YMkuVEjzY+a3V2WVE6xaxN884I0pqRqpHD397Gm16wYRAKRaudt3/+LK4g0J593Ka
         WzoiW0kNHbwonhCqsodDZpTvlgjNxNT6tPRBhAYh7cgLaIKoPm0RYTuYQyF7B/7IvHj4
         vOawFCQxDwQ8Vfipim5ghu5xQsExLjTM+dP8jBB4S44opCBa1J7vqBhMX1OFHsy1nNiw
         UsPLmjgau4glaNGehIW3CbVtgCSeriz16S3qL3nXCCDLIP6IuXHLZ8oBWsgQ+l4R4r5o
         lHdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797871175; x=1798475975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f42BGATUfOvzGJXLEoY3AhB1qcoOKzURjXJptU+OqPE=;
        b=CfisP8nTiyF06DXKTkN8QLA8/FXkfKR3+kvBiyP4Wjcx3DYq7csiTRHEyOaVld8A06
         oBEJwe7YAFIMaSxRLoJ1uH17ZsgvAfuEUrVr1jIUQF2A8eG08QnOObIUrJ5RVW+Rqecv
         g8jvtTDg6aMXi5TVNOakSBkAL6W9WOmcWo3KqmytHIBcLzqXpXsjix7fF7Ggn2tyBoKL
         9TejwZpox+CRFoiLfEdZUHTIBH94/ZQCTM/p/GXP7FpVDIEsjEUHZfhZiGgcEv9d5exc
         45Bg3D5OtnpodR+uw7zb2BZ3kec4OGcCApaUv5OlvnJi6YH7ZkoK4QmED6YkaRn6duMd
         dNIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871175; x=1798475975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f42BGATUfOvzGJXLEoY3AhB1qcoOKzURjXJptU+OqPE=;
        b=IVoEG9EKZ5ixInyYLuucsMDksHmy9j54q8T+ef0Dc4vZ5PcncP0IJJtFjH9Gb8KiTm
         o/KBYXXFKFaE2Wpx18NRA3RkJD2C7ezMxPqGIVu28I/twTu0xvV5TONkKAHD6ziQZYEu
         SkRPJkK1LYLAeQW/FBNXIRSzX4Eqg7gvXnLE3rxN/+0KaC0MZlf8AT9diYmso9NkeVa3
         qhIYxd1AyaJx4VP54DdQyhWJXtGNXzbuPTFWVZOK27ohOsldP4NpE3NbaPyVu86ZYZBB
         LCEVptgmZ2J2Fxgxn87Iak+UouiE3CPgrgpSPcE/rm6xKjKsoKK+ANj5pNMvMPPzBvU4
         5Ckg==
X-Forwarded-Encrypted: i=1; AL+hErGIm63MgxK1rsBmXguTc1PLwqSX/uAzLcn6eveUVbznUN0wWdDyQ83kDZlsv/pz/htKsYO4EEMqJOLHnpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE09BSua1WNw5gcPYb7L6TcKCSf7KBFxsQYwuBzEDwabjabfcCL
	9CDWEq8/9OLl3DDoZH6KBEfGri7kuQtceZvKWftlo8Kyn7mqP+s4HMsK2sNbeXMycweCktex2WC
	okOhQloaJn1QFj265q2frE507TrYfmUhIU9KxWqkj
X-Gm-Gg: AZFdTZfW6C9CEPRubrxQJmrsrBu3g5S41fy3EakjB4iyT894ApZ+R/DqxgTmF5D44Ru
	+x7TzWjz5z14fJDZJ3e3RC/H98ApBGhz3RnlJtvGPBbfHV0cFlbzODy1+otpruKQD2COCmihr+A
	FCtXxEnpAZYBJjspOgqvDx38dx8iSuUoxZ6csXuVJAFbzp9Xu7W0wsPP6pE6r3Nhn0Om1LgpClt
	/jjnwEVPnCmCa8husWNkoeT+R8rBeWU9T981RowdyySW0C3UTclilTYJDWCv4l82PPi3mu6/k7W
	4553ZFUOYqhbjOAfInArfVcWU48ZBhI2UqgHpFYoNa7+LWlMAylYWocLmd1EqOZc3BbPr7PgUN2
	8IQL5Hv+cT0E3zzGeszLTyK93gSxHRWCoBiY+vdHAUEEQGYgWSqT+XP3UAXrT9pD9kbFeZVGJ1o
	NCvIzayqKZlomiAVIRHoMODkUr/s1QRZkD9w==
X-Received: by 2002:a05:701b:2714:b0:1b6:2e5c:5464 with SMTP id
 a92af1059eb24-1c14fa29c5cmr8521353c88.18.1797871174576; Mon, 21 Dec 2026
 08:39:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221154855.331776-1-glider@google.com>
In-Reply-To: <20261221154855.331776-1-glider@google.com>
From: Alexander Potapenko <glider@google.com>
Date: Mon, 21 Dec 2026 17:38:57 +0100
X-Gm-Features: Aa3M54p7r9KejN158zLYZTekeNQCJ4uw25-SC_6YWs2sO01GpC0SbrMZ12-_ZHs
Message-ID: <CAG_fn=VqsOdFJWKU2FEeeL3TWzxJNqK_LgABUSVZqkYsitmpyg@mail.gmail.com>
Subject: Re: [PATCH] objtool: Don't add undefined symbols to symbol_tree
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Petr Mladek <pmladek@suse.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:48=E2=80=AFPM Alexander Potapenko <glider@google.=
com> wrote:
>
> Since commit 81cf39be3559 ("objtool: Add empty symbols to the symbol
> tree again"), zero-length SHN_UNDEF symbols remain in section 0's
> symbol_tree at offset 0. Commit 16f366c5a688 ("objtool: Don't alias
> undefined symbols") added !is_undef_sym(iter) inside __sym_for_each(),
> but elf_add_symbol() still inserts and walks all prior SHN_UNDEF nodes
> on every addition, causing O(N^2) runtime.
>
> Skip the alias scan and symbol_tree/symbol_list insertion when
> is_undef_sym(sym) is true, drop the redundant !is_undef_sym(iter) check,
> and initialize sym->list. Section 0 symbols have no section offsets and
> stay registered in elf->symbols and the symbol hashes.
>
> With 40,000 SHN_UNDEF symbols, objtool --hacks=3Djump_label --link drops
> from 11.9s to 0.01s with identical output.
>
> Fixes: 81cf39be3559 ("objtool: Add empty symbols to the symbol tree again=
")
> Signed-off-byL Alexander Potapenko <glider@google.com>
s/Signed-off-byL/Signed-off-by:/
