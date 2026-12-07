Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675112;
	b=cOKEPOFCCOFX4SnYxp/r8197vp9OSwy9sSc86v+Kq+FnxmQLYCSG1WmkThca1iNqDhtz
	 7OQTAQTXCZI2HKO2NwzgTIdJS9zRcK4ejtyakHAmcR1RqZa/lzRcyr8v8jHZoGB15qm9D
	 pNRWfTRHKvgK/ykeI5qFlqwlR59GCgAYKWFLqwJMWXHXhT1ByuwDtdZ1oLW4UxM8F8ciB
	 Ja7TQAQIweCfBLSm3CORF/uRX19+4KJu3gHd/NdJXOEycbpt2myza5Ry3X1zDI9x5LMG7
	 PddJP4xTCQGux0kRY7CN1GdSxvjfTNfC2n1sRnHnmfhgvQlO9lc2cRgx8Ahuxq+ceUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
	b=TS4bOKiPD8Q2jaFMeP/wA9iPaNhIGRt0G+mLwsy74nxajDUghpPbSiDiB5+pH5uz9msb
	 OC08bhf7gY2VDqIyK82J0aWn0kpCeRiF+fl55EfsgibOpngOgxPovuin38UtVXtTFUvzh
	 AO3p0rSa85aiOJjZDPrQmCTU4s8k6/D9/clMMVfz8biCufyttk88iaAFjugPAngei2DR7
	 YzbVWtuejAa5rvnMyibJXiGW81gg0hMkJo6toq5xvAUNySMjemN5Gm8FLU4I/i87toEI8
	 W6TjHHprGfZxh2vyfvG6+7LwMHolfZnDW0TYyhAhXwWXvYEwfCNHTl5EhBF/ZNdiPSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6B3606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5981c4834so33921617b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675111; cv=none;
        d=google.com; s=arc-20260327;
        b=Key2kdaEr3s7K5MlN8Ppv26kRkWdZQkCcWq7BEWRZWs5A85fNflUe8zUMzcCJGD4Tg
         AD26MmcSEjLETxAgHD4i8sbgLYbfliahU4G7ScyfY6FHwr62IsZARYrcq6awFUaFWR2R
         3DyZdsVV147F9kVruT+n8qwSbnGnMbjGfVvu+0uL0+AID1a/hSBm+HmDvxstigsdjEGx
         tw1v4Lp/g4s7/4RVeY/U2Ne3QtZmUpsrQOYRojzgq4RqduPAwPChTM1XIC4X1fSO9yh1
         GXaxATAioA5bx3nQmw+hz50mX1awhorA/ZHqedctnt3DzCuDywa+pZwBsAL4D5Mzz3lL
         6x9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        fh=XI+EKDBLuLPypVRiFn1qdkFI4DB/0dmGEeT2eZZ+Bv4=;
        b=HpfBxGVRvhtbDLS/hc9vN2pXysylFo5njiJfmkqObGTQkH936LFZs8IT3XV1Qqf4kZ
         KZfM70SAR/XlY4wQtSalQrtM4EvU7gP+4jWsfq18zX4lOOK5cErWZ1B/Zvro6AbqpaR/
         IvM44ooACRMhlSh69H/w2InIFrZaYFAt2bkBrdArRLaajH7wH3Ru6bzrfrejDELXOJp8
         4qHQ6OfTeHUrrXDmdVmWm8oa5b28OIOA7DLyRH0umZz8fgzYJEA0z2EdwJHRdgMD9P/h
         pQ+Py/wZJw5uDRJFzoEqFAbtSLKwE2ZVHuNvnaNR8+sWQnbL8mQ3cWAhUpDBSFSfW2kC
         hKqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675111; x=1797279911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=k1nAWQ7wVWIDZILUzYNdTOqQYoyoPGEfjWZiXMcRY95JF4MmMNc3CHSS9ZUlaMsbXX
         0QrLlsLEYDrDl9qmbMLnK051/1OFdx4gt/AiteA0xFLPKJLzVekA1L8FbLuKonDIEX0H
         Nko/Z9P+8Y/n0OhhXv6FPyk2fJPXnc1fpoL+x/jtihsg2ns/66qJC3DPUd4ndhK21rCK
         r/1uTy1NShhT4JzGBo0yRxee0zcGa01ISdipFrDbJA+nOAzA68+x9UnLrxiVSnrdO6I9
         JSrzon4t9zbGIbdEnpr6gGaHkSrsr0ZQ/A3LzAODvo2z0abBUiVX7Z5Uxh4jhK1/YFpm
         mgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675111; x=1797279911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=NmAo1Q+icRtyRay0R9KSNzauLo8iGF0aAoW8p4pDMSsb1dueeZouFaM+Oz4mMWEK4I
         609PQR5xJzhQsNLFb8BOqERQxCyCP1RB6B4VGS/QAb7oDsfWic9p133A5ptSfXwV5ZPW
         LzccOIRM1ViuCsb2ApliZmCrrxezi1MFgbu72VzM/oiZ7WEPNC9A/z6A96NL+Lp8R3Gl
         8x4CmEeMjUbQVkg/rBt/GVtadhAmhSqeoeNSc5GxUHXkoVWvFOC/6fpZDgpqPqBYElg3
         CMXCZ55/QZwmbtv/YceOleHAFpDtcfMFuoGuq7+vULOp1Tb3q/4Gb5XZ5NXmQPJHa97n
         6lMA==
X-Forwarded-Encrypted: i=1; AL+hErEObm1hb8VkNP9mzqGFzdty2Z4xWDsImjJZoCK4juZq3s5fKo6BSKrNvrZ7S4xLc0ooyk+nT+essxoBhMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgDu75HPprrImLBOF2lppHhI4x1IefAyl6wNL4lhvcFTdQCkau
	xgoGhuuDDhxeaQu1+VAnQZlK1/2VOchVJ/mQpcj3hp7x/+YeUMqmSmi6pTxjPG6BYqCFBoU/jbf
	9fsO2zpJMo9xnWBnjHgVWYaNqzLEuxLQ=
X-Gm-Gg: AZFdTZcKssf4CW0/9pHAH4hlM2dO+xrJw9LrOMegzbtwJ27BUYbccpGSEsicftjVstP
	nBMJqVTpGRbq03/jnOX8PoUi/cI2YyfvXREggOSy77nSa7laEmfmE9VVC5HFNbUgifOFGQPkI5v
	GTKqFKz1kLen9mtVQvIK9JbmjXZ6zCYlKbCGyz7R4FhALoGfG+IT2tyxeqpTDKM4NSrVrSpdDCs
	CRViRG2OvrHMDbabb7YSJVxXpawN/iGOfsVGmQ5EMlsfIN7S0jV1agq24qzbtFuTyA9+Dau0Dcc
	p9H1094OsV5vuXrn3KoMqAMpI5w0yY8uByzaDY1UmTJ438pFeU+LIoDDCBgqmrBvVhXrJEWeYnK
	XqlIM1Yl4PFS3KEGOFgygban6thm6TwzYh+II6ECY65JUvOHcqJvdQhvVu1HnH3Pu9pNmC3E8f1
	PcgrmIeTrTXkrANzGQClB6BsYLmyR6OyHasRq4u+zo9UkTrzk90giKZuq8
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr52201077b3.41.1796675110907; Mon, 07 Dec 2026
 12:25:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org> <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
In-Reply-To: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:58 -0500
X-Gm-Features: Aa3M54oCXGw_XMsNmqs7nwTL9tCuGfLm37rppdwHAfFi7kauzfsly6-_667iYYM
Message-ID: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Mon, Dec 7, 2026 at 3:24=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Lee.
>
> On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Bluetooth
> > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > reference and device teardown serialisation, Intel PCIe ring index and
> > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > lookup safety, and Qualcomm memdump work cancellation.
> >
> > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > Cc: Alexander Aring <alex.aring@gmail.com>
> > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com=
>
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > Cc: Chris Lu <chris.lu@mediatek.com>
> > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > Cc: Ho-Jeong An <tedd.an@intel.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > Cc: Kiran K <kiran.k@intel.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: linux-mediatek@lists.infradead.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > Cc: Sean Wang <sean.wang@mediatek.com>
> > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> >
> > Lee Jones (10):
> >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> >   Bluetooth: 6lowpan: Unlink devices without allocation in
> >     disconnect_devices()
> >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> >     bcm_device_exists()
> >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> >
> >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> >  drivers/bluetooth/btmtkuart.c    |   3 +-
> >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> >  drivers/bluetooth/hci_qca.c      |   2 +
> >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> >  5 files changed, 120 insertions(+), 86 deletions(-)
> >
> > --
> > 2.56.1.915.g69d5ec7298-goog
>
> Sashiko flagged 2 problem with this set:

https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org


--=20
Luiz Augusto von Dentz
