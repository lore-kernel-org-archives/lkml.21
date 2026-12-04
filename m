Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796363868;
	b=CQ73hZYdobE/5DWSV/X1grU7049qtYOWpK8LJBiQZcfDDBybGck1hxoZ5UL/A0gmgoOR
	 hXpAc3Qmz02M+U9qpg+BfYi/OepEiJjf3CxUwTrhYSEtRKMaxIBA7CROyzSSxFGk5mx+G
	 mfoeucxEoNsGca4Z4cTRCUmhsXFZBbTsKP/+puaMKAXa0qxlovtTVmcbdnZLMN4YWWAbf
	 IPKJsEMjDuwOWs+wPVa8hVP5CxtIbuT9hnwXI/C0pMlBEi2/P6cbnq2VrKYhB4NomlskV
	 XPoQW2r7/98m6bYDLRGqLa12qI0PnRkM78pQipXiCJCo0OSIrvZWDWIwMUHRTbA5pEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
	b=JBzgVmO/hqaE6izs+ONmAUrNy0VKmJZFjWbxHSNhVMn2Q3G9et5I/19oq8Y2y1H9JD0q
	 vDGNiKKNO+vsa3aAnaYGcWJ98UhY/iMw3Yu5eq5GirzRGb+/relJXWOJgJ0e3i96b1q6E
	 HP1f9dbCnCBA4ejp3GU7J9nLjsgNplSMB5AOB0nhFbWpNfBZQjcHMa/hdVKheqNYI6mQN
	 5eeUx+TrWXIQX5Et3pKl3Ccd1BRyAW3sBlbIhtsA4JmpEot0sezzIXJMfP1/XT1gXYigG
	 43psPYFHlfc7YATk7X/ghsttNBstLutf6oVvqo/KUlk2PTP0MFN8zHT+3EhaMlMl/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySpqJT5j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2812D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2812D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySpqJT5j
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da564d9f2so602854d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:57:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796363867; cv=none;
        d=google.com; s=arc-20260327;
        b=qmQgoOkHFGJAiqOdUdhMIUfprIsdpdCQsBAi6Y1xYCX/tMrmPRAf6RBKsH9ewzHwQN
         c/hATaZbqsuhcIYjidJAjK3fLco7VNWz1QtPhvzbGwcCo5ClFosyJRteC9teJ26ZmCrT
         +B+pWPoNjTAfUQdfs8rkUKSn9hHAZocHyrJeu0k7dznw9n5C9ZtLCxXCKCFQQr9TDsg8
         s7a5ZXcRvnwiirF58paNcljcL4Lxt9bsw7pL+wpjfATM5J1BH+O5uC7SIH59awT0ss7M
         7i54vaFtUUTBFiel3r0vQtpRnBBEuxNpZKrlLvARj9CQggUoAaeAMVVMbTqbmOX0bGXH
         c7MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        fh=uU8pcNQRJdJ2L+sccZb5RGf1NvLlWjV++3f3sRgFkfc=;
        b=Cimv3P2wMIN5lJo7Oy9RCCjf9WvoQf7z3RSRdTomHgeX3ymHW0XQaPa0ZQWHWdz2/C
         EE0Y6+qNUxtXQDuzaa+x96PNfoRHGyUSQbmMnqu1JRzWu+bOcyhlJve2qEE531m5EO9j
         rMrs6+yIpffyec2JlvKc40E78n0UuTfLD8+kEdWMNC0sdkVBWJ0UJvk7RWYA0V5/ykG/
         XQY9ARfymxVjSIuTR7QGu/at0CzXpIzbPQ0KfuXMPdzFKqXuJY/MntRPiBXk6NNEpxHm
         xcXJ6EJ/Mh17c4IknVoAvWQZc1wCtVdeHscuD8q5R7uDX6PlC5g8VZbQ1v2Mj/pJ2djs
         I/YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363867; x=1796968667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        b=ySpqJT5jJK4p139e58rCdU9V0DnVsnQrx76L26cimU0+8qfv+s+bGQ6gHL8oW/1pub
         cYQpxBgjt2mv95nA+pnPIBwgNAGfUmpqIQtdz7QGCcs2ITAFmbWnY3ZAb1h6FfBgZxgr
         AV3UOy5KT1h6RUSnswZzjYfibkHnF1RYY/ABf+8wiAnRXZ0MCxUUum2icJr2JH2TP+U8
         V3KUENluhAv8GPIWhBGuhBidtK9jAfeOM8oT+NoVSVIjzA1DB+6DfW89+z8HEs+twvy/
         3g2wLkJF9SaJ4bF1BaXNXNi5x29jB+ngPprVCOU0hqdqCy5k3nMdVch47hRQc1xXikcz
         kFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363867; x=1796968667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gO0F7gPcIOuF2iO5KTtv/T0iaozp+rbgvJYsRePN6w4=;
        b=oL77Tn2YSzPMaiBI5NCC/K62BKptzzj11xvIj2nsc72lbeTuvawSRnz4wJsmfftoXO
         JN7FElr5pBzaUNNAtadV1xvuUd2K37SkzcQG/AtYJUkzRmHqTOt90DnBe3szQXKf55TA
         jVU1+5IkVHkazetXdb9uWCjN5YGtyMjSwwfDilNsTIjKRSqw/IlxwrD06WnPa3+ZAmSA
         edVc0nqhGOiiqaxzJ+lekIhhRq6Rx+DD4DR8+DkAbusnmFpZ3npqp8E1Wev2Y8zgl2oN
         wp6eHRLpkbppnZD8qszV47+qEyUlgvC/Fwc3WVG0R++npWWED8A9WrOGR6NY/xglgJk7
         cZJg==
X-Forwarded-Encrypted: i=1; AL+hErGmSdG7LX4fEUixBYwBSY1pX25kAjDCwKFyigVYCdaGpHa4aFZJQf8j0sGBwQJhns9tZPSNGDbs7yfToKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsdzrw66utMIV7dXfCEq5/IpGEgbBve8Lu4HlxkIxkXeJ2Olhu
	t2fQhxz/gIQkj81J1Cx/oZkV7o5utq/IqGwiB+5/D0YJiPNcf/mcyDtQjDfDU4Q5q6E5ajw7n9C
	+ZS9RY7cciG3a63LdOfEFgydB9xj2W7I=
X-Gm-Gg: AZFdTZcAKtcgf5zL2E+2suA7PxZMT2McBhqN9GsOBdKlrijkVh/soiytkNcBrcj6VR1
	bOhnChe+0d8EGbhwRhW4Vq4zBZtRxXjr6AeBM1UrKwfQiA9OzUiDy/Xsf1EbvL9wHIOi8kLJjDr
	lBUOQObGvHTIkBRGiWLnAzTA1HonsesCqRd8yKkXYJ9T48g+N3Ez5hEkfjvgHAA8MxdVrvQ2bda
	IdlHL6AVqmuRbKj6naCGIuuO83TfU5YcEQlwVBFkB3KmO/7UGd96at2QfJw2OzrHEwqi95c2Z48
	4CzQUEdlBkugrgHrnpGr5XNzgDZgwkdjgYqVdc143WC5bY5pjUH2PmpFW+stWbiqAGDm3KFsCXw
	i3Vhzu49kTx5hrT9xF2O6UrJx2FVP5sLLOUEOuA==
X-Received: by 2002:a05:690e:1202:b0:67d:c046:4f83 with SMTP id
 956f58d0204a3-67f6ec58bdemr568208d50.30.1796363867011; Thu, 03 Dec 2026
 21:57:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-uartlite-remove-clk-v2-1-920d6ba90074@mbzuai.ac.ae>
In-Reply-To: <20261203-uartlite-remove-clk-v2-1-920d6ba90074@mbzuai.ac.ae>
From: Shubhrajyoti Datta <shubhrajyoti.datta@gmail.com>
Date: Fri, 4 Dec 2026 11:27:35 +0530
X-Gm-Features: Aa3M54rrhZ0TWCOsdF6wAMyM55fBy5a7T65nigRMqLdd3zs9A9-24x23aMsWIVg
Message-ID: <CAKfKVtG=OD=wXMqX28NAdswMXCvYwY+EB9L1=z=g4=LYuRKfpQ@mail.gmail.com>
Subject: Re: [PATCH v2] serial: uartlite: Disable the clock after the port is removed
To: arina.kharlamova@mbzuai.ac.ae
Cc: Peter Korsgaard <jacmet@sunsite.dk>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:40=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ulite_remove() calls clk_disable_unprepare() before ulite_release().
> When the port is open, ulite_startup() holds a second clk_enable(), so
> the clock is unprepared while still enabled, and then
> uart_remove_one_port() runs ulite_shutdown(), which writes
> ULITE_CONTROL and calls clk_disable() on the unprepared clock. For a
> console port the clock is gated before the console is unregistered.
>
> The device can also runtime suspend during the remove. The
> pm_runtime_put_sync() that the driver core calls before ->remove()
> arms the autosuspend timer, or suspends at once when
> autosuspend_delay_ms is 0. ulite_runtime_suspend() then disables the
> clock a second time, and after ulite_release() it dereferences the
> cleared drvdata.
>
> Hold a runtime PM reference across ulite_release(), so the device is
> resumed and cannot suspend while the port is torn down. Disable the
> clock after runtime PM is disabled, and only if the device is not
> runtime suspended, then unprepare it.
>
> Fixes: 14288befeb57 ("tty: serial: uartlite: Add clock adaptation")
> Fixes: 5bbe10a6942d ("tty: serial: uartlite: Add runtime pm support")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> I noticed this while reviewing a related fix in the same driver. With
> the help of an AI coding assistant (Claude); I reviewed the analysis and
> the fix. Compile-tested only, not tested on hardware.
> ---
> Changes in v2:
> - Disable and unprepare the clock after ulite_release(), so
>   ulite_shutdown() and the console unregister run with the clock on
>   (Sashiko review).
> - Skip clk_disable() if the device stayed suspended because
>   pm_runtime_get_sync() failed.
> - Fixes: add 14288befeb57, which added the clock calls in this order,
>   instead of 6a7ce07d6cb7.
> - New subject.
> - Link to v1: https://patch.msgid.link/20261201-uartlite-remove-clk-v1-1-=
bdffc49566f6@mbzuai.ac.ae
> ---
>  drivers/tty/serial/uartlite.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/tty/serial/uartlite.c b/drivers/tty/serial/uartlite.=
c
> index b9a14dc2f2fd..b6d5cd462886 100644
> --- a/drivers/tty/serial/uartlite.c
> +++ b/drivers/tty/serial/uartlite.c
> @@ -893,9 +893,13 @@ static void ulite_remove(struct platform_device *pde=
v)
>         struct uart_port *port =3D dev_get_drvdata(&pdev->dev);
>         struct uartlite_data *pdata =3D port->private_data;
>
> -       clk_disable_unprepare(pdata->clk);
> +       pm_runtime_get_sync(&pdev->dev);
>         ulite_release(&pdev->dev);
>         pm_runtime_disable(&pdev->dev);
> +       if (!pm_runtime_status_suspended(&pdev->dev))
> +               clk_disable(pdata->clk);
> +       clk_unprepare(pdata->clk);
> +       pm_runtime_put_noidle(&pdev->dev);
>         pm_runtime_set_suspended(&pdev->dev);
>         pm_runtime_dont_use_autosuspend(&pdev->dev);
>  }

  Minor comment from AI

  pm_runtime_get_sync() returns a negative errno on failure but the
return value is not checked. While there's nothing useful to do in a
void remove path, a dev_warn() or a print can be added.


  Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

>
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261201-uartlite-remove-clk-9dfc2176f6c9
>
> Best regards,
> --
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
>
>
