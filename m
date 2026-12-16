Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407808;
	b=0UCHq2ztBT1VhEOzFr8xUmjobZZDn4BOcv0kx1xv+fEd8Z5/A6mUOOOq75moFuQ/1WpW
	 aV11ThYuSQUyBgmucB2EkutmmEJn8c0M5e11qW9noe99Qp17cxluVUH6LT17bJl9AwaD2
	 JGNRaIt479ahvHVW2ZFZBWTMESPBbVBfYptXbtyaPbysNrmts0xJ7bD99IdB68Ze3ZZgf
	 EW/TaPLeboT9zVuOcJA161Hk+jTVW0zZ58O23htKeRdJRXijSYiqYVm15eDH6oFiNGykn
	 F8NEoDQikOYTDAmxHmx2ySFx1B6RbGOnSJE3VlXmY1ehpTKMy2ivHew4VMolMfw4IFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
	b=m/Atm1GxkUKYqBHGhugI5vP1oUyZWmVs7QB4v3tQYoZZFUekyM1UV7yR7YDCpCk5aqJQ
	 RvMl2TbKyZ9oHMCpBOaRsoJ1rTrOzT6hYhmmcDtVDqNpYVC6kiCgR7fI4Y3e2QnrpHyDJ
	 6xo26w1ER9dGh8GExm3I+8UjvYHMPs6k+eyjudVz76oc/hFwxFcsV9isXYfum5WmQvdNB
	 Iy+T+1p153FzyninxCIvN9tlv5bdUO3sh9FQwZf3xHcEE7HHFEm2E1QrV4HngvHGCVgOC
	 lrM3B9S9ZcY0wohW12CzaEDwEF8Yg0i4pOAI0WPuHipIwiZWCIb1cV4P02YJnoby6AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPQacvzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E2F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPQacvzp
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f01f296937so12944475ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:56:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797407807; cv=none;
        d=google.com; s=arc-20260327;
        b=qa+WQCmenNbolT8hIpN8xzvQhCd1E4XVBIrOj/6GGfE7gj2XnSVALUhdb9WDOCw0FC
         blpnxF93g7IWN0i72SGL3fJaJ+m7WH6/5M9jeAJF24s0bu0TubH+tomszH5VNkapaDmm
         S5YzIONC8npkkPa/r1ChtsdCQQL7Lugqil3PqXuIaWRBFCSiKMxzZEAF0l8MVfdJTaSX
         KsZ6eCWI2eLX5Lp7yV/8lGi+Gz2Ze8E8Olz1t/oaWE4ZLeVEzQwQLmgBlMwVPpTK7UT2
         06enY1BDn18VrTGn3NibMZws0HTX5DzvbZb0j7Wve0QGGrY0Uiu15XkPUWGv/gsftxX6
         4MFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        fh=ENBlJLAvxD+tYmGofEOqGY1HNAt8XrC3r8q1Ydvrx4c=;
        b=RQz7tkJArLzAlRI7gRLQC9Akv/pJyGvJNfTMxJKtffmCvnhGGQgNP5a6HaS3NvH2eb
         l9Yg5mErKEljBJPAc4+VpUXje/8ZshUy5fk9HiLeJUc0PJFytqbbfiMPVb449HyUuewu
         +qgO19slOamjnnHGiCoLg+IKqelAyM7WqtsFCA48pY82ApTgbgBynEDWDEjK+wwz16fq
         vPPaNvUa1kNMLOF2+m2LZj2OVN1ZUUpsAFapEh8TUQs4Qyvy1LQY9BsH3sS4TRb0yoGC
         I1bKN/euRCFsWGP91OJa/HVsER+0YkrkhRecsK8YwKtUOHc30LUh1jn9ZYj0PjI+G8ZP
         z6Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407807; x=1798012607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        b=PPQacvzpY3RD3Po5myj5Cyqp7urhxkfLQ/EkjJA4TuSg3QwBHfqUz1DJeE56HRYjDn
         buNC7Y56uXU63gLBp5JR7oQ6xbYdX/QbtyI5HF4yDks/UaXAJLk/YFxTUB8bQ5+u42Yd
         fmOFOqIASAZfgiXOlqGhnt9A4BaVR/+jlqIatlkUenuIifT7hv28vGRlnhcXiN9BBwhh
         U68ShiQpgkgNVFqHOSzzUXxfde29vGNMEXD5I4Afk/vrK/ldsNpoMYPbon51SsSTcqb6
         zg7YOoUBq+WUaJhbEpv0/eJOp6BAMwNdkjn2SN6ViNjzY4GwZkvpkTHiyBa7siRfyYxZ
         uNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407807; x=1798012607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbGNVb8UFozWboDrqaV4rs+Sjs6Vwm3gDK8C/RKbSIg=;
        b=bQPiyF5MCsWlAnTzHlJDlrI1dQsfiEwoVFYfXDYVSNtWYfaQB0xmdR9faUpKvXAEv2
         h/vG/F5Nsc+d4oNzRr9ubJhWXWNC9Fd67MPRL04WDX7HWXHPn4Jstl2etM79nDk9P22T
         A5Aj2OECE/1PMBXwzi/I1VsjfZiURsFA2zdS+A0VkdgJpUMrS+L+G2XHPOaCQf/aL0mj
         MFfIZKzL+Ltch/Q8xrJfIx+FxPRQxFeREKcepeft/HUwytzM6OlKDwa7jQFnFV+loTg5
         MTwt2wTBHb3w/erOqS8v13lNxJmVup37k+jI/0IV2Btond+rJpOSMUUJb1b+cfseypTK
         bJjQ==
X-Forwarded-Encrypted: i=1; AL+hErHaUYHzDkLC6ZjPg8i2nem94FXcgSZ821oNFAwHjggAAUyPtJcQNqMgXR6z3LBNPbifJXUxEgCddUcaNC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uElwmLCKuhwj2kNcxNv17vYKeN6wD8dsFDtR76flhoKo5V81SiW
	zMxMiWzuKGERWiyvpudNyziv9g2Y8kvqu4mUy03Q7oVJHIhdNhEbdwJsi2Q+q23xBK4hvMc6m62
	YUOQoK71Y/M0Crd49sR33FhKDArRqdLE=
X-Gm-Gg: AZFdTZdyirrxIwIpyJLZigBVj2WoIJOwW85KCD1LxVpXVOcE8ecPc1uc6zBYnNMMH3R
	8HzU0TtNQ372djPFOd1KW5rXJynypWdDLf/DgVoCmpwTkeoRRax6pejImuSW84fBe6hG/Vns17m
	ejeDMEY5zEvaqTeJYGgVz3TOgThsYqeP2gcuyqs/wM4JGbGSiy81gUDtK9CAOIhqcguzbIpL+OE
	+9qAM265/gf5AemkfMeojdbVpazLCXUEPYwWiup0pvPtnseFdON5ctpI5zxE3olYwatK8UL9iTx
	o4dV8qkwFPnbNvRbxoWnUHbDGM6899k0HcYkWWlQSmRWzPT9NUjxJU7PxJsHGNUV8FndfT3XVtl
	J/y5zeYPtv1Fl0J0+CtWWUyou9CQE04SOSoxPpd3sFRcNO2grw0TKsWyZ7MZkifO+H2NUM/uy0Y
	O/F6fMqFeIae7yYg==
X-Received: by 2002:a17:903:94b:b0:2f5:2098:999c with SMTP id
 d9443c01a7336-2f520989a75mr14180185ad.10.1797407807028; Tue, 15 Dec 2026
 23:56:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215135626.83592-1-kartikpanesar@gmail.com>
 <20261215223110.GA2617130@bhelgaas> <CAFgmXy0r=dav7xM+EkrY9p28uUyEQ9V6bzXCU6qNf+u91J=EkA@mail.gmail.com>
In-Reply-To: <CAFgmXy0r=dav7xM+EkrY9p28uUyEQ9V6bzXCU6qNf+u91J=EkA@mail.gmail.com>
From: Kartik Panesar <kartikpanesar@gmail.com>
Date: Wed, 16 Dec 2026 13:26:35 +0530
X-Gm-Features: Aa3M54q1Ss3Smbm3AG3vZa4d3he6ZxCIZ6gfaHoyW0haI0_UVlBxGzKW_3EYMt0
Message-ID: <CAFgmXy2tC+nOKWS44zXrP9oYO+=sdvkdHVJ52FYMJsGPvLPjRg@mail.gmail.com>
Subject: Re: [PATCH] PCI: Fix unused variable warning in pci_class() with CONFIG_PCI_IOV=n
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Logan Odell <loganodell@google.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, it does. Sorry for the noise.

Thanks,
Kartik

On Wed, Dec 16, 2026 at 1:17=E2=80=AFPM Kartik Panesar <kartikpanesar@gmail=
.com> wrote:
>
> Yes, it does. Sorry for the noise.
>
> Thanks,
> Kartik
>
> On Wed, Dec 16, 2026 at 4:01=E2=80=AFAM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
>>
>> On Tue, Dec 15, 2026 at 07:26:26PM +0530, Kartik Panesar wrote:
>> > Commit <ae43799529c4> ("PCI/IOV: Read VF config values that need not
>> > match PF") added a 'rev' variable in function scope in pci_class(), bu=
t
>> > it is only used inside the CONFIG_PCI_IOV block. Witch CONFIG_PCI_IOV
>> > disabled, this triggers -Wunused-variable, which fails the build when
>> > CONFIG_WERROR=3Dy.
>> >
>> > Move the decleration into the block that uses it.
>> >
>> > Fixes: ae43799529c4 ("PCI/IOV: Read VF config values that need not mat=
ch PF")
>> > Signed-off-by: Kartik Panesar <kartikpanesar@gmail.com>
>>
>> I'm confused.  Doesn't ae43799529c4 already include the change you
>> propose?
>>
>> https://git.kernel.org/linus/ae43799529c4
>>
>> > ---
>> >  drivers/pci/probe.c | 3 ++-
>> >  1 file changed, 2 insertions(+), 1 deletion(-)
>> >
>> > diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
>> > index 833ce364f880..ee35d83bba6f 100644
>> > --- a/drivers/pci/probe.c
>> > +++ b/drivers/pci/probe.c
>> > @@ -1899,10 +1899,11 @@ int pci_cfg_space_size(struct pci_dev *dev)
>> >  static u32 pci_class(struct pci_dev *dev)
>> >  {
>> >       u32 class;
>> > -     u8 rev;
>> >
>> >  #ifdef CONFIG_PCI_IOV
>> >       if (dev->is_virtfn) {
>> > +             u8 rev;
>> > +
>> >               if (pci_read_config_byte(dev, PCI_REVISION_ID, &rev))
>> >                       rev =3D 0;
>> >               return (dev->physfn->class << 8) | rev;
>> > --
>> > 2.56.1
>> >
