Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326789;
	b=tHFmBE15rNjH14u2q0gFcEJwL9c0GP7IJiMmvPQEqXqVP7W5/4RbB6beYDOAg43QgkV9
	 wYQAjvf9jkLxxIkocQqYWTJxAuFkJOpuIn5Bk3Sp6WkGW+C2Gx1Q3N3LbwoReyuUwgn03
	 S5Ie3zvGtWjcSvqz1VZwOH5H0u0I0ENDXb5kLNwadSKOgLr5edNBppkCYP3FopTIXSf+I
	 UHaPtIcBHs5nsZFHXP1PQcAp+rt0d0QnSBdA3PxgzV3Yx5iveNal9VtVlwMdCGdrlRXTP
	 6z57KOsz2WOHnKsdU/b54FbywdwoYiGhUp+Xx5Qjse5c+fnVhm0Ka9Dwlol+/ZIyV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
	b=Z5IhQjGu+ppW8Lqia0Xv+99NND2Mzcikwe9q1xe7Dt2UF9KdMeS5O+7shv68xyTPjCx1
	 fXV+BRUf5LXcGUDgeArJn8UAY8sX9C0w/JsGKisp1JalEnAV9qbJG+6vu0fSP3HeSCmm8
	 4FHkF3Qu8JmCEH8tEwbVI4PXdci++OuwXhvEP3r9jka+LOrmfpcsEFol0gwqs/wuEqPHL
	 kIp9b8cTylVpohotSuWGD24V0NWeFb6ngecsrOqbRLFm+z5r20ZvcUoOCcpJsylOvOd3V
	 m2+LW9QDJe5/gOF3NpYgXWdIZA4QGa/nOElEXay3+ZVxoXsu4ake+leyuq2ldRlqYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u3i/PCX2";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96C5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3i/PCX2
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso7853277eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326788; x=1798931588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
        b=u3i/PCX29hRqKEaPiW6XXiYwTDc0eG4I/8zOC1qlWZDYv6oLxMQr3Q5l16gs13Ah5t
         DkhW3nF9vMidTOZm/yoEUgWIjzprneEKNmJm6nYmzf7CbefXL3vgyL94ffmjhGJbmHLR
         CA6Ma9bEuEvrtH8aink72VYVosfA4QkucDMOjzOx647GyVxYiSkLgOwvsSrOhHcr4242
         AawvGvR+riTNGiKy6B68V1rjjU8txRBlq9FVIzpSZ6iNnv0cXjAKNJLkIGgYkhRuCi0n
         5qh5F8/hmT7s6CVosUYTEY1MDGnJsGrvxRhkf7ik4dk8nmaJQZ50IMAGuPynqBSlOOJ4
         bWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326788; x=1798931588;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
        b=m3Mrn+L5J69loqckP6bAel5ju3LQWq2GU6SPhSlzMSh5Jc3VzESvkWGUw+rE/gaSko
         1XPo5rDl0bGT9DmGznPC5kQOSnp12zdJkY8ZX4RfxNOZrSLFb8p3Rb84Nj7ZBeWB4y1a
         PumRMkoPu6FljizHhGuMzYAx6rEtH4nw7rQDJM1Ix+QdsChIV1IJGUUNJvhHSM1YdF7K
         8reTIzdgASCxlT+vNtNRaoprPp9G2CKm6lfqSf6oOpEiSUt0zMRemJnw46TpT80qlhhg
         C9HG2NkLuMsFvYeyZvKVyogO4A4LT31Fje1MIVLY6sRJlnES4JVU79n58/lXBoaHDZAY
         gLAw==
X-Forwarded-Encrypted: i=1; AL+hErGta3wSRjjZ96L9drdUswomvsQhPaivOi/21peWPuV9AAH8xeGXm11jSf9sKGfS/4kfj1FUNVcWcUuYbFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVi8fGCIsNUlrEI3FkdVsvw/ZMYz/UrD0d3SKa6RLwG9Jzdbwl
	pkqY9a4p0n8pwXsMS6C9MWXdHsDa1jbl8YzYlulZWC2IygKanXxEWD9d
X-Gm-Gg: AZFdTZc4ENsDR1tYI3aZx0liyqtb27BoV5M+z2gGmpTAQy5czqQyIi0Bd73flic+xuX
	ghXMiJwjJsPhqTrc3mHILXO1ocRUVI+RmgUr3DiGpAM3DwazX1dk5E66rVFRcjXqUT3huzGclSV
	2zy8F87Q3hc2lxmbWqcEq+dOAsuQqClaqolCUc3LuMn5nQZe11rOnCwkXVxj/a7yVUFZMwJEBJg
	zCNyksgDDkvB05ihTpiVEx8m3ZVJJCnKlQK1f5vU/dp9tkMC9E2huS+ICPeVj74CSzinWh1ep+c
	k7toIHlqQzC0x5M/xD8riO/waslxqttwRClDHal5ccCn5UUQFWC4/sJlcnOr41g3ZwI/uuF5tSM
	IIx4Za9wuPNYue633l41ioMPK7zO3Jcp7Sbw8hNkf1RKjaRaVdKMjJTd8hWmtF7Q/cZDS0sQrVG
	V4dbojasmvs4owevRESUdIO3XHyUyrDEhlZL0Fv3U3EOlfao+5yvmVnmqbJTTeZuO2zZiHC3hiv
	VDcJq9nN/9XIO/MCDysKCGny8S/sdbZ9smDj3/ubb1EIELMO+BGbMKep3Z+Yt/mFXJ25Uf+fTVk
	9y39/C/PNbC93SdiQeoWW1/3itg325AvaXHCmt6fnDIjAmhqPKtVFKLyNT43/F3VuM/1b+O7dll
	LAREGdgWJt/SepUH4JDqtSX0X9+shPRKYjRYQc4Z6Qyt0o1v92sooVVSWLnBOtK1ViNyQN31AHb
	LPqHkFfurLvQOoU3FvHN2TPs8+vFceuKeQLe49NbzfcG8z6GbuEeRSXrp3QV/Io4YsBvL3UxEqm
	RsI7sXBFAIfof6aLoxLBC4vCQGaLzruIGcBTd7wGkg=
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr25501147eec.14.1798326787753;
        Sat, 26 Dec 2026 15:13:07 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm37063651eec.23.2026.12.26.15.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:13:07 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 20:13:04 -0300
Subject: Re: [PATCH v3 0/4] input: force feedback for trigger rumble motors
Message-ID: <20261226-ff-trigger-rumble-xpad-0@gmail.com>
In-Reply-To: <20260731054159.1982164-1-guillaume.casal.42@gmail.com>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Guillaume,

Thanks for this series! I help maintain xone, an out-of-tree driver for
Xbox controllers, and our users have been asking for this too.

I tested v3 on top of 7.4-rc7 with an Xbox Series X|S controller
(045e:0b12) on USB, in a VM with KASAN and lockdep enabled. No in-tree
driver uses the new effect yet, so I added it to xpad. The patch follows
as a reply. Feel free to add it to your series if you like.

These are the motor values xpad sent, captured with usbmon (0-127):

                                    triggers      main motors
  left trigger only                 L=127 R=0     L=0   R=0
  right trigger only                L=0   R=127   L=0   R=0
  both triggers at 50%              L=64  R=64    L=0   R=0
  FF_RUMBLE, rest of union is 0xaa  L=0   R=0     L=127 R=127
  FF_RUMBLE, left trigger joins     L=127 R=0     L=78  R=78
    ... after FF_RUMBLE has ended   L=127 R=0     L=0   R=0

I also held the controller: only the requested trigger vibrated, on the
correct side. The motors were set back to 0 when the effects ended, and
when the device was closed while an effect was playing. KASAN and lockdep
didn't report anything.

It also worked with a small change to SDL's evdev backend, using
SDL_RumbleGamepadTriggers(), and with a modified xone. I'd send the SDL
change once the API is in the kernel.

For patches 1 and 2:

Tested-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>

Dmitry, is there anything missing for this API to be accepted?

Thanks,
Gabriel
