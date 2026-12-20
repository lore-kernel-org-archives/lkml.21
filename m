Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751484;
	b=S6TJK3V41QMiix0R6yeYJkzlzGEL97EyaiIaRN+tt3Oel7IZok2Ltzwe1JiW4Fqavug9
	 /fWpdthBHN07qjR01D6i8Oy6CeEH4sjpJgtry8GrdS7iEHEHB4Tgetl2jY8OmIhpBNQmA
	 h/+RFZCJQaJ0AKx3u+6iuGxxDQKREE9PberKywAhmiVuhhxGn1A+UAp/xCUbFHNKGEni1
	 nilXoktrsvfSaIPecTC5Kc2qWTY7bwTC1xfQQvAIV1cc/OzlhBdH4/g4ap07hltEXYQjh
	 KL5sLP1BHRmzihq3lK2YGnNcYYcxOYgY5HEUXxpn0vTc89zmAsR4or3ynERZCpREBoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
	b=3VHos+HePyr6cIrBZP3p8g25o7ntv8Q9mJE4pS0jxp16mjOyFFWQX3/bC2+GCZMMXIDx
	 peFxS5uq+dKa2q1Q0/+gX9DKwOlpnapMA3lO+282rHEBuxtaKCaFOkh0IRqyKFVvjMwkp
	 3mPkZnmoQgEWASHDsYZXD2wGK29R65tkHnNTx8J1IlAajoGVScREJE0hlY478ZTfzDGvJ
	 29VrZAQXU9UaFF+Ubzv8/ObKI+RbVos7k8JSlUWBLQB74/tYETvBMlVnran+Dv44Z2gQ7
	 NA8K63ECcfaKY8m8THm/yX6zN+KGu9urzcL9FcLclRij5Dzv9gpTyb2aa6cG9eWYYbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C634606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C634606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7ce27a581so1758677b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:24:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751482; cv=none;
        d=google.com; s=arc-20260327;
        b=HoDfwBCpCm7Feakx/1qNvOCwPfeImhFpDvcjUt/LRjvqOcxgE4lqDOwhW6usbmSoLN
         ZgYWwiZtB3FUUmZ1Hx5A7dhNb99oeGEUK/agWR5t7/YB+ypwaJvZByHAlf0MYjQbWKBs
         fcOfLNGho9fs0n/MO4dYyXUnuYLkJy5kflryYHFNsc06GkRSSHyZOtgoCRzINZi7ZMP7
         NkIsV4QcbOoCoU4I3CwhQNJB6fOwMB4WaX3gkvU6XEJskS/0QdnWwRjKenpywghH45Yq
         c4zlrLvOVlL7fhvqFS4D0OrXXWgHzIYHWSTjW3YjKE0ZYOUeosC0cyhUFzfzucPH/bg6
         NjQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        fh=SXc62xYetdAQLgSaVv4sq6LR8ln+fmFWtY4hhdwHJLQ=;
        b=OfI5jPT/uSS2yiMDcXWmCGq3FUP9fxoo2eZf+hbOd7OodLcAbouGAMUkL3zWM4jlz2
         s/zpDT1hDIcVlADiYFGd+S6k+H7Ix5wvP5ONYCpHitucmC1kp0fONwf/ZP8ocGoMaVNI
         FwnRuFDTYp6lXZsNMEP7gFt2cWyXL0y1bbw2KJw/8W9pNCPaWniLlmLSLE2bAiN9J3lu
         RMHJOXYoFkoTYhyVFau1ATn7YNSk6jTO5p4INXlgnOdV/0FY+l7Na4jJNEKYkZvUhgqo
         QBkdjWnfmtUgNTiTX0OfnrTk4iOsKmPrrSwbCeo5EJh7Vg00bH24tqoKnkTWeFg50R3G
         DXbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751482; x=1798356282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=vo7EnGGYrFKEm/buZxFtNXXUefHyDUgN7NbcdnE74JtcEIn/FmQX2Mk6Zl1hQKX3GV
         +vaY8gwTvI8Z8Y7miAFvRfk4+K4szzuCv1wB6NDM0ElfIdNgGy4Fc+ROxyRZAv14U4l4
         6iaqimSpsTNV1Uy7hK4azcHBvKHj1OKnLIuGQqXU4m6NoZuByXmeAvX5nDFpIXiIi3CL
         3IHb4/sMm8J5CyB0sTVgpm0+WSvptJAKVE3gUj12kxSSmffCkbSXp0pQnXICp6OEg7xB
         55on3awbiYnnASMhllRahaHFZ7Y0ORc8fpoTh5s9vXnqv+YkPKUbYZf7Nem+UoBHOuvr
         9SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751482; x=1798356282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=h6eOQZv1jshnEKnWZjbPH985/1ad+KUIs1O5X3eTw3gj2VDrlHrsRfgAUlrJ5v7f0N
         BHbHwchtFcGScT/OQNTkUVwZuarN8k/9zpjmiPQ166BnP5hOnFGoSxLfH76i8xEIQV85
         oSt/W4Vn8YGOoT/mLr+7vqb0KLrJpHv5qHGz1bgRd/s0pwQ5m5VB2rL8IzDv5N7GB6d8
         WIhZnvJfj6iPFyu6w3IoQWxiQ0YGT8nWOrWBxNRexoGVDTlGPF6UOX5DfbuqyVZzXXmH
         GtqazJvwCa52gAW2j6e4hT78fbUfTXPAxDx5w1Cwiz8jGHra7NGTgYb4sEvB+6/VBN06
         y8vw==
X-Forwarded-Encrypted: i=1; AL+hErEzFVQNd8qquiXD6iRpHy4DH6lT6rzbgDY6DD+MlWGYfte8xSzeru1ZvIOxXr63zXUo4hwMsEqySMgoz7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8DFRGu/yR47GEJSjNaeaxmRT/myYRxeEH3j2j1hQ7fOozlDH
	tKNBzoOsk9wx2oKewILKlvCraPrUDmmXRG8L/mIgN8LyYq4msdgeUUSn7hb/LhQQxAvZAOg/6NT
	ox97jkT7SbzEkndUMiT05x7m0jrQP3x4=
X-Gm-Gg: AZFdTZf+VD3d8UvWNLQJRDSDZcFTBlv/gZO5YnTMGb0XGDrVRF+9YTRAZ9jumZaW2y1
	Q+wbX6B3alPHHw6L8o/D1OIKXUizzy9Qt8uSZo8JKPGEJfEcXprq6aKCOjQh/dYfXoQbf1yDkMl
	dtXf4yg0yGTvOltzQbWvJPRORYXqSPDtzZ8+j4DcTexiRPu3TtI8iYL5VZ6kenmAfB+MY0LmgXt
	0xlXOaZ6NwGiFIAH9AFKgt5eme68+LxXXNvRUtqx2SnReFWtmn2Exmx7HHRInDywCisysE5CIy/
	uHQ/z0iH4GRpqiI5E8IX5fRW0HBqKIxvbZEzNbXPH5aXHg54xIfH+pbZXNM1f9luBKgvAwu4Ywe
	yPbjIA7tioHNmba2Yzylium7O9HfLIbzfiRy9Z7fwFKUJZlURt9Sn5EghOrpmHBBBpduAreTRtW
	2akD1Z
X-Received: by 2002:a05:690c:f09:b0:8b7:f009:2560 with SMTP id
 00721157ae682-8b8e341f1b0mr12501397b3.24.1797751482455; Sat, 19 Dec 2026
 23:24:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219081937.720847-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:31 +0800
X-Gm-Features: Aa3M54p5MxT_elZT9Xm1-WzosD4gIJGsINAO5Ij4Qj-gxlnati3i98fKmwLFrIM
Message-ID: <CAAwbnpd+QL3iApoSiNM7gUDDuXRZFMOyiuJ3BcbOXETScHJFMg@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:19=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> An interrupt can arrive after the wait expires but before disable_irq().
> The handler also disables the IRQ, leaving its disable depth at two.
> After synchronizing with the handler, detect this race and balance the
> extra disable so future commands can enable interrupts.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2=
c_nuvoton.c
> --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> @@ -184,6 +184,10 @@
>                         return 0;
>
>                 disable_irq(priv->irq);
> +               if (priv->intrs !=3D cur_intrs) {
> +                       enable_irq(priv->irq);
> +                       return 0;
> +               }
>                 if (rc < 0)
>                         return rc;
>         } else {
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
