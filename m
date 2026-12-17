Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528640;
	b=Ca0fUHYheAf3dN1exyBucDLA2FQzkcCG7zzwlG+zErIW3EEi7KvTKOO/OC/tJ0XSTAzC
	 tYKnJ62hE0mP37iD48p3bjcQvMtO+AMvj7LZKP5J4nC0JVruhyn3bYmbvqQrN2bvENxQJ
	 NufBd34hLJz/XM6cLROg4zw2/Ij3ZhqDc5SoGQvlYkVbAfJCYG79UY30zsh2z7xNN/IXL
	 /8r1ZkUf66/raTgdpRcBAKsRQV0Fm95JTYV0pI2uf3r5qo1WEQ27Q9COrGzg3lAz1vA4I
	 0N30UKSQJdbUYUU4L8oyPqmYPrTZLKFyIyLsU6hqgDeipXc2paYhXlBi6lhpXNL2YIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
	b=OUN8c3TaZk69CZOcg5jw7+ccaftsFDIw6oNRAEe3kSmZKDA6bCSoxL/MQ3KSC+eveJk2
	 ClrBU8jBkjcZmamVAq/99Z5S4Jgg7p7konj7GTBgpC+gvsiA7jO9SKLgNI4cB6JidVmK5
	 djIotfoi8hmzD7RH3QWwslSd/UY88+uYa0oXNezWln+aPJ9KuDP6hjpIrELC/plSHBP/1
	 iNw6lhU6BRtHTT3CjH08IAbhDmK4BFp8G9blXWh1zmxVyQWM+5nUMZYlp1cCU9j/SveqH
	 57CR5oYLWcpR3IaTHIphZUTu9RYGb+vQe/sTO15eWPv3DvbWIC1t30eL8S+5aTuoyug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3crofJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C176606A690
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C176606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3crofJJ
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db3a48dc6so934765d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528637; cv=none;
        d=google.com; s=arc-20260327;
        b=eSRiF456noKT/jPXMzBBLTy3+u1o+AIRCPrJ2cYPt51P3kww1jDmkMfgh22+rr9ec9
         tj7iVArJH6/By1c0FJW+ArBfIEnjKlPpI9DoNwh77cuzmuOMp0/zwlQavfZHOyHqAoDh
         s2xccj2BLsIzejn62NFr8+SF/752FI8uAwk2335h7QnM2f5UsnoUo5beWyVzXRoXvPyR
         u4lHopjxWMeegBtmGtlPjj6cG5UTshoxi6VQ7v0sZiBgaM4ctX/2GkeBNYZnFodV/yAs
         wg8ro+yJySvFx7uSLivBN6Hi9Q+KXICX0i4IivYIn8HM655QJcV0Ix1Qa6UnKfXnXasw
         iF2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        fh=9jjIHz7C/hQMy0tZlWo8HpRyYoEWITaZOS5cRw4U/FQ=;
        b=OC1hJTOOqK6959BrxUfDYyefAXWkOTSGKTMXFJ03zq97+0Sh/RnFRaSCPtHe64e9kU
         grVxD0DbHouBJ5LYl+tnVLhjIMigPw/44pFHDH5rlQT47TeyCcSmROSsEQ2Y6yTP55lJ
         EjcDh0QOYutxbxzovCgqn27RN9COw8S+C1jwPK1cgHgy94ELkSXVBXv9/ggEPK2GA9xy
         NfeKnBKvbZFlFXeUkNhLQXkyz71f58jpyG0RUyWRIeyEe7u0UV00chAfrGdBN7DsSGDZ
         TsNEUZWpRp/Tl78C50Iuw44eulze7S2gb77n/PSvlZarl86Rucm4EyUdnGVvWRcfo7g2
         K+bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528637; x=1798133437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        b=T3crofJJRmJYz/VUPyc9sQhbMSQXlH4p2f6E2ttkEGOjbn7V4AI5rnBiyoTjXQmx97
         EvsQzrAB34ZsB9c5lLDHPtnMfibkYA/vmSFhP3O+4UpSPjcaKEe79XCTF+DWivUaW+pz
         MJX01Gwdk9A0vro0647Cecz6d5kb2hsPCjJcaMcOU0M5T8m1GhWmfA3c5ffDh19tyFYr
         Z7Vf8IVbqNs7E/+jl50Ph0qiUDnmKH2BhxJmLsSprdFFjLGM135ew1gizhAxRClOQ8e6
         M8cwSk98n+WBA/ZLt3xIYPd47OusMTQDrIih8ollpfEgqPClty2s2bzET0yo/YddXlZ3
         ZU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528637; x=1798133437;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vaYl1oXyiZV+AEGIppaqp44WB48Yda8xwNbEL+jbLw=;
        b=QFBnXwb/nnYUbqBwpObchbE7hJBgzqWEe8rQ8v44ck1f86SWi5jMq6u7cWLnX3yEWi
         ooy2d7bPxlCD+OwH6YjpEiILRCUflC4A1ros13DSH9H+mn5r9XUJV9dDzix+BxTxnrx3
         56Vs8zK865OawxivPtrmZPogKWdu7Dgn4v6C4vWRsbO0KwkupJjpvKPeHk3M0osOpsdN
         izQfMQpJvywfyrFhaAGz3+hzT9uVA1f+L169KglCXJIvniSg+Jtdjj9vYMYgPaWKWWD0
         Q5qljt2cP/kJ93hsv6zDWt9n9OWsdcaQosCfU27B17AHdL4cdNdPex3mXPYHJuCm45UH
         Z6Jw==
X-Gm-Message-State: AB4q+uEdVftNFKztPnmfowy5pDttrww+tDghDbFLvDGJkaNlk5EI5giq
	XnsvfszJ+2hjlJVHiFgliRsq6Hxmkecjn+FyvAAvGDF0F6CTF2GUhYcCTp3RKsRnkLXDshfJ4V9
	+iV+QR5Mvz5bXmQ0srESYO1lBCyFkSHouPWkb
X-Gm-Gg: AZFdTZdUznZMhXcoRcQvjV8TIkVj6/DMYDYWixg9xl5qFpkHC9O0L8tKLxb8QO3GTwQ
	rGrm10Ato2rtHddQ/tJsiloFMDMQWQdjg8ZZCMZhQFdbbU/KTTaoRO5s46CSip/MkqAjKK5Jg5F
	Tda0uubZ0l9iZfNyApoqqhPAv93fRNcbQzn+ppFgCKGEngdiibFbFg6rOnOKpUEXNWXlddr1tnG
	o7BaRLE92pvrynVtsEroOHa7/9ve57wJZwYZIsd+30uR5/lEl7jxzPy76u3sX7zJkd82bixys8b
	vNee0N5rSNQ29QV8PoNDCIZUarJ0xtKHSdFBgQKbpjF3E9Mv1PSzQnWfpbRA1uPXS/e8n2mlZ7S
	sM08yglZQLK7ROoJ8B06V7pOwqS6THyHe+qq/v6KxyiiB1tptXY7YRf+wPS1+pY5c1+9Ip6hYaj
	mV4WF+bfX2kNtBrMjmZy1sa1va2clInQnbMklLfhg2kBodnpOpA4j79phPWvD+c2v1NVpfNyDYs
	Dmf1dtn
X-Received: by 2002:a05:690e:1382:b0:67d:a221:7c5f with SMTP id
 956f58d0204a3-680bd5c682emr808436d50.79.1797528637018; Thu, 17 Dec 2026
 09:30:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122930.2573814-1-lee@kernel.org> <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>
 <20261217170512.GZ87716@kernel.org>
In-Reply-To: <20261217170512.GZ87716@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 12:30:24 -0500
X-Gm-Features: Aa3M54oWpgAtX1Qw8gnLXzNfXFRD8qIj5JZ5tY8EBXyQwIRSVII05HEQe-CzZ_w
Message-ID: <CABBYNZKd79X0d=4R0b+Tr4dK5n46njYkGs9mt8cWHUtQHbaXvw@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>, Jakub Pawlowski <jpawlowski@google.com>, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Masatake YAMATO <yamato@redhat.com>, Maxim Krasnyansky <maxk@qualcomm.com>, 
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Thu, Dec 17, 2026 at 12:05=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Thu, 17 Dec 2026, Luiz Augusto von Dentz wrote:
>
> > Hi Lee,
> >
> > On Thu, Dec 17, 2026 at 7:29=E2=80=AFAM Lee Jones <lee@kernel.org> wrot=
e:
> > >
> > > These issues were reported by Sashiko.
> > >
> > > This v2 series addresses the review findings on the second Bluetooth
> > > batch, rebased onto latest linux-next.
> > >
> > > v1 =3D> v2:
> > >  - Rebase onto latest linux-next
> > >  - hci_conn (patch 4): release params->conn before overwriting it in
> > >    hci_conn_params_set() so a replaced scanning connection reference =
is
> > >    not leaked
> > >  - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
> > >    check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
> > >    vendor_diag_write()
> > >  - hci_sync (patch 7): keep routing BIS/PA links through
> > >    hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
> > >    connections with an unset handle, and disconnect connections that
> > >    acquired a handle while cancelling or rejecting
> > >  - SMP IRK list (patch 8): update existing IRK entries in place under
> > >    irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
> > >    readers holding hdev->lock across sleeping points cannot observe a
> > >    freed entry, make hci_add_irk() void, and call hci_remove_irk()
> > >    after releasing l2cap_chan_lock
> > >  - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LT=
K
> > >    fields under ltks_lock, remove the newly added LTK on OOM in
> > >    smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
> > >    after l2cap_chan_unlock(), return key encryption size by value fro=
m
> > >    hci_conn_key_enc_size() under rcu_read_lock(), drop stale
> > >    identity-address duplicates, use kfree_sensitive(), and document t=
he
> > >    locking rules
> > >
> > > Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> > > Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> > > Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> > > Cc: Jakub Pawlowski <jpawlowski@google.com>
> > > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > > Cc: linux-bluetooth@vger.kernel.org
> > > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > > Cc: Marcel Holtmann <marcel@holtmann.org>
> > > Cc: Masatake YAMATO <yamato@redhat.com>
> > > Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> > > Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
> > >
> > > Lee Jones (9):
> > >   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
> > >     connect()
> > >   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
> > >   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
> > >   Bluetooth: hci_conn: Acquire connection reference when reusing
> > >     scanning conn
> > >   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
> > >     devices
> > >   Bluetooth: Cache parent socket inode for bt_seq_show()
> > >   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_syn=
c()
> > >   Bluetooth: SMP: Serialise identity_resolving_keys writers with
> > >     irks_lock
> > >   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
> > >
> > >  include/net/bluetooth/bluetooth.h |   1 +
> > >  include/net/bluetooth/hci_core.h  |  26 +++-
> > >  include/net/bluetooth/l2cap.h     |   2 +
> > >  net/bluetooth/af_bluetooth.c      |   4 +-
> > >  net/bluetooth/hci_conn.c          |  47 +++++--
> > >  net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
> > >  net/bluetooth/hci_debugfs.c       |  16 ++-
> > >  net/bluetooth/hci_event.c         |  57 ++++----
> > >  net/bluetooth/hci_sync.c          |  48 +++++--
> > >  net/bluetooth/l2cap_core.c        |  57 +++++---
> > >  net/bluetooth/l2cap_sock.c        |  24 ++--
> > >  net/bluetooth/mgmt.c              |   8 ++
> > >  net/bluetooth/smp.c               | 219 ++++++++++++++++++++--------=
--
> > >  13 files changed, 474 insertions(+), 173 deletions(-)
> > >
> > > --
> > > 2.98.0.rc1.278.g4ba0cf19fe-goog
> > >
> >
> > Sashiko flagged more problems:
> >
> > https://sashiko.dev/#/patchset/20261217122930.2573814-1-lee%40kernel.or=
g
> >
> > I suggest you to move the clean ones to be in the beginning in next
> > version so we can start merging them since it takes quite a few tries
> > to clean everything with sashiko nowadays.
>
> This is all very frustrating.  Sorry for this.
>
> Sashiko runs clean locally before every submission!

You are not alone here. I'm not sure what is going on, but Sashiko
started to be really paranoid lately, I don't see it flagging
pre-existing issues anymore either.

> --
> Lee Jones



--=20
Luiz Augusto von Dentz
