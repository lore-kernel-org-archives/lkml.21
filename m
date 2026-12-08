Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720177;
	b=svSQ3iICyAj7pqGCpVEJ+XRqCSQVl0ru8LAO0xKT8zEorF+ql10ZyLfdXrfUu2YokUh1
	 cXJPHAuSh3yJnv/o9sJkjfIpXpEdnCj98kAFEUF/jXUzFd+x10tas4xnJ9CIFiJ4lBH/U
	 TQaETlDDzRZB1QfOHvb8Mwqq2GiCdQWZpeYTCifcumsBAgKW5Mndpuf1CurqBUkAoa79y
	 EDCwBS5XeS1O+vq5zBsS32WUcV71IEWgMfT4JjLA/UXEIceWWTv1vsB/3B8fSEp/bOBDD
	 ryftSZ27i/umiquGWWniQ8f/K3rSxc97J0Aud5nA2fKCzn/wHy3b/ELnZ7zDUR5DBRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
	b=emI/Ut9UGwiVLU6dNCtOIk+PL+rA+x5PB5xh3y1dnBZEVZx9hR9Ew2Z+zKyA8Z88KRJW
	 e4opVlFZgvZFRvdkxBZkm2evS1Hhni/yOHOtOhSRx7Gz1wpcQDEVc1UuhB1VrKI5f4LYD
	 wxsyv6r1/mFUz8X0Fiq10WeiA7GzSB+ZKofbW1hL2cK37i7mrEtOQiYsAyGtQbJ851lJx
	 jnu4g6Wy6ABsaePPzdEIITtGMx5dmvemRAvdxwF+tlH5iHRNWT/QgLLBTEXQ1Y9viu8IK
	 KWYDGczuD29IMEC4B0kkHkQjBVbGEAOjgycaLmQzmvHMobx6wbSE7UTO8llsoD1lGPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XY1169xs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864E1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XY1169xs
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86156cf8a7eso493911a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720175; cv=none;
        d=google.com; s=arc-20260327;
        b=diR2DWCnckAAZ56ThyhJSxcdDJ1PpPUWrKuxBtXYmPKVESOkrrxdjC4EVP2H7FkX1R
         uzDBxrKM9pkkoJvH9sGUhP2jdqB/anu4OqwLitBR7WnFD/PLYhOIrpe8e2ubf2EZ13yF
         nlrNE8gRqaGfQnJlcItvRsC5cAGcGDSubNRGYaOiIVzIdkG4KwHJBtRPyrkq4oJ2SpnC
         TK7f/Vxi83d6C1EWQM+qeGk9okNX6AXtjXf8ujCbx/ALMcbkm/cbkAYxrhZs6xp703wy
         OyY6OpW5sBZlGL1K09o4mhmtk9BmnLBJ8OAI3TB7bT7zacy4LLq2qGiA9i+CO+VMlaDf
         YWiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        fh=YjKRIkep4pChzF1XM1TPlioHQh43CNHNzTrt3p/WNVc=;
        b=LQi4CuIxzJEKPAW/1S5Lm1Mdvi0r8yZr3QYXVj44TFxat729lAxfktk8LTeTpvfKPV
         Udypnwq+oIOl+a7KqW6RZ0+qlMMnPBBaXiS/u7GKYMl7gLzNr6CszF66zGXQP7rxHy3K
         GzFg5BhlvpRM/oKAPB1UycNvzc2Yh6TDPfH+JP7wX7jojDyvUQ5xG/+dbr/aiM2gv0O0
         4i8CRQ7YQgk8uKfL7ajLBG/y0tkANvxGP/nv9GCDq/wcvGxIrI7aKmwvzpvi5sEHp5ES
         bMS9mXcLo+f+OMQx0MHD5j12Ha5mp6/KJwwQoaDC7FRRX2ZJwXBVy6EsvYIIhG7L2ckZ
         4ILA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720175; x=1797324975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=XY1169xs2aqhYGAsu2pOkGFFG66uCdL/UDE/2coFSkHmteu+j7PoYXLshJjpqKIt4L
         13Fa2NXL9BGRtAb4994hmasrJE41gBu+C96kcuf3zDrGU2p/rEIH3MKEzWwiUUep8xmz
         46dNODnViE2jQtIwMwIs/h4mNQq+I5GGXG3QEx3AkZ/FozN4ZpPOweBZRuROaJkknzEx
         L6TvKCcTujpOtqK7+q0sC3oTWsDOw5oWU2Rskot/1gy6+VXEOkayV3W8pfyyHz4hreee
         lzJ+1XlgJTSUSS8su71kRUxp4fXNpqg6NW82arMua0G/egdjhN/4jtDc2WX2Fisgta3C
         wJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720175; x=1797324975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CmYbIdQXl4SyM/QSWoirArHpU7I8Ggs6r949iXHqLg=;
        b=oAgdoEEyGLlGx4F8bM6WC8d2U/c3orQ3LQGkTSa6jChucBsVG5Yn6G2si8/OAvh0hA
         VLXOb0+yd12AWjvf8pOgsuqeIcGa08ZLFF/SZeLUhDWHEfq43NHeoxvH9E9O87aaTzmf
         OQpg7ni54XhdQRtP3iBN6xh3DoNfr9+0ETQmUVK/LhsKrkS2ZWTnLOOqD/IuooHLMzb2
         o/qxNoFx8m3GmY08Z+VOl9nSq9MVncAiY1WTF/rVuwWpfu04zJejOlbLWS/NpUyQ9QQ5
         u39AkYrDqN0XUSzIpq4kqYMv5wAhY352Qva+iRXEvC1N2/gIR4P9n8MltA7/czK0HRGx
         glkg==
X-Forwarded-Encrypted: i=1; AL+hErE4hjOEzbxIfoSewEeNqbiAN+vFUjZIaM4ERekTattXL+0t0GtLdFv14PpYWNHrlWgan6r1LN+8WINnKvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NjN4ITHZTYmumqoTYoeB9mra+AyPGiNYhIuJg+Joxi+lTzvHp
	3hitDfOIqrrRQEytQmNkGVzirJDc7aWiUkbCD/NP3wyuiHvarlTOSgnXLyNGpMY8ImmvmVk+gLF
	wy3TGpTyA/qYPpcksl5d3JN2eCeZdxSE=
X-Gm-Gg: AZFdTZdkuoShn7hPcfc6x+BD5DuzhYxh6JQCTrveNopXr3Tcf/FAaNNtExY9BmVIk3w
	RN+htO1FUmpVdxB6kUQQH0lMr9nRuf+XgvRDUcrAvxxeGE3cVrqoG3zhzgkr709Z80XjpTxkRGY
	FOI9CEYYr5pmPF+kAkzhK01RIfEEX9LRQgkWtkx0BMOeqI//YZDHWN+XnnDubByECTK011qygNh
	oqR5TXdRHHlk2C77qcp+UBME1IM8Dld7ycD9l8agMTuA5FBNXqf4pFG3oempPz3hwtYofpaQpJA
	9owUgQHmYA/HuPkU6FKzK/R17cX/R/lwGURcnoV2xqRNPpONuBg+917o+DsegSoNw0jqZtm8G6P
	nvEFRW/8ZPyPGtSG6OAfsy+3ZjKN6nBzKiwrgZ4gIh1Tzhl+EsrP5y/BiuFy4EK703bcrJqcWNA
	iXNRb5RtwCdKB5jfPb3CJrUcI=
X-Received: by 2002:a05:6830:7199:b0:862:a5be:a6a4 with SMTP id
 46e09a7af769-8642a29de36mr1775900a34.13.1796720175424; Tue, 08 Dec 2026
 00:56:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
In-Reply-To: <20261027221301.296198-1-mikhail.v.gavrilov@gmail.com>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Tue, 8 Dec 2026 13:56:04 +0500
X-Gm-Features: Aa3M54pv4HrF6B-JOLBIIzNGMt8IUKs1aDXjLAmiVMBFpt7hss8IIQMkOcp8Hww
Message-ID: <CABXGCsOGUkQy5X_jk=8ee_fhhV6BVRt=SOSXhxThNxrm5g1HvQ@mail.gmail.com>
Subject: Re: [PATCH] HID: apple: Map Fn+Esc to SysRq
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 28, 2026 at 3:13=E2=80=AFAM Mikhail Gavrilov
<mikhail.v.gavrilov@gmail.com> wrote:
>
> Apple keyboards have no SysRq/Print Screen key, so nothing on them
> reports KEY_SYSRQ and the magic SysRq key cannot be used from them
> without a keymap change.
>
> The documented way for keyboards without SysRq is to remap another key
> to KEY_SYSRQ through the keymap (setkeycodes, EVIOCSKEYCODE, a udev
> hwdb entry). Compact Apple keyboards have no unused key for that, so
> the remap gives up a key. The free combinations are in the Fn layer,
> which the keymap cannot reach: it is indexed by scancode, and Fn does
> not change the scancode of the key pressed with it. Esc reports usage
> 0x70029 with and without Fn, so a keymap entry cannot tell Fn+Esc from
> Esc.
>
> hid-apple already implements the Fn layer and uses it to provide PC
> keys that Apple keyboards lack: Fn+Backspace is Delete, Fn+Enter is
> Insert, and Fn+arrow keys are Page Up, Page Down, Home and End. Add
> SysRq to it as Fn+Esc, in the table used by the Magic Keyboard 2021 and
> 2024 models. No table in hid-apple translates Esc, so today Fn+Esc is
> just a second Esc key.
>
> The new entry has no flags, so like Fn+Enter it is translated only
> while Fn is held, whether the top row defaults to media keys or to
> function keys. Fn+Esc then reports KEY_SYSRQ, and the magic SysRq key
> is Alt + Fn+Esc + command key.
>
> Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
> ---
> Tested on the internal keyboard of a MacBook Pro 16" (M1 Max) with the
> Fedora Asahi Remix 7.1.13 kernel, where hid-apple handles that keyboard
> with the same magic_keyboard_2021_and_2024_fn_keys table; the table is
> identical to the one in mainline. In evtest, Esc alone still reports
> KEY_ESC, and Fn+Esc reports KEY_SYSRQ on press and release, with the
> Esc scancode 0x70029. Alt + Fn+Esc + H prints the SysRq help to the
> kernel log. In mainline this table serves the Magic Keyboard 2021 and
> 2024 models over USB and Bluetooth; that path has not been tested on
> hardware.
>
> Background: this came up on linux-input in 2007 for an Apple USB
> keyboard. A configurable SysRq keycode was proposed, and the advice was
> to remap a key of that keyboard to KEY_SYSRQ instead, so that SysRq
> keeps working with other keyboards [1]; that keyboard had a spare F13.
> A generic alternative SysRq key was proposed again in 2021 and was not
> merged; the objection was to adding a new SysRq key regardless of the
> keyboard [2]. This patch leaves the sysrq code alone and makes the
> keyboard itself report KEY_SYSRQ, on a Fn combination that has no other
> function; Apple's list of macOS Fn shortcuts has none with Esc either
> [3].
>
> The same entry could also go into the other Apple tables for keyboards
> with a physical Esc, for example older Magic Keyboards and the T2
> MacBook Pro models with a dedicated Esc key. I kept this patch to the
> table I could test.
>
> If this is accepted, I will follow up with a line in
> Documentation/admin-guide/sysrq.rst describing the combination.
>
> [1] https://lore.kernel.org/linux-input/d120d5000707160541k64c40d0dgf6612=
26806fd98c8@mail.gmail.com/
> [2] https://lore.kernel.org/lkml/YYUxNaDG0DquQvke@kroah.com/T/
> [3] https://support.apple.com/en-us/102650
>
>  drivers/hid/hid-apple.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
> index 5b32fb8c77f3..b37964451a43 100644
> --- a/drivers/hid/hid-apple.c
> +++ b/drivers/hid/hid-apple.c
> @@ -173,6 +173,7 @@ static const struct apple_key_translation magic_keybo=
ard_2015_fn_keys[] =3D {
>  static const struct apple_key_translation magic_keyboard_2021_and_2024_f=
n_keys[] =3D {
>         { KEY_BACKSPACE, KEY_DELETE },
>         { KEY_ENTER,    KEY_INSERT },
> +       { KEY_ESC,      KEY_SYSRQ },
>         { KEY_F1,       KEY_BRIGHTNESSDOWN, APPLE_FLAG_FKEY },
>         { KEY_F2,       KEY_BRIGHTNESSUP,   APPLE_FLAG_FKEY },
>         { KEY_F3,       KEY_SCALE,          APPLE_FLAG_FKEY },
> --
> 2.56.0
>

Hi Jiri, Benjamin,

Gentle ping on this one. Apple keyboards have no SysRq key, so using
the magic SysRq key on them means giving up another key; the patch
adds it as Fn+Esc, which today is just a second Esc. Is there
anything you would like me to change?

--=20
Thanks,
Mikhail.
