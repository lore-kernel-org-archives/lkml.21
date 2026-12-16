Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423013;
	b=kXQhm2XXaIvkiWZ7z22EE/d/nkbhIA1oc9Dzl6yUcSBENbgR0qiRzHdAyumFPxjR3C0h
	 eLwYlf/QbyyBjnQ75E6otleDKB/2dX1/LHkO5caGN4zk+i5spvIWw/uctCTojdFkW3h0D
	 VjavjmyC72J2gs9jh4GE/9+uBnejg9LriN0PPyuQfRzNQLTFEWv2ZrTDFdu9Y6FSwr2bF
	 gfyGpkHsRCHSYmpj6FKmnmP5deeV39Qg5pPIo4I6gFOsvXHaIAET2qH4iy1+gAGyoSUKo
	 yXG9vD7o6+xOoeOSiVc+40zVEIuZujK1fQKe/cEtKoxJ34wL8bGUmJz7AC63X4oAiDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
	b=KXs7Y8rLvhZXlxfOncaKBADLgaaEn9MFIc/IsNNPvbJRgeGzIhhB5mHr6eEWaeUfSqbH
	 hwOOhbeg/gfEoYosYk7E0Xi7v4fydCftQ8geUMWgmLyHgCC+HGbdMGGUabMDsXPr3FfWc
	 SlUh8CdzENYMuy8P2EbjC/kp9sD0dunJRDgnd+kX8C8hvHSveRUBUPKDlaaOTUXOeJ1KF
	 ESNrlhlxIkH1HMcvO7xlx+fe1FJPFAIUMJ/vEdjdvRs/PLnLC8X3zUoFfbFFzYxY3kAfc
	 aXSLWiQ5IBauWRFRzyhIUS3q9AmaXZa4RBdQ5uTSrBtfYIF9rcbR8kn6la/Zoldr1xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=s+JlQZxW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48355606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48355606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=s+JlQZxW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so2828073c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423011; cv=none;
        d=google.com; s=arc-20260327;
        b=N0xQqt6APVUkIXRn+9DPq1aKgiNiz9xr7H59PUwFLT6ixupbmuR4KEc3gdPz/useiA
         gyEvokWOEBD+VkTOQZqQAWmgpCX7XLYcJ1PylpZnOQ+sQR4GSudfshnA15M2ejB5JPGK
         5a6T58QZ+HxR6gxy33UC3X7Q7AEb0PxJ0hy6wfv53Khfd6XTemWnyd3FuuroVG872RrM
         f8JUB5yXMF7fcOIb2eK1MortdhdFNdQLEEd0wDo+oWpRZYDQaumS832iXNxGeJjm8iz6
         WJ2wcA1O+En/tpjC3w1gVJxpzN1sqinbLjT98oV6xlai9pDGtCtkyiQM9e6GnZ5W/Nkt
         hSJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        fh=Fovr9iwmb4swdkvvvpPEfy/C+gArd8KPa/Zvh6fA5NI=;
        b=QHNJTKgqFohF1Wrd8D09A9ESKusXblSrm9enQ6npTi2lClH73FLRYVgEwaNEvrhQdg
         WUDdL+64JYUfSJ0uXD4vFRCv71wSjrQzX3QT8gd5GUYoeX0L49FYPgNmMEF2D2aRdSzj
         SQzpfAANy65tUEWYZ23HvzXNdihRLBJWNjF3Vca/6mzQzusui6RRWWunYJ9yl9CMquV3
         VRr7kZqGMJaY77neGjLpNZXw4W08WEWQCO9l7RvpqMmHguu8Z8k+/qX3LfkDiW2J2wdr
         krZOEEkXJxhE8oVOXqitt6j7uySRUYuyND70Or77+sM4ez3JSmZWZAnNxoirZ3nPiTtJ
         vwVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797423011; x=1798027811; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=s+JlQZxW5va7VcjDOO9BaM6o/GMobKcqBQEOf4xiRAtTXriPYxSApwJ2GP5GjE3WsF
         SY0gThXkM9l6nnq8/r9+dvz4ngYZke863sxQSfkSlLmIpiOgx7mRtSqWm7AbcJeGPWKD
         iTR0UpnkHHzD5tx0KMzk0Nb/oExh+Jcj4c144=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423011; x=1798027811;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=Yd1OE6hJXZ0mhZ6Di7ApCFd/R6M9md91nYcBLsTIMONtH18doJLtuv80IGrq/VVkAh
         9IQ4KvdV7OB5HQyf1N+Qcmx73m8kKxdsd02ng5YC6awBO2g21wS6HZzD1/Ex9Jxl9ywa
         ZD7ws/dkb3DSfl3shuOX53w4ocLZCsn+CZLckgrhH2oX0r3xkKc/Kq3oqlUgdDtxY1NL
         cLH/Ni0feejuzKP6Ox3FHzH7t05a2NCxAVkj6+0nFVkB8J0H7EliFo3h7D6tPzSjSZXv
         YyPbGMQKdRlkSsQcYlk12vH/mA8wD8Es7LsUHMTI3D4r/ccQ73Ve4d2Re6fmWnb7dTvn
         nnEg==
X-Forwarded-Encrypted: i=1; AL+hErGziGN4qrEZ09XaB3KUTcLEenfnAdv81AdF6JUIjQZ0DEMyFDYutu9GqPMxa6RqbRSj31YhlKgDcTxTv+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlkipBduWHsPvnBe2R/htDL+vgnOAyVTFQ/P9B3lWrERiRjobY
	7xt2Sp5NuXMctbytXFRTTpSwbsNLdSek08RPIanux+OjN/4+hK9nFiNXI4zNnNTPjv2rxKpIAnU
	NR4Tatcd19h+U40kKEYhMEj/M3AAseNSZlTBsYNM0sw==
X-Gm-Gg: AZFdTZddf2mETcl9NvgJHZh/AOkqXGhwewJN0hXETXZbomd8bUZiTKa9WQZCsNg40g7
	MKOh44ik/J70I6TrCFnAkzYaJt5h7A1oVww6juhpdCHIMybm5Z3F3ykSm78rRUlFmrPNR0OCW0C
	WVNph+TQmpfkMkbSfgWpqhpCSnKN4e9iFqQJOUqvlp/E6ILp3DcI3iS6bi4v5FXKu8/kqqRTYaI
	+HzA0GEiI47r108Chwux7DmCqLPiUT07AiFhoHgebzuD1c2VAja556pJXw85L0wsCybEzM55zRp
	1j+Qdxwrzqoit3OZr2jtqLVV6M8A27C5VQwFnxRAATf/QTdcNLbb44+FBRvR32UWk2mUca2tOow
	SAUW7oL5ZKrRscnaPZ/YUJuROP62NXyK23vp6dfzK9qMkigT7J8Pipuw79xA=
X-Received: by 2002:a05:701a:ccc4:20b0:1b7:7a81:7a22 with SMTP id
 a92af1059eb24-1b852b0c871mr2375426c88.2.1797423011048; Wed, 16 Dec 2026
 04:10:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury>
In-Reply-To: <ayAqXTAhftCy0MPm@yury>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 16 Dec 2026 21:09:59 +0900
X-Gm-Features: Aa3M54r21qQ5M4ndd3R0zCAWzjVQoDxudZFLUhNFC8u9E4cge_9Oo5Ahfa7gWd0
Message-ID: <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Yury Norov <ynorov@nvidia.com>
Cc: Tzu-Ching Yang <shingekinocore@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, Finn Thain <fthain@linux-m68k.org>, 
	Yury Norov <yury.norov@gmail.com>, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yury,

On Tue, 15 Dec 2026 at 02:43, Yury Norov <ynorov@nvidia.com> wrote:
> So, 2% sounds like a noise for this test, in my past experience...
> Can you please share raw numbers here, or ask your AI to calculate
> t-statistics?

Sorry for the delay. I wired up my AI (claude fable 5.2) up to the
Amiga 4000 and asked it to measure before and after 10 times with
reboots in-between and do the calculations,
it was really verbose so I have tried to cut this down to just the
parts that seem relevant:

<clanker>
  find_last_bit, random-filled bitmap, A4000 (68060), mean ns/call per boot
  (two benchmark passes per boot), Debian GCC 16.2.0-3

  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | kernel                     | boot 1 | boot 2 | boot 3 | boot 4 |
boot 5 | boot 6 | boot 7 | boot 8 | boot 9 | boot 10 |  mean |  sd |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | before (#13, track)        |  788.3 |  788.8 |  790.7 |  788.6 |
788.4 |  788.9 |  789.0 |  785.8 |  787.8 |   788.1 | 788.4 | 1.2 |
  | after (#12, track + patch) |  804.9 |  803.2 |  806.1 |  806.8 |
806.6 |  806.6 |  807.4 |  803.5 |  804.5 |   805.1 | 805.5 | 1.4 |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+

  after vs before: +2.16%, Welch t = 28.5 (df 17.4), n = 10 boots each;
  every "after" boot is slower than every "before" boot.
</clanker>

> Can you share your compiler version as Tzu-Ching mentioned that GCC14
> generates worse code, and if possible, retest with the GCC 16?

Sorry, I should have mentioned that. It's GCC16. I also asked if it
could fix GCC to fix the code generation and it came up with a patch
and the result is apparently better than before:

<clanker>
  To confirm the slowdown is the compiler and not the patch, GCC 16.2.0
  was patched so that A + ((prec - 1) - clz (X)) is emitted as
  A + (clz (X) ^ (prec - 1)). An XOR cannot be reassociated, so the
  constant no longer ends up in a register of its own. The same tree,
  with the builtin __fls, then ends _find_last_bit() with:

    bfffo; lsll #5; eoriw #31,%d1; addl %d1,%d0

    after, patched GCC:
      772.5 771.9 772.6 768.7 776.9 776.3  mean 773.2 sd 3.0
      -1.98% vs before (Welch t = -8.5, df 9.9),
      -4.15% vs after with unpatched GCC (Welch t = -21.1, df 9.5)
</clanker> (This "before" is from a different run so it might be slightly off)

The GCC patch isn't a trivial one liner unfortunately.

Cheers,

Daniel
