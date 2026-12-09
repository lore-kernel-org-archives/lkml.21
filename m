Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842431;
	b=3s6ibiFDD1Gl8AYioAEYEXVeEx0Mkw36Q+Ga00qBW55V2C1O8bYZKEB8pVY72SAbXGwR
	 x1R2RZqdiuzfsHfgGBCcmDChW4iXKReqUoQLTz5Qr6m3NHPNmQ7hdPgXrsrb1aRJYll93
	 b+4AhVuS2EIFMz0S93ka9r73lm9YRHKo3Qpv7Zk//+GW4oMzaTMM39WY/zK/hUUDnD1OQ
	 mY82gu6hbsrkQa/eEQ4HyiEXSH1RopEo0PZU63dKZIDIUvlJI69rQuxrB7FLdvBmGdkSu
	 zAON0ErwZ63uX0gaJLQyI04A4UdU93jcjcV23JFZgL9p+zz++32Kic/pJdc92C6Bd8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
	b=fy/XHcWnlKryCp9e7Xmx2tSw6N2ULcoX5G9nR7qd8u+8I+SOj3JIdeKBW7P0pBo0M8rs
	 8NlcLyBUvRxx5Mi/7A47/ATtpvuVuVB/3DVf84cBLNQkBkPk8YJX+Za3q8tSCWbAydD97
	 4ENnJxkMU+4pDIpuMtszpOY1qqSTWfVSxlvthv4cbNHE2FyfwcYzyMvmuWqaNPMO1Gqjm
	 G/KKPILclSfWBWlY68hp/I9LkiIly++tEopImls5uwAcNsnOUVPxOV0hvagLOfnd8h6Pk
	 9lfSe19kGrBORQSj5GIU4IDy3IZ79DEo4DcZdTWUUdXLvR2b6mSsp6dRcPw2+j+YxEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdwQZu4d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF709606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF709606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdwQZu4d
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92110499585so11385296d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:53:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842430; cv=none;
        d=google.com; s=arc-20260327;
        b=WiZUHUSIuIOQEefIelVuyFD+W3YY+fWlEiwEZ3x1118shzIE3GawXDVBsm+LDXSM61
         kut/I/43c1Uh1Uy1ldLLMGjNLCr06yjQZYCme4Y97K+CwPmarnng8CWhQBI4uNwgbzCI
         U5R93a2uCGl9sFAIvKBDswRA4ckojiqArL1f6K7tKfsPrB5H12uXonG7mgHrU3L7CcEC
         X0bS43LtTcUzBqwab+aRcq0JKgrboFFKXIUGkITPbzI0zvGSZDoUdT4jydecjY81GLvF
         pjYdL9TORawzXbZRJepyljLhPGhbrLCU4cKg3muhIRVDr6v02ZTtBegu0czrS3JkV08b
         82Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        fh=xs0/mk5cO/vVn8y+0volPpE8w+xbYDZ//6bv4tvzPMQ=;
        b=aLLn/3eSNnyKmvmaROLaoqwE8RYuJlACr1Z0vXoII1yIU0hNArpKsbOqEM1ToEz14e
         rjOai/X660bRuFmaqs/6v2HGaBzXxBLE77QhXRESz+taTWFyim0mwNWyEPKEzKwQ5jAs
         W/PMqCvzxviAmoCjVDEu5Mod+eIVQIEjkODi8p2OR5PN5vEuqSKpWqOqVE2OoFfX4FQp
         Vxt2rLE2SVKK4zNE5CW4iQoNIE+qIgeGsBNPApPdwEEZAUCi+c81IXPCjOPy7uAAJFRj
         CkJcBe8Ah9RjLfC+16xr7eAEuTxCCrF6M3KNS8aKvG1D/hxSrO+9NFQQOYIRV6ygthOk
         OQ5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842430; x=1797447230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        b=jdwQZu4djPhZQQN4xElle2bqeuVYdKmcJEjfsDi2cvmSeeK4iKY7nm6DthinFoAq3T
         OHmr3kuWNc82rTRKM89im/SlyBz/gfUbRHHvaje2vo820IBpPn61srEllRekj5Va+b+e
         rrLoiItTW1N0M5JjKv7XB6n5kSDYrlFkEGnQk34IemNXpOzg5X4rk927OOHcKR/MLlby
         rUm3jPEA/U1NHpkl21MjJ/f6HKL3UZXh+mH4og54D0ui6he6jg6KidYXdjGrSlvmJaai
         2f8pSZE3PP0RD5MdbpDvJpXLZF4Z8NYwGmJB2TpZ+ejlKaYgeJrxVD4gBO+S9Jsg1Z85
         FTgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842430; x=1797447230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IkXapenle68bPTodfceF/h3JajQKPQZkWcbSbUCH/Fw=;
        b=lpfYiKmlFQqZTtLD6it+fXZRKrAKGjOiXzwZymycWtkP526P3+tkYh+Ff8Hv37dnI2
         ggw0VqGsEt27XB3DRP547tDGY3Rx9nqhu+TvPgWmG/ANPie3HuN8wd6knraFjPZ5ZhHF
         zvrglE6RhG8exnDSmWMo/ij4I4Sw10q/4tpca5JEqEwNX5NJeXYTb6KO3CQS2vlvm02R
         d1fspo/3WOCAMc9PqESPT1bGw1zwkeAWnfNsQGZg81wkXpc64y6wodBlKqRmbvE/irHi
         RH/nmiaUzyhLbD7X5bo7lOjf4vK17UgUNESmdt0q1BuzeN4BE0kyO6vArr8Lti7Ktpnd
         LrBw==
X-Forwarded-Encrypted: i=1; AL+hErGpinRIjxl8QCF+c/zIqE0zipQpdM3xvlwGLXbEP/asCbJs/9Ft7UzmC8w3lxdsbKDVSPlXn4uyj4abE+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWlWGh9smRkW/NagZSy4PFJxfskMXA9MmSdSv5JZIeWGw2HfEP
	w50Xyx5eM2DevPMGnPkHKcLTmKHGGUJL9XT5t5HP8oSBstyfJL1gbxj1bsRJ6kwja9Xfprn6GXs
	+XjDMKo/XsO1RKwe7+8ZwSVF3xkE6CtjVHmBP
X-Gm-Gg: AZFdTZcV65QgIRxSFP980K7bMa1SqdsUCUkBVGJ+Os5wHZsfvquQECIx0mBoM3rSG7w
	cRqgfiktigIr+qJekXWXgRNY5XXrXhrSDjItSUKO46IWRPFBCmdl6qgOWJTGyXx4KoZwKOxtO8N
	jVwXxM/ne5pf5aVG6oe4ZER/rGAMJrBLorL278HE+eZqMK4uZRMis/lnKTvkKGNyICuyaVeMDI8
	AZ+aCuybDaKshfLsOX9T4XcWr3Y8pnZzY7gfZZlVO8w1b9oxql/dNZmKwDVW+/uZZj5fqUN+v94
	5Te8n32fglY8lYM99VhZhgi1yST/Z2F/JJ9dgJU9/KqxryQoMQFXJHQrebeMwOydDO9YuETwpdo
	v90cSKJwOo9lKL4xdSBIwj1dlwVhkLco5rQSP
X-Received: by 2002:a05:6214:5090:b0:91e:f65f:e980 with SMTP id
 6a1803df08f44-923c36e7707mr58164496d6.55.1796842429492; Wed, 09 Dec 2026
 10:53:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795405057.git.jinmo44.yang@gmail.com> <27712cb2096f247d723284ab0c59da2ecf4f0146.1795405057.git.jinmo44.yang@gmail.com>
In-Reply-To: <27712cb2096f247d723284ab0c59da2ecf4f0146.1795405057.git.jinmo44.yang@gmail.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Wed, 9 Dec 2026 10:53:37 -0800
X-Gm-Features: Aa3M54pFCtrM1JeaiwIU2RlW8ZEPmTQkdHISGLcaRB6ZRKjOB3EEQHpxTrN6N6I
Message-ID: <CANRwn3TWDTATy=bEpWz3ODYUN7dPLrWHF4j+NNk7zqF4EQxDQw@mail.gmail.com>
Subject: Re: [PATCH v5 3/6] HID: wacom: add NULL input guards to
 wacom_intuos_irq() and its helpers
To: Jinmo Yang <jinmo44.yang@gmail.com>, bentiss@kernel.org, jikos@kernel.org
Cc: ping.cheng@wacom.com, jason.gerecke@wacom.com, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Claude Opus 5 <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 8:21=E2=80=AFPM Jinmo Yang <jinmo44.yang@gmail.com>=
 wrote:
>
> Since commit 2f985de0afbe ("HID: wacom: fix wacom_intuos_irq NULL
> pen_input deref"), wacom_intuos_irq() no longer dereferences pen_input
> itself.  Its helpers wacom_intuos_inout() and wacom_intuos_general()
> still do, unconditionally: each takes wacom->pen_input into a local and
> calls input_report_*() on it.  pen_input can be NULL when
> wacom_setup_pen_input_capabilities() returns -ENODEV during a successful
> probe.  Both helpers are called only from wacom_intuos_irq(), so guard
> them there, after the pad block so that a device with a valid pad but no
> pen keeps reporting pad events.
>
> wacom_intuos_pad() uses pad_input throughout, but pad_input can be NULL
> when wacom_setup_pad_input_capabilities() returns -ENODEV during a
> successful probe.  Add a NULL guard after the report-ID check.
>
> Adopt the same return convention as wacom_intuos_inout() and
> wacom_intuos_general(): return 1 for "handled, don't sync" and 2 for
> "handled, sync".  Update wacom_intuos_irq() to apply the matching
> "result - 1" transform so that the NULL-guard path (return 1) suppresses
> the spurious input_sync() that the old "return 1" would have triggered
> via wacom_wac_irq().
>
> Fixes: 10059cdc0ad0 ("Input: wacom - split out the pad device for Intuos/=
Cintiq")
> Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
> Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
> ---

Looks good!
Signed-off-by: Jason Gerecke <jason.gerecke@wacom.com>

@Benjamin and @Jiri: this should be the last patch in this version of
the set that was missing my review. It should be in good shape to
merge.

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

>  drivers/hid/wacom_wac.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
> index d5c2efcc09b8..b162f40397be 100644
> --- a/drivers/hid/wacom_wac.c
> +++ b/drivers/hid/wacom_wac.c
> @@ -581,6 +581,12 @@ static int wacom_intuos_pad(struct wacom_wac *wacom)
>               data[0] =3D=3D WACOM_REPORT_CINTIQPAD))
>                 return 0;
>
> +       if (!input) {
> +               dev_warn_once(&container_of(wacom, struct wacom, wacom_wa=
c)->hdev->dev,
> +                             "%s: pad_input is NULL\n", __func__);
> +               return 1; /* handled; the -1 in wacom_intuos_irq() suppre=
sses sync */
> +       }
> +
>         if (features->type >=3D INTUOS4S && features->type <=3D INTUOS4L)=
 {
>                 buttons =3D (data[3] << 1) | (data[2] & 0x01);
>                 ring1 =3D data[1];
> @@ -716,7 +722,7 @@ static int wacom_intuos_pad(struct wacom_wac *wacom)
>
>         input_event(input, EV_MSC, MSC_SERIAL, 0xffffffff);
>
> -       return 1;
> +       return 2;
>  }
>
>  static int wacom_intuos_id_mangle(int tool_id)
> @@ -1089,7 +1095,13 @@ static int wacom_intuos_irq(struct wacom_wac *waco=
m_wac)
>         /* process pad events */
>         result =3D wacom_intuos_pad(wacom_wac);
>         if (result)
> -               return result;
> +               return result - 1;
> +
> +       if (!wacom_wac->pen_input) {
> +               dev_warn_once(&wacom->hdev->dev,
> +                             "%s: pen_input is NULL\n", __func__);
> +               return 0;
> +       }
>
>         /* process in/out prox events */
>         result =3D wacom_intuos_inout(wacom_wac);
> --
> 2.43.0
>
>
