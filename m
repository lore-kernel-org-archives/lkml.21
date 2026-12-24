Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798080226;
	b=FNqGQ3cLmLrMnsrKOqFaVlIyS7o9BJWOiJ1Zexpus/YszcwXGYMlFJ79AzQlVofDqIUD
	 iUwTagN7HOIM3Agw5YLwSH2ssRtWoeoi2o01vBc0HUTx5IBFfUTS+kBJ/4iPRSed4oKSi
	 HcvVs/d5+PeGHRLNOJg66B99xUkUwUCrChtXgj7tZtaat0pWUPdQY6M0PL0hrP5nC+tL3
	 f76ELMHoExV+iQ7zKnWLseglCvZ/MJNigV6k/7mc0lOewALLzhUmeECVTpkY51BTN7IUX
	 DLPix/BueM2JRTApKLMmrKJEDa/OIUshlHG3HvpaziNVzuVru6/IejTJ3IcbFxahkkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
	b=f6HRGPeL/dou/m7MaEww9Cu8rZ3z1Pi4+PiLp3RzLFuxrs/YzcnkoDiyiJpaBbWgA9ZY
	 5spmFn4MFoqOLE8fvryQkywF8XaxAAmJpNCQt4VFqWRp/HPIr9fTCj3VgpEvGowcykNKj
	 g6USrMXfUlqehYErewn+UxzmkqD6Xq/jbcRxnTIIn7EEdLgc8BYNJrQHawABILsalGSjz
	 zZMQlLLR5Wb/X46i8+z2kobztjcL+4AjUKTj1iaTedZDrzWgc2c7sZ4g2twb/N3CgimLk
	 j5esZPbuKx6E9Ckbc5ygXV2cFHysIOrHkE4Br/YjRzhTm3fuxbdIvp9UmDir8vqOkgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h7XBp4zC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4C6606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h7XBp4zC
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866668b9765so1147682a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080224; cv=none;
        d=google.com; s=arc-20260327;
        b=fUNy9gQ3M6PrPQJfb0MmQyEvLuUeQ7PFHaph3buZBLXVRLjv28BuCubTsu1Gj9OdRf
         Sv2XqOu6hwjPCx55GjegHAUWKCfiW8YgEyzL4r2zxiuX4NfHlSSmdK5H6gCdzL0sfiWi
         uuzK61+upKydsHiMa7eV0Z5u4BD9xA5lwBKs80jy7ZGYAC0wgDasnnbvkCxSdA/I/Cca
         OWRxYmk/S/8VlquemtzNXzIEc738NEqHPftZNtr08Qv9/0qeeIN++FVnohX3udf82+57
         4hWVcNTLNSTp0gkURs/b8oZafW4qQ0xbPVGWE+c2ZqlqLjdFYGAICGwDwAw1EesK+/yM
         0/WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        fh=4CkD/whA3v3QwfFlrlXsx444UmC+00M8/jVOe7y2bU8=;
        b=XLUqt4KDle4x5z26G3FC+RPidpo2JNy4lwG2qOZ8yxGRMM1bMoIWoksPVj1mbTJBE+
         vbMT7dPM03S97HOJ2zI1GJJJn5rky5pJjjrpNvXh395jZh3EfHG5gAgVfqVHrHjyiao4
         h835B37ah5Iob96amAj2B8FSbfnvBvs2bzQM500J4pLngU202IdHYF4+lpXIm7nyeMIf
         uUwCw6o7iVtt07G983JmnwFcysNXS6epgMT2GoJBEx8Gq0W30oYtJJDlrSx4WJY2gh9U
         ukknhvd3JvNk0/amU6kQgzrcpV42mi/BaAXjlFXkOtEIwqwcQdaAJiDw3PYrPIynostF
         HITQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798080224; x=1798685024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        b=h7XBp4zCBaw57mQ5wLl7gTclyxG5v/KtcApyDsCoZX96qSZTeppSnTgIQgqPJ1TxZz
         lMIvn7UoxD8UYl8083PSOJ303+xy+RixLPjmGsgvM/T35ATlbWdPb8BwiVKpj1BAtRK+
         KiTd8vVJuwY39FHwANlzpHw3HuljjfQmGf/l0qZ32cTfdNCuADjPriLu4KDluyxT7WkO
         iEItg+wErq1Bjc283K2DZynqVHXXMjg748J3joekpyYQ2mn5yLVM8pBQCNy8JdZEkSTd
         nAyaUEOoUDdD053Piv9XwZDoVYRfhBAN2FAV1i053yBExPVQtQQ9p9qjuy+jWxcbEYQy
         KOyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080224; x=1798685024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45z7acVsrQGJXvwOF8XNCxkGZKxLzZKynfyDhI27UAk=;
        b=e0rWP06qAaLF61/FrbWeO3XXhigwkF3D4ewxA8yp19QirmjYlYqhScNuV1lyyAHxld
         dwdc6Fo2rhRVjkjlaQ+Ot95OTot0aGWSeYdGbGH1B8LPB7NMZlC8HvvLgvovY2E24h/R
         SYsZQd7Y2kGzyb9xOzOXVS5gGiSlJptQWdDOm6Ymne+m8PQnA4z7IEExgkMRywbSL79i
         0cov33ESqJGm7Rq63pP92vEZxzDRVLzmWTUl38ucHrD2zTSvZOktdn4u/SLbEkxgCx9F
         YnVl9wtddcA+7wVYlYkx9a52yGNeHQIK2u2y46I2GrptjHCeCOxz2sj8yuHm05/FnoXK
         VKng==
X-Forwarded-Encrypted: i=1; AL+hErG79ZtoDltEVbMnwzyqFZWb5mwPqkXuqFDsxhPu3v4xIztuvYiqz2LB5sxm+91CQKi7kdXRvW5/+gcr3hI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYstS8sQaTpRcGdf2ZbA7YJQPvBjp4Cku1WPuNBZK7C75fE4du
	19SFS+PSzJcwgWifm9azkwlnQwScLKTnTQTdMSKzZMbh1NuseM46yBlXnVg/pR7pjI0byW3plkw
	JF6urXG4sRJXot+mDuzlgNsYoSr3h3+xfhdvqdO5enQ==
X-Gm-Gg: AZFdTZf+4niPa1X/Fordn4zOdDUAh7/w08FKrFIRIXo+yTGai1akgePJE9y+PduX9Cg
	wkmzT58h73TTR73FAoA1r2CGGsrBhgu8npj8neEvV/jISYY/GHmR6+mML9Yqnh0a60Wvi46voSe
	NG5WEsRARvlDOFESsdBR5tqIT4f7wHbE8V/YJF5kpwFqpl39VZCD8JL5bxEBp2oAG134xA5CJlw
	JD6GyyMw++qTg0B2kjo8TPF7aCpbuTNN4F23UHJr2yNz68EqPRGpZXxJVan6F2vrsOpNQ4nvSiK
	OD33qCXx299Vvpk5pjOuwDhxdeFtTiRwGU7HVyUeRYFps+xu2BbFfctzCkCcR3ysZEEfE4jTj+i
	qrYRh/Uhv0dQqwKnhPEswVoUpmCfAhqo8lWdKpLDxPJOJzFEAKoWqkqLwksLI
X-Received: by 2002:a05:6830:2316:b0:863:588:fd47 with SMTP id
 46e09a7af769-86684039ef3mr7322371a34.16.1798080224346; Wed, 23 Dec 2026
 18:43:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222120842.67051-1-yangyang.8776@picoheart.com>
In-Reply-To: <20261222120842.67051-1-yangyang.8776@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 24 Dec 2026 10:43:32 +0800
X-Gm-Features: Aa3M54pK3vVqyEBzXwj3EV4eO5hp2rk2suVHXROO7OpcbvZJueM12qcpp7K_1mY
Message-ID: <CAEEQ3wnbwmYiZMhGZZxT3+CGihWsyaeEjez1YV9ty1uEQas9ZQ@mail.gmail.com>
Subject: Re: [External] [PATCH] serial: 8250: Clear and disable FIFO before
 clearing interrupts to avoid PSLVERR on reading empty RX FIFO
To: "yangyang.8776" <yangyang.8776@picoheart.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, John Ogness <john.ogness@linutronix.de>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Petr Mladek <pmladek@suse.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	Hugo Villeneuve <hvilleneuve@dimonoff.com>, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, yang.yicong@picoheart.com, 
	geshijian@picoheart.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yangyang,

On Tue, Dec 22, 2026 at 8:09=E2=80=AFPM yangyang.8776
<yangyang.8776@picoheart.com> wrote:
>
> In serial8250_do_startup(), serial8250_initialize() writes LCR.
> For DW UART, when the UART is busy, LCR writes can be silently dropped.
> dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
> becomes idle. This retry path calls dw8250_force_idle() ->
> serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
> enables the UART FIFO early.
>
> The second serial8250_clear_interrupts() call within
> serial8250_do_startup() then unconditionally reads RBR.
> On DW UART with PSLVERR_RESP_EN=3D1, reading RBR while RX FIFO is empty
> (LSR.DR =3D 0) triggers PSLVERR. This causes a RISC-V badaddr exception
> and kernel panic.

The DW UART issue appears to be independent of the CPU architecture.

Please also take a look at the FIFO handling issues Sashiko flagged.
https://sashiko.dev/#/patchset/20261222120842.67051-1-yangyang.8776%40picoh=
eart.com

Thanks,
Yunhui

>
> Fix it by calling serial8250_clear_fifos() before clearing interrupts,
> which disables the FIFO so empty RBR read will not trigger PSLVERR.
>
> Fixes: aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()=
")
> Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>
> ---
>  drivers/tty/serial/8250/8250_port.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/825=
0/8250_port.c
> index 36b2b0a2c05c..df1097707adb 100644
> --- a/drivers/tty/serial/8250/8250_port.c
> +++ b/drivers/tty/serial/8250/8250_port.c
> @@ -2382,10 +2382,14 @@ int serial8250_do_startup(struct uart_port *port)
>         serial8250_initialize(port);
>
>         /*
> +        * Clear and disable FIFO before clearing interrupt registers.
> +        * This guarantees subsequent UART_RX reads happen with FIFO disa=
bled,
> +        * preventing invalid read side-effects such as PSLVERR.
>          * Clear the interrupt registers again for luck, and clear the
>          * saved flags to avoid getting false values from polling
>          * routines or the previous session.
>          */
> +       serial8250_clear_fifos(up);
>         serial8250_clear_interrupts(port);
>         up->lsr_saved_flags =3D 0;
>         up->msr_saved_flags =3D 0;
> --
> 2.39.5 (Apple Git-154)
>
