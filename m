Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584444;
	b=mE5OAVOyWgoLw5A5Ft/bdopqCDE++v6ZzFlpOa8IJO8rR7lK5HIB0GGVGcD5l4F1dz+M
	 MPIiTrQiOewGlMOMQOePCqFeJKN/b63cCnO35l9pGrxRN95abIo4gD4r1ns+KVQocHODh
	 4T014wvc38B9KsehCdNrHs/bc2tFWKQb1NHJwYOubWd0i6oo2LgfGnWQCuUy5I99H+pI1
	 XSkH++6s8dgkHjECqZ2fw/fI8U3Hhzsqz7lPhnxBlfoLlmhvBqN+wCgSerzQ/o7SS4Ghq
	 sFw/bA0ZaTKCVqhH1aRjqzFYK9v/RfAjjH47Gp6pLkwVy+BRkvhW1wV6TH/927zyjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584444;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=U7r6rNdq04OEqeXkgRXyUuKy0Pa+qLTU8CJOrh2XfPQ=;
	b=zzOS7U2l7BNeWMFGX4EC/z5a7c4l4K1xhKjTtKfBN3ITS4Lh5MfeirueNtZjNb5F5xx7
	 XEtxiysQC2aULyyOf7VLG3RQjg0TfooADujciIjxi9aUCQ+6hxIgHy7hZ0gmtBCiQZwcH
	 +Oi1zDX06qs2exFov/TAICqZMb+FDVqUvRddGhefBk+LQvKAAUXCe6uEraxjrXazw0TWX
	 dGM2WjG+C1qu7wcSISqnoKKQoYbZcJYTVB+fgmKK30K68iCM3VUw4/PgApnJmAsrkkRa4
	 rbyEabKke7pGVqNODH9yhZbvzGASETMeor1lBVEII5PtS77GZoL/I/cLhnL4YYgkKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE70606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so721649e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:14:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584443; x=1797189243;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U7r6rNdq04OEqeXkgRXyUuKy0Pa+qLTU8CJOrh2XfPQ=;
        b=C0wQG1IfjB49ei6KBRHyPyXloVFWRpu7P1o+xnYfj59yVvDWdbuR/P3ooI1WTxQU6U
         PmYYq50xkSlbaPFyx7TlMmQ1/CM68EZbf34Zm+hBxRpYE8/VDrqUEHWS1crgEy+Gzg8Z
         WMJqUDx07o8GD1aPnnZmuzhd1jjm/evJDD3qWVnBvWyP3zK1+Br2Sk3QodGzH1TkuORt
         jtW5ZpYWYScFKPRh1JUeV0Ov+O3wsmMARjno9EK9C+oIjAipTrRhWB52KVHMCnueKuQv
         3JXWu36n4znyNAWA301oMH1eYkQ3Maqz82xCRSEDFMdrDeqe4l04x4BeUX0U9VJVcPdH
         ZR1g==
X-Forwarded-Encrypted: i=1; AL+hErFHElgpAbXbbAsZdPkX0tC3/d7bqlJ/odcylu+oYnwKTzvKmq68xw5oeQaTLHFIMrBxsqNGPJ2rFRKVPuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcFuJQUyDAl3ZiFw3D4Adq3n4nxLhSYqxHNMhU7DfP11+EdtO1
	UW+VVc0H04GSVvVb/olZlATRrjgZMmVD3DYY1IC7aDDX17K6YfjqVBMWHdbATKvZ
X-Gm-Gg: AZFdTZdnEl6TE14UR9nQptFyvj8RwrL/T/76h3PAA+TGGO+Zdk5PRiCkMWzeteLo4YZ
	s05AxNOR5METvMYH6CbhrQD4Fov52NjOI7l8gaQZ7+OSs//cagWcIQx7xYPuCFw8DovH9lFvUl8
	CIWpbP618Tc2BSEeODnTwpr8Hj6MhhDzTleEcVEAfE0oKoDpiagkER+7Xh+woiSGOxusALUI0qQ
	VW0BfXpWtvatW6ufB2lZDFtVv2x2taO7+zgh10rOF8rvY5iF3cZ5jJ5ORGVfNsX142KujghgheL
	9JeNAjUywAw1Htwn43q06f7ft3MJHP27nRbxxZRCy2kGEwapgYLW1XHW6ZMqmYQ5bMKPZ2dN4Tw
	BWsr5bp/Ou51jy6TGyJ3ilm5ZvSvyDhnQvq8iye/qr+qESD54Rno39LwIm2yptw+A4dlMvJD3Uj
	YErHxN2Py0PzqXZmfM+n/3M4muz9R9s0woGeDsXbV9uFsmnSL8UacGGbx/FoV2NlaSaqQ3tTstY
	eRZNAK5u59tFc2qdF+Q7QTLUjXdXAOfXkWyX8YoVaInMArABKOX1T1m7m+sMV5u6j3l08hm2vMi
	PA4VipMup5nh3+E5VxMdju2X0DfWfcdHB1fvmk3X9ux7+W49NVwN89zNP9hAMP2oNg==
X-Received: by 2002:a05:6122:6e09:b0:5ea:9218:eac1 with SMTP id 71dfb90a1353d-5f01d0eb986mr6884103e0c.20.1796584443062;
        Sun, 06 Dec 2026 11:14:03 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fd0fsm4726714e0c.4.2026.12.06.11.14.02
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:14:02 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-98c7798ce74so515547241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:14:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3UT+py3WRtut+cvALpLPhJZmMAytJU8OA/Pjr0DsV3uLDXqvlWmg3u4s0yXRwZSa63tCZiQqYvnsY2pE=@vger.kernel.org
X-Received: by 2002:a05:6102:a19a:10b0:7db:1890:ba72 with SMTP id
 ada2fe7eead31-7db1890c03cmr761676137.14.1796584442724; Sun, 06 Dec 2026
 11:14:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106233105.281683-2-blum@kernel.org>
In-Reply-To: <20261106233105.281683-2-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:13:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUCtrTDd5vHr2mEDiQ=HAtqT7HUYtMAj1WvQjQWA9Miig@mail.gmail.com>
X-Gm-Features: Aa3M54rv-UzaikGZDKvja-fZkjXmEkUjusAxmuu_rxdYvgMsti5pyfvyZyUftiE
Message-ID: <CAMuHMdUCtrTDd5vHr2mEDiQ=HAtqT7HUYtMAj1WvQjQWA9Miig@mail.gmail.com>
Subject: Re: [PATCH] m68k: atari: Use strscpy() in atari_switches_setup()
To: Thorsten Blum <blum@kernel.org>
Cc: Michael Schmitz <schmitzmic@gmail.com>, Miro Kropacek <miro.kropacek@gmail.com>, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 00:31, Thorsten Blum <blum@kernel.org> wrote:
> strcpy() has been deprecated [1] because it performs no bounds checking
> on the destination buffer, which can lead to buffer overflows.
>
> While the current code works correctly, replace strcpy() with strscpy()
> to bound the copy to the size of the switches buffer.
>
> Link: https://www.kernel.org/doc/html/latest/process/deprecated.html#strcpy [1]
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
