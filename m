Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736045;
	b=zwXvGNsb+/rXL6wjnf1OZY6LoBf7y6OQn4qB8SmNHHrH3HZSFzoS9lR0RFI9AyD4xXrS
	 qZ1esFxCghRd6dCJvy5mq431c9udOM7luUH8J25FecmU/eIoWP6qSBnVk5SMsHMhtDFKz
	 EWOq/kXEII7bShBGIm2vEeGiKQtMdgSLuhaUtuEhArAMf9oG5pkBp2wJF4hBmqwXUh0cZ
	 aZMvsPDKc+mZwpeT5/b44P/M6nwnW+j2RL+27amY+CtmdzQebH6Kce3KbbPOHqFgKbk2r
	 Mbu7+vHLufk8NtrXLGKNE6TRHRIfPAGn8NNFXzTlVAUrqkD6TW2iD2cVX7GMfCdVYfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
	b=ozOrMPcZ7Oi3PbaotbyRG4+kcB4YfHl4AZF8Tb2dgn1HkBcB7c5BkZYFWTFjIPAhasoH
	 sXQ60+v5/cqWDT7eQ0u/V9+rUXFJw6b1ZAaxuluKR3TFlk1K7f9q9fmtbO4oxO00BdILp
	 zdBsub7/HyKFG3wjFddVwfYrPiHv8JB5JdHXHelh6iWCY4PyYtoSPH7Tbrfppc1ifTG6a
	 NvVqA6WzGmJP6DGdJf/nhxvso+cjcOTL7tjQ9SxIr0XFdsoXiBZ7EqM3g/mZJgpJlM6NX
	 JDYNCMDvG9ffH5cpe0zA33XeyXsnrm8oLFBPbvP4+UvggslhzdrZEe0oWeclhIIe1NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JGCkY91V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JGCkY91V
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2206875a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:20:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736044; cv=none;
        d=google.com; s=arc-20260327;
        b=nYplTqjR3FG0wKsWrWikyW92aT+AIFiRdnlCCpUguo+WLUi4Eph1Wo2uXDaFdBlRe/
         A5ZJ1FxnRjfQpydFKzbx1UYtWv8cL/5UnNg0KOxGigZNlVAq4Sc2caDA8Zup/3YAbRwE
         G+eqsmPsUD5QMBhZbKhSoWauCKYoM6Fs8EV+Nr29WbcE+5+kpmWupSakckqNeKkZZmxF
         tetMQhvC1v9hUVKygdOMlt/LwxCLuKmH5zKeGBwPrEcEGc4ZUmxOG1c0xOHm8I8tPXGh
         WFxfaqNwjYtzypOWrmJCA1Xlv2nokl6/OsG6iGxqDtDSvne7mDvAnZjtVlBB27c3KUek
         zH/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        fh=BBt2kpF6jX4geGTCVOxHQnWnSW7NNUv1nujFrGYar4A=;
        b=D8f0KmchHC8p3wwXnGDm1J478h1wLOQc1oWjrjw16SUnbMN2BCzxHMpVQsN6eMmJKg
         YJHGV2J92bOPs87+LNO0AmoAA7XF5mNBabtgqjou5PQjYGkiwzFysBpNShEXauM0otzO
         ClWe26Y6zou6m9rM/+E1rSXKIhj03Vgv0yDSY8H7RTIPDOmLyllDLkMnwO1PPEDYVXVS
         Bqmw3BSjHzaT46DgoGfVwG/9asbtTPlArSgaS75uoZdzXibqlpolAA//fC5Ks4BDbq+B
         12hD3MPWpcoYobubxB1Clm+ihCPvJL6KbP3oDOANiXCbt4b6hPyGmaix5P/rLaee5TbG
         5e+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736044; x=1797340844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=JGCkY91VyUzPRrnl8dU6Uy5sTS6J4PVkJGl07BNF1t4WlI61/HEdFhalm+EHM00Nbs
         7TwptL1xhBXsqwDEjRxI9kIyuikJ6KwVdVBSiUd+AP5d031hIpy8rtwnmGnCGEW77EqR
         3ajUz2X60GtoXEZv6DlCxoi/5t5yr0lZ09//A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736044; x=1797340844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=eqfeYjHdTNfVQVHM0OW7zWb588lAffcXWLo+8Ych3y9JdvvZ16ZJpwA/dsczAQe0J5
         LxOOENyXbEg6RpgbZxEMd52NGD6lqCFILzaxsEhe5NAdUKL4jsg2WHttQ4u5r2jNBqUw
         myV/pq+CIIl2z71nSaPTjwOdmEMC8l/nQQKXAPuvwfMOM57ZvyPtomqOx6FkEzQr+oHl
         q48C5dXVUQ1U+fS1STephKbq4LqNOKiMs5L6aMUjWD/z6Xf3n1nXyqW3JvFhBJbw2Gju
         Stp5xg5RRHefKVbv01vICvP90GzdeeYprKnC3TsHGC8lbqhTDhJOntmI59UUPiGkMZ41
         en8g==
X-Forwarded-Encrypted: i=1; AL+hErGDe2Zrnc6/YiuMXX3x8MT7gOr0gDU2lFRIVvkIZUpscsdO+LcCfhXmZkK28FIDbCwZwK04FKlYdC87o70=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQR6sOicRC6Iy1HlPL5TbiFD9aR229gXpBELQX+SUzsm3crjUl
	DIZXtGHQbbOa1Kc5TDrT9gaJVfGbb4AUXQaRUUXPpI2DUskkNLPQXd+/sDrOqw0xX+qKigoSYEY
	6IyA+4jKmobzjdTG8F+wfCrjXnuO9raHubIZm858H
X-Gm-Gg: AZFdTZecEHdnVdmzTM/+bKDpF2dCNTrtq7jCf8qoOSRky/WoDqy9X2SPCeYs0keNEEi
	gU7EQzsVTZBB8C4Um3c+lfVLCF1XDTTSRy1U46nS9KDZp4x9TQlcXn57hxI3cPdaPlgVrxXunjs
	nbnOkVuJeucQFj0k79O3M+8+fmdkHRjA4O6RQb0ZVaoF76F3rqDnpdF6H738080GP0H/zFJLgoA
	9yNFK2Fj5mOr6C3ELUYWxo/mV3v7EwstVWpz0JTw+pZwAs7GSxEnHFNadISNUmzae1TSOPRJHrH
	fM1MRGOOj+sU5fOrtSXaw8/DyOlh99VEiyxRgm0EZ/UirDOGEuGcHwpmJUzZ8kBnkUF2sa0TqNM
	MBuKLYDD291QrDMJMerqzhzVAswaP7/LYtQJnyKs96CAS7QxYZwvomk0NgoCywWlWAfg=
X-Received: by 2002:a17:90b:4c0a:b0:3b3:afdc:2e5 with SMTP id
 98e67ed59e1d1-3b5e0622a72mr12287145a91.30.1796736043436; Tue, 08 Dec 2026
 05:20:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-2-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-2-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:20:30 +0100
X-Gm-Features: Aa3M54o6lzpqYQLWlEofbPcVFXwWX2YbyDwXGuoBPILCHlDmfFDkrv2b_bdn1yA
Message-ID: <CAMMMRMcw0tdrGQMHbmjV3AHXzMxPXBrOGv-Y9qOOfc6ke=J6-w@mail.gmail.com>
Subject: Re: [PATCH 1/3] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and the single VDO word (when vdo_data is
> non-NULL) under &data->lock, clear the fields, and unlock &data->lock
> before calling typec_altmode_vdm().

Hi Bin,

Thanks for the patch.
Agree, there is no reason to call typec_altmode_vdm while holding a mutex.

>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")

How does this patch fix 3b00be26b16a?

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 22 ++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2..a93f80f 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,28 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data =3D 0;

Could you treat vdo_data as an array of length VDO_MAX_OBJECTS?
We risk a stack buffer overread if vdo_size is ever greater than 1.

Thanks,
Andrei
