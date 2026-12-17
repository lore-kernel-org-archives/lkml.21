Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524953;
	b=znB/9Q0Aa2qjXzB/Jl8P6dCPI2PBmPAjTQpuEK+hnscGa8c4LJCIZTOsf4nLv2uq85vP
	 HIJp555jZutvXD+07Ymmf4JeyOvKAg2fdpiaj5/E9/tdaDbbklVvQ0bdyyw6tyaUF+jDb
	 GzBdyXUVH7UDFkYG1Q9QwvKBwQ/ule6FkcbTlaQ9SmCIYhAlIE97LEFeyLRlV3mS45GxX
	 9ycIErrvlXy8LvWP8qwQRSP799D6FYwvtfK7KxiBR0DdJbxS9euc6pzpAv0UB06eief8m
	 cOIk8BGCdw8Zp5A8yWMM2E7VEUsdSfe8RPPcjHcNm5VtKp+OYtmqaogAYpeUoZU7brA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
	b=YTiVRdGiiQiCWfRaXkAKKO0FfcPc5Ok//dRJW4SFTmXAFN2ivD+OIIZzQax6B53kNbNO
	 IxBQ7TiyAz5HDcV1fpXGjvXElbt2gY4ObEY2EnEhTevjhnkEQHaXkjuOKrEcw4cViFIzO
	 aSArpZfPDQ0WsTxm+dxwzyg2E+G3ZRkrYMcHfn3gtU7rXmFgRx3GkDJqPcgKJATQrRa5U
	 oV5iQmsWGtB1iZrAm1o9530l1qASePbEuZQPlEpEnXToTMSljePKdwpN7FSArQ9LfXaXe
	 o2g2+GF9/vmA2IPfaqDniEyQZrl7p8em9g9tI04EcvuuF8y+ZTp+1jbet6nNIqYIRJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH4brC1J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA52F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA52F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH4brC1J
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680c8b8d529so250579d50.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524952; cv=none;
        d=google.com; s=arc-20260327;
        b=Fg39K/f/9noagqbjFJJoiNBaZrDtYR0CAGGq5wo9Gi3WqFp0SqfjEYLDu664jOBMnE
         U1g99i6mH3UzUf5jgh+FeEKBVEidg+ntEdYetbjw7Ovn7CnV+SI6WUX9VUYiZIIzHq0U
         ZACvXhIP98VUbKChJ8yfHZrFMdKZWMnXcCTYv6qOGMIunEvAUsqYxKcb/4+fG6wNWBp7
         +pkFIiYwM2YwluufkZEVi2hWWHRMvpibrRwH9969FTtmBhH+7827yuK8Rjfos7jFyAAF
         42Lazm/P3W6VU1aLKllXLqRNoRNjOwumWbijweUlmjNplZWEITVocEWbrRwgv5SWPdiS
         /KYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        fh=cK0Kst1fC9awjqDZLT5vBlg1S5bzRVc3FzNe2YnoLMk=;
        b=D+WHfvRIxPnRkN5w/ShmA5aoO2w6TZi/iRA90qKNmlHcdxqW1ew4BF0xw8pkqetwFS
         5iuc88Tu3Nq/B7pw6oWujylO5zZT6Nn8RPyK+BGGvcunwr97tJDJ8SI9w0FZPwghCwJ2
         6yfsfv+OQQpxegICle3UHMpkbO0F6NshNXLXdE8pAqaf0j4qx880fGSkISry4qDMU0VE
         9xOHjrelGgf5ntArUj1SPXjuoZOFIdOTK4mSOpWLVWgGwqwt0E+S7jOm5JggSXSojgfn
         mw2AGwY+3Lkmy0NGaRf5rCa4/9MnJs5qs+SjUQ4vt8iGmUuyIhOMaWLIGUrpUSnUSSRT
         ntlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524952; x=1798129752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        b=AH4brC1JiKzMoX8G3RQYJJczsKcIULVfjBddxhya1ZGbFr4ghaKHsQL7DPNJP5x81z
         3O6/XSZa399JfUlPC+rUsSn0JqHSKWapxVz5LI5nXuUnCSYIZW8rWI2at+n418ZVfUWq
         XuB2sArTOnaPeQhEordz2aTiHB1X/1Sdm6u5zGO0npn3+23qIy7gCH4KW4WMTJeWAsF2
         ASjtmwiHCt8/5IU6sHAlkQgX8x2SCElPPOFyuGevf9Ijz8Je29mWtD3zl3U0x6eTAPIM
         K97z4/FTiAgKAOwIEnF03Hx2b6r8W+JiXGI3QJpuPmHO681bXFtcdzHJnUVHmcC9Bo3R
         qrnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524952; x=1798129752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+x4my1Mw1NBBHXx2KPT5QC8Ea5ndYonLljDsky1sh4=;
        b=E/SUhh+M3vFTVLksfdT6SVrxd6EH+TjyDFvKBoonfqt5+dtHFVe9bnDf4fFqLUvFYl
         jYsmMXqCTzA7J6nOWTQ4n+PLonEa1SO/GJUAnkaPlOVKhaiHLgje9BYg3Crcp7aQj95w
         2ozHQ7EfS4WDVA2LE++AfpnfQGNJOZZRSdcjDDWTJaDLhYhm7bJ3zhow0W/xu5B6nQvT
         nl56NVsY9cRHNB6TgwbLWqnt6xsiUmtii/1DT+dKx6cc7xxNkhKLthIcRkwa8z92tzPJ
         eAwHWaM0sZhfinaoG43e3U1ZP/T2lS+X1YL9MYLnDIZpTYDkz9pAOhYPzB/1DCap6XQ+
         UlhQ==
X-Gm-Message-State: AB4q+uFoly79+NQIV6UCwvvmgSF50Ov1Z8JrJoLlg9Rdbz7QmwhDg6Ds
	xFsHl0XCjPfrxBUl/njxrCKYACmimluadphziQ/lj8V4+UY+aR+61b14U7itfz6p6T7hwMMK93J
	jETpTKlGSi5HxLCTJtYW6FFeV8VjSGaw=
X-Gm-Gg: AZFdTZeTiBYhNtkFciLD35E5AOz73ZVcwzF7YiHO5uo2leVsYRbU8OgprEqyPhFz31F
	BruNWLGb2MY9M/Cj8lISMm9HfVRAi2Kb+rLKmynNxJSCJCYcC6W+iozRnUOeeoZs0KG4TEPKaCi
	0FMebpG4Q1bqjy0Yp1WoFb57scZuTLE6So2oGD03Va9kJnGsGwbxMxmqzDAtp6GUtPFlG9aw2BF
	mMZ9w3gV/WyGLACt+/mswTpmedAAsszRk6KNVxfjRb65eNg2Tgnlg3D8BOzUBqA7P6zayk466PJ
	3Zp1MpkRshTMsnDrZ3M2KYQ0MUkzfvuXiCwiuTZgGf5Q8lIcHIoiUhpyZaSzgqBvcMV4rWkI4av
	Ie7DMbw6pNwrPhKYXa9ywq2SkqBCe2x5gPZWXxfDF+Cv5KfCvt3cYQYqu25L7AjaPBjLtdB7rhC
	GJmaZuLEYbhwNBM4lfHhz+osc++YjlwO5HBJEvorERAprHImeTfcOelojhwsNiXWkWsjOJLo+8Z
	lSbjI0R
X-Received: by 2002:a05:690e:484c:b0:67d:ab75:a924 with SMTP id
 956f58d0204a3-680bd4b2961mr570052d50.45.1797524952022; Thu, 17 Dec 2026
 08:29:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122930.2573814-1-lee@kernel.org>
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 11:28:59 -0500
X-Gm-Features: Aa3M54p8nuzt4YVYMUG_KHVwub788p5i3GI-hk_eOtGmfq79nVTjxKoRxDWY7hg
Message-ID: <CABBYNZJ5NxUmbLNOcTA9YqqbuYNO6_PTW=A4gNf2R0dRutv1oQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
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

On Thu, Dec 17, 2026 at 7:29=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This v2 series addresses the review findings on the second Bluetooth
> batch, rebased onto latest linux-next.
>
> v1 =3D> v2:
>  - Rebase onto latest linux-next
>  - hci_conn (patch 4): release params->conn before overwriting it in
>    hci_conn_params_set() so a replaced scanning connection reference is
>    not leaked
>  - hci_debugfs (patch 5): hold hdev->lock around the HCI_UNREGISTER
>    check and HCI_QUIRK_NON_PERSISTENT_DIAG handling in
>    vendor_diag_write()
>  - hci_sync (patch 7): keep routing BIS/PA links through
>    hci_disconnect_sync(), fall back to local cleanup for non-BIS/PA
>    connections with an unset handle, and disconnect connections that
>    acquired a handle while cancelling or rejecting
>  - SMP IRK list (patch 8): update existing IRK entries in place under
>    irks_lock (mirroring link_keys_lock in commit e428ab70fb33) so
>    readers holding hdev->lock across sleeping points cannot observe a
>    freed entry, make hci_add_irk() void, and call hci_remove_irk()
>    after releasing l2cap_chan_lock
>  - SMP LTK list (patch 9): make hci_add_ltk() void, copy immutable LTK
>    fields under ltks_lock, remove the newly added LTK on OOM in
>    smp_notify_ltk(), unlink active SMP LTKs and run hci_remove_ltk()
>    after l2cap_chan_unlock(), return key encryption size by value from
>    hci_conn_key_enc_size() under rcu_read_lock(), drop stale
>    identity-address duplicates, use kfree_sensitive(), and document the
>    locking rules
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
>  include/net/bluetooth/bluetooth.h |   1 +
>  include/net/bluetooth/hci_core.h  |  26 +++-
>  include/net/bluetooth/l2cap.h     |   2 +
>  net/bluetooth/af_bluetooth.c      |   4 +-
>  net/bluetooth/hci_conn.c          |  47 +++++--
>  net/bluetooth/hci_core.c          | 138 ++++++++++++++++---
>  net/bluetooth/hci_debugfs.c       |  16 ++-
>  net/bluetooth/hci_event.c         |  57 ++++----
>  net/bluetooth/hci_sync.c          |  48 +++++--
>  net/bluetooth/l2cap_core.c        |  57 +++++---
>  net/bluetooth/l2cap_sock.c        |  24 ++--
>  net/bluetooth/mgmt.c              |   8 ++
>  net/bluetooth/smp.c               | 219 ++++++++++++++++++++----------
>  13 files changed, 474 insertions(+), 173 deletions(-)
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Sashiko flagged more problems:

https://sashiko.dev/#/patchset/20261217122930.2573814-1-lee%40kernel.org

I suggest you to move the clean ones to be in the beginning in next
version so we can start merging them since it takes quite a few tries
to clean everything with sashiko nowadays.

--=20
Luiz Augusto von Dentz
