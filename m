Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239342;
	b=LlIDzecXGKBg1J/pATkMaz7AKrh++2mI2rtFUWFpsa1hbUuEa9SHcUCsuKjHLevzxMbo
	 WoD+ne6yd3ewaJ+Qe/0Vof5ak2ZNb9lrJFsYSRnhiQ6LxHazTvK+YozN1XPCE6byCORIl
	 hbvvwqJAl4b8JcX7XzhG/lsreaT9loRWCC8l455Fcf8GiikE0FJX9c5u0qHRmfIVH8q4V
	 b2aFuJFnQv0XevxqQx54Rm9Bb0poDf+mam7d6C4smwq56CZ+3/jlFOUNPnbaaPERLrqU9
	 YUR1ShVIgNNwiIJ+G8j55wvMEeT9LnogJeWI+80pXetrsNfcPJqiJRWbKIjXYo3tqWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
	b=MChPAGuy254zZTMkQN7sKAUW39/FDXnOORCcOZSZKUj70r1Kmam4nl9a3A+JbDnDslKJ
	 qkY69OIwpXS2E7V3ihd0UagRtJ1VgN4OTftCqb4bOPfm1vNZAGf5FKMJXpaSqaB0Ii57p
	 HCA3371Ycpc7B6TkY3n8N8iL+RqOTdabHdRTkzPjo8p81dIihqRpPqw+W6pAPv8qxw32+
	 llhkrQ4TlEgfHP5DgsFUcoS2DS2hm2/9BJ7sanrMRm1QYn4DmYRX/g2m+sUaPLhMg4l06
	 T0Vr7qSybaBh9KiKGM44icy0tgRTfJWUpAP9+OAFYsr+1I/u8HMe+Qb/tpTJowQG4Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F20C606DDBD
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F20C606DDBD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644b28706so45864541cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239340; cv=none;
        d=google.com; s=arc-20260327;
        b=EBEI2PWzPGvr/F/B0Rb+m993wcIaPkl8UjYlApm5VxTS/785y7c0i89hYds4GnGvVN
         TVvnMhHPDZWJ98rlSpYjKDPapgSUzSbo86T8kORJSQaspsLPfIaOaQHJtN0vZlFg4fr8
         sQcbBaEMXBGbI1Cs+NiYPnH7uSdctx3W3BYFwdpaiAgTQ//ODaFzzf/fKmTrDuMf9gs6
         GaSH1tcmzT5/2WduCppMpH39ArVQg36vcdZoLJZ3EmrxAnI2Hg9wTMJbYVz7FXubglDt
         lX6raza2zkjqcDc8yl5OHvY8lVYco3gWnXLyQBFZ1qIZll6Wj+ij7SJFehj8PcxoxoVg
         6SzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        fh=C5wi2ZbF2lHfNG2Pvql4whXXx0r6qecjKfcyZCI9g4s=;
        b=NkxpETfe/1gqj3nT5DGLlS3e9F9YE3Ub7D0jQUjHkTbfIT1ajoZaD9MjnZ7UeQHrcj
         1xZOYZic6thtN8pcBjOHaWhmgBYNH/lkywRowuMz/fGU+xKM8lHkYTmNPxiU57zztsGF
         ybG9JPfAtD2HPBWCNHmOoqkKypwMOkfNJ4UFKmycGISWRNV0Mf92KAWTGOV8KJfGqqHN
         ofCDZsbtEtbNRwDByKS+dnO/zXjSQ7eS81+hG2PD8tuPi2qMvCoXgomvQNUG9cK5Q917
         p0LxjlkeH4J0Qoxu/4UUzzH5bdm6jF1vxlFbMOrzytM2Y5TBQut9Ma6FcOgeTOkBqBwr
         I3CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239340; x=1797844140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=uVDEr50DIpF+vikn+0gj+DLUMsy954q1FPcJQm5E2iADAooryZGzMqAANesmMlN8Dj
         zE+ywnzTPg8Hue0bJ2y3xk2Vg7sYluUKKhLxFCFsRrhw/3v4HpY3ZPVESE0WBAB7I9QY
         x5R9mIq3f01HQB7J04p8C4Hg70h931f+MHZUsX/vKN5y6PIspaRcmBNqnw+grtn1ceoF
         S2MxYax+5wlpf3kuoSj4FQxsCz0GGo2HvQPyK1mC1/L0FZQqttZAkfzlovIweqq50D+9
         XVm1kfNFEfWlB9PcXzoPjVwnRsssFIxk2I/bg0G12/FZ8d2kxpeGykH5NM+s4Dacflri
         m7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239340; x=1797844140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=hoLNmlp1CXyacHhQyn5p2G0nr/5nUYV88SFpRWNHUX4RTMgpH6O1fEXvPBiuI5t6VM
         s2eWI/X7N7qmkkxTMicklrOtV9cshSY5SUKlOL1yqBYzlqSL5ALvQtxArepHiGGWFasB
         vZVMrhokxU4S+BYFRWuyXwydwmmZrMaf1LFse+3VLIx1fhOzSBGKrrrNoUNeOZqd1+5y
         tkvO2UwT5RiK3j0t9cY6tcykvkVHNYidIXGdoSsQRQjG+/40L3QsvS7ZcuTDUm05oAXD
         fOH9LCKGiIhX+Nd9LHGF5nr4DbYUxMhD2qNPT7YTWvEVQOt+7nvdH/6Rl2OBr82BbiIQ
         gifQ==
X-Forwarded-Encrypted: i=1; AL+hErFlTxm5+H1lNLeq7QrUV013h5d2tkPAmoIglfYhFBNEtlze8FIhHonDvcWI90Y79V5j0bY7xyP7NrztBfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Smf9J9IYo4gYKta1X33CIB9YCEifG8g5hut54dHkJhEz1z3s/
	w+dMFB6ZNx+BCnFjQMSCu+P35Kp7KxLHsNqyE8WXW5b1NVWurK/7ahX4MbfJbTdX609YCT5o9KO
	TIfTXDYx2njex8hN5FzYlXy8jw0OI4CA=
X-Gm-Gg: AZFdTZdkQ9sX01u5EiolwpKfPC5yo8Wrlq54PJi5j6uNAQsrOooq3oURKoZWasadjv4
	RTDgalhqUf4Zgwt9+36AAYewNdm8AML908ihYIxIL0DQRvY6nA+iApuMFQzL50hnmYZe3u+3Tym
	DehfVQUjhQZrXMyjeDB4o6bfgWHDey4jUn70lLiztIsQq3KG2ZvFceFwxuFRr8qEi1Amfv4zz3S
	UXblYTC+VYSPnSguBj+6EAfHBKrG79H+W8ziOa1rHn94442a8LeQ7U1TrKF/BR5XNgMxjl9Jx2b
	PEnIqzQRHdlmUtJoxiJp+Xz9FDMwc0vk9zK7gqlKQYHnqAKl8RE7AV8zxlH3/czNmBEbZHOcEhr
	UqtCvbV2rkIG6eIWGFigJzY5GPuysjMf/Gosxk/+HbyN1/H2tINX+DvlAcLqJ6YdYugkX/9bktL
	mAgu3WaGZS188eIc8=
X-Received: by 2002:ac8:5d09:0:b0:536:252a:dbf8 with SMTP id
 d75a77b69052e-55ea9d7232amr119410121cf.14.1797239340468; Mon, 14 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
From: Alexey Charkov <alchark@gmail.com>
Date: Mon, 14 Dec 2026 13:08:51 +0400
X-Gm-Features: Aa3M54p3bqtkp2wOmTSJ8ktTcpjOg_l2VN-CLE-ilt3ryQRlEE1VckqOGH5UYsY
Message-ID: <CABjd4Ywq7D3vNeEw1P6x1hpff7KLNaUmzEfWtEn9z3o4FA3tTg@mail.gmail.com>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Helge Deller <deller@gmx.de>, linux-fbdev@vger.kernel.org, 
	Thomas Fourier <fourier.thomas@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.=
cn> wrote:
>
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next =3D=3D NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
>
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
>
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8=
500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=3D1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
>
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt85=
00lcdfb.c
> index 85c7a99a7d64..d83f85504ef8 100644
> --- a/drivers/video/fbdev/vt8500lcdfb.c
> +++ b/drivers/video/fbdev/vt8500lcdfb.c
> @@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> +       init_waitqueue_head(&fbi->wait);
> +
>         ret =3D request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
>         if (ret) {
>                 dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
> @@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> -       init_waitqueue_head(&fbi->wait);
> -
>         if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
>                 dev_err(&pdev->dev, "Failed to allocate color map\n");
>                 ret =3D -ENOMEM;

The fix looks correct to me, but it can't be triggered as described in
the commit message. At power-on reset only the bus error interrupt is
unmasked (because it always is), and the vendor's bootloader (which is
the only one this SoC ever had) never unmasks anything. So I'd rather
drop the Fixes: and Cc: stable here to reduce churn, and adjust the
commit message accordingly.

With that,

Reviewed-by: Alexey Charkov <alchark@gmail.com>

Best regards,
Alexey
