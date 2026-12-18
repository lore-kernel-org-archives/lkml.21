Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586448;
	b=lutqeq44BzxgXiIlUZlBrIjUphYNhnGEJ2lwM+m3CAMC1kCO1ZEcxvDkZ5F84KxZnGQO
	 MQt4f8xiPVmgCTK23knnidfd6KHz/TwqM3lcbYkMw9wTIA3pILF+1E0U1tCUr8BhK19l6
	 LSGIqM+2cNO2Paa+nsGPqGqUnn+pc6yzETVj1Vf8kFjdCePql9oQHfMsusZRS7mJ9hfyx
	 s3a6J8M7LJ9NLqwnZWWrfxzySmZFYOdZ+mETWic4oU/y6m28rW/s1xYO04OreN3ojSRKY
	 SuPPEdots1pf66RD1exH4rZBgF1+iWC5ejyap13MgakxwJX6wqOnJ6QCZKXEL4WrDLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WHOqQ3MPF04ba0yxSRqursBX2PNzzezmKV/2BD70KcU=;
	b=FjYcBZHYaFTTBz4ozijsE/9rtQGeEY11YkZVuasDQzT3ANZTRCImw6FqxxsAzQTT+f+n
	 iQdeLGmCH/nTjmgVKHuznBo3kXekZDdpvtkuXPICD38QmeQkDXxf/weHarsPOKUot+sOs
	 NfhCreNeohK2eWCkkbIavzNkwWZccYvTc3xpeCG3dg4l8YjjI7vsskPsrZ6MX+iU+C4IB
	 OeVKTxjcv7HsnGDnrEkUR8oDUlmdjOf0swIBXZKKZogrOBsmBVeCn1P0+PuQjwBQXp3aa
	 T66om7eamPHZuT9ZD0VI1DPVCPpG/eowztd7ZRtpma3RuSKNsPwqPrTphvEhrDdqDOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmR4yaOm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B2E606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B2E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmR4yaOm
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so17190651fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:34:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586447; cv=none;
        d=google.com; s=arc-20260327;
        b=fTOLB6fxjTDFTXzR1LyWAKf4Iz9gAJ9LBWqKHQGtrwzsAbJfEhIzRbe3vcCrLa46c3
         4EZtdzHQYgecsPp115lPWG4RqDGWIhEUYAIISQh/HaZBJqo4cVcNjmydSWVzGUZQ5rIW
         5DiOWNVw8PQgM+KfRmxQVzvz+15hzxLPxMwhLv8cGeO2D/OnnIMA+znTMm4vhwbkF7E8
         kA34PfPvcQG1Nc4SWyw+MtsDYCqxELrZoS6kU7k9c99CffawTAO8WpvMMwKkUK0GuNky
         wgvSDiSWvMiwnl+DJTkC8XqyMH3G+ZE4oG34iS+7dk9d+/1lmj2G6+I+OMseW6LGM6gX
         GoYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WHOqQ3MPF04ba0yxSRqursBX2PNzzezmKV/2BD70KcU=;
        fh=VMOu24ouKeTXnMEiA0genPIIuD9tcDqCKvUNrVaN/lc=;
        b=MNvr9/Q9094DM9Jk9v/6inflo87glOh4jq9LbgBDS2QXyor844LqWxfgK78ydnjxhA
         jTIRxoWPhklksa+vj1zoag9V7R7e9GkK7YGH/MtbbK2qtMqoI0R8HIHdxvYbzBPmf0qW
         0sQfM/kcRC7U5StROiAAhHzyWYxp+LxViQ467dKt4NCY5Xk6alqsHYBhHtNWZJl+rfSN
         SVzLjxmVd4OagTwQI8HI307pHd5k8DWbKLahzpJ71iT6R3W/XSKluvRrvp6NYzdSHMwh
         idZqC/YydFQYSfAuJmXm6QnpvEzE/03KUU32qQyNM0xHKHRGkOMZZFQCIFui4/eJevKP
         wLsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586447; x=1798191247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WHOqQ3MPF04ba0yxSRqursBX2PNzzezmKV/2BD70KcU=;
        b=XmR4yaOmF1Lgv0ALPZXpFkh+1/sR/VEABZQp4auKkT4+EzMl+iGjHYFMEihN57n09T
         g8dFU5cd9/IYDONxuPBAmZqz5zlVtL52c6EK+Qyfcza6JphGVjCWI/msmEybceP7/gNo
         h6OmwAkEn9yicTl3f+g/Y8j2VtSns/U5sM28deMKt0BW4soTPu+Q4/zHEeXvZxmMKwIh
         hXuWvvfI7OJRx9EN0zX7l5sUxvrU13tljYikuYjvVCiXbQaTq1sEqQifWdM8+muN5TLX
         Jv6D8lyBBBpmWUAcKVoqkn8TmCEP8mjg/MmMN3j/gDr7WugJEd828+lOgdd3RIZ9mwu3
         tBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586447; x=1798191247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHOqQ3MPF04ba0yxSRqursBX2PNzzezmKV/2BD70KcU=;
        b=o/zk2eDKegSYt5kLfZJyuH7S8ABbHthwY3sJuOiGuWRTf250QmEeAdVyWxwiJ6ZOda
         Ikm98WNhnaIXuN+kVrNTrnySzir5cBOXFywNtVK736DwWu8nqlbruGeNYSqNW669PLn1
         +WqrPL96XT638jGlgAI/DnDte8pDxkmAuiFYJji0p5WEjV5XyN+hVTn6Q/WC4gX5m+li
         avNOLaDn2bYYVYVJ9Y07ycpF2VMnUvNAVu45mIEXresK+P6aE5pQeclAAeuq1adBqeI1
         w+UdP6oekWpyar+9h2OtVdSdo4qAYX1s0vm0jZKNlBfBp0MaFistnvV0hyDjBB/paMC4
         I5Qg==
X-Forwarded-Encrypted: i=1; AL+hErHROq9yPckrLy3Po4AJPkvHXTMZXZO0IbSwHxbNxdKvmFdzED4GXw4nUXRbAa5npYZIln4/0APfk4SlQ9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH75OYf+DDSg7cCBKNK/bZpJjz2LN+PMhxvxjQA3kaFjVsK68MH
	Mgszn0u5ZY60QCIPyJFDHrcncjL4qBcUeJQT8noOnGuVHKlwigOvSr9Fa5Qqd/k2KZAQoGjuQPk
	8A87zr8GwL0YBiHqdqyoDAZcVhW6NwxvnKZ27LlyiFQ==
X-Gm-Gg: AZFdTZcMcLX1gNXdNF5yhmE8HzInkPFQnyk2KneX3zdPRvODpNmI4mDYe8e5/GDIKGL
	tEh+fCR8x+WmPcfNlHZdg9z/x2mGIgz/qSU+iQn7To/BbK49L+rGBpPRtJBCGzXIdAVYo9wu2Cx
	3k7SxxTmZXL8jIrbC/gEsyox4QdIz51GftKRkzyIM4xFUSGcbmJfTlPpfI/EC4LxPWtZmjLXX9Q
	oQx97+STjTMT+8eOriDWhCd5//ZjolppuMS3pf7b4vi9Czl5br8vb4xNoeJyl8lNxpt3+hucyGK
	wh8Tw7F7YbeLLm3ZzMj356Q12VDgJJynN8sz0mR1GVtxBQ11DB5SyMmZ6cw7v9sbByMLcjh3dgm
	j705bUcPr1AqTH20QKEHl8P6VSGDBGMEXrocIrV/7FcrZ4gYgqOwFRvN8BB07swjncTeKR8yp4n
	iwIubE5emgGQkWL1LNpebkxy29wS/Nh9WgINbevKeJsRB9+fVey/MqnTESFiMH/k56xnGGXyDYA
	Ac2KOLg
X-Received: by 2002:a05:651c:1506:b0:3ae:25db:67c9 with SMTP id
 38308e7fff4ca-3bcdf5a954fmr4007001fa.14.1797586446458; Fri, 18 Dec 2026
 01:34:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com>
In-Reply-To: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Fri, 18 Dec 2026 10:33:54 +0100
X-Gm-Features: Aa3M54qWZc_T-ODdRxp8QDKgsLxT1GXIzAIZQx4BnpAeHWj8zrEq4PXxSI04TqI
Message-ID: <CAHB2gtRsFQ2LE2LYcPwaHrrE2u33PCtPr=NkT1LBLYLxp_E2qQ@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: huawei-wmi: Fix charge thresholds on the
 MateBook 16s
To: erenozen@protonmail.com
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Fuwei Xie <12313607@mail.sustech.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:30=E2=80=AFAM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> Christoph tested commit bc1e05a16227 ("platform/x86: huawei-wmi: Set
> battery charge thresholds through \SBCM") on a MateBook 16s (CREF-XX),
> which also has \GBCM and \SBCM, and found two problems.
>
> The driver writes 0/100 as 0/0 through \SBCM. That turns the limit off
> on the MateBook 16 (CREM-WXX9), but not on the CREF-XX, where the
> battery kept discharging on AC after 60/80. With 0/100 in charge mode 1,
> both machines charge again, so write it as is and turn an end of 0 into
> 100.
>
> On the CREF-XX, \GBCM reports mode 4 while the EC enforces the
> thresholds set through \SBTT, so after the in-tree driver had set 60/80,
> the driver reported 0/100. Read the thresholds only from \GBTT again.
> This brings back stale values in one case: after an older kernel has
> turned the limit off through \SBTT, both machines report the old
> thresholds until the next write. The CREM-WXX9 is then in mode 4, which
> ignores them.

Hi Eren,

I tested this on the CREF-XX (BIOS 1.25): huawei-wmi.c from
review-ilpo-next with this patch, built as a module for 7.4.0-rc5.
On AC at 63 %:

- "38 48": not charging after 2 s, reads back as 38 48 (3 of 3).
- "0 100": charging again after 2 to 4 s, reads back as 0 100 (3 of 3).
  This is what failed with commit bc1e05a16227.
- "0 0" reads back as 0 100 and "40 0" as 40 100, and the battery
  charges in both cases.
- A limit that the driver without your patches has set through \SBTT is
  read back correctly and stays enforced. "0 100" turns it off.
- After that driver has turned the limit off, the old thresholds are
  shown until the next write, as you described.
- The limit is kept over suspend, and the BAT0 attributes show the same
  values.

Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com> # CREF-XX

Thanks,
Christoph


>
> Fixes: bc1e05a16227 ("platform/x86: huawei-wmi: Set battery charge thresh=
olds through \SBCM")
> Reported-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> Closes: https://lore.kernel.org/all/CAHB2gtQC9WCuFS621_8c4HW=3DKqFS9xP827=
kmDz0O-FGFVhnk-A@mail.gmail.com/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> Ilpo, this fixes bc1e05a16227 in review-ilpo-next. Folding it into that
> commit is fine with me.
>
> Tested on the MateBook 16 (CREM-WXX9, BIOS 2.32) with the module built
> for Fedora's 7.3.8, charger connected: 0/40 stopped charging at 61%,
> and 0/100 made it charge again, also after \SBTT 0/0 had put the EC in
> mode 4. "0 0" and "40 0" are written with an end of 100. After a reload
> in mode 4, writes still go through \SBCM.
>
> Christoph, could you test it on the CREF-XX?
> ---
>  drivers/platform/x86/huawei-wmi.c | 38 ++++++++++-----------------------=
-----
>  1 file changed, 10 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index b1be08c94604..3bb2ccc62c91 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -400,15 +400,14 @@ static void huawei_wmi_kbd_backlight_setup(struct d=
evice *dev)
>   * returns the charge mode, a parameter of unknown meaning and the two
>   * thresholds in bytes 1 to 4, and \SBCM takes them in bytes 2 to 5.
>   *
> - * On the MateBook 16 (CREM-WXX9), the EC only enforces the end threshol=
d
> - * from \GBTT in charge modes 1 to 3, and 0/0 means no limit. \GBTT also
> - * returns thresholds set through \SBCM, but not the other way round.
> - * \SBTT 0/0 switches the EC to mode 4 ("smart charge"), which ignores t=
he
> - * thresholds, and a later \SBTT write does not always switch it back, s=
o
> - * write through \SBCM in mode 1 instead.
> + * On the MateBook 16 (CREM-WXX9), \SBTT 0/0 switches the EC to charge m=
ode
> + * 4 ("smart charge"), which ignores the thresholds, and a later \SBTT w=
rite
> + * does not always switch it back, so write through \SBCM in mode 1 inst=
ead.
> + * \GBTT also returns thresholds set through \SBCM, so keep reading them=
 from
> + * there. Don't use the mode for reading: the MateBook 16s (CREF-XX) rep=
orts
> + * mode 4 while the EC enforces the thresholds set through \SBTT.
>   */
>  #define HWMI_CHARGE_MODE_THRESHOLDS    1
> -#define HWMI_CHARGE_MODE_PRESET_LAST   3
>
>  struct hwmi_charge_mode {
>         u8 mode;
> @@ -450,8 +449,9 @@ static int huawei_wmi_charge_mode_set(int start, int =
end)
>         if (err)
>                 return err;
>
> -       if (start =3D=3D 0 && end =3D=3D 100)
> -               end =3D 0;
> +       /* 0/0 keeps the old limit on the MateBook 16s, so write an end o=
f 100. */
> +       if (!end)
> +               end =3D 100;
>
>         arg.values.mode =3D HWMI_CHARGE_MODE_THRESHOLDS;
>         arg.values.start =3D start;
> @@ -465,24 +465,6 @@ static int huawei_wmi_battery_get(int *start, int *e=
nd)
>         u8 ret[HWMI_BUF_SIZE];
>         int err, i, s, e;
>
> -       if (huawei_wmi->charge_mode_available) {
> -               struct hwmi_charge_mode values;
> -
> -               err =3D huawei_wmi_charge_mode_get(&values);
> -               if (err)
> -                       return err;
> -
> -               /* The thresholds are not used in the other charge modes.=
 */
> -               if (values.mode < HWMI_CHARGE_MODE_THRESHOLDS ||
> -                   values.mode > HWMI_CHARGE_MODE_PRESET_LAST) {
> -                       if (start)
> -                               *start =3D 0;
> -                       if (end)
> -                               *end =3D 100;
> -                       return 0;
> -               }
> -       }
> -
>         err =3D huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
>         if (err)
>                 return err;
> @@ -494,7 +476,7 @@ static int huawei_wmi_battery_get(int *start, int *en=
d)
>                 e =3D ret[i];
>         } while (i > 2 && !ret[i--]);
>
> -       /* A 0/0 pair means that charging is not limited. */
> +       /* 0/0 is returned when no limit has been set. */
>         if (huawei_wmi->charge_mode_available && !s && !e)
>                 e =3D 100;
>
>
> ---
> base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
> change-id: 20261217-charge-mode-fix-cref-0d1ddeb715f4
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
