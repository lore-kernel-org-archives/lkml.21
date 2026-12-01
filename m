Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119846;
	b=Z4ePrcC6c4W5ikAfRKxv1MPwzneezqvYE01Cdof9AHndXTLri7wcf/nWeGjxOrYVEo+a
	 4Jwucoebqhn/ykQN+ZgaFv6aBOQea4VMrFTzX/iIRvXk2pEF0EXXXZiwTGGLiBblZ53Nu
	 7y7hG/kCF1/rSFJf+N2tylsjQnEubhTIiZssb5gO4+HQZGVuxQYzgI+rLejlYTvyx3ROB
	 Ty1ycWGHL+jEULpxo//rIphDhrEBGMlAAywcOxkdgq8c1fhLabWhr4pge3eD9qZNT0TVR
	 WV+Dd4SogXaY7qKA1RO9Nsp0Xtcb69+JpewMHJzeIMVBKUfhlQYoEVmAM+NGTQiiRyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
	b=y4lMGsAO4VC/QpX7l84bu+EFU49w1AThap/TGJ8THL0H34k9donXrRbWjf5XDg5eW7Qy
	 nbsrW7aQxaoqbrznqFWar/na3Js1o10sKh+vC6w+Tccwv+tXe7HS5ypMZ+UDE1oC7lPnL
	 +gqD/tvrdJbSII8C2Y9uFzGF2gOjz7UcWDAvvDmJk+erK2F2hfVXia3a4ziMUGfSm6Df6
	 /ExllNG3jCbjjdD8bEtsIf7XByHyNrk7rU35u8ya5aWbyOYJ4mTjPrXU5uKeUnCG63JcP
	 ju7I1djQ0KqEF+enJlzNKeat1wEJMrauYLFd/U77eD2EATT8aWUELDq1bMRYZkioW1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCfW152C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3040606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3040606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCfW152C
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso656518466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119844; cv=none;
        d=google.com; s=arc-20260327;
        b=JiJ3LIfoG8QtyEF9AKSFi5RUW9Kg/+49/VJGqlPPanVz/fAFJIjoVVJSyiX2GwrT8+
         xTALGRZthuzLd/idwiL2WpTmWkPJWYZPOA3K1KVnxVQRmTO5j3po3hBwnyFyXIahgqxe
         7tdqmcvwjeQSIH2uo+fmwmsi+bEny3VeSEEXE+B79UkYhtFYm6ILhxKzhoWp6MN1bne6
         LeHrjxKQ6nkBdeTsjm4gtG2C4I9q7EtVkYi5cUweBRqkuvrZhBQm1FzfuuIgzFdGw/ip
         Iq1lftZ9JXgZ+UA0LKYcM7ywrzovgc0U1aFt+kt4UsAsLAWfl+MkE8rC2zws4WQGf0pV
         RHAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        fh=qlYLK4WeHaD1OiL/7MRTdrNwnQOW9wkirYx0TBELIMA=;
        b=DwTF/QuYBa37jWKQ7WD9Z0BRLIQmgsZHwP4esxvJwgjdQFoSwCKwqjmlQlmtp0ZMTU
         mPs8zH9aDqQubGuffeR8SloLSAZA5k94RXhvN4r/FIDO4K+XEH7KaGP95Vrm4m1ZQA8c
         lkZfWTMiX6OQzpgLOIUV9jrkjCOkrOscVHMvWJK9NU2NdLJUO9VLaWaYAsP4EfHvKqHY
         JpnaBeyVDNKoKE6wU2lSF9/G/OqUczoFaDHFbAMacavna7LVWucT51v8NmEWrTqqtpOP
         vLngokJfAckxBGQPFHJaP/5kZfOm+X43hHc8zdb3UXTXr01mMbO/gli34KvkPQDfL7YE
         SD2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796119844; x=1796724644; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        b=XCfW152CL7ye2sarVlQQkJ52aARtHkqGtr2m4Oz1VtgEVaDkEewRPe5Atab+eP5GJn
         YqyfhnETwSibQEBDE8aN5HI5UlXaO2aQuXNgNiDY5FWN9G62BcWLAb4+QqY+RuUhmtxa
         Yv21m9LnobXKp5lgunpsEmT+uQhYMZSq+f3Fc/NYeUj4kmyY/dZF5L0lYCX0JDHRh852
         Ku6jhAaAXk6bT7Zc77zeCE9Q0Q16wHcqG+H549gz0HoFGtaitnrJXQRX1IHyH4wQoItg
         LHWz71xhS2mvjxBojdNWfDF7O1fAsfnmzJwbNUMMkoikYQ52/FU/FyjvpNqs2ogovAsd
         G1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119844; x=1796724644;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=35kDKhovsM7XqEpxWAWmibtX3Tr6gM4GFSsn8QXZX14=;
        b=UPXSHGN2ksXtyhhF19BnbojIxU8pMm+mBnaalSvjnPmhtnnB5Aej4c/qAn2y3FmZt3
         WnmfO09yd73DdYKsy8Rf3BFNL0atcd/h7PqjgCO1nWk+aMnnbwMjT1rth3aH6ngM2Cwu
         8QyQDARK3/TJoF55c+P8RFThJFUfoQObUJo0af+zEvlWIvKv0hKC0cwM06J4oClEGaFo
         WvEDNPuZD5kWdCtT+PEOqaLaTHSXe+lyFY5SCIIXwemxo7+gZsXBCnc1Cyk8ByV7SS66
         tr0AQYdCyFhZKloRTXMxXpX6f7ZrRQXzCp0BjrA9FqDZY+7kovvZZFNZGTO/CkmyI1I0
         8KLA==
X-Forwarded-Encrypted: i=1; AL+hErHXNVSmh2bkOgf9OLYXX4stZ4igpuqYuIIzW/+acR+g4ZC2fAK55Sg3+liwubUz5CJCIPByEWja0afXdWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lxOoDpZ6/Po6ZYTBRQx6sjwbpq64NA5c82VvOUEX7GseZnwgT
	BQac3chSUDZ81oaEO9Njn3AlsboxIDsNAEHpnzH2iKc0kP6zQnoCudGLoJjaHTIcj0kLsowDH6L
	r71J5E3C0fM93aICVF6GHkU2uWtD/Ttx8GS+e
X-Gm-Gg: AZFdTZdVSMBMtbZogyYaFRL92L4KOKLxU1i3/tRs+5sHIr8iuv/enX7vBQAPX+H9eLj
	XP+ZekFP1GtQ5mQ0inoSath4wLrxLoAEGOPnEaXpwOr438qFEpdsBZtAqtuT2C+FzwvfSsXeVnl
	J2nPBhmv2/KaRaenVlvJK+ruKFCX35NZpFas+rOfo7TwvUwHX0oozR70vjufLsdCJWtBczrfoyE
	PiXW9wSKmdPbMNvTEK3jW+lBXZ3OYxu3SsOZlrvxJQrrxv/xHU00hW2MJq4RqSWGw+ul/SA1Q83
	TaNyXeTahIpG57C7KN0nQoEw6Wu1e1wMP49LunpBhzU7t1y3XK5Cpcr3QrmcPNYI9/l8NkbP6D0
	SeF+Wco1hJVOlEXs1G1l6Tf2rBTnX9/mXBQA=
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id
 a640c23a62f3a-c513a420146mr2820689666b.3.1796119844162; Tue, 01 Dec 2026
 02:10:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127004822.8536-1-shindeswapnil028@gmail.com>
 <20261127083729.7030-1-shindeswapnil028@gmail.com> <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
In-Reply-To: <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
From: =?UTF-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
Date: Tue, 1 Dec 2026 15:40:33 +0530
X-Gm-Features: Aa3M54p-XTvfgnF1GtMILfSWA0SsGjsxzNKDLiI0JTKWaW3yj3bRlLAMtPoYOQU
Message-ID: <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on shutdown
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: kvalo@kernel.org, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

Thank you very much for reviewing and applying this patch to rtw-next.

Update: Extended testing showed that no rtw88 changes are needed, fixing
drivers/bluetooth/btusb.c alone resolves all issues cleanly (rtw88
changes are not needed in v3).

After sending v2, I ran extended stress tests across cold boots, warm
reboots, and runtime radio toggles on my RTL8723DE (10ec:d723 / 0bda:b009)
combo card. Since rtw-next has not been pulled upstream yet, I wanted to
transparently share the full picture so you can decide whether to keep
or drop 28f426f4ef94:

1. Root cause isolated strictly to drivers/bluetooth/btusb.c (no rtw88
   changes needed):
   With stock rtw88 (leaving rtw_pci_shutdown() and ps.c completely
   untouched), modifying only drivers/bluetooth/btusb.c (.shutdown handler
   + usb_disable_autosuspend() + HCI_QUIRK_NON_PERSISTENT_SETUP) fixes all
   warm-reboot hangs and runtime toggle issues 100% of tested scenarios
   passed without touching any rtw88 files.

2. Edge cases observed during extended testing with v2:
   1- Dual-radio OFF drop (when rtw_enter_ips() is in rtw_pci_shutdown()):
     When 28f426f4ef94 is active alongside the btusb changes, normal
     boots, consecutive warm reboots, and single-radio toggles all work
     fine. However, if a user performs:
       Cold boot -> Warm reboot -> Turn BOTH Wi-Fi and BT OFF
     both interfaces drop out immediately upon turning both OFF
     (Bluetooth disconnects from USB and Wi-Fi ON/OFF switch becomes
     unresponsive until the next reboot):
       rtw88_8723de 0000:02:00.0: failed to poll offset=0x5 mask=0x3 value=0x0
       rtw88_8723de 0000:02:00.0: mac power on failed
       usb 1-6: device not accepting address 7, error -71

     With stock rtw88 (no rtw88 modifications), turning both Wi-Fi and
     Bluetooth OFF after a warm reboot passes repeatedly without dropping
     either interface.

   2- Bluetooth UI toggle freeze (BT OFF -> wait >2s -> BT ON):
     Without HCI_QUIRK_NON_PERSISTENT_SETUP on the btusb side, toggling
     Bluetooth OFF mid-session and back ON left the Bluetooth adapter
     frozen (Opcode 0x202f failed: -38) until reloading btusb. Adding
     HCI_QUIRK_NON_PERSISTENT_SETUP in btusb_probe() resolved that cleanly.

3. Full logs, test matrix, and current btusb-only patch details:
   I documented the full investigation, dmesg logs, and test matrix here:
   https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch



I leave it completely up to your judgment whether 28f426f4ef94 is still
worth keeping in rtw-next for general rtw88 PCI shutdown cleanliness or
better dropped so rtw88 stays untouched on RTL8723DE.

V3 doesn't require any rtw88 changes and works completely fine with only
btusb.c modified.

Thanks again for your time and guidance!

Best regards,
Swapnil
