Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035956;
	b=UID1rLHLHniDeuMAWN/KkRUC522dxcJQFCajdA2+z/LyD+GEgcFNC67rPLfCA9ToBX0L
	 QgJFs/7y5Q67wRXSrY52WaRdBMLgYN3X23yNQWRTBa1NjIGv7u+JnOrXX8ZlfhA1tSco4
	 nn/DIDeUSUdsAasNGL4gig/NxdBAG406nL/YsncjFfWOdPYu6g7toNrj2e4zpDQNcAp5o
	 5ktjfX/AqprF19Jb9zSV+aoDovvez0zH2CklFGXlMFLORWE7+ksV8zHVICRokq4IJEfie
	 LlGsKzz6dInLvgy5eEJgkDHzsv/RdTmPulSKgLwW4zAh+97eiRyecdLwxMLeuU9QFeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
	b=ElzPXcH8q4oWauigA7K73SWqVGnaVtjX8tTlGljVJ9mLFPtGY6+LYo1/NabY1C79VavX
	 6GzdE8ETrhM63hvqGNWaAXHV6XNbDUV3ZNo3uupFoPWQgLb0bRHQWzpbs0R324TLn6xQD
	 C84g6vPQhrzIyfQD/gRXFJvX9I604Q2ovF6lArpfUMxq/l3xxCu0+4biq8EaWrmUPXhGZ
	 SGOYs9SCdXEbiDD9RNoKlMJWdZN0nrcsQ98DAuvndUmrkbc7PA5vuyiapw0IKGuRRP4LT
	 Wa87rbTV+peGJgD8zF0RtxalQADVeTGgdW1EUnXFb1bb73KZSP8PiRqXzQqbLyEqZQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RBjNSxDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AF4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RBjNSxDv
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1d18fbb98so13468425ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:25:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035955; cv=none;
        d=google.com; s=arc-20260327;
        b=JQOg8ofxJj8yUSAyhbVs2GZ2w1G8sgIzDKyUdgC32+yti8kxKklfBnSP2Fb7qo7jxz
         DygSqi2aMAxISykXm0JXNOzopNfHtz/BC3cHwVCkroxDAQH61iGqmhkKy1aqoOWQtEJd
         eDaUm90vuzWnt1u9PeWgkfA+On+GgbXc5hUfWsKBDM2Z8atORWnPRSyecZ0T1ECa6mZA
         oB18hwv/xwhe3UyWqBsXf+Ihyye8ET04perGSVYGjEX7Rjk5BGymNUTIfLC95IzGrGgF
         G/DV/AXhv+t3zBgE4XCdt2Bsx4uVDk924CRh54Lt8ECwdZNUy0MOdEoz0gTzQMyleMXR
         NOkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        fh=ouRAzvl9EuYMGwNBZ0AIED2qgAHZ6t+nbtgBURv9J9M=;
        b=GAMm5GsMk9QiT9wh/eOICFWREFa2GbjbYakhIa9NgIsjpraN7GMPxNtzg9hAL241A0
         XWFWjeWYHBK8j2DvMDA3dqjMFaqh97ZgLewnvtIsHU5D/hrMJAVWkVgC9iCXOuv+3bKG
         DBOOs/3Xttjn4fcJolA1H9N0cElWRpHy8QqwRvY/k0RO2SsHzuhLIotPgc/mdxn9vmaT
         AZAsOpyswEnsILr07ypB9OfYnkn+8xy0dLIaKhc6uytDqr2TEHWNmKhYjHrmXTAfdeGM
         jn0qhCF/6acyIe2xATC3LKOcLxfiBPGDuHkNmDZMqAcVBcvLuqp6oMbwXPZycKEmiiAH
         IQYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798035955; x=1798640755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=RBjNSxDvgygaSExuMab8SyHlVTqNy+gmjO6z/ite5OKT1+4+GKTDFOOgPH12wkFRIl
         UtVEPbkVSBGVKoohl/53dip+XD0R8ePE16WYMVRp7w6FQACagw4XhcM2jNnm0OKh7xxS
         EjcTaWHf8uluVa72ezDZ1MD0pDF4I7bnCR4ds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035955; x=1798640755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=PaVNwPEz4ddVOxEVaEJcdnqzSwHWlr9AagesJdseW9Fm4EYht18YQA4sA9DKtBDqp2
         qtx1brNkGpcs7WZFml+3xO05OG8ra3IHsR2pm+x4kYn04u5KJgSB5aOnlpYcafmRRFEd
         CDAFV6tCkx5KvuT6XvL3/pgK0Pp5At01cuOvC1BlaOb3YGIVN0CilTMCAELKOJPKmf3t
         ObLX9Kfsyi0cIFxxN3aV6AKN5Z9zOjD6K1qxJxeM0IRIGU7SJo0+1uZG5vcXuAWJbAiJ
         2dC11jXRfIx/2G4R3yzdTBC3JJldTe26NazbO57UcOlJ6H2NYnIxKGb7FWztHwPJ6d7B
         3oKQ==
X-Forwarded-Encrypted: i=1; AL+hErGQUzyazk0vhkDHOfusJRuC05fPr/veL7nAtn28vEUatvFgub1C5lyk5FCGSyWejZdUI3cNOHoF3XqQDsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE7Xanvt7+jeGQFUnFsV4wr76HE2ejyo7uDzhfzct2uKuOsKmt
	0Ad4sEARnIu8Z12lyAS8rKv8gxl1gUqcm+Fkm26+SgCfODMM6wN8zLOBguGKwnaSWYF2hiS+Dtr
	NmxBr1twR3ceuJpT8cl7hcnjth38uhhBMfK7h3WSY
X-Gm-Gg: AZFdTZcRL3svPZ7td1yZgsoJ/CHkvb5WoEv+LowXV/CUR+jWgUh4av6f0fNWe4WtVyI
	RePr/IJDcUp+LjaSq+C7MyQxDzGroQYyhxDLDlbcavE5CF5Ptx9lJyLAWOzfQt9kXgOK5MYJ8a2
	jyyeNx+M84JIOoky1pe3/vZeBXBNuWu7eHpbb32SlNyeCdy0hbDgXT2LenuzFS3LBvW9YVYknAb
	qRVpmKbwI79QFx656TpawlamyZs2TcidAE2eQiPX16RBYEbEX0lJ0MwYTSeH65FkReAtIooyy1K
	ZuDriVsVxvXBw9qQfnetc24tzSDSquwni0+QNnLsGs+GKXZJFy2VzhSVnrDviKjZnoYySEKpOFz
	yZx5W6ripBMD4PYI51+NJS1IvoXKCysDeTjWlaJVl3UIXUjm5kU69GxSZ4Ytnc0/J9v+hAehQaA
	KIXABW9e2PE5eF
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id
 d9443c01a7336-2f77210e1afmr48322955ad.20.1798035954693; Wed, 23 Dec 2026
 06:25:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018023438.3902617-1-mhun512@gmail.com> <CAMMMRMcBT1TgmOYyYO8dJsLsdzqBiyUU4=S7XzE2zhYh_hpP_A@mail.gmail.com>
 <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
In-Reply-To: <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Wed, 23 Dec 2026 15:25:43 +0100
X-Gm-Features: Aa3M54po3MjoyxYJyRiCtApyLA13AFiSQaNEiqAgukDV8Sn0VYybZPouS2D2sr0
Message-ID: <CAMMMRMfHBcXfgaZUsJTtjgqwiLch7C=W8RqV0QgA6MpvtoKUAg@mail.gmail.com>
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Stop altmode work
 during partner removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Guenter Roeck <groeck@chromium.org>, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 10:33=E2=80=AFAM Andrei Kuchynski
<akuchynski@chromium.org> wrote:
>
> On Tue, Oct 20, 2026 at 10:21=E2=80=AFAM Andrei Kuchynski
> <akuchynski@chromium.org> wrote:
> >
> > On Sun, Oct 18, 2026 at 4:34=E2=80=AFAM Myeonghun Pak <mhun512@gmail.co=
m> wrote:
> > >
> > > DisplayPort and Thunderbolt port altmodes queue work to deliver VDM
> > > responses to partner drivers. Partner altmode unregistration does not
> > > drain this work, so it can run while the partner driver is being remo=
ved
> > > and access released driver data.
> > >
> > > Look up the corresponding port altmode with typec_altmode_get_partner=
()
> > > and disable its work before unregistering the partner altmode. Keep t=
he
> > > work disabled while the partner driver is removed, then clear pending
> > > response and DP status state before re-enabling it for a new connecti=
on.
> > > Use the same cleanup when list-node allocation fails after registerin=
g
> > > an altmode.
> > >
> > > This issue was identified as part of our ongoing research while
> > > reviewing kernel code.
> > >
> > > Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport sup=
port")
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: LLM
> > > Co-developed-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> >
> > Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
> > ---
> > > +void cros_typec_enable_altmode(const struct typec_altmode *alt, bool=
 enable)
> > > +{
> > > +       struct cros_typec_altmode_data *adata =3D dev_get_drvdata(&al=
t->dev);
> > > +       struct cros_typec_dp_data *dp_data;
> > > +
> > > +       /* An altmode without its optional implementation has no work=
. */
> > > +       if (!adata)
> > > +               return;
> > > +
> > > +       if (!enable) {
> > > +               disable_work_sync(&adata->work);
> > > +               return;
> > > +       }
> > > +
> > > +       mutex_lock(&adata->lock);
> >
> > That won't be necessary, as there is no activity at the moment.
>
> Hi Myeonghun,
>
> Could you please send V4 without `mutex_lock`?

Hi Tzung-Bi,

What if we apply this patch and remove `mutex_lock` as part of
a subsequent fix?

Thanks,
Andrei
