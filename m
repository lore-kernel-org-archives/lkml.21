Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356993;
	b=OVlTbP8zu1Ty3ZicLogijJt4uw+XmFsAlkMTRWOXf5Z5LxawgumRqHTQJNuiW7fIsRMX
	 x5PKNDjxqv+mxQO+MJYY0qEc0mcxoteyhbJiBkFRUPoRn0twr6Ow4NGHPbeZfeEvlWJBn
	 9DfvcYSAWE6vY+Gw7bWDMuUr33wneuu5eCVSCRPpXQGqJt9RnKdmOX5DYYaCw42nZfz1A
	 2XniVLAetEbYVjEHnmQ541ozwWK6/z+1hcOy6Mxh5Rkbpx6DVB4/OGX5VnofEqVNEwPQk
	 2/CgQ0Zmn9C4wLZDawrr3/1N9d8LMTovSiPfOf7Fap1xCKmTzrypVdWOyCizdkK0RnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
	b=FZvEqiMCoR6GvHgy/WQVfyuCzzIHx1w3xTVZwL46r2NOpiY96H07A0EwWZnHKgI/GgVI
	 gBPvNnE+nw/mNgO4PR+NaCXwnAK1piTRAm/sH+5Qns6/a8VfXC3U3FwJNuZtTjlDW52Cm
	 cdILeSETkjZRn0psHuLhSyauDb7mJ2HvmdQmSeyZR6741qT+wWtA1i3AsImlaiRIgLY8g
	 QKkHE39c+fWgEjNC9JM3MefqDjG0qBKoqyo/kAt5TqnBguvvqQgjJabwvdwtbPi3lX68F
	 +QajsPeMMYPrpjqVTscDRoWjZrI3cnlYlazv0VkvfwFtYGqRtFVotClQhyvkOX8reLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd1rGvZ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F300C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F300C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd1rGvZ2
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6806c12999fso1187216d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:49:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797356992; cv=none;
        d=google.com; s=arc-20260327;
        b=BbKHjyrCi86oEJqFhNeFhp1/FHeLgY2Cmrqj0qgVq+ntDQeYjjBnZ//9FsTo23f6UW
         t+dxLfnCcaa4HjrasCFVu7HskcgYmUpexsr7pvFIP/YBV2yznaBcuIJX2OUBenRI+aEm
         hwbmpOIvQiNlr3gjk1CHggYB4/TTruCfMrLeCiFU9IID/7COcSv5j5p0uEJY1sddKpdX
         cM3+6IRMEXeCPOVIF9S1n2ssDvL/Ma3IUxCGEjv7rUAqxxX1wmupp20Zb81DHP9y/3cV
         CKZ0PmGwX7ej7uIjoL4PYvf4RPRxYM10PhF2sC2zpNrZ4M92IPwKMrCIaBnyjhXjEiLU
         iyZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        fh=cK0Kst1fC9awjqDZLT5vBlg1S5bzRVc3FzNe2YnoLMk=;
        b=K7cGedzqaFEFZUKCrh8HRiWyX6wsmoAXnviPpBcSKaWOW6YpfCQcCkUZlfqBp5IGzG
         jg5I++/BmhfAeIo/iwnqSVo+ktWgfW1OhpyH75w+Jew3DFMlZzXyBbShjfKi7RJevvTN
         YXsRQpg414s88VOPfKDfqPr6ASgBrEeCs5MyPVqc3dF8XlcPxBMUzJQPsELrXzLEkLxw
         KozA84L6gSKTypHAW+13IqLgCwupWpXdufBXwcy65t2J1Z2bpZhfWb1vR07MTnm4i+rj
         knFlvAsSuzjNt9y45sTPhAzvQg23pzkgKCzY0QiSUPNfXYlYGCj8gWJsk7gnUbYxYvKu
         1Qhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356992; x=1797961792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        b=wd1rGvZ2NWKRFHQjGRsT71rMR4p73QlI633UMvUsAQ1Usp19Y3Wl6KF2ThX2C/Cw19
         9cXvLEAUe9d1jUSZ+wEDOUIgK8vyiO6exT9vF4YDfvd6nKxW6tmSULT723Bdzg3w+zYf
         DP2bhdnqUNIJzbSkJnbc8NhAGwlAOxagRZcadTc+ABBCLlNSzKb2epi7CweyDFH529Dt
         iT0L4tieDCIsgxoHriuvk74Yl4WVKJ162aSa/ZW+C4iIA2yxtu5/KJWddJO7jZ3y2n8b
         trcbsh41bKrGQV1eQvJhW1F0h4b055Vo5LbrW7u81OWUcJTnyCFkfoHPVjF5NS1t0Zh2
         G4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356992; x=1797961792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        b=MdrbxhtUAXimNhJwJwFY1mzrfzzdCC+xk+u54mlotqagXOJr9AXhJMaxuw/7mi0ygk
         FsXlx9AvJQUaz+O9JuN+750bZVaexh328zzpcSc1S9Z/qbJ/KpIuF/Vk5d8rqpBZ8HDh
         AV/v+xyqHXYQx0bgQKep7Svt4tylp3OUOn3/7QKyf7+eAZO9FZnS8pZj5jhXdlk01EPz
         SD+NasJleFxv0Afg8yCU62UeXOdqzeLJk2RiRfnKR54nHtrIxrA1RhfcUtYNHMT8y4yG
         NsXrHCBprnvGiO2f3Sq6Z8RUqO1D8XWA2J9w+ud+MuDe1Ns8mAgd42of9+/TERf+cGPW
         D42Q==
X-Gm-Message-State: AB4q+uGyQ1c3nRaEx6dBI/uKkR2tfXsEBOyG16dGBpeHJg8ginpgq2rC
	Bi2ctfS0x+URYVSqiEvep7Xg6cSqdLIYMInaQ4vwY907DHR259HpitC0BAyqyJLQNwYAX+Qkcpg
	cpwrhZlu3JcAa4+RLD1WPlCr4bOx24EA=
X-Gm-Gg: AZFdTZfGffQUmvhnhIKAUDyq5YcLE6MBQ+VoIYSWU9+WdXLvZw1c7oLNScktb1ENPPk
	j4BJ0RwvNiSAcs0RTOpJ2pe/fUvMyMDEWXiqOCTWWcqZlonZdUSuX6J3iQu91/OKK2YUAyQ5BKC
	oIiuC0NoA23i0VVQw1V7SvMGRVG91s4njfUrFpxvaH6+TjiGlSor84Y+4mynpn2b6bDH7I4FCmY
	DvlMOU+L5ZI0+hpi3iXcFWYhS96aoNBVp+UBt/zTLOQw+Af698QXyRxpOkalfyecDH4S64sg5aj
	iN8A49iaeHa4LBpiXrC4CFge9KzLGS+A0NQ8ySu0EFTEyJCAMNSx4vmCrhK/J/XgkBf8nNtOnGa
	cwaxHdE9Jj4GlCbx7YED8335ZuBCHzt2sabloBxsqIwuHr4oA3eD/ZUxKCRnUHHJTblodq09S71
	+gsW6Aqf9nPLwpGnSukpjdx8VnO4qllL3/Hxdi8NfuMjw/OxFKRl3EXTY02ic=
X-Received: by 2002:a05:690e:1c08:b0:67c:1383:1d68 with SMTP id
 956f58d0204a3-6809440afecmr1236579d50.76.1797356991666; Tue, 15 Dec 2026
 09:49:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211145535.4008466-1-lee@kernel.org>
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 12:49:40 -0500
X-Gm-Features: Aa3M54rWzBGn2YHCUo1XfRcnO-RTqHGR8SP1B-x9GB-0mFqSF9Fp_DrfwxgF60I
Message-ID: <CABBYNZ+r6gZTfhwMq2-vnwVMJy2RUwnQp0L=TJj49bQMaFTT-g@mail.gmail.com>
Subject: Re: [PATCH 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Gustavo F. Padovan" <gustavo@padovan.org>, 
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>, 
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>, Jakub Pawlowski <jpawlowski@google.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, linux-bluetooth@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, Masatake YAMATO <yamato@redhat.com>, 
	Maxim Krasnyansky <maxk@qualcomm.com>, Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Fri, Dec 11, 2026 at 9:55=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This second Bluetooth batch fixes nine locking, connection-lifetime,
> L2CAP flow-control, and SMP key-list serialisation bugs.
>
> Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> Cc: Jakub Pawlowski <jpawlowski@google.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: linux-bluetooth@vger.kernel.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Masatake YAMATO <yamato@redhat.com>
> Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
>
> Lee Jones (9):
>   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
>     connect()
>   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
>   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
>   Bluetooth: hci_conn: Acquire connection reference when reusing
>     scanning conn
>   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
>     devices
>   Bluetooth: Cache parent socket inode for bt_seq_show()
>   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
>   Bluetooth: SMP: Serialise identity_resolving_keys writers with
>     irks_lock
>   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
>
>  include/net/bluetooth/bluetooth.h |  1 +
>  include/net/bluetooth/hci_core.h  |  7 +++
>  include/net/bluetooth/l2cap.h     |  2 +
>  net/bluetooth/af_bluetooth.c      |  4 +-
>  net/bluetooth/hci_conn.c          |  3 +-
>  net/bluetooth/hci_core.c          | 92 +++++++++++++++++++++++++++++--
>  net/bluetooth/hci_debugfs.c       |  5 +-
>  net/bluetooth/hci_event.c         | 18 ++++--
>  net/bluetooth/hci_sync.c          | 21 +++++--
>  net/bluetooth/l2cap_core.c        |  6 ++
>  net/bluetooth/l2cap_sock.c        |  5 +-
>  net/bluetooth/smp.c               | 52 +++++++++--------
>  12 files changed, 174 insertions(+), 42 deletions(-)
>
> --
> 2.56.1.987.g2ec0ab4260-goog

Sashiko flagged quite a few problems with these changes:

https://sashiko.dev/#/patchset/20261211145535.4008466-1-lee%40kernel.org

--=20
Luiz Augusto von Dentz
