Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405986;
	b=iN6SPqqnZ1Nl7VL5p4A//1/9EjVl3jOF3jjUF9PuK/MaYCVD7hwH2CfeV1pTWmeIz5Fn
	 I4dUDN9qtcYqauy24dknmZf1SCsFkG5wDZSW0phKqnviyve9b4s3lo4qoLi4/RqgdQ5n9
	 q9iyMtIu3otZpxhTl4+GQ1hrHzNqpYiYJA096Iz52nNN+y0jHA16Z8UhbgwqFSiAgXOMr
	 EbtLj+3l0jOXXjEJJwFXd6QW/barT8JIyOyouJom3FEs4ir3bQclu8yy8581TgzUKmooF
	 ed8H38is/OOIcDn08WdGdWXxjFeF8BFuUGZZKtC+xXtWJ7mbKdTMIL8URMrQ8g4oMvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
	b=19vyBwf3mSlsmns8N4WIAN2WAaLSY4rHS1rClDVCRzlBmN0eX6wo/P1cx7MGhJMFqPM9
	 UQg5dRdED8GuOba910wbAgi9kuQ9WKYqGJxx7Ohss4CeU394h+I5EsWMPSQlOMsDay8ke
	 vagUlMs1brKHq3aTrW8dSszdDMD21VEDNDKn4yXtYP5Pjm6AgJxrL5st0w5X1DaeB4bci
	 coj/FIxfRthpERZRe4r4kim4svToQL5ak50Z1QGyfWrO2azQvM1imPi/R1F6yJ3RHlp6m
	 g2qZd/UgyMWum1L9lAYGWkfYTJBRk53a7G9xOm42997wTmyfTrM4CRTC3kAdBBWM7QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A56606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A56606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-721abbc688fso39660eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=p75b4XTtjUUEQFk4LlX3LDsxy6aOinVleL7nN4HE72DL8ft/p4d7sVh/zp5NJG95s4
         y+dmUqtenQ8/RAyNrdc/AbAixAXqQLQL1wPMjj3QmxpRv8W3fFtONs8So5LVce3Xl39D
         HLlUhD30llzSS+ikBrZxb5AOLtcLdy/WlZXiv8idKRtXaeu7cWPNmcW5Pfiy//jB6cPe
         Dd+bJC0EezFJWNGuoWAw3VIPJGcCJ1c4vCDO7+5lcLKBJJoVVBDmmBjHNbzpZSIZlstj
         r8M7sHpyr8NeLAA7azuen2JixBOc1P9z4l0jPq/RSEEr2rrRMxx67wU/hvJ/oXOYXEPS
         nmpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=dK0hspqcqVQv0R9UBJAZ9Jz5SoC5eERHda4Ru2dBMfE=;
        b=ZCLSaaRDRnSuPDjxaRxPO//FWm2DwVvImBeOOVPa917pnA0nXPdm0jB1p4/cp0u4hj
         Hxhu4spr8ZkZsODGiiyHV5UhQPxOvTnejejRvSMprh2iwjTTLnZpvqFB4Bi7nBQua8vc
         j9UohSAUILuUcTvWQrB7BeNO+qLP38gqury4tMHo9GOKvcCjqceeY1zwuX5rB0q1vw6/
         +iXawCujsCkOqrdk0HusY8iRf+d6nSnaL4jAV/EFPQfALUU9mWBFluL/zTzNIjlpP2sF
         orveAvjkSsn7IcKkewq7tBZq9dUIHNjR9x2swXR7nfsqCATYucKGnIqFP835UPH56Oq/
         TMWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=JLHWOFn6JpT6TuUZAFyXR5l8po76O0/n91eDddWFs32gsWPQEnrbUrJer+dFW2upgw
         dCIAGdgR+ikKHPpRAS9f3DslpfxY3WEWP1ZG5s9f4lWhZHq5ShFw0GHBJ7ko2OqNvc4Z
         ctvnaHJjxBERQ5p7zotVg+7PtcZn8VN6TVrUY8cM/q3Wpy8ljM3T9kLRm5Wp6KoZDRaw
         I/P+CCRD4xjm1h+unbEwkrJf2cdOZtdAF+xIxhlsVuRpo/ePJf6ADjMv4+4wutZ4HBym
         SQLHxZ/gH7AbtBWxHi0e+j5aXDxIp4zalU5rBiNNzuKO/X+QefL/EZRXpCNqX9l/9yqG
         xP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=04uv02G8Rn976z7PBJ5g3aHG8K0Qbc9FxyneHFbhGBx24iywqNse0jwnUvFV5KdD+M
         kpfCNfNlZyU94OBjSp98iNE0Tg6junIoosZUBfgBEpflnukThOh77U4bPeaGPo2t5ONR
         RM7SHwfDmi8cOBtZywaHoP513178iyq7Un1UBjmhGZsu3EGbLcT1/vJeBr037L9I9Bsh
         Tm163VnFAbEDB4zrG21Aj7ObSBDZNnVkUh82USMYHspCxEmBZjLPPZ2RS+GI2digqYMP
         LpZ7IYeXGIK9JTv6z6mQes59hyLRwnOz/BSxUnN2YkcrzYSsjVw6Z7wSfAzJuvU/IB6o
         nWaw==
X-Forwarded-Encrypted: i=1; AL+hErFfKD251XKznDPGU3omUrDRgAqyTbZa5ItyAZjLt6Wnb+cZII4Bc3bf1Juq5XKqyGnCYyPoI8bC6RAeaAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhRQikcKi9NMXEE5v8jCAS8+uDALtm8n5ReVL1p/33JTIVpkG8
	Joe+Ojg1t0R2wRY23JdcaSS3XBP/YCY13GzQ6Jnssj2w/wyyzQ2oavJVhtParj9sOAielY2gdO1
	buGldnKBA1Uk303LiGYuk3WYPy9knnfA=
X-Gm-Gg: AZFdTZcgqGWQmYqFaYOHE+aKY0q5GF9EGsbYkgNpmBDbIx67a1/M8MKEXRNRWHDdmZP
	UbwfDrjZiPAQE9rvHCvSzb6bGk+weDRUHUenBPl7/C3uD6ETdnjVg//ZZ8m5iWpANZuqTHnjgtC
	y00d98huFEqL1XrFSaWht+mjN4d5EOXhGZ5HDiF2lHEV61Fc2dyKgUHIh8Z0olGjDTWDmKcogVk
	3qQEr86g9sy1boFdiZYa89lFmX7ApakbAolqruTLbEqAEPsFCQUL8h4Jve/EEQBcjn0NaHzpFPy
	3pu89Rq4AuSkv2QnrJfgz5YRKpLv3+wxUCsgj9jLW0bvxLuhwWFbkLC8bNJP56RQHV/OQASfb10
	kPqdpZJaujelgA2biudky4bHit3d5pmi6R6DO/upCU3iH0hXuo5C6pwDSoBN1XWgCb68vkUXXz5
	8V+X+wz67HxyoVW3G6t+xaImON4bFeL5j8eD5wAYAf5sDq1GI=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim
