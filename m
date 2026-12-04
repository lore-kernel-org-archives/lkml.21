Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399275;
	b=apNxrU2FOg7tWXI2hmY6UMRDUgfSnKflUQUOvwHexhxHPG2p/5EKDQZCV38wApWurALp
	 iqMtirlvKXg3eNbGw89LhajXScWOlnCQe69U5cMiNQSaAbuDfgKSI6ACryRrvQLpA9kV/
	 RgT0MQaILBpCM0gnO7ZcxYnB74Sq5YzEbdjZDQ+2FlbghNaglT2B0xw6UXmX8uv0nWu5X
	 xKScTSkXwHnRcSg4Mtw+TCHeeNOFKuAIoEzmQkuuAXionZTeIepfSY0ozmDBRLGquUcoy
	 0OZHTrV1v+qgf25qmt4sh/QVQLwV/p6w7FWIVfwsXI9bcZ+P9ljx1mVLdV9U3OMp1EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
	b=f5uOpTIGZjYgy0rDXRGX7EOKQgKxPm8ThG5J/rmfDxcgh3/jB5OBfREI2i0z54FRd9fz
	 Tkv7OEKSLczFAiE+qSDScvZdkzFhRuQ4CC9l6m+xJOhVlSZcCeu/nOOT6Ej6smyN1m6gQ
	 Zsy/xPmUEdwEn38p+7gFSICg7wqrzvXK5Gi9TJXJlniIVOuGI2qTtQH8xuda+Vs/seZxV
	 rUO44vryB0iXMl5BTVcqV7bkpe6yQuHwVMec0SJuBBsL9fSQNvRGCfKJ9r2kK7lgjhG9b
	 KzvyNg/gcJXzQXcNaQNzBO1dnJfx/frf0rEQqm38NPuuvWNIiDvpJdZoK6bsvpkHjhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS2CFsmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92115606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92115606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS2CFsmr
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4fb5d96b3so16946557b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:47:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399274; cv=none;
        d=google.com; s=arc-20260327;
        b=PAwi/o6ptV8ycdRhHeX62zQoUmxys3+cfAOBwVedIujev6sgxsKBLPQ31iB8GYoG/m
         GRH6GHu5z6IUzvMMdicKbMkzrl6o6V4tFoGnoQ0/k/L8hi5jAKAdtbN3rGmO8oPXLELs
         p9tNZeHT6IwwOoKn9mgE2FeDH+ATbGpZ92GgTIBpct8iuePgDzm9ba4LsNNcKtNtKLqu
         ubdamljX7kGybnCob3qHOVnKmOmd1mssbFPS8PAqUX0LMdwy1fgpVObqy4aSj6pn1uQB
         GgBQKYchJanEU6DyD9SO1AZmyjQD1NAMoeL0APOKKQtueqU4ZPpRAEgCFzmfawzNvIxG
         rMrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        fh=DU4uZriqEJGMHOUnjWGvNbevTcGtsMTLCIkq05St6yQ=;
        b=cLOnQhXE4Diu/+gF3Ys4OUo2EtpbKSzamST4bdMfP+LIYqb0FjWxFHmZ3swmJqMM1y
         FGGPSaSXhVzW7tnG1kMEltH7SoxJPVWS7UD7Or1i7Ya5AT+pKVRzkVEBGR0SpA2jsfI3
         cQHqbdL7aLq+DgkojwQdIwa+n2QebsXo5TCjpzJyMBeAm7rB0BDGBDA8+wCMjmHjiXCb
         bG3qKXKbL03aDXu+XE3HpSj17jcwVv4WMnSsCjOt0HXCi/78JA84ajyoVlAzTW33qvRH
         lsO3UN9rlXjJzqCGKnzKja5YqqQzv4WwCiFgltXly2JnpbXoy9ZkJ/qcA/fFafGR/hQQ
         xEHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399274; x=1797004074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        b=aS2CFsmr2+81kELv5z1e68RwBgF3bmt96Geh/359PTUR57FJ2jB/gmzKPLvbtCgEel
         U/piD65SD0w4Cw4zJBgco78pO96eIVeeS20uy+hRRck9PexCcfeKsSMHuX55Rg6cslzA
         3yFHT7V5tXIqbezuIEZqODV8+UhlVwviA8HbwW/1WPYB8lWLjagcTGMXoIkxuS/cVnN8
         Agq/ZbyJiBTJnHAJv7nklwtotwMF5wdDA6EsUBVnTljskZ3Ej9l5wLKE98h9TqNEAajc
         f41KlVrpzG40G2gfWWhw5vm6ITfIAsOUW0Jde+8u8mrhd8Q+x1uch5Xz63ThUtaqrjh1
         1Piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399274; x=1797004074;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxVrDE/BcgYs5kLD3AEhwn/u74PnMH3ZIcueRbwU+Wo=;
        b=Omg+LwQ58nmSlSKd9bZcJ7Y27G+nJd2i/AQzT6yXAs4paIF97i2VDfULvuYmlHBvga
         EBK8PjR8WlPO4Xj8RcVLp7dRVIkdRGpgzHc0OhcGEEbeBXVEYGe2co8GjUexDqAiffa6
         Qs89dkDDJHsMfPhPgVLIuBW3y1ENbBLLhuqzAl1JeQsiW7SjxumemCUXFE+uDIlaY7lf
         2S9tfQ1N6O506bX5Jk2mA5gl9QS09BKIEYIwHj1UeB7JotvrtmLNVldXrp12gaSUN6f9
         u0F2sLrFvM/EBuALzmXdwj0MRU6D8aLp2535pa03iPrmA1y7hgPKUlrAuWrs0eNeNJqD
         4mQQ==
X-Forwarded-Encrypted: i=1; AL+hErHoogy0T5apAFI7X/HsGahypGrGnGts7Fq7zV1QX/Ua5doF5FY6gZX/cLQ6MNMtjo1eezpAJiVWfCKiSxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfcZd9UKr0p4xIiCUBoaYsRygs09Jvx69EE7IFpXKYe/jnYrnh
	eEMxmxSRvCvayygAKtEub700h/cPfw6iRNdLCFodeh2B5IHB5iu6TuZSU6wmwPAtawUS4tjRQ47
	ft1vy/Rqb8A9LpEOS9Pjgdpn0xd8dA1E=
X-Gm-Gg: AZFdTZexWdhPL28d1GPTd/xGjrcd/9WcZ7F+SDD+inaQMxdNgCHLqNOn0OkQ8e8T00S
	XLzLehFll10p+5/t37BOjx3PgquCexboD4FFeibxOUlpTye1/Ki3CP3TqPnFog7UipPZYop25zh
	0Mj421a4t66mCCMfpasAlfRYRuHfeLq56X55KjqdAj0OcSwCVCkWiEI8ApGHSUPGQfMwFYo55xr
	vP7tnqrH/vCQRcKMF6dY5zBAZue6Jz7zZaQi+rupC0UED2AlY85+NNVwb0pRG14pSRS6xNPq4f7
	PEB7buZtgTsEEWGqPddVTbuYjd3vsdkOorffaUf6axIfVuEYb3uhKhzbhVAuABeJBgSxal2SEmZ
	EV6bM8hDCF3c/xUlDcsbnbnLpJVwyza3irH9N+8QMP2qWCSw4vx1IUmwt1SD8WwfqqHwacsdzaX
	1NzQJ1EJb1CBF/7v4NadYZkAghQhe13MCDyYeQbpeRr+kwHesSD4xHXtowcZg=
X-Received: by 2002:a05:690c:6e86:b0:8b5:5ac6:46ef with SMTP id
 00721157ae682-8b5f63635d5mr27254587b3.34.1796399273660; Fri, 04 Dec 2026
 07:47:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130221722.530577-1-deaner92.ref@yahoo.com> <20261130221722.530577-1-deaner92@yahoo.com>
In-Reply-To: <20261130221722.530577-1-deaner92@yahoo.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:47:40 -0500
X-Gm-Features: Aa3M54rYwEa0wXg6H2oWuKmAZt7zP341bp4NSbn7AgRE54nsOVMD5e9QbgPC4ps
Message-ID: <CABBYNZKvxQxWrwFDS413PDxR1MLP-QdpCi_CUBwoBd9WA6EFkQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: hci_event: Ignore Authentication Complete for
 non-ACL links
To: Jeremy Dean Clifton <deaner92@yahoo.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jeremy,

On Mon, Nov 30, 2026 at 5:19=E2=80=AFPM Jeremy Dean Clifton <deaner92@yahoo=
.com> wrote:
>
> Authentication Complete is only defined for BR/EDR (ACL) links, but
> hci_auth_complete_evt() looks the connection up by handle and does not
> check its type. If a controller sends the event with the handle of an
> LE link, the ACL completion code runs on the LE link.
>
> For an ACL link still in BT_CONFIG, that code drops the reference
> hci_conn_complete_evt() took when setup started. An LE link in
> BT_CONFIG never took that reference; the one that keeps it alive
> during setup belongs to the remote features request started by
> hci_le_read_remote_features() and is dropped by
> le_read_features_complete(). The event therefore drops a reference the
> LE link does not have, and refcnt stays one below the number of
> holders. If it reaches zero early, disc_work is queued, and once the
> last holder drops its reference, whether le_read_features_complete()
> or another user such as an L2CAP channel added by __l2cap_chan_add(),
> refcnt goes to -1 and hci_conn_timeout() warns:
>
>   WARNING: net/bluetooth/hci_conn.c:631 at hci_conn_timeout+0x16a/0x230
>   Workqueue: hci0 hci_conn_timeout
>
> Before commit a106e50be74b ("Bluetooth: HCI: Add support for LL
> Extended Feature Set"), the LE reference was dropped by the LE Read
> Remote Features command status and completion handlers, and only while
> the link was still in BT_CONFIG, which this event had already cleared,
> so the extra drop did not make refcnt negative. That commit moved the
> drop to le_read_features_complete(), which drops it unconditionally.
>
> A controller that follows the specification never sends this event
> for an LE handle, but the kernel should not corrupt its own state when
> one does. Ignore the event for any link type other than ACL before it
> changes the connection's state or references. ACL handling is
> unchanged.
>
> Tested on arm64 under QEMU with the syzbot C reproducer on
> bluetooth-next, with a temporary WARN in hci_conn_drop() when refcnt
> goes negative. Without this patch it fired within the first second
> (337 times, all on an LE link with handle 0 in BT_CONFIG); with it, it
> did not fire in 300 seconds, and the ignored events were logged. The
> reproducer sends the event every few milliseconds, and each
> hci_conn_hold() cancels disc_work, so the hci_conn_timeout() warning
> itself was not seen locally.
>
> Fixes: a106e50be74b ("Bluetooth: HCI: Add support for LL Extended Feature=
 Set")
> Reported-by: syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dfc4b5b2477d4ca272907
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
> ---
>  net/bluetooth/hci_event.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index a9b6a6ccaa03..55aa714c4d39 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -3684,6 +3684,17 @@ static void hci_auth_complete_evt(struct hci_dev *=
hdev, void *data,
>         if (!conn)
>                 goto unlock;
>
> +       /* Authentication Complete is only defined for BR/EDR links. An L=
E
> +        * link in BT_CONFIG has not taken the reference that the BT_CONF=
IG
> +        * branch below drops, so letting a misbehaving controller report=
 it
> +        * for an LE handle makes conn->refcnt go negative.
> +        */
> +       if (conn->type !=3D ACL_LINK) {
> +               bt_dev_err_ratelimited(hdev, "Ignoring Authentication Com=
plete for non-ACL handle 0x%4.4x",
> +                                      __le16_to_cpu(ev->handle));

Bluetooth code shall still be within 80 columns.

> +               goto unlock;
> +       }
> +
>         if (!ev->status) {
>                 clear_bit(HCI_CONN_AUTH_FAILURE, conn->flags);
>                 set_bit(HCI_CONN_AUTH, conn->flags);
> --
> 2.43.0

Netdev sashiko flagged that there are a couple more places where the
same logic shall be applied:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130221722.530577-1=
-deaner92%40yahoo.com


--=20
Luiz Augusto von Dentz
