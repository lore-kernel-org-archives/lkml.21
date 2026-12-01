Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127859;
	b=c5IC9wx+XBkZrotDEB32rjQpQ/lZk8fQQg/hAebISDfpbDmJxz72A56nWxfod1qVnRQB
	 0vUOU4YnUyTacQnBITA9kXCLVk30ihxGBoIzDtsZAvIFFWhHFKZWgCuV8fic/dCNyXem8
	 iBGf7X34Se0YEqL0i5u7OY219fBYrEJWSC9FbfACWbPmjgmYRDs6bxDOczx1wNJVW8znK
	 BtWHWs6ABiamYlkKJtvt+BGQ/SgqVvHEmQ52P7x/DtfKqmQ9lJC2ehOCqvItxso/9hRdX
	 QEKY03dnRkZVNfrsi8G67ctK+4sRsgRXfv6in3Ua0dev6wfHbPpcb20KElUB00oRTCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
	b=YErF3DOYaVkbELBij85+x6ssPHRqw3TAbVroBdPD1oBrGzKtQBSW53Sbb+g8dDbgNPh+
	 +0RwxQnVyGaPpyHeyxLpY457lAFv97v0EFDCVTXA2TRYExpwCSsmhg7DxGV9htsasEtQH
	 aMkRFmIYorsVkrTDio9KNlSDdQIpS9lQ1CjSCgoan5yzx5GCvc6GQcoz/kvNZByWuBBMk
	 YbkjIYSv6PcmDAmpR6+cakgR6p/bgX4ZxcNyOVp+x6fkbPUj8Qczimd64sHQSS5Thn4bO
	 R1SxkMIy1HCy06ecww8Lv3P6ELPwMPLfL0VBzEF7G3GfpANtpTlCP47G2HBoFVf5nmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75454606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75454606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3597019ceso200053e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127858; cv=none;
        d=google.com; s=arc-20260327;
        b=UdHeu55pvn9MM2vjAlZ9BkGrdphlFXcUTsy6j22lzaFByiyp13frrNS0RzOBR5RJTt
         f245t4+AhGNgka7dMHAX8T3DntO0A4ahTNJCr0XGjMJ23D34em43guKaWfTIHvllmsrb
         anvggv6227g/RARgrv3BRBYtM5maeRjzq54S5VXS7k56SMi1K6JOZ4X+BYgnRGClnRx4
         mtLtcjvokxrPCecXmu3GSdvz88r7PtFYZfiDIECIB3J/yBhogxFPepsZxwXzgLeAPJGr
         vzr0BrMq41/by1lnSnscoYdnHDr5NFUXGKNz8aRbIFQwdY69nBxVJim0hl7c/VQe5iKu
         kKKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        fh=+sSS9Ywu+xtRhEeGUFc45dejIo6LJkSRYUHc2Xw9k0c=;
        b=FnjtFq1i10zWir1YN9rdHi/CU85ZMHiVFFkp4g3f5sbYxtEqPEiTQGP3syTwAej1f0
         Z9mjTN4IegRaS2Pf6+Go4s0EcqPPj1erHV0LYIq1KGXBcqHWby53ZiumPQctjS/SfhDl
         9VEyl62lgxaNPiKsb3ngIewvFXdrWmwcUWYDItJB6IP8KtCXItERmjM0mIxPOod1fUky
         VTYaN7DVGIMjgHx/aPV6Nf5Kg++4ERbc71pO6KFd6T/hBM2exaSEd27R/8Q2gkNqoIEy
         B3j/+EUlU7l3JZnteoDj/VQqZ/zAvCsOJEgd5AfExY8MvKR9aclRqt5UvYG3EOxbanzZ
         8tQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127858; x=1796732658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=l81dnG30afRfbl4F1/NbrDaW+y1Fvkf0SVyhE/H6ec17iStQMwIGZ8d7eVXbxXMYo2
         dzuyKT263vKvlP9uG1OLMNOMw+IiQS6KtAo8Q5N7Wr4UmlUrbXabvgINVw61ovZkWoyP
         CCQKv80c5h1/NvQANkvSizcM9FPYWKkv1G/t0AFTS0W1+b7priO/AI4jdwgUgzwbZGWO
         NxINn3tcuriER4fJNrrZWn2alaCRasbsHg/S0EikS9SlHrvavNYAUg7zMraF84IvsxjN
         pH+FUAAWphy8C/ROAuc1IX5la4efAOqnF9Ktaz5QFRT4nMOMuuIFVe/YPI/7UGM+zzBB
         tniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127858; x=1796732658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=Z03g0Dtz2Tdy24O8oxmFNV2MAW/IWivGn7/Nx10rl3yETkbJXGqf3Hlx8c41G3uOY0
         UJrf7OkmLLc099yh90Jlwf1a61DrAWZ4C59waNfD60tH1k4dZBH078h97ZXlbSjPrDpp
         WY70LVQnCZZ3zSVQ9zrNueByJI/CRCjqhliwPNpILRvODnealZUo7LFo8+BJzKrR3zEt
         4FMrkMgfThFz76O9VUA563D5kLNPbTA3P2LJutQOGjpd+ZUt1Bjudl85Wu/0Vm0NbwGI
         y1YYdzt3GWliYqNwtog7nMeuc8xJattbFvvdqwC/H7h77j0G9JI+beEXAtpHjvwxhoSc
         c36g==
X-Forwarded-Encrypted: i=1; AL+hErEAMujVRKrsi7PT3R+qT6eE1Q20JS8Nvo0RP/wyyXL/1hR6xrVYbLRgcPLIyZ9jjqXw9VyCGGOpLdAFIqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xsaLplVDdTekqXdfUW+sun+rWwDFbq0Q7kBtqdIOg+UhZ09mt
	D688dHw1GCvZRK8VxaVSfpkqBApIe6mqQB1HhuI09fBE2zFJBoqXy/k9ztEI4PfrHca4T5hpWN7
	AA3wF9K45EK5aoZO9M8IazhoQZxMS4xs=
X-Gm-Gg: AZFdTZeskxVkoVskWok33vjzu5S804vXkBO9+frQ8HVrbkDLwdDueFZOsbKqGtcEvzR
	+Fam4ooE40H/9EVGiNCfqv32/WuPSWE7T0nXKeUT07K9NqEtZlc0jdXub/9N5QXrVwHonKakU+I
	c+4n49n5+4nmWmOr2H4yWfRz5/7DHz4sFfrQy/Df/v/7W7uYJ4V8hq+vUn8zDdrex+rjf36xQDZ
	d77deFP/2rr1oatgIOMd924yVYownZX6AgCVFt1p8uceHz3483/TmjSybdv4nprW7uyQPw9H/28
	QMlxErFvqGZIi+ucV8xY/7emIzu+Vht1wGuorMK/cfr2trKP1SBapmlJ0XwhUKgSKssC+pNGr35
	xiR8Fw2o4TyrQk9Op8MvWqMue3aHg3SDGtQxflgc21EMT15xrtmvYEHQAnqyzjcC2RmSnAmF5u1
	gnNuB80DO9LBz7xJ1Zv8gNdDJrY3Gk+WRoGQ6+gPmdJMbjAR9ZWIJ7oXEK2GgFoz71ffqSlZuF3
	H6PFx7HkNP48Pdeq6onJREnkWR5eup6YwLEULyEGXoYqFluIXlai3eOZGUBpvZJvEFwFm6IcMg+
	XVYqKRv8BVSqD5GwDA==
X-Received: by 2002:a05:6512:4011:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c33a8b0c3emr5704295e87.4.1796127857478; Tue, 01 Dec 2026
 04:24:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com> <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
In-Reply-To: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 13:24:05 +0100
X-Gm-Features: Aa3M54ptYY6KzTUqSU2SLgdymXD1157QfSZQ6866yI9yikAyl4yoiNhMz_QA-GI
Message-ID: <CANiq72ne4Fs37BXwDM0qQvcHB+1k_Nzs1cAXsjPnPgADgOAOjw@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
To: Aaron Erhardt <aer@tuxedocomputers.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	Tim Guttzeit <tgu@tuxedocomputers.com>, Werner Sembach <wse@tuxedocomputers.com>, 
	Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>, Andy Shevchenko <andy@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:27=E2=80=AFPM Aaron Erhardt <aer@tuxedocomputers.=
com> wrote:
>
> Am 20.10.26 um 11:51 schrieb Aaron Erhardt:
> > Add a new hid-lamparray helper module and integrate it with the
> > hid-generic driver.
>
> Since this has been sitting around for a while without any feedback by a
> maintainer I think it's valid to raise the question whether this will eve=
r be
> merged or what changes would be required to get it merged.
>
> In particular, I would like to know whether this implementation is going =
into
> the right direction and what blockers there are. If the feedback is that
> LampArray should rather be handled by userspace, I'd be fine with that. E=
ither
> way, I just want some clarity to move forward.
>
> +Cc: Miguel Ojeda, Hans de Goede, Pavel Machek and Werner Sembach who wer=
e part
> of the original LampArray discussion:
> https://lore.kernel.org/all/1fb08a74-62c7-4d0c-ba5d-648e23082dcb@tuxedoco=
mputers.com/

Cc'ing Andy and Geert as well who take care of auxdisplay nowadays.

Cheers,
Miguel
