Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746570;
	b=KnxzSOieHDq6Fmc+GknsvlFqtWWs+Tb7BIoIBGj1oAsuqxqSUluWeQzvJGIk+Sf9xMo7
	 3UktZNaWFiaVGzI6RzoTb9V52a3wuu/9+H0OMmmNo9JqX7VgAmFkTzxX1lqaVn00i73af
	 4pp3gcn1Gsms7u+rGjNrb+sMA84j8Uq5ovpLqZT4mUxBjwmk981bQtJdigU1LQm1l24D1
	 timAKRCkIrrbuFJF0FkasN5diFB5tzNVQ65mgno5WzdKN5qE7xfhzzb5LN3v78ODoqdPj
	 K2FZJ0y/bNtCQUiYueaXwsbzy28WS6vPg7y63Zvx7vmXl6TfxmzkBG6Jem/SDvPHr+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
	b=j/KYrL3GNIcfStTbSpdFU1znVVhQ6pW0rgWsdX3NRU+mn7geyMggIJyVq7QEQ5Iruke3
	 pF6d5lBV2zErf4ztXh3S95O5DVOOtxLv3rJ1jj/p6zFOlxA3E7rpR7IxzmXExFfZ0e5vN
	 A59xCN+WVEUqs7HCYqUurNoXBHNrTgd45GqUTNuxKq3EXBFwqFeIkW0Nbn3cUDA0FSZUR
	 Oc4UqT3ABeYAI9garJiV9voU2w6i9DHxia9S3fHuD+HDCKZMEzRqeIx9+3PdWXc2sc+rI
	 k8hzjyprRaCwWDKmFSTXfRSbGndfoaM/NpifyWvL0X3YCsnGnIRrcMvHQGRqBh6qz3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXlJPWcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216F2606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXlJPWcF
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51871c5c4so8303247b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746569; cv=none;
        d=google.com; s=arc-20260327;
        b=eCcT1bob24yLccAIB4eYt2KiaszVv385RZH9M2zKmXrYJhJtpuVh1+6XDOKd8ZKvto
         GK8iiDfDf77KJmNbFCxJJ1RGWYqXTlvgG6ncEL6rxBWX7NvH2sNuwfPYve564DpIDBJj
         /CbogABX6N3B5gpjv1tRD55akRxUL+ANNOOeYDwMNEEZcr1O8NjK2v7sqYTl8SX1uS7O
         kSaOLj0K6v8OdfyhJZ/54WnFLSwLQAIPiELdTgsFkP5AtgCaO3LYsKbQHzdNsyDGsPC2
         fwL6CpKglGQHgWJnhmCOnaZMuASWSSzgVF4+GQXaxkPBUCcM+0VuoQ/pudDX09QN7vG8
         Wq+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        fh=WU+6eWP8AIGAuP8Vq5oEt3S1DtSO0cUeE5Ew+splU2w=;
        b=sn0ztLRZaIvLg4hEtWlVyAdiUqFB+TcingZ9OSppw4XxoNkAii2L5v39naqn8xDwWj
         PwLTsSx+4UmlfbhCYgLlB5rbFZ/5y5297POxpV2JYIKLvn7trnq9isPFFz1ZW/5Gv4T5
         IIqd4MYyPrLDIyhyKgftzOpAJQ8LDolYFfgJS6qFlRTy9Rwc0mLKLSpKB49Kijunb7NJ
         apXmFUTTkM+ONPOYfSTSa10xqp6R4KBj0wUYYzCZQufbyLBUggvSfnPs+WTzb8GjrA7Z
         2hIDG7zQBbcVrWaSMKMkX+ebY+JmBNaShFXg7s0Id3Yye5N9Ty3QctZ998zmf//pToQ6
         YEnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746569; x=1797351369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=CXlJPWcFriitj9loEbAs7ULCqLImYVrqxWmX3WcsBRUvE2ZDP6V1k1cydTxTGzNJA8
         JpciTWC98AhNHgaIQhum9CufDcTMtJo5LY12QBnNDq3ZdDUpynFTPsGmMKJ+Mj3L1ZP+
         jPctOaXdXNdFfdMsC67g6SAKb/iB56H6JB9UhYMs+So6EQ2muwxiL4FtAjR9VfpsaDwX
         CLqEw4bXKeyjcToFMtdwS6OM2igPWLjEqBpYOblPz2b/MKUvf0xeST4f7DU4UehGE46l
         4Wye69vhUzHL/2vZMvBhmn7GdErkJWgVNgf7anSJsJ91X8uNx89BhPLyjgsvtPfLfMxq
         Dmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746569; x=1797351369;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=rBr0RziUrAGjQwEWolQ4Ba+6iGCQnNnLdrt+zI9s+PWNZuTUPafU04aadfiL60LktW
         OoK7A8DND6uEMyG0ttmZwkPZwVvGj/rYGQaSi+8yuVGdYEebiPX985AEucInEszUVkFY
         uBIFtDuUWYE70XfB9Yx2Yoa90Dg9XW0ie9IBjNu9fDu/YYM37SBCyeV997dhVseahqmn
         uiu4nA7VkIKSDfK+43U8/Mep5gpKDl3E85EVC9X/1EatzwzGQD0rCuiUREmL1EsVyXXN
         r54O2mAcNUG6RkCVAGeUSakwHJp3ahALIOvqYkskSWrHh+IKyz5wVVR0I4EtIN6TuftH
         BiKg==
X-Forwarded-Encrypted: i=1; AL+hErGEgIRQWJCBaK5h8Dh1dUluP/VyHfDSPOafmhvvfc/oXQkxHp1d7sylXqvli0Bp7hgwJl02+wUoiZ2Rch0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEChZzPl8L860Wfy+CfPOCr1LHukC3DKmPVXnMJn2zZn5+F6EpW
	txltwveOaBFsllmuF8gsusb2GNhAb+k8dLuEqjez+nDKE3TVqx+HOtdpmE6sPABIHI7hNfIYeMZ
	5JqJYUqLZaIlhZsBFzXJ5BcrZvGHQi4E=
X-Gm-Gg: AZFdTZeYBgqsO5YmjjkG94mfLwWm1fpKkUt3e6L83oDELJGAr/+4bC7w1O+2/Fk4DY2
	0pi1WlZowv+ZXplPnl4Gbgy2hnbQEAtn/36hrlvxZeG47NMPyIucZdSqRGn3DaAff9cAeW75Zfu
	VgMZACb8F558WFwdo0toltfqngQkAKlWoTIhge+6d+sHDkTDCStimXv4BfbhuS/hzUFBgKTvPx+
	HHlWy5UEA2cYdNbt7h3gRKmr1adBujb6gldZmK+blAXb025eLxDOCs6U5mv0l+5bmICqEhSpRcu
	SOM+fuFsirG5kiss+6z/hjt5GjVl5Wup74LyqNzZP2H7weNqWoFuqa6G74upPMnxaN+mccyuHdm
	puK2+9TptVsWnAzHQHGAil0lL+z2ekMuSlN9emD8V3leRREsAK7c1IeDqpl9icwScUMTQgCykQc
	eEEyzlRTjJ+Iklr18Zj8+t8LedirpGmSA9VOXJMd79N4oirUD3Fc74GF1u
X-Received: by 2002:a05:690c:6606:b0:8b3:b01:74c3 with SMTP id
 00721157ae682-8b724e85348mr15554027b3.23.1796746569001; Tue, 08 Dec 2026
 08:16:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks>
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:15:56 -0500
X-Gm-Features: Aa3M54qVgaP7F-kRKH7mq2703WFfacQm9_zct4LgRrkOeq_3XxhwKG8s3oPv0KY
Message-ID: <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: Andre Eikmeyer <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andre,

On Tue, Dec 8, 2026 at 6:45=E2=80=AFAM Andre Eikmeyer <dev@deq.rocks> wrote=
:
>
> After ACPI S3 the Bluetooth function of the BCM4377 comes back without
> its firmware. Patch 2 probes it again after such a resume.
>
> When the previous controller is still being released, the re-probe
> registers the new one under another index, which runs into the probe
> return check fixed in patch 1. Patch 1 is a fix on its own and goes
> first.
>
> Because of a hardware erratum the driver keeps ASPM disabled on the
> whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
> which holds the CPU package at PC3. Patch 3 disables ASPM only while
> the firmware boots and restores it once the firmware runs, also after
> the re-probe from patch 2.
>
> The Wi-Fi function of the same chip needs the same after S3 and goes to
> linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
> T2 Mac chips".
>
> Tested on MacBookAir9,1 and MacBookPro15,4.
>
> Changes in v4:
> - Rebase on bluetooth-next
> - Patch 3: restore ASPM when the probe fails before the firmware runs,
>   keep Sven's Acked-by, the change only touches the error path
> - Patch 3: the commit message says only that the package no longer
>   stops at PC3
> - Add Raymond's Tested-by
>
> Changes in v3:
> - Rebase on bluetooth-next
> - Patch 1: shorter subject, add Sven's Reviewed-by from v1
> - Patch 3: add Sven's Acked-by
>
> Changes in v2:
> - Add patch 3, keep ASPM off only while the firmware boots
> - Patches 1 and 2 are unchanged
>
> v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
> v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
> v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/
>
> Andre Eikmeyer (3):
>   Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
>   Bluetooth: hci_bcm4377: probe again after a resume through firmware
>   Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
>
>  drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
>  1 file changed, 92 insertions(+), 11 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1

Sashiko flagged several problems with this set:

https://sashiko.dev/#/patchset/20261208114537.148960-1-dev%40deq.rocks

--=20
Luiz Augusto von Dentz
