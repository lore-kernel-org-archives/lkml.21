Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255596;
	b=UChFTOVPoSxz31TvMS9F6N2CN+JgQygBWCDb675jNF1zQnD8TCxgZl1VsEzPBb9oIEsV
	 aLGQ8eeoEMW/T5FbvfsTYZWNQpx3nPJeIwIfU7lb82k0rIovuNeEbPRiNlVOsBK2yI26W
	 k/+wz9sGaXiywAqPeGUgXEP8Wsv/dqMo3PhtNWnAKx89RUQjCIMazeG79hs4xcZ27+7qJ
	 fTEDG3EbXSUFXXSCFtLBXeoi/amtwjR2X9seq7G+wd8Y5M+CiLHNcnWach50SSDSBuIrb
	 lDX5WhGHACscojT7w9zyVfAhXyWYJUw+JQywmqqW2xKT2NQKeljgdyNA55jEwU7GrdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
	b=bOxXeKuyYaI5re8aSrDeZgul8ETkF9KP+MKxqtvI+enpr3IUFbINf98OSM9acGxL4oAZ
	 yJltQBgBJN86a8W+SVQJaG+yHz00+D4hrdVZaeMFHY1kg41MuMeuBUg5I9Q4qN+uViNBN
	 6UWqloA+9EjgGagnE9Ca0QKjagGN8xhCaa+m/h25qYJkINLSnTCvq0gbbzn5RYvVZCeSY
	 E96uVUT1+2vCC9nE3a/ZVReZsphCCiCa2ZV+1j464dMGuRfRNJ9yMWfwgRsi1g/vnvwQm
	 j/674sKfAyncd2tGF8pjj/gYq591DDMmj3RCNZ5f3/2+h2kg3kEFuVIOedAhpSMesIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODOuVryu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D36606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODOuVryu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso98520455e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:53:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255594; cv=none;
        d=google.com; s=arc-20260327;
        b=HxtMHbGID05mE5+gJvpo9nQw9vKk+jIldjQNavS2T2SQS45MgGMvg1g6O+7zTJN3BI
         Zl/V2UlTE4bpeqQVj5ysPfl+byF+lIJoqKQZAvQIQXT2mv/xrvSbHP1kQeHnQJeJMQmO
         5LbmKX9ispgL1dnSkHMzCcdwsQuPwXt6qyBJQUg6gaHnjIND+9Rutmp40pbmUgDHX9HB
         nuOoDYXdiLwxEc/0kjPS8Zw52fsIMjLh0SxwGd2oyMLRZiSpuT9J8qmWwW1WQLufaTOF
         jKc+dz5NiyNKJ+Ez5cumLgjqKufqJXff7mSwg0PhUEDn5jBZptUbsp4KynRyhPIs5qrG
         FxeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        fh=1c8ZVHmx6tfTpFWyLgOpY/Znb3rr4fsnJH3/bujseLA=;
        b=kxQnhf2rpBylUMiCABAjV6KIaIc0Yz8RPalDWTTzeDvA6clg2BYx12Idr8lSrxzfrL
         WsXYf22bz0NNtyuy3WN+1K9sS6Bf74BODXHDr25LjDUxTWXlAPILjnXEY+2ei6s6xoVC
         vN5YygpY0vq4PZy3Sqx/eWy4FQMfvG5kgUkgFUxgKpTiwwaHxY5mcX/zQ7DsWw2t3QW0
         Ymiva6azPcEGDtefMDbqfIxX0vjAiuzWbmvH0QOEQmwTeRa57hwAQt4MZajMj2ApRAjB
         82WhcvoOaZEamrKkVQePwASJvgfmMhP4Pk9kFbWXRJ/z1/Yy6ST3oNpLbw+IfcVap42G
         veuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255594; x=1796860394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=ODOuVryu64EzzZAWcB4u63scnhXbhNL3FVBJiBi16JQOIOL2RhrgxQf1z879SgvjUE
         CtCodw2/0kJfJA5R3r5IjFMofwdQAS+b2HsAONrol/s28nLZZWQNssiH7NXuHlvyN242
         hsh/mS56mewrWzkuoF7Qkk0gSjEhlDq5vF5ZNBuMuiquOUfPfPBlzZJe3oRz16mlIyLy
         wWYQIpDdu8fupNbIC5W62M3qfDkFLlJaf0nm20CDKqydvxt+LbRkO/DZCdu7Ok7Bznu7
         M0TgQ+pzOydeqM+ldm9FVOsf8rVQ0dXu7cSpvhjNZjYhftbxqKGOilY0mciPt0VvN2um
         q73Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255594; x=1796860394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruUzN/F0V528FnP2njEFEIctA5DK6MWO+Zf8wzG6z3c=;
        b=ym1BYhjF4amjZmiR+drXU1wkBPdGrRc9OtoKkV1Lk4fpOEi7OGX9AeVXuFX02ONgYm
         bQRxMGfa6cFeTpCyx7gO0Af+ykulwClV6aeKZ0fuaUW8O7lmYKArE3Jm4BsqnhZf9HXw
         Hc45q+0hrjwY59dz18SSVGL15JryallCjRwyk3FfCZ9rCZKOSoE7eMXiacR0IDPmTx4e
         gmDyn5L1wUpkHI2rfjGOsUpY1zA5zksaPVR+z1ROZnSTbSoVVXJHpXs1DAo+jT4uVDAY
         l91ECc9hBztrwJ4fUu0uvkFPB6zQmhH75I6IJG13hyfGyoeBJkQHb4bJN0vPeABzewxJ
         tRTQ==
X-Forwarded-Encrypted: i=1; AL+hErGQuEdXFTpxKycQ0xHHy8t9yI0Cx95Dsf/CCh7q+PNp0nXCaWUITywWrOvmEfVpn679bCwHCyLp/q4EgBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BDRI0ocu8RztJfPLT2gvz02yjBTzgHb+NgfEeTi6uFLRiyV5o
	VcMs+oWLfBfS8hyNfrq56l9qVqutPT9XJ14yR6xkvSe/6dACu5C5dVwjh2p2D1oXQp79yM48llJ
	S4Fku+x0TRb/6C6tFgLcIR8RKh7dljnQ=
X-Gm-Gg: AZFdTZeoCiUW4xirQf+CAHrK3Z8gjgzBd32FpsT8Tvf9HFf2Gz4sJrCy6TjeHTFAhHZ
	VZJNXo9dbeW+UMP+SeWYgfB5dCHgunstKyo8on9Xp9VNSX9OxVxDaleD4LR+KbFBkJj48JfzLke
	p/cnln67usSgRSrxMPxrPOgyLu8ziZsYjgBTHFsd9woaUDeOZ/F34LOgbAtu8L0r0w272Ox06yA
	Vb0nMcpBoir8SUreIeYiUUS9ARquybzEEVnLMNVi1KYaCjk99GN/b0f5Fy+VV26+Bwp2ApvJllG
	NQw0rAaNCreUkB1Ro5Kc3sF3iuNSr+vV/fQXfuGXCDp0VPfg7Ot5EEU/aJxAvZDddUguzEO1EIS
	TpPFEvsH8/3H+VA+UgQXJrzWZ0dfgvFkLsV+PeEefQBurygoTZ5HRsvojRDieqcFtDQzv/RQ=
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr804706945e9.32.1796255593900; Wed, 02 Dec 2026
 15:53:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261014005553.71803-1-nikitash.mariiaw@gmail.com> <20261117133150.817227-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261117133150.817227-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 2 Dec 2026 15:53:02 -0800
X-Gm-Features: Aa3M54qU-kSut8QIKHqmiKqzO6LooqyVmecYG3WG_F2vrkmqmzu7G_PDT71MWww
Message-ID: <CAPDEY+XFAJMNRp6fK-ED1w8E826QyhWBrscbG95xbikiPU20oQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org, 
	morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	codemender-patching+linux@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

Thanks for the feedback!

On Tue, Nov 17, 2026 at 5:31=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 13 Oct 2026 17:55:52 -0700, Mariia Nikitash <nikitash.mariiaw@gma=
il.com> wrote:
> > From: Bill Wendling <morbo@google.com>
> >
> > brcmf_fw_alloc_request() constructs firmware file paths by chaining
> > strscpy() and multiple strlcat() calls for the module parameter path,
> > separator, base name, and extension.
> >
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
> >
> > Link: https://github.com/KSPP/linux/issues/370 [1]
> > Cc: codemender-patching+linux@google.com
> > Assisted-by: LLM
>
> Is this Cc: line necessary? Can you clarify its purpose? No need to clari=
fy
> in the commit message. Just an email response will do.

I'm shepherding this patch from Bill's larger strlcat() removal series
[1], and the Cc tag was inherited from his original submission. I'll
drop it in v2.

>
> The Assisted-by: tag shows this change was produced with an LLM. Please
> follow the guidelines in Documentation/process/generated-content.rst so
> it is clear what was tool generated and what tool and/or LLM was used.

The initial implementation was developed with the assistance of
Google's CodeMender agent. I added Assisted-by tag in accordance with
the guidelines at the time of submission. I'll drop the obsolete tag
and clarify the tooling assistance in the v2 changelog.

>
> [...]
>
> >       for (j =3D 0; j < n_fwnames; j++) {
> > -             fwreq->items[j].path =3D fwnames[j].path;
> > -             fwnames[j].path[0] =3D '\0';
> >               /* check if firmware path is provided by module parameter=
 */
> >               if (brcmf_mp_global.firmware_path[0] !=3D '\0') {
> > -                     strscpy(fwnames[j].path, mp_path,
> > -                             BRCMF_FW_NAME_LEN);
> > -
> > -                     if (end !=3D '/') {
> > -                             strlcat(fwnames[j].path, "/",
> > -                                     BRCMF_FW_NAME_LEN);
> > -                     }
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s%s%s",
> > +                              mp_path, (end =3D=3D '/') ? "" : "/",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> > +             } else {
> > +                     snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%=
s",
> > +                              mapping_table[i].fw_base,
> > +                              fwnames[j].extension);
> >               }
> > -             strlcat(fwnames[j].path, mapping_table[i].fw_base,
> > -                     BRCMF_FW_NAME_LEN);
> > -             strlcat(fwnames[j].path, fwnames[j].extension,
> > -                     BRCMF_FW_NAME_LEN);
> >               fwreq->items[j].path =3D fwnames[j].path;
> >       }
>
> Please address Kees' comment and collapse this into a single snprintf().
> Note mp_path points to the firmware_path array so it can never be NULL; a=
n
> empty mp_path simply prints nothing, so something like the following woul=
d do:
>
>         snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
>                  (mp_path_len && end !=3D '/') ? "/" : "",
>                  mapping_table[i].fw_base, fwnames[j].extension);


Thanks, Kees and Arend! I'll consolidate the two snprintf() as
suggested while preserving the empty firmware path behavior.


>
> Regards,
> Arend


Best,
Mariia
[1] https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/
