Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797699241;
	b=FF6hTJUl7OJbYx40WMziG9RdUnrAHElSyTVRKZLYNx9mOjmcQNvI482uY+n+m4NCRQQU
	 JSGy2W1ExQVSe3DSNoFf/gpoa4TZ8y4XpAaXwtPCvp/CeZBCSJmFz7e/2H44uXCrIm7Nq
	 ppGFURU+WNnHRUthJn3f3MLUVQTE58el8E3dHDiuEgFHeXxHX+oCsquoXWZqza0uZrCsK
	 wFWBsky+o4dBnpEZZGYfZMIUZ3VIvKxdpZf2rx+Ov2NUim8KfZVa5FyIrK0vT4of9E0Za
	 4veWKTrMiAuIhmfJ255l+kN9VLb7AdPAUSZyI0xlZuuIRqGcvg+ofYaVc4WYAY/RDJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
	b=Rdp6g43JlMQcUpXDkvZyW4S9QEoVH7GJt1scjp7IwSkidojdbKMUYMDONpe2fyGQNBY8
	 XoOpuNdiOHQD+A/enyRTNea2rDKaJQ8w2qdVL8BOWmliYugj1jWElnBqw9FTl0/LAzPBO
	 mFa/hBlgFXHIkUR1GHKunVABEp3kSknw+s9RsK/jL+Flm+otvJDojno2rudk3UJ/bSRWD
	 5F8581jjT+KxWKC9jXqkiKaW54Nx2P7JTdgzaR1Xo15QR/YJnY3RtJeGrShairNa2E+W2
	 LPTMAVXjjs8EmfACa3q6voGnQsWDwDz5b24pQ8h3xi8vqVi6F5iATE3ISzDtbtTykpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B;
	arc=fail smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1A7606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1A7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=J0JK913B
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5678b92ac1so432946966b.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797699238; cv=none;
        d=google.com; s=arc-20260327;
        b=hVKSBtYWG/bf0N1Bu5Rt/xndGH15/bF29iurXxhBJUp+OxwdlvFL5gmtoskX7vlSJ7
         Es6fqT66yGFjyhrbm2GvQEgUmrRGTKz/aH6wnfPOCUsaVY2X3O2XIl959yDjR2AQo+Nv
         M+3ydNkOtRze0LOm2gCbvTqs4dD2nEuxoA9X/P2Ksjnh2Q/wmk5kswTe4jFGw0yeePQD
         gIzmQckPGDyHp7e3t1ZlMntWpcOjaBiLibLgDsPaZWIPPlxEFqY1oyZV5bK5gslamR89
         XSvWTvOEAnmJ4PGWRKy6l1p3wHi90ue5m1u3rfFEkB0Ay+oAYc4CG/4c+ulMyxLUGBzt
         n2ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        fh=8oyL5B6fNRr0NxHeqLjUZQfE55EBVa+5WhuLz3DJN8s=;
        b=OR5xJOiNbjW7z8/MOBLJnaeyPIUbHYxa8JD8ub5NPEiSb2wZSKxK79OhybJSKDdc0w
         DcMg6jAC4JWiuNgwH2vyJ46WHMgmXxm1u6JgiH/y3fWiXPsCste9kEhMmJYZaRZvA2x6
         AjZP3jTvA4bBI/13EEzsswDrR5qshrbwvVnd0ukYb8WIZ3rn6Ynm5nTrkatkl/C7d+H/
         EJDkWpT5JWIyfCFLnOKS75znTSR761tsLiO8kNFdMGKFP8JaEPexHDWqNkGXc0rGyybl
         KOG+Pt8XDLo0+/e783LaDge5ZRFxOS805jrBMj+Dd2TeQdeZYrNHD1OOWCYnfSPMkUS7
         DbCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1797699238; x=1798304038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=J0JK913B4WJmQkksRb2ZIB+TUXFIsdQsvbSY18w2QNjSkGkKhhkSZu6uxINnu5p6ww
         j74NPhY0sHKnimN2ByjECEzBPchZXiBadMOlPI4qX+rwy9l7FDsAdDb3ieXxWRg90Gdk
         XF4oT774S/yzqfpZsEvN5fEhFhawTUVk4gzTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699238; x=1798304038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8GRBP2XPnjkrojOpe4z6aj2VzU7OE9wGLWBoFejJzI=;
        b=DcFrrCVbJ9qpWWB5eiron3rfYpejaWhd1P0td6mhM1TN7lViWb6gupyOXqcBOJN0XW
         lddkn3P/9Bc+NSDLStybX56rP+qir2d+xBiPhmEJsyfOFGIPiptxwgzBlguU879k6mwp
         /AmgbwL1d5PmFPl1jLS/GsdOqU4YfrwdJ7SpoeixBV+g2hw2pOeNH/cBT16FrR+nu8Rt
         2+5Yw+f2BEYW5UnT+7/tuAGBPRaHLh6ZPmiI85SKRTkAThfwZj+jTJcbG/odTT9OHlum
         3jz+bBW7CR9gHbrBaTthAUysgJcAU60dfmB2GcTbqYnFafH7TLQfrTm35dWePeQxqjWn
         8FRw==
X-Forwarded-Encrypted: i=1; AL+hErEU3AMTxX9BiZeyISm/8VTt/HlqpF646HaOieD+IzHXpj3jleaYFeNj2xdRqWR5a5+JiMugP4uFswum+9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFQR3/rIvsuETAY8yzftD9TiAGHXDV6QCfiIqL39fPxSVGKNl/
	3hAN5bwm19YDPDtb9nxVSicrabucYIhnPVxCzWoG8hXaOjABRMFpYOCX24/+j0Jwtq5PuoCOh2/
	+W2eFrvtnVFKnV+3+V7u4MO2+dbvjCo3tHWFeS2rSug==
X-Gm-Gg: AZFdTZfQLTa3skvHv9ohU8CGDs5ux92+kDDu/A1Sj0F6iJGc0IRwUsS/LGGMUlv6MUW
	a6f4wYsAtPs6SwOf52J9GU6rhDyv3o8Z1O+4qKgcaM3eWvfUyF8nsn86Van8CKTXybJDvd/gbWM
	c9mk9Hrhk4KbUoL4fV17gw7m+Q1KMuccI33oIYGdtEMkZ1N/84GPni4Abk60+6jaMEVbBOhOjEN
	2AF1ozc9cMoGpyOsJDA2lM+WhahrijwtHZtI0rQrTmmJQcLPlj5Ej9JM3k1Vyv7PopjI8gzxk4u
	Btbwk04E08nuWdfeczKUxg99kRK/Zyb5cWGOdk+6SRaGyPr15vIg27Gty4NHCG3DKFOXFKKh5EB
	bxBM5YHuickjGHSdTXNS169FOEpGBR3LnqF7e1tan3xHku5LjKalq5BhkAFI0ZewEwNtS3sEM8H
	J/m38mrSduMP/tycX3tqE+V251jheK8+blTQw7jbbaTR71U32cZfAWEDad1jQSan6wWveNxpTI+
	lyK+Q==
X-Received: by 2002:a05:6402:a01c:b0:6ba:9b7c:d897 with SMTP id
 4fb4d7f45d1cf-6ce6468805bmr838797a12.33.1797699238010; Sat, 19 Dec 2026
 08:53:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208174344.478067-1-piyus@iiitd.ac.in> <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
In-Reply-To: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sat, 19 Dec 2026 22:23:47 +0530
X-Gm-Features: Aa3M54qAK1nb3vr6GWNL_VTJVh8yRPRJ0hR8omjmFYboR7T6UK_ubOD3C8ZDk-E
Message-ID: <CADq=QSxt5hXmR8-uKPaPP+Wx30FC4fyFSbTNQmSbm3W6QU9JwA@mail.gmail.com>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Kapil Vaswani <kapil@presceralabs.ai>, Andrii Nakryiko <andrii@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

Thank you for reviewing it and letting us know!

Best,
Piyus

On Sat, Dec 19, 2026 at 12:26=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> > Only a caller with CAP_SYS_MODULE can load such a module, and with
> > module.sig_enforce=3D1 an unsigned one is rejected before it is parsed.
> > By the code, without KASAN the copy reads kernel memory outside the
> > image and oopses if it reaches an unmapped page.
>
> That's not a bug. The same module can run any code in the kernel.
> The loader trusts ELF after the signature and blacklist checks.
> find_module_sections() runs after both.
> See Petr's patch in modules-next:
> https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a845=
52c@suse.com/
>
> pw-bot: cr
