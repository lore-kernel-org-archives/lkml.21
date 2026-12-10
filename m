Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935963;
	b=O8SpquW1N13yyQ8VStWvHEiSt7VPyD7VXal1Jc3ztE9cxe2YjYYxadCY1lqjx+s6wiNg
	 xovGsjMBCi/7gNnfqStBcDbaKwuv+y3gxSHy6rXlCFlN8JmBKOm6Akcqi2uue1R5uGsho
	 i8IeCToYw7Ya5ZlN9eNZJRWSOYkFQD8emyPdRowf/AlUHI2pTQEopMk65O+KhYs1roweZ
	 Ajf83OoznPV7v653CZfqsoyKeeWCYlnQfDwud77kBdFprh3/HJQOcsNVakpR9yOtt1Dsq
	 MRE5pR9qLhRxXUdkevar/2tuCUQ2Asn8TPWcPfKcXb+cT21MqYX8XAJyRC37tETAP9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3f4pOjrBBlIPsDckJWaP7d/cCDY7M2AdIHxnmVntsnc=;
	b=Mywjcgjx+3nKUzYPr6zyS3gYu0UBtbqfflmxdq/ScR6cfWkAEB4qNOXzhHSdbShCNxEl
	 1oGvqOlJoAsIrwxwVR9E4FnDk8az71Pm04QVbbtX67FxPd54yolxi9MIcgUCV5XHl9mHo
	 skVTa7EqOmUDx/iC2/dCwwP39/XNtRUYwVCNOCKPKuZ/EHbeuo6J7OYYo49rZMwPP0kJ/
	 OT1RMa6WVSKl2NisauT8/mZpeBWoXOFbIiPAtp/aHE7Znek6mdJK3VE0z0I2BuqFa2bHo
	 d1gP9h83zufK4URo/RxIZwOaRklHzLkhM33Pyv8pHOxOpkB4hKoWrunxIQMEMqeOboQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVsHY312;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C6A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVsHY312
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so2553067b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:52:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796935962; cv=none;
        d=google.com; s=arc-20260327;
        b=L4qVMMHlzIQudoKHU8mC3ZsUp6yMbdOlYA2Lj6VkxJra7V2XR2m7KyajdTxtoDTZB6
         g+nYREXQAiN+o/5it0bmwh+C1ZNb/zrPVcEQwPCg6TQSCdX8F05yeLE+hjwY51OKFgLc
         pxELd/H+cAvqsjzbp2TeZ8mE1ZAK+JRqAWdqGUQc/ufK/qLhrE7fTNT9FAdKR1AS6mpb
         5IjlepNtr0YWv3vZmBkFWQY+GFrB9Aj+r+9vvz1L+awHCuxm40JECPFkpfS3GT+/dxfs
         4mF45++zO8iRLpPzGmUCXhe2HpBFts8PNAoma+C7qNjKEs4ninwGy8gxuBoUdyTaYEBJ
         PdpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3f4pOjrBBlIPsDckJWaP7d/cCDY7M2AdIHxnmVntsnc=;
        fh=m0PrX71uewzgWjjAK3ujrd4mHI0vLHp5AKa9Kb0hSX8=;
        b=bPEEUW2A09FF4ruF3HmwHgt99CMv7ZjXUjsEP38uB+6cmw6sqNWW5pkTv7m8smGpMI
         qHSYWmLftNU5FhwcTDK+HztzeT6ZPtU1U2mS8+fmEa3HP3BTUT3zVm0XX8ceMUITHMNy
         S87uAKM/CEynxmxvoySmOUI5t7kt9JV1bi8FrTjffa/KL3xPGYSl06/fcHZ3j/5xnT0q
         NkAz+XGHln81WcFGt/5LG3gdmfClmz7ge57gbyLXvX3MANxlxcRUvmR6EK3xiZqG8Ic0
         B3L54+Z5e/DyizxXMQs1Q5ou5Y7lE+nWLYpuiJu6WkDMwKAyEQHgVps9jN8YWU6WaCGV
         OMQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935962; x=1797540762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3f4pOjrBBlIPsDckJWaP7d/cCDY7M2AdIHxnmVntsnc=;
        b=WVsHY312dsAZLtFcHmgZmsDmFcSzopVuV2/WmMA1SD9S8KuRSnjIwQcrQfkMuiJsoy
         3ReXuwbWtDkzK9Hr6OdzpvEliujDtYcQxegkQou67JuJI+5/TpdV+p7sGwqmi2vQsfgN
         CseJkAZ/LTeW2mNqO8pW36ZMTIt6jMG6idqwxNnGXASOmeCrdgdW4gPglooxsW6x8Bdq
         2/KZdesE5qncPGA/HNEOrFnYamTmo7ybi9PMHGlgjJVotr8t4I3/Mi/DdNHG0UrxukZy
         laOo9NogKlLJKSk52JaS4IGH5Ywvk3kk2NNWNcTW1PCYgX+6zfCXDEntoXC/h/Y+nSvY
         1Emw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935962; x=1797540762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3f4pOjrBBlIPsDckJWaP7d/cCDY7M2AdIHxnmVntsnc=;
        b=ycMdUZcswTuIBzQW1qcxqTakJYrRJJ7Vywp8Xyg5DsyCn3ZHwBG2/nT6gLXstkJXiy
         ujeiVtOkUXrnyFWUq2DmM/L/czYku9RAC9HXLbhwjlodQz5RDfzgUsE6skb3NtNibNYB
         T8jnRdlOiiHQ5sCLyAPLtnO2uDADF1ya4iUjhUfebCdINjAAxYvwXu6uCnIrKQqP0Aw9
         pnK7W6S2UlbtLMnPWv/XsTt8KIIS6FjbUV+ZIMXprMf1xFG54R0rTpdY70HAjuM7b0XK
         8xPuxexNmlPiDuxFH048uqAFQ0UFECDd3+iUx8burskGS+EcVx2/0DqRVTs286qc1KBr
         16eA==
X-Forwarded-Encrypted: i=1; AL+hErFk6N/hpHyKft42UvTFI9ZZdgpn22Zc0FmMvBmz/xYPvPHH7Hefdj8LlMltuJ1oj1GAVrhE3YthoYS+0xw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vHQqa9W+Z5/df9EScXo9E/8vTvpNFXTd+/UoBXK3K1NLTslWO
	pSTfYdkw0zogaOQjRRtBCkFm+ZFMc+WlgCTl+QTYXAb5yFKP+I32LttiiTQ2/pwz4eVWa/aZw7z
	FdV+GIPrKl0KxHh48g/585Zc+avXWByYz+h/2
X-Gm-Gg: AZFdTZdUrq21TdzxT+KWfTwWep1nMt0MMHBnBSAKqX94dbGv07D+igt4xfji3p8B1UU
	KAvPi0nS7+kOageyc+OTBdS8CCPBGwll/vmu7cZwJ0cEf3QelGT8d5C81NyLh1fU4B5Ix5N3MIv
	so4IwDkoBaO1w/g1fgEal0ysTYgeLi5XdvmfFS/G2TwLAN9Blp1dzVHUs9wecIi96RSPPYBLA/T
	K746CtKzC0diNFRPILJNPINel/UD4lyPb7wTycKU33UwjBOW3OAqaI25Simb1bTVE4BhBCjUS+3
	XoCYnXSc37BzGP7Z/5FTJgGL0XPj0jyP1cp8JglRV74kmuJTYZAi5ylLpryIYGpUaMTg2ciL4l1
	69msejjHdZSS+jSMEsA7JjwcSycqK+i7aJZFzYH/NDf3JEm2w/g09SHbln88GS007jkKEIHGRTO
	HGF49QG6RipwokutUqY6c4lcVagPplrdOTyackCh7Ay/mUHjvp0f7vt+lEqmY=
X-Received: by 2002:a05:690c:f03:b0:8b5:f6bc:d6f4 with SMTP id
 00721157ae682-8b75eacfc48mr1415627b3.56.1796935961951; Thu, 10 Dec 2026
 12:52:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
 <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
In-Reply-To: <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 15:52:29 -0500
X-Gm-Features: Aa3M54pBo8k1D7mZNrCNU-hXd4FQvAXf_oKtnRmZF-gyhbqsZ_GY2JJ4fHsiCIc
Message-ID: <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
To: Andrea Mastellone <artu72@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrea,

On Thu, Dec 10, 2026 at 3:31=E2=80=AFPM Andrea Mastellone <artu72@gmail.com=
> wrote:
>
> Hi Kyle,
>
> Thanks, and sorry: I missed your series because of the different title.
> Since Luiz suggested a per-peer MGMT setting and your series covers
> connection creation as well, please consider my RFC (v1 and v2)
> withdrawn in favour of yours. One proposal is better than two.
>
> A few data points that may help your series:
>
> - Android's hearing aid profile sets a CE length when it connects to an
>   ASHA device: min =3D max =3D 0x000c (7.5 ms) for a 20 ms interval, and
>   min 0x0006 for 10 ms (MIN_CE_LEN_20MS_CI / MAX_CE_LEN_20MS_CI in
>   system/bta/hearing_aid/hearing_aid.cc).
>
> - What I measured on an Intel AX210 with a Nucleus 7 + Nucleus 8 pair,
>   both links at 20 ms: with CE length 0 one side often ran at about 25
>   packets/s instead of 50. Re-sending the same update with a CE length
>   of 3.75 ms placed the two links apart, and both ran at 50/s. When the
>   CE length only came with a second update after BlueZ's, the gap
>   between the two cost 10-30 packets at every stream start; with the CE
>   length already in the first update, that transient went away.
>
> - A case your series might want to consider: today the right processor
>   reconnected while a stream was running. Its new link got CE 3.75 ms,
>   but the controller placed it on top of the left link, which had been
>   running at 20 ms with the same CE length. The left side dropped to
>   about 27 packets/s until its parameters were sent again, which moved
>   it (a userspace watchdog did that after 3 s). So hints on the joining
>   link alone may not be enough. Re-issuing the update for the existing
>   link of the set may also be needed, unless that should stay in
>   userspace.

I'm trying to grasp what setting the CE Length means, but without the
controller scheduler's picture, I think this will be a trial and error
to figure out what works best with one set of devices. Then, someone
changes either the controller or the device and we are back to square
one, so we probably need to find some way to measure what would be the
optiomal CE_Length given the link conditions.

> I'd be glad to test v5 with the N7 + N8 pair on the AX210 (Fedora,
> 7.3.8): per-side packet rate with and without hints, the stream-start
> transient, and a link rejoining a running stream. Is there a btmgmt
> command or another tool to set the hints with v5? If not, I'll write a
> small MGMT client for the test.
>
> Thanks,
>
> Andrea
>
> On Thu, 2026-12-10 at 19:28 +0000, cochcoder wrote:
> > Hi Andrea,
> >
> > I'm already working on the same CE-length issue and have a related
> > kernel series:
> > https://lore.kernel.org/linux-bluetooth/20261210190935.259218-1-cochcod=
er@proton.me/
> > I've CC'd you on v5.
> >
> > On my earlier version, Luiz suggested treating CE length as a
> > connection
> > parameter configured through MGMT rather than an L2CAP socket option.
> > So
> > I've implemented a per-peer MGMT command, keeping the existing Load
> > Connection Parameters wire format unchanged. Although I'm not sure
> > whether adapter-wide defaults should also exist.
> > https://lore.kernel.org/linux-bluetooth/CABBYNZKVKddYsJMgwE6sXXjFw3fwT1=
FA0Z0wZLBTwiEgk_QL5g@mail.gmail.com/
> >
> > For your second question, my current series supplies the hints during
> > both
> > legacy and extended connection creation, as well as the three
> > existing-link
> > update paths you cover. v5 of the patch also waits for the matching
> > update
> > completion and preserves the hints across connection parameter
> > cleanup.
> >
> > For the BlueZ side, the new MGMT command still needs userspace
> > integration.
> > I made a earlier BlueZ patch that uses the old socket interface and
> > needs
> > adapting to this new method.
> > https://github.com/bluez/bluez/pull/2964
> >
> > I'd be more than happy if you'd be willing to review/test my patches
> > or
> > even combining the two together.
> >
> > Thanks,
> > Kyle
> >
> >
> >
> > On Thursday, December 10th, 2026 at 6:11 AM, Andrea Mastellone via B4
> > Relay <devnull+artu72.gmail.com@kernel.org> wrote:
> >
> > > From: Andrea Mastellone <artu72@gmail.com>
> > >
> > > The host always sends Minimum_CE_Length and Maximum_CE_Length 0
> > > when it
> > > sets LE connection parameters on an existing connection: in
> > > hci_le_conn_update_sync() (parameters set through mgmt, e.g. by
> > > bluetoothd), in le_conn_update_sync() (L2CAP Connection Parameter
> > > Update
> > > Requests from the peripheral) and in the reply to an LE Remote
> > > Connection
> > > Parameter Request (the Link Layer procedure).
> > >
> > > With several connections at the same interval, a CE length of 0 can
> > > let
> > > the controller place their connection events on top of each other,
> > > and
> > > then it serves each link only every other event. This happens with
> > > an
> > > Intel AX210 streaming ASHA to the two devices of a binaural hearing
> > > aid
> > > set (Cochlear Nucleus 7 and Nucleus 8): both links run at 20 ms
> > > with one
> > > audio packet per event, and after the update with CE length 0 one
> > > side
> > > gets about 25 packets per second instead of 50, so its audio breaks
> > > up.
> > > Sending the same update with a CE length of 3.75 ms (0x0006),
> > > enough for
> > > one packet exchange, makes the controller keep the events apart,
> > > and
> > > both sides run at 50 packets per second. Android's hearing aid
> > > profile
> > > sets a CE length too: 7.5 ms (0x000c) as both minimum and maximum
> > > for a
> > > 20 ms interval.
> > >
> > > Doing this from user space means sending a second update over a raw
> > > HCI
> > > socket after the one from bluetoothd. Between the two, at every
> > > stream
> > > start, one side ran at half rate with about 200 ms of TX latency
> > > and
> > > lost 10 to 30 packets.
> > >
> > > Add le_conn_min_ce_len and le_conn_max_ce_len to the default system
> > > configuration (types 0x0025 and 0x0026, in units of 0.625 ms,
> > > default 0,
> > > which keeps the current behaviour) and use them in these three
> > > places.
> > > The two values are set separately, so read each once and never send
> > > a
> > > maximum below the minimum.
> > >
> > > Signed-off-by: Andrea Mastellone <artu72@gmail.com>
> > > ---
> > > This is an RFC because I am not sure about the interface. The
> > > problem
> > > and the measurements are in the commit message; the btmon captures
> > > and
> > > the user space workaround are at
> > > https://github.com/artu72/asha-binaural-linux
> > >
> > > Questions:
> > >
> > > 1. Is the default system configuration the right place? It applies
> > > to
> > >    every LE connection of the adapter, while only some links need
> > > it
> > >    (here the two links of an ASHA set). A per-device value would
> > > need
> > >    new fields in Load Connection Parameters. The CE length is only
> > > a
> > >    hint for the controller, so a global default looked acceptable,
> > > and
> > >    the default of 0 keeps the current behaviour.
> > >
> > > 2. Should the same values also be used when the connection is
> > > created
> > >    (hci_le_create_conn_sync(), set_ext_conn_params())? This version
> > >    covers the three places where the host sets parameters on an
> > >    existing connection.
> > >
> > > 3. The new types also need to be documented in doc/mgmt-api.txt,
> > > and
> > >    bluetoothd needs main.conf options to set them. I can send the
> > > BlueZ
> > >    side if the kernel side is acceptable.
> > >
> > > Testing: the same change as a module parameter (one value used as
> > > minimum and maximum, in hci_le_conn_update_sync() and
> > > le_conn_update_sync()) has been running on 7.3.7 and 7.3.8 with an
> > > AX210 and a Nucleus 7 + Nucleus 8 pair since 6 December. After each
> > > stream start there is a single update that already has CE length
> > > 3.75 ms, and both links run at 50 packets per second. This version
> > > is
> > > compile-tested (W=3D1) on bluetooth-next. The Link Layer reply path
> > > is
> > > not exercised by these devices: they use L2CAP Connection Parameter
> > > Update Requests.
> > > ---
> > > Changes in v2:
> > > - Split the value into a minimum (0x0025) and a maximum (0x0026),
> > > like
> > >   the other min/max pairs in the default system configuration.
> > > - Read each value once (READ_ONCE/WRITE_ONCE) and never send a
> > > maximum
> > >   below the minimum.
> > > - Also use the values in the reply to LE Remote Connection
> > > Parameter
> > >   Request, and fix the commit message, which attributed peripheral
> > >   requests in general to le_conn_update_sync().
> > > - Mention Android's CE length for hearing aids (7.5 ms at 20 ms).
> > > - Link to v1:
> > > https://lore.kernel.org/r/20261208-le-conn-ce-len-v1-1-33e3cf037ced@g=
mail.com
> > > ---
> > >  include/net/bluetooth/hci_core.h |  4 ++++
> > >  net/bluetooth/hci_conn.c         | 17 +++++++++++++++--
> > >  net/bluetooth/hci_core.c         |  2 ++
> > >  net/bluetooth/hci_event.c        |  3 +--
> > >  net/bluetooth/hci_sync.c         |  3 +--
> > >  net/bluetooth/mgmt_config.c      | 14 ++++++++++++++
> > >  6 files changed, 37 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/include/net/bluetooth/hci_core.h
> > > b/include/net/bluetooth/hci_core.h
> > > index a5a759e8f257..e1e4309d5e64 100644
> > > --- a/include/net/bluetooth/hci_core.h
> > > +++ b/include/net/bluetooth/hci_core.h
> > > @@ -417,6 +417,8 @@ struct hci_dev {
> > >     __u16           le_conn_max_interval;
> > >     __u16           le_conn_latency;
> > >     __u16           le_supv_timeout;
> > > +   __u16           le_conn_min_ce_len;
> > > +   __u16           le_conn_max_ce_len;
> > >     __u16           le_min_rate_interval;
> > >     __u16           le_def_tx_len;
> > >     __u16           le_def_tx_time;
> > > @@ -2682,6 +2684,8 @@ void mgmt_conn_subrate_notify(struct hci_dev
> > > *hdev, struct hci_conn *conn,
> > >                           u8 status);
> > >
> > >  int hci_abort_conn(struct hci_conn *conn, u8 reason);
> > > +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> > > +                   __le16 *max_ce_len);
> > >  void hci_le_conn_update(struct hci_conn *conn, u16 min, u16 max,
> > > u16 latency,
> > >                   u16 to_multiplier);
> > >
> > > diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
> > > index efeeb78585c4..6cfeec532f4c 100644
> > > --- a/net/bluetooth/hci_conn.c
> > > +++ b/net/bluetooth/hci_conn.c
> > > @@ -501,6 +501,20 @@ bool hci_setup_sync(struct hci_conn *conn,
> > > __u16 handle)
> > >     return hci_setup_sync_conn(conn, handle);
> > >  }
> > >
> > > +/* Minimum and maximum CE length for the LE connection parameters
> > > sent by the
> > > + * host. The two values are set separately through mgmt, so read
> > > each once
> > > + * and never return a maximum below the minimum.
> > > + */
> > > +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> > > +                   __le16 *max_ce_len)
> > > +{
> > > +   u16 min_ce =3D READ_ONCE(hdev->le_conn_min_ce_len);
> > > +   u16 max_ce =3D READ_ONCE(hdev->le_conn_max_ce_len);
> > > +
> > > +   *min_ce_len =3D cpu_to_le16(min_ce);
> > > +   *max_ce_len =3D cpu_to_le16(max(min_ce, max_ce));
> > > +}
> > > +
> > >  struct le_conn_update_data {
> > >     struct hci_conn *conn;
> > >     u16     min;
> > > @@ -536,8 +550,7 @@ static int le_conn_update_sync(struct hci_dev
> > > *hdev, void *data)
> > >     cp.conn_interval_max    =3D cpu_to_le16(d->max);
> > >     cp.conn_latency         =3D cpu_to_le16(d->latency);
> > >     cp.supervision_timeout  =3D cpu_to_le16(d->to_multiplier);
> > > -   cp.min_ce_len           =3D cpu_to_le16(0x0000);
> > > -   cp.max_ce_len           =3D cpu_to_le16(0x0000);
> > > +   hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> > >     timeout                 =3D conn->conn_timeout;
> > >
> > >     hci_dev_unlock(hdev);
> > > diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
> > > index 024960e9af66..be0caf570849 100644
> > > --- a/net/bluetooth/hci_core.c
> > > +++ b/net/bluetooth/hci_core.c
> > > @@ -2639,6 +2639,8 @@ struct hci_dev *hci_alloc_dev_priv(int
> > > sizeof_priv)
> > >     hdev->le_conn_max_interval =3D 0x0028;
> > >     hdev->le_conn_latency =3D 0x0000;
> > >     hdev->le_supv_timeout =3D 0x002a;
> > > +   hdev->le_conn_min_ce_len =3D 0x0000;
> > > +   hdev->le_conn_max_ce_len =3D 0x0000;
> > >     hdev->le_def_tx_len =3D 0x001b;
> > >     hdev->le_def_tx_time =3D 0x0148;
> > >     hdev->le_max_tx_len =3D 0x001b;
> > > diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> > > index 98070f5e8285..9060334f3c31 100644
> > > --- a/net/bluetooth/hci_event.c
> > > +++ b/net/bluetooth/hci_event.c
> > > @@ -7671,8 +7671,7 @@ static void
> > > hci_le_remote_conn_param_req_evt(struct hci_dev *hdev, void *data,
> > >     cp.interval_max =3D ev->interval_max;
> > >     cp.latency =3D ev->latency;
> > >     cp.timeout =3D ev->timeout;
> > > -   cp.min_ce_len =3D 0;
> > > -   cp.max_ce_len =3D 0;
> > > +   hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> > >
> > >     hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY,
> > > sizeof(cp), &cp);
> > >
> > > diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> > > index ece4d8e44713..8e0e07e86c72 100644
> > > --- a/net/bluetooth/hci_sync.c
> > > +++ b/net/bluetooth/hci_sync.c
> > > @@ -8205,8 +8205,7 @@ int hci_le_conn_update_sync(struct hci_dev
> > > *hdev, struct hci_conn *conn,
> > >     cp.conn_interval_max    =3D cpu_to_le16(params-
> > > >conn_max_interval);
> > >     cp.conn_latency         =3D cpu_to_le16(params-
> > > >conn_latency);
> > >     cp.supervision_timeout  =3D cpu_to_le16(params-
> > > >supervision_timeout);
> > > -   cp.min_ce_len           =3D cpu_to_le16(0x0000);
> > > -   cp.max_ce_len           =3D cpu_to_le16(0x0000);
> > > +   hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> > >
> > >     return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
> > >                                  sizeof(cp), &cp,
> > > HCI_CMD_TIMEOUT);
> > > diff --git a/net/bluetooth/mgmt_config.c
> > > b/net/bluetooth/mgmt_config.c
> > > index ccba61f94977..fae9df18b577 100644
> > > --- a/net/bluetooth/mgmt_config.c
> > > +++ b/net/bluetooth/mgmt_config.c
> > > @@ -95,6 +95,8 @@ int read_def_system_config(struct sock *sk,
> > > struct hci_dev *hdev, void *data,
> > >             HDEV_PARAM_U8(hdt_def_format);
> > >             HDEV_PARAM_U16(hdt_def_rates);
> > >             HDEV_PARAM_U8(eks_oppt);
> > > +           HDEV_PARAM_U16(le_conn_min_ce_len);
> > > +           HDEV_PARAM_U16(le_conn_max_ce_len);
> > >     } __packed rp =3D {
> > >             TLV_SET_U16(0x0000, def_page_scan_type),
> > >             TLV_SET_U16(0x0001, def_page_scan_int),
> > > @@ -133,6 +135,8 @@ int read_def_system_config(struct sock *sk,
> > > struct hci_dev *hdev, void *data,
> > >             TLV_SET_U8(0x0022, hdt_def_format),
> > >             TLV_SET_U16(0x0023, hdt_def_rates),
> > >             TLV_SET_U8(0x0024, eks_oppt),
> > > +           TLV_SET_U16(0x0025, le_conn_min_ce_len),
> > > +           TLV_SET_U16(0x0026, le_conn_max_ce_len),
> > >     };
> > >
> > >     bt_dev_dbg(hdev, "sock %p", sk);
> > > @@ -241,6 +245,8 @@ int set_def_system_config(struct sock *sk,
> > > struct hci_dev *hdev, void *data,
> > >             case 0x001d:
> > >             case 0x001e:
> > >             case 0x0023:
> > > +           case 0x0025:
> > > +           case 0x0026:
> > >                     exp_type_len =3D sizeof(u16);
> > >                     break;
> > >             case 0x001f:
> > > @@ -444,6 +450,14 @@ int set_def_system_config(struct sock *sk,
> > > struct hci_dev *hdev, void *data,
> > >             case 0x0024:
> > >                     hdev->eks_oppt =3D !!TLV_GET_U8(buffer);
> > >                     break;
> > > +           case 0x0025:
> > > +                   WRITE_ONCE(hdev->le_conn_min_ce_len,
> > > +                              TLV_GET_LE16(buffer));
> > > +                   break;
> > > +           case 0x0026:
> > > +                   WRITE_ONCE(hdev->le_conn_max_ce_len,
> > > +                              TLV_GET_LE16(buffer));
> > > +                   break;
> > >             default:
> > >                     bt_dev_warn(hdev, "unsupported parameter
> > > %u", type);
> > >                     break;
> > >
> > > ---
> > > base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> > > change-id: 20261208-le-conn-ce-len-958daa49ed99
> > >
> > > Best regards,
> > > --
> > > Andrea Mastellone <artu72@gmail.com>
> > >
> > >
> > >



--=20
Luiz Augusto von Dentz
