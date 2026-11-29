Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795924995;
	b=HlMfPG9hFuvRqVV/reTLq8v/LxIwhD2mOAgsWU+9YM9vNNyFH2b1a8anJXTcsLVsqetY
	 1TQ1dBaNqNNc6WFRofD9i4l3rwtBBq/7i1DkZjvU8gyShcFFNOQQE24jDwovmTxLKday4
	 fw2ulQprS8uMeFeMx5baTUXHe+Nrf1KkYIEPHh8UkMljgP98QQBsmMUurfK5HVLNkerbD
	 8TKLttVvyhlQUtAX7RwpbbhcsNkI1WsPSaCAaroEOzKzPqS9Qsy4i2Gs6spVQ2iPyPIRt
	 miFkoepXyqM241IUJ1hhvDLQrHff18n5/ZbJOPUhk3EPvQyvMMkurGdn92FsoER6kvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
	b=VNLVc2BXbNKxpgZVd9O9u6Ke/un57o5f336+O18AJLb/xaSH2EtIQ72mrLhFNwUiJm1c
	 45k6F3yGfMjNR4VAsunY+HDiASlhc0r5Yycmt+8clzHGLjM3qS0MfDOm7o8kDBg1Ngsxa
	 +H8LYy66CrMGLvYKeewGNGVqDTIFbsYxN79LTFMVAj2zhoMC02fcgNW9VqffnNfrAOuam
	 cuL68obI0Im/nHl+yfey+blltWojhpWJ3UfqO1jC5S5VNvWWNp1FrrGX6aAd0RuU5uFcQ
	 1qyMkprJIFmSOcDLwyrtks3uQtCrOCJ9NlKvYpxK4IPY3H81X5Is/RLk5xJJSspfv6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIyjzb3R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBF8606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBF8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIyjzb3R
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4c685c751so81763607b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:03:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924994; cv=none;
        d=google.com; s=arc-20260327;
        b=sXtQDHDlRMhlpCFWLJNusZAGyOvbeWtcH0c2sDYNIVYiHyUOQ9Ww28Feg4GH/czg8J
         EsmCRJpsLXwNBDhkjj0fsPZo/NOzDzedcOHCZx9N5xIrwRl86TkpJrn4hAwLM4rO7JDa
         Ifw+7HcHRwMUogiuIUHaBXoBVzkv95GKJ/7KUbYsifrxoq3BgfbnJRw7GpRojDRWosMd
         PutnaZSQ+SfM0GDkOdHh31Xd/COPrK8C2rNcT7Dz6MIxor2RM588lSjTmRcNc3EPEY7K
         0LvfvkDBUq+KEU3gc4xKvZgbYrbyyATMldCnJbLRpdQddcnBJf2duv/EUVjUMvu0K4PX
         gQiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        fh=3CtgovqZf5c/1JKR3iAZp6QmbsNlMlpx4ZVnm5YpqdY=;
        b=NAD6Xhfs0D8HkK7gaq0EQSe241ssEC0toEFn19HtnpGPjlAuU60UxZUeYJ584HBlU/
         S/aLjCnURfImdyTeyyB3gAiExjGHZq49fwOSqRD9RZJuaKRn+XowqynOkUkyUTtf9gYX
         PNP7m8K0npSO4vgaXeaO4cfW2mmsZ4tcPQ5Thh0Tk9QI98bsMrLirACpc3VCZ5NE1HZ8
         mWbSLGfneMDLfDLSZGILmpAW5nsfMXyDhFTwVGp0U2J8AJjxlAzT5fQ+Yw30/uaIJg78
         ikhhaiitLqjDRkdQ7n1DiJOAaSHkkD3/dJJQnkZzdTwSLCSXsWZ2SYNe85QI5Yb3xSDD
         BzQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924994; x=1796529794; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=GIyjzb3RF/UIqB4u94MLoT2/htwnCOOWh+ZI8BNrvQKnXlXyz16l/qHUa2nrZCxk9j
         RNYPFOSuMpBKxHsEhAPq5bKs9qIYHqVFST9i3wIiFEg8l5CLL6tpSuwycO2T0EFs9uQd
         C+/mIwndrpYRyL1LEUR7lC15TLLwuTVc/3qW4wY4I7YFE5b6pKuiIJ8P3V4KLSxKQkyu
         TSgsOuiMC8vs34YibG7pfuZ9niA2iDEw3y/xLSLd/K0AayAgqiJNVGsYAl2AzDD69CX4
         MjSYg4tMiBAMadsD/YB4eRgGTU9sslBIJQ1l8vmQWsAVDNXjjjCTL7eJpAD2poO0AiPz
         L4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924994; x=1796529794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fmpuwKvTEvz25eiKUujf6BSUV+Guj9Y/qJwb4i9yR2k=;
        b=o6xwh65M50yFpbAfwrLmoDFWbjRkKAhAPXqTkzDilvMklnT88AjTYiiIrxbwRZv0Y5
         lNmTtyD091ntbAluDO7Q/AhTNCqGRijnqml79S8jaL0BVw/LL+dgwmixaPunnk4SRO52
         bFz0tGpUe09s7UPq1OM3VvQJtsjfRtll833RLQU4pZRSXdikVmlmLG/6JFvCIjxRpFeY
         /HE6R84k+DgksNo0NaWK6LDafh+8kpBxc6dHVGqhx8uSsBA+ELt5b6zNT66uAobfuLLQ
         ebRmzjZHUT8VvuVul7VatXUrglcTU0inper6L+W9wCz7FoAgN/IIhsNFeWG8vlRL88lo
         m24A==
X-Forwarded-Encrypted: i=1; AL+hErEaRMgsAxSLqPFeO/dEBekBhDFXK5LEYK3d7wpCvbjsY6YkGfNdUuQ3R9iFqhqIoNdZ57RVLgGqALOtWi8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zyr720EpZfLf3LK/W847bnebpEtRIrlepIT5qgCofPPhXBVDZ
	CGZzar2Msckm+19qHbTYet527OM/TIfvoJD5AYy6usvv3tX+Xy0xqNHqvcYWzqITOe3jeze+f/L
	2NrbChUrrDB9jWsBTmVhp//Ocnrz2KQ==
X-Gm-Gg: AZFdTZdoFEMNYk+npaCEeN4kS7v+ka86FfDDCUX9w9IVpvS1luXDioW79tpEfniFwcs
	UxfBas+aP9G5BVowtFbueKMdnyIo3Su4oXYdgp8+5GZ5kBDmPznYj9XY1M25N69zU0TDj37l+P2
	2inXrwwG8Bg69fjhp/ZK+57L+jTzpdtV1zmIj0qUwsRqHZqFMbGgDyfqmaHNlvZ8qNcc7mQfbJ8
	BbmqIY1GSq0AEaxtsaSwkv9atHir8DsisqVzYKkZre8XngfWoynE/uuJ54z18Vo+Pz0ZlOUeWDl
	fhl2CKlLWK2dXqVLBlUjZnq8ZEunMOYRzNOZiM1KFyiCYaKC1WyjEnhuliejzmTfUHXtwVyK1C5
	fBG7/UL7XR9LnJeBuFl92WEd7IRhLEdR+YD4W9HolmidqZkLEQ1CjeGXYsAWSG0y4hdS1pKiskn
	DZR/NdnpYdj/OOCJE=
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr108562607b3.61.1795924993762; Sat, 28 Nov 2026
 20:03:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-k5c-dt-v1-v1-0-d9681df67bc0@gmail.com>
 <20261120-k5c-dt-v1-v1-4-d9681df67bc0@gmail.com> <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
In-Reply-To: <0750993c-1f37-46e1-884d-a4d2cffc76f7@arm.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sat, 28 Nov 2026 22:03:02 -0600
X-Gm-Features: Aa3M54pUVWp2uJSrFhJnDH-vFpv1JD6XEgQB4yfyaYTyJSla-XCJ4kgDGrXaJTo
Message-ID: <CANxy8yTMfgoJXdqK+FY4kyZzv4M4y-5Bi4G=iRj9XVfd-ZpGRw@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"

Hi Andre,

On Thu, Nov 26, 2026 at 01:05:26AM +0000, Andre Przywara wrote:
>> Mainline has no binding for the AXP707. Its chip ID register reads 0x51,
>> which U-Boot's AXP803 code accepts, it works with the AXP803 driver, and
>> the vendor device tree also describes it as an AXP803, so the PMIC node
>> uses the AXP803 compatible.
>
> ... as on every other A133 board, so please drop the lengthy explanation.

Agreed, dropped in v2.

>> Not described yet:
>> - Ethernet: the board has a Maxio MAE0621A PHY, which needs a driver
>>   that is not in mainline yet
>
> Is that so? In the v1.3 schematic that I am looking at, it shows a
> Realtek RTL 8211F, and also the board pictures on the KickPi website
> clearly show a Realtek logo on the chip next to the magnetics and the
> Ethernet socket.
> So what is going on here?

My board's PHY at MDIO address 0 reads ID 0x7b744411;
a Maxio MAE0621A-Q2C. I even checked the V1.3 schematic
shows RTL8211F. I believe on my board the part was substituted;
other boards may have the Realtek.

> And besides, even if you have a Maxio PHY: how is this clocked? Does it
> have an external crystal oscillator? Or is it clocked via some PWM /
> clock fanout pin from the SoC? Only in the latter case you need the PHY
> driver, with a crystal it should work with the generic clause22
> compatible string. Once we get a driver, the code will auto-detect the
> PHY ID and use that driver, for a potentially improved feature set.

The schematic shows a 25 MHz crystal on the PHY's XTAL pins,
and the SoC doesn't clock the PHY (the EMAC-25M gate is off,
and PH13 is used for the RTC's I2C). With "ethernet-phy-ieee802.3-c22"
and the reset on the MDIO bus; auto-detection works.
With the generic PHY driver, the MAC failed to reset
("Failed to reset the dma") on 3 of 3 cold boots.
Debugging showed that after power-on, page 0xd92 register
2 reads 0x210a. Clearing bit 8 alone (0x200a, the value U-Boot's maxio.c
writes as "clock mode: crystal") fixes it, on 3 of 3 cold boots.
So even with a crystal, the generic driver is not enough on this -Q2C:
a driver has to clear this bit.

The updates are out with v2.

https://lore.kernel.org/all/20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com/

Thanks,
Rajan
