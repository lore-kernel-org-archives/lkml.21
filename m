Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796949571;
	b=4x+dORBHUSe92n2pRSZMdLIkzE6DVfiOKmaPrhdy8LmxHL+hU2IlHyx8NgqCs5YGwcZA
	 5MIZ7wOvK0kAY+5+vsSHfgewr05ZlOYXUUZC8FJxjDOLFkCNdaxH4UXtFSCt1DZ8ojKva
	 l0AIFPUinNMJ+OqYoi7gFQ7SEjogNrU5RtXvLYI0oPchmkAF4MSEECVfufV2yEa9zE5YL
	 raWl9MmVuKpWrwFkpk87p1c1wTosiEuBVJI4Cs2Mp7KsTY+2ShmsdhiFCy1/B/YdsRWHK
	 nlfHg84ufdxoEz2oOK+damKu/nDs9gIztL5SdOwzqGEiGM1QsE4jltRFrB/bZjgNgTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
	b=HRALIsBePuNiTKu+56u9iEXo48DhRdfwqH7ecR8rHyPknS+ZHmPvUJxpurMugIzp55cP
	 7sCQICOj7lxH8AwOP6a42415hJJmnFoqCdIKiGjT1npjP2IuKRtNt8/cKxic5X6eIUaDc
	 DgiErFQ5o4zfwm+XKJtz5oiUTzSwoMNhI3/H3oSpYhlIarB52W5rg7QVM2FaszPdBu7jj
	 3f7sQyQXrhFJcpv3A2N83eJhyHp8iPm/srEF6fAr7V0ZQXAVeg6ZLWin3vZW6cQr+PHU1
	 tLLotSJIzluAiWl3KvBPPRgXxEKHqUeJOFmCRegVt2mvESYCpiFEjKzT3bQ01k9sXtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/Ch/ZTS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2B4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/Ch/ZTS
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-568042aaf90so72925b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:39:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796949570; cv=none;
        d=google.com; s=arc-20260327;
        b=rwo6+TwlwBDIcLcr2A4LPkBWj/swuwtMMi+spggbicejo/svDq9hdv/OjMdv/xRY5o
         B8F0vnkAXb6w1DOD1q4N07OHH+EcJrCYvsVnGwvZgwes+Vv1JjGKCM5zLNlgHqfZYrB+
         lEB6MOwJWrZQ3lBuEfe2izUqTl6LAKqZgB0wHGqOU1LXJKvHCt4QDLZU50nW5RT9rGSk
         vjQ/NgqjA4NzErzTRay7nFYtN4Ecj0HzsmAxfLER+wRyAiWuZVYXopIW5zLG255eqRAe
         chdIkG02yyqdGZbN1DhPu5dyOvZ5zX0ZgmzZCptH+6XkWaQ62Dkmg1Hu4wV+L7lIlasm
         mk+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        fh=tUtpmPgPf4eFIHoOirNWvZK4aQhHmHei6pZzTaWJdfI=;
        b=GK79azirrl2VuCDQkmQ121pD0Hw1fIelZMJxSalPUwjlGq3jXuwsdWnIhdKsrNRNhb
         8FKkrec3yQia9PHid+OOuDPIQoLmJE/xrADP/0wXXK7oTT6RA/t38qxH3qGEhGavd0La
         yMxigQ+GbBqaxYFlBlEA9JOtqFE0RGaNHXWhcjOQ8N7cyx+d+8JK1gbfGBMjEPZmbDZe
         sC1DJBSpcGS1rzHV2cbJvLi1cQlzq7gg30waNy2o1AAyBARPXNA/2/AsGb+/pIVhxIrn
         lIHMcYYUK6pL6AvutLnCMJATegKoX66xQvcXsdeRZJBDYLf8bJ78Gkq896fVOt1QFwco
         W0MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949570; x=1797554370; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        b=u/Ch/ZTSNVBa1p0yAP4T98smRbhaXsRSOpfV+iIvCZdj+2+Tfi2vRJhtTXQZuULgN9
         HwuSPQS8THf57tc7qToRy9WtV6PhLZKe4LolHeQ+pmYAtXQFfFOfkfsHLDvIazIlrW03
         JhmYg/k6s+t4ra4SpFcbfndKuaJRsGG5+h3/2WoopHDauoNNxZeceGz9W2u/2FEitqPx
         FWEeyCMVl30xu6nIBIdc5Ud1AYVKyMWApcu3m0s6JkfUfqbZarFZxNlWSQDD5wmE5Hyg
         ZzUiCRS8xD1XUAmICJ6kzuQ0mOLnbumaoL6xNrSdY7IV3Ow7VELMN8TV1/Ajgn1BmtbX
         I0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949570; x=1797554370;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        b=t7fMWUEucPRLl8sXFaadHAhiorLeS94XbNBqfJ9u9NArMmYafJF76mXkF4mKcP1PjV
         e4bUblnenjU7/AubPFsEkUQ+pNm7oTirPvk67UVTB4qAQLHVyqWMe0TmvHs9gYiZVoox
         x4yZbrkoyf8ESa6/YKw+DC+7ipI1y2wzYVWecEjUTE4E5VPN1Vgf4vfDlhdJbc4cC5Fd
         Hl0jnapxrIZZrEShcBfCDZf3ik7qnMAMDBMjl9aRKo/ocgnkRPnlUuuTrhP5ktgNykFV
         328bSvNWKkVcOdhIqGewQRgFtHmBaQ/mtWZOhAT4NRYBImdnfzI+fQDq1qvxvQRuKbFs
         dOpg==
X-Forwarded-Encrypted: i=1; AL+hErHUCzJ7KUFeOxHEoakCxN5bLFm/jfwlUEKmJhicENcXbWVI7sl0aLAhJwaeI6xVwl5iUvi4DS/q0VO9dig=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HaIYSGvGSRDUG6uugbBBeO+hU2ZR9sk2ZFLdcdNJsr2Y8RKNZ
	DD8wCH9MqC48JiYI8IHdEyw1O4Z/Io6NXhOaeG2JnacpY1Ha5NG3I+ggBrvKDoBxR2YA4hhPle8
	BahYdPD2ZVHGHi1XEBIH2+B6Um17kZ/U=
X-Gm-Gg: AZFdTZfm2jn2Ltj6QQ0QFWqJXRjv4ooXT1UnPJg1FTsHWXZ8DElhL9EGRVfRU1DEKRI
	4qXyY44jzy+Y7fKz5mc3reF0cwQAUmbeWnCON/9B0vqCruneHaKr3a+WtPCmqGni4+EEBT+7AHw
	O05gB3KDZO4ScdEEe6aII+KE7xyBE9gxrrUMbH4zH1LPNlfubxGfHvfjX9eQtekJU2/wXaTa+lz
	zKgOqz/8z9Z54xOPu/6PxvGdOxjoDOLEP48fFB/j9Amm7zQFiPGTd9f/bmdjrqTxph2NWUY9djt
	YbWUrIS4E+h9QsUGPOUD/uYDZR7n2G9kbEfrn0OgjGq4w5YlMdPBUQ4t5LMw0pMm7cZXmzjYU7l
	UbIgT+McqRNnW7LhrzXtvxndSXQTy2DKurTp2Fx1MFVFea/rnoC6EUaynYCq/RcoTFmhqvop1UE
	vO1qRPuI/5T/ZoPyuXLTE6hl8wrptBUaBNHCqlDp0yy3VuSr7w8PplvacKGPlTd3haSkdliPmaM
	w==
X-Received: by 2002:a05:6808:6c88:b0:568:d1f:5824 with SMTP id
 5614622812f47-57fc6395c75mr1174730b6e.62.1796949569975; Thu, 10 Dec 2026
 16:39:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 16:39:19 -0800
X-Gm-Features: Aa3M54qs8bBaM786TI1-2gSoeFdkITeqYOO-N_Im5SFTCztLhBm3HIQ7RHDs_yI
Message-ID: <CAGEkeHevXrmeuEAFgRCxxJwXVrc381cThS+J+wehLGM39+MiUA@mail.gmail.com>
Subject: Re: [PATCH] drivers/staging/axis-fifo: fix formatting issue
To: Arihan Bhor <dogestad24@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, ovidiu.panait.oss@gmail.com, 
	Dan Carpenter <error27@gmail.com>, gustavopiazdasilva2102@gmail.com, 
	singhigeet1729@gmail.com, linux-staging@lists.linux.dev, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 05, 2026 at 04:57:09PM +0530, Arihan Bhor wrote:
> The issue as reported by checkpatch -
>
> CHECK: Alignment should match open parenthesis

This was already done in 7.3-rc1 by commit 0c503edfcc03 ("staging:
axis-fifo: Align arguments to open parenthesis").

Thanks,
Hungyu
