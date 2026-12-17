Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549892;
	b=sHYq9quhNOaD59sCyZxFdbVWHw0rjDLp7LDLctTm/j/aLMng+Ml4P2KOhHO4PLC7AaIO
	 R/urrmHKlSzSr1e49+XP5G4F3n4lTnlI6wfk16iCyUK6DgrKliG7OmmRLqhlLTl6cJoo3
	 mSlB2sYH039P2lZTvj7FVhkQlHZkJa49k8Q+EDY77p/h//3NF7I4zWUAsBkEEYa9Jqkpq
	 r+4YnCTaHSUtEWg/D5/NOjjpUqpZDYwcBEbh+iudOmdwfO5iMfmWfFokfk4nHHgHOoL9c
	 e+Qo9qd/rG6TLD7m2IEVf7Hraulmv5A09eazCyRY86C0MwdbHx4cd8O5y3uSZAnRWsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
	b=HztbmzVSHSfl1cTvqeA9NkJgYi5MaUXCtgo0AMyl5NAsT3JxIIDebI/iU1wvE7CEG7Kz
	 ao2CkIda2tBGLZwqhhJD5nFokmilgkr+PCFACBkgGyhDyIZ7GNNRfidR3PmoIvYEFcRYJ
	 5dkb02kDbxXg+0dfmc+ooxJLnh16kNfxgLgp/hDLqH8ghn+EOs35WHIOIPnl37a1ymI/s
	 CevY/NYo8YKIn2RHwoavfCWY6qsrZwuSadEKxlF1rAmp9OCVAYvlWRu5ANltnzfxRbEU2
	 0Wmu5eP3lV1+a04Gj45frIwgD3JWYfaDnJGZWi4NtJHYto3M/PtZTISpe+9ssQFQ+0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gto4tkPk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B000F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B000F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gto4tkPk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so38935f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797549890; cv=none;
        d=google.com; s=arc-20260327;
        b=CaB8+mkS4CINhLjIPRnN4RiDHBoBvlL660gwZL4OK+AdjGfnpQOrXas+T/IEwOlfBd
         RIfjAxFHG8KtxsjkMGljLHrEQf7IXzp50qn9x6C/bRmcaPNsjZvvI5NB2jDJb+1iqzCf
         ByaXm6R16tStgR6JqleroNQHEBmbzkT1mmKLOBt88IG7M7EbEScbNAzY4/RxuT4YUsSI
         CxbApqD+TIVGvgCCL34XeBXv9E+BEMtKpbtIHQu+aS0NAeh4KJFRSN3Y5T2i4CtEIDI6
         WqAf+fbQ+RdpV4jk+6qhy9XOmk8/dmmqunYL9x2AYapgBesz+EqiI9XHrw/Fuc6Xmff9
         3uAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        fh=SDkPrSKJERy5prRLzAD99rPs/a1DiwfO3qn8vyG2Vl8=;
        b=lBuBF4fs4tSxxrrRthtsGExc03LHNpqLSh04yPnLCFmCTnj+UX5d5WqE0Rk6rIU3JT
         wKEIk3Ii3iOC9ffstmJNSevmQY+6JzH7MePqlq6XzQAqNiX7REvVqlBFyynWFhM5J5ln
         dB04dtdzDhH9DdEmrhL599Sdrloaeb3QX17kL30Kjd0wXLg8pAnkZcoW5++GKkwOMF0C
         mO6Ax697o+pnN0/+1aER9Hbz0iVzBN9LKkriJu45PCzMU78VqBZwJs7XXERckEsn4SIO
         lCDb3Xz+mZW0akbA5D0Isju4GCyWleCzbThrpkkfRyYzpByQwjk9KUu7f9+dYmPL59V8
         xHVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797549890; x=1798154690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        b=Gto4tkPkN9OU9HycZns0FAXMs0cuV9kV0BmMNmPTPaKWcju1ZnpNBnam0x+wPjXI+7
         18g0Abvsg5uhTmJBduL7Z0V3P7FsndNG7fVdTzhQFllWATi5IvQDBfZ70HmrWkT8FIMn
         z0TOtWw6jKdjf/AIXvYHEC+Dr6uXphzmVkxEUuJCBP7C7IukGd0AGaG34DpGBjHggfVw
         /t2ZpcwMsyWQ5fQ3lvohU6aMFTTRhF86x0CVaIUjS+7fzMiMHXYwA5xJ9ULnSoQ/ihDN
         PQ1e6CUHQdBqLAmnwKpH6xQV5Cgd0Jv6uhej7MM2Meh+gzxzkyK9sYb73uqDlm/EkmlV
         MfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549890; x=1798154690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        b=dj2nOpj9p7DMzSVgeGiJu+vkoFaryKVhdzNJ3seGXvloVmSZDx6bjuNfSsAgAEtgLd
         ctAWJ3Qsu/THMz9L5iYzcKA78FxUDLbi+bhyaPbLUmTDGO27mTpoYmQoDyJSPsOUy/4L
         aaQYXiEcNFX7vAZDM5TMPtpxVVDJ0Qh88UtMPTXvK2KLIx5cT1fwcDiAMfUqZFsM8kAu
         /htiKzgXhzVw9ANZQyObnZxYqcXXTL/L+j9gGGXtm8vdr4dcV4s8CjGEsOYPa0ggDY1D
         K13zxFPOPljxkPhmopdhUf+1BsjaDpAIC8OUfWrElhqDb07Zry8BrNmeR2ui0ZvnlIAi
         4yQA==
X-Forwarded-Encrypted: i=1; AL+hErEMQP53VovXdU9x0nKw0tWfzRLk/HdD1aJeHaOsrXP+jfGSUi2LjH9hlAcbnOhepaexErBw3wn+RyjIqlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPtoq37THLNqU3O9DK+eqAgNBUtRe6GgoSP9aF73daJRN2oveK
	jcpgj673+LybktiVnaSkaX8kzG/GM59sqbmxnR1/Mcz3/vnzBN+LUFe9mHsqKsJ5MJ7TXr9d/xz
	N2VH8w7CaZf+8M9i9elB500/hgJCBdnisoefW750Q
X-Gm-Gg: AZFdTZcWS89c0VCntj72ClMsv4vBRIwugWGURj/euHgJMl7HIRHLw5sSEkcu+x6RkDa
	HQ5/ybECEKLNl3XdStYcpaWRLJFHn7iLcZkwtZPg9w+KuEeHfmamIQcQSS/8XWFXaX57tS1sEfH
	1T3+Bq6nn2OT9nKME9jYyhGYPIcrfHsfkjM7TnWIdmdOh61Jvlc0hg8vdFMTUf+sEaQWuZaGwbs
	zTjM4Cuq9KdEiauo0PcGpgfqwFtim0XNSY54TZ5NLr+apxP/ZIlnILJIyvqQ6vEMgcGfJK2ov5J
	7tcBXO2qGj3hOczTZGO/s7SKfFcGrWjhb0wYGZXXUtR32eE/jXiFE+XbSem2Rb6kFuWt4nwewhW
	xLowo2P536LLqVOuSuOPFziZY+xar0eSDRAb7m6hhNWdeVwztltrTJXgvRwwaP8m/Hv/I7YTBVg
	hZeWHNRUuoTMd8Ba+2oVJyDsfaIvLltxdukDs0aYEXfnyhAouhQdoZTvBAU8CAbuCaJ8XiZJT6H
	za9Qj8G4iSGjRuSI6R4+nacc47VUedN6bjR3iN/Cshgqd57CIxYEo1S/n4=
X-Received: by 2002:adf:ef8f:0:b0:4e1:419c:c1c0 with SMTP id
 ffacd0b85a97d-4ec1e2380fcmr4872899f8f.22.1797549889530; Thu, 17 Dec 2026
 15:24:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com> <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
In-Reply-To: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 15:24:37 -0800
X-Gm-Features: Aa3M54oLMbiVxW0kuqx9FOXQylGczUeXLdHK30ElWB_7M_Ilv1rUoR61PHdg4Kg
Message-ID: <CAKwvOdncdyVCtObxgSLr9wgr4pec6Zv1TskTmC5ecUicc_QvpA@mail.gmail.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Rong Xu <xur@google.com>
Cc: Yabin Cui <yabinc@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:08=E2=80=AFPM Rong Xu <xur@google.com> wrote:
>
> On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Yabin Cui <yabinc@google.com> wrot=
e:
> >
> >
> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel bu=
ild")
>
> Do we need this? This is a size optimization rather a bug fix.

If you want it picked up by the stable maintainers (we do) via their
automation, then this is the correct way to do it. It's nothing
personal, and not a critique or issue in the cited commit.

--=20
Thanks,
~Nick Desaulniers
