Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036271;
	b=Z1X2t5IPoTc+T6VALVErrJCyFmipeYPr22KM08wUaP/eYjIq4TYWs2hbnD5ijXap/HFk
	 nmGI0tQSHdqfLrXRhqxWDCSaOO9scChF+agUOq0R8H4Lc8v+jPtOAeJKHUa/h0iC3z+B+
	 O58a+U3pmefcdPAJPNuhd0HgMWHsJagQSfphxmiQ6JUJVOmmGGNJqh40L7xLqUHhDhWOO
	 ZPvsLQhQ0DLHQwgOzskw3l2fSClqrxZF31/xs2iO8wi5k8LI0tulPAYDdvugBWigyHKj3
	 boL+/yzTgn9fkWJJlpHClvVUQRkPIXBgwLy/wUTn6FglaGY+lgP359xTKrOQDK8+1XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
	b=i7j565GbXI3Kldu6o7KiLLo6MEWTqq1Wgqu+Yq4WQSm/VmNevd9JsVGitew5UG7Xnsqo
	 rkfVMZmlt/EyCAzqJdivcFqdTpDjOg2pz4yclyz0MNuXUjKVTcdNMUueWZxm8Mpn7i2aW
	 cpKNSVVZg03xKDlmOarRI6N6wpa/mHFC3XIfxACjIrMPeMdCX65Ep6ytGgQNQuZ24FPww
	 COjyJkwxWcKlBoxW4jkkgRqH7N4p1TqcRUUUZTx4WjWD6Lfk7gcJnEptrype/muc7ffjp
	 sm7EPJd/J1w2I8w8RtB9u8lrMPCbyfsGfM7YTGIO+SrRkMBgSp4PVEbLgdlAhdkANhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fDWt7+A4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC96C606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC96C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fDWt7+A4
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so12430532a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:57:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036269; cv=none;
        d=google.com; s=arc-20260327;
        b=pt/0rpyDdIQt/MHhaurX2sf6EnldY670KTpgESnQLq5bMynb1WA3g+JHyjXEZDhxf3
         lkc2k5jMVUxN0mrFm7Jj4fDN2YJIje9ogdAPegSnYD/CcnFUfRdGHs0Ji9YfUAt3f0yz
         LxqiFND1HHiTBXDMOlKi3Z4kgDXyZh1hL+n6qv6w2kly+hIbkSlE9V04Z6yZaE81j71O
         iItvONdrtRiNfDhy/WbBpTbc4cMXQkA3HJIjKZBa6jDVbaBHm4aUI8yFjxoWhK8weWPp
         fyQKJz0YqlJNS/Z9GHAJHzIU75+FD+yLI8z4+bL6tZGUAyCuD+T6trhARIt/wd6JjyBW
         fTGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        fh=K7OB5Lcb4FGeESnvjRUgUZ0SsNUCpsYeiCBGYjjXi5E=;
        b=ereVIJGMNtqrK4yZWNHkpjFvDBE0W2Ryss0NCDpuE+l/r0VNuBIl2E/divgxeaoIgv
         kIMVTm92kz4lqpvVCUsXGFYsXMO/7bUlhweaL0vKYwo+zZ9UihpTFnIiCYts+hXKgsTk
         FQQCD8niug59iO187UVJFu7waIiIV2XLzWvUgB5W+tOYwQTXDMH9bz5d7b5fNlvFx6Zs
         3Eroj+0DN5kAQi3X5hf4oAbWwFmV97HmoHx6w8DOvTZuNFsNbKqyiXZ9eoo0NsJ46E0/
         PDUzpabAHP2sYlbKlpBdlYgm17lh6J7+SXvVOKGXRzFyCupUNmdAr9eb+tN0MIRPKfZH
         I/Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796036269; x=1796641069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        b=fDWt7+A43C9kfjLLPzI/SXwxsLTorAdUnJzYQ/b9QiWmCswZ+V2ywT0kc6zA0i6OLt
         xNJ4ZzkPROJV74qdwcHI/vOO8fQAj80NgYfgWBPHuTdHQigAy9Fggy7LYqHmsK6V4jdT
         0/6hroxN2H4g1SXSXlKwZ2PJhnkWLsRXepwi4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036269; x=1796641069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        b=ayh6SCKnGuqLNpmpuTZO4OPolW+u3rR5HDgp8GqXFfXihTM74qBhvo3wA3kMDaYGWs
         dBVsNFHu3JJnbzp1iyGqtMWzb8uJlSJj+IZpV5s0cBfI9yFosaiha64UzY8iBd1oU52Z
         tsxpRor2tHVngVulhAs4Sd8WGMQK1Kq8GvKfQI0YVls6lsmn+Yme2A+IR6FvSIz25lby
         NBq8SvwrBP6Z793RISnjH+6twVxVFqjB9uHbjX66rb80gvcuVcWJHoKKFtpJpzTVilE2
         b29HuIVJYo6NacKuHgB7+Cm2lZ5JteAGPqvBxs+kPgZxzonHfT5t1LhY2YVcK6eHEt+2
         FWJw==
X-Forwarded-Encrypted: i=1; AL+hErHViKO7wZBTpIAtu1gGNtN6roMr9c/xlQjP/XrcPkhe+bWQwlrnMp3NltJZGupJondOsnjgCG3ffsW4fD4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VPwac/QomL8iNRRkw9ncFxPTTOGHiIaANip/bfEUkdsWY32WR
	okuKjef568h0gLZk+s1fTsFC67XBuEb2f/IsWtGTfHoOLvbfGsNTxj20Wh3BF4qETATwxY0OW8R
	0zCi3CkgS7BXzhRKjQSY2yUoIRRs6D7ip6etUE79PiQ==
X-Gm-Gg: AZFdTZd0ZTQIWGYEgB684T0v8PeDrp4wVJwWJLnd6FdCOpHICWTAvAHxi3wpKNsaUAk
	Bqf6C28XQArIee6XJEbXuDo4TXLAjxNxDceaDRPFXV/b7OOgDfPsASr3RJEaZJHAEa53V2WOAUD
	auSNlD6waKpBdkRqfZMzq47MYcgmOHCSfy7igRY+JbUCs3F3tajMOWCQVLvSi/ILzMKVmpv8dSb
	iJJ/r7rEUfqhc8hmmIFPpb1hLXtR9cXN15eFuv1IZOdETsxd/i2Wn9+IfP2gZ7J5h8rM9v73WyD
	EGrrIX1MqN5TI+MPbFSrAobw+iVZMOOzNvJIbtExy7gx9/LtnAkm+GO/oQVQz2hvVDS3Aj3We1U
	ufhZkQD4vYqVe/NdJhuXOWCQ6dTWk1x4XnUV/FVllvvna/l4DheAKe5q+TLyRQj4eoX0VIA4ncT
	+hbzarY0e2sHxqoyZwcdt29bQzEIHkHcTANSVnkmmj7xii1z9yNzZLTF57
X-Received: by 2002:a05:6402:510f:b0:6bb:bf76:379f with SMTP id
 4fb4d7f45d1cf-6bbbf7638edmr4468003a12.31.1796036268975; Mon, 30 Nov 2026
 02:57:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130033422.2143435-1-piyus@iiitd.ac.in> <aw0qLO4QmE5Kg_ux@pengutronix.de>
In-Reply-To: <aw0qLO4QmE5Kg_ux@pengutronix.de>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 30 Nov 2026 16:27:37 +0530
X-Gm-Features: Aa3M54oo5u4WB14S8TRdnuhyYPAW5Uow98crkAdjDUAjDQ4qoAOjQMQoB4PPs3o
Message-ID: <CADq=QSxPyEMnXH-P0rxX0ftC5Th2VmzuwNh98_cgCe13M-PCcA@mail.gmail.com>
Subject: Re: [PATCH net v4 0/2] can: j1939: the NULL session skb, split in two
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Robin van der Gracht <robin@protonic.nl>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, linux-can@vger.kernel.org, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Oleksij,

Thanks for the review! Both patches are out; 1/2 first, as you asked:

The NULL-skb mitigation:
https://lore.kernel.org/all/20261130101232.2464732-1-piyus@iiitd.ac.in/
The DPO range check:
https://lore.kernel.org/all/20261130105233.2512536-1-piyus@iiitd.ac.in/

The range check no longer depends on the mitigation - it can be
applied before it, after it, or on its own. v4's 2/2 did not apply
without 1/2, and that came from a single hunk in
j1939_session_completed(): the message lookup there uses the window of
the peer's last DPO rather than offset 0, which is a separate bug from
the range check. We split it out, so it will follow as its own patch
once the mitigation lands.

The range check is also not the patch you saw in v4. The Sashiko AI
review <https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/>
found three real defects in it, and all three are fixed: it aborts
with J1939_XTP_ABORT_BAD_EDPO_OFFSET rather than
J1939_XTP_ABORT_FAULT, it deactivates the session instead of leaving
it on the active list with no timers once the ETP.DT frames that
follow the rejected DPO hit out_session_cancel, and it ignores a DPO
on a session already waiting for its abort. The details are in the
patch.

Thanks,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 1:17=E2=80=AFPM Oleksij Rempel <o.rempel@pengutroni=
x.de> wrote:
>
> Hi Piyus,
>
> On Mon, Nov 30, 2026 at 09:04:20AM +0530, Piyus Kedia wrote:
> > Posted as a series rather than as two independent patches because 2/2 d=
oes
> > not apply without 1/2 - sent separately, the second one fails to apply =
for
> > everyone and for the bots.  If you would rather have 1/2 alone first an=
d
> > 2/2 after it lands, say so and I will resend that way.
>
> Yes, please send 1/2 alone first.
>
> Please use "can" instead of "net" in the subject prefix, for example
> [PATCH can v5].
>
> When you resend 1/2, you can add my Acked-by.
>
> Regards,
> Oleksij
