Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590777;
	b=xZdKOdvcHci71YP1SSmte4hjiLbgZk+AEjz8dK8ZixchDRXlmxy+ZvozPip+AC+52M4K
	 P2ennnmogykah/UFlXPnzrRchaPa5BMlU9NqqBItNDGhsO7n3dIZZ5+TEBDohWeL6vHBH
	 fjdd2j6oPIfxvGZ3niFajUaL1Zf6bVhZtN+VogE3gmWl/NRKPBisQ5lT6+vTyZTZ1N55x
	 IqYyVHIAQPwG1x6r04UbQzz7ZXPZ4yl/K4cUjvMRVuxN1tTNzM3oFVgmwliQtNc3P9g4O
	 d1FGrOvgneyQwC5DBIJxBdkdNHC5L6PTAz8aEWh5Fkq+nlNgUBLybTDrCNOdRC+C4nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
	b=GzGBM6QAAyAKERrA5uyfzqlv3mVJCjI5b2EtXlc/NdE8k1wyfAd9VEYOupYD6dHrrxEh
	 IyWzSXRlj6XTqL80JsaBkhRiT3dD+ull6+w01NJpaHxpVLIFyZF21axHAH6dZqAV21fus
	 69UDZU5fjBMMPsC7Pt0Ky3mzOOO/pB79vi6ZnlxwNiiHRJbGTKJjuFeompc1PWRB+WpTf
	 Dej6eBxMwLNs4W7B/r9T59stURGtp7XHASBLYA2bhSJQuEeZx2JXxsIynjjLuihE7tqYB
	 J0wpkLhlnngUrehAh5uY+dvwtnhMdSoCouV6ib/A4DZ9xF/GQ7QiBI+0VeccOGFftKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23514606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23514606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b022db5538so3803401fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590775; cv=none;
        d=google.com; s=arc-20260327;
        b=jt06FHfPsnBpX/KD6M6bpcS1EPcKIvXad8U/OiaDtl98wDqQOcipyNs8mczNQ0n2dU
         QO06RAWIWq1abkche6enR+FXVlwOsgXNpPxepvKWYq3LKcp+ofPqeQ6V7dyk6/W1hRpX
         LiWapFxTLZYgwC6EQSQwS1foQ+/ccmxXWOkNXfZ2yuaQ4R6FdOgTUYhPHV6yKCvHE8nV
         knt9ZZG5XzWn1nYWqUMBJMDj5Ye43atnSDa+Hb0jEOCPpBJwnTwSwSknsp77Ulzq06GU
         7tz2oKcKlU5m2fV36FOsOH0o3eP4WpjGgfCCIiKRNGRPwX7yhikERxdgz8SEtGOwhidC
         7gSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        fh=QsWz7eHeQ/u8o61e0EEOk2v3dVn5cQIY6mKVki7YRC0=;
        b=Wd96Ee+5iTEDAcGGvfXkZUKMGdnr7x0zcTmLYgM74riDRKVrmpGL9FmEuEoZsirBGX
         +QXXv7gIBv5BRcIUGINfCL9Av+hLWOq9oXdYQD/lRMpPvIQbx/zcft9f/HoM8c8yVVWW
         mRmce7Ggr5HOAfWhnmhG+FlcI40GPfo7Ymv4WjGQCxfJxMK/quCnj/1tohp6X8xmrKz1
         3vPzinf7RGC6WE4EWqmbqzcjH6C1gY2Sb3NDsOgxo9Lh9eb/PiDgP+yLd/QvhrjQuS54
         QTToxm25niAU7lvIR299AazlH4GvGoaIwRIFWCb665tKbTgoMn39Sm+IGOxFNXtoYzYR
         5PkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590775; x=1797195575; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=hafRUPJfQHsPBCHKaBCQTbF7rs0QPZ66+LiJArt5soVB+qjneI4kGI/+0/zZ1bEaR9
         ghC+EvOQuJG4JyoeTTbkqmdyRsFkWAaZlj9kJvJLeqyw32fIZpdqKI4EcDg4kYyv4oER
         /jGegAAvENeSaNeXfCThpR1wuKeH/f4Dw9SVTySjkGqJqaUtJOM5Bzn2c8Ss5atSYI7p
         wtUAx3C/sOsX7rCzYM86eUsocWiRzjiIE2S31tyCuO0tNwatj1faQ5ZUKlJ+ViF6skbm
         tu0zjuTUkyfYOmySzN6idkAtErm+wLNLeWZlWwm7xYfXESgSOh8mNUmmZSo8uKGg8T4c
         2aCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590775; x=1797195575;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=un/HLC+nmD+FtkHORBCEDzq+rPeil+pJSMQYTV9Whbif5zI59PnrngxBeJEq5fANjs
         pfHACvbcyaRoeiRc9C8nXgSi2oy74owc+nf0Q6T7etg4veu1T0XqEh0I4IzFZelnv8Ol
         Ru4n/0h0fXTzFJYZAL5oiwO5kc4Nuy4v458P6gMcf8IiYz8pSBgRWZ66bA2NLYox3UAM
         GFePsKQndQnr6qSVzL1B2VfTwtGKMJtid64Gz7HG3DNC1h5EYA0JS09Dzd+k+8bzzTvz
         VsOEQ8/JNS3Pz8x8R62jTs8GZtEpJsNWp44m4c8hIqnz3H0D2NVW7Ae6XPR1S9w49sq4
         6ADw==
X-Forwarded-Encrypted: i=1; AL+hErH1FAmLWB4OhutN4Vjem9xSYl8hWqVNB93MmfxZeK3Eim/SCphmEKIvLEK7OiCWYHbbY+EJlFkzehRv9tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVnmbxuOVxJBnnD55bAcLona1jcHHwZs+o2ID7mTS07gMSM2Pn
	aE1RJAIjAqxnTiMnAe5XvyC1eMOWY3DO5mBpjwN2s7aZHIpTGHBAFwXDiL01wg+37w8045W+FvY
	AdUvkPDCRtTszxcNbZruJZWL8kaqQbtc=
X-Gm-Gg: AZFdTZfa2LwSVfGs8NKazAgjYcufgiq+ZjWY4N2ShGMmf5DmUtTllZBHMV1JSSe834r
	Owfb2yg8sydCA3x/OtTopiAhAZFUsXw21h84dbr513hn8IekI+x6SmF7YwbMOk9bYdD+ai3Pylq
	0i6LvIchiNxj0PLYrtL+Q7wzJ2uo+IvD0MuiozN+e+6Oei29JO+qyypR6mg/KeAiaYRMcAGsK7q
	AJvRgOgAhncWPoV2L4TEgeltJkpnuxD+5ubiUnYQ+MGy9MwxTLHxkq8Tp+zwquOzNELPdICnSl+
	IbSR1ocDh0cFNJ4KRA6Adrf/V9DglB9cwU6KviUDf7QILXZdguqCk+xC9pg0d7XAR8vXFDLwwRd
	as06Y7fQPRspk5LXtLtBz2bWm5ribDeNt9OkT1N0R/BL32ZotAjvSo0ec0snTMM9Tgc5yMFTohf
	kVxOPSr2M1yMLDx3HQ3A==
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id
 38308e7fff4ca-3b0043fbb1emr19550141fa.11.1796590775036; Sun, 06 Dec 2026
 12:59:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:59:24 +0100
X-Gm-Features: Aa3M54qMxi16QAtO1BAn7tZz_c9Y2TaoMc-GPziMFmGfyB68000NUTUAlbllXyY
Message-ID: <CAPcTEm9F+Cu2SQdpeYxK-_XrUt1G3xSEgeDn3RQT-tk-Bu+dkQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sc8180x: Add Microsoft Surface Pro X
To: val@packett.cool
Cc: jimmie.lin@gmail.com, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	luzmaximilian@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	alexandre.belloni@bootlin.com, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Val,

This answers your request for hwids from the cellular variants in the
Surface Pro X thread:

https://lore.kernel.org/r/4a7e0f27-60b6-46ec-956b-8897812622a2@packett.cool

That message never reached my inbox, so I can't send this as a threaded
reply, sorry about that.

Here is the cellular SQ2 (carina). fwupd isn't installed on this
machine, so I computed the IDs from the DMI fields with a small script
that reproduces all 15 of Haipeng's GUIDs from his values. The kernel
does not expose bios_release here, so BiosMajorRelease and
BiosMinorRelease are both 0xff, as on Haipeng's unit.

Surface Pro X SQ2 LTE:

BiosVendor: Microsoft Corporation
BiosVersion: 8.256.140
BiosMajorRelease: ff
BiosMinorRelease: ff
Manufacturer: Microsoft Corporation
Family: Surface
ProductName: Surface Pro X
ProductSku: Surface_Pro_X_H_1876
EnclosureKind: 9
BaseboardManufacturer: Microsoft Corporation
BaseboardProduct: Surface Pro X

Hardware IDs, same order and field sets as in Haipeng's list:

HardwareID-0: {b18eebbd-173b-57bb-8cc3-fa35af6c1763}
HardwareID-1: {fb1ca58b-d355-5eec-9fa3-405c884d5f55}
HardwareID-2: {858a14e2-a541-5074-a7ed-c0e3ca250540}
HardwareID-3: {a69f75c4-e2b4-5c7d-88a7-8f710f8deb42}
HardwareID-4: {543c4fc6-a4b0-58fa-a7bc-010641eb42a4}
HardwareID-5: {cc2bc434-a08a-59c0-85ac-2576ed611de6}
HardwareID-6: {4854a9b4-2482-54b7-9888-a9ee49902103}
HardwareID-7: {4ef0b61a-cdaa-5b5e-affa-b513f000a2e9}
HardwareID-8: {b07028e2-19c1-577d-a3c9-2eabef35c2a1}
HardwareID-9: {5d018db8-6de6-55f8-8d8b-4b773caf8450}
HardwareID-10: {db7e6e61-56bf-531d-b594-e4b1660d04aa}
HardwareID-11: {ca2e5189-1d32-509f-88a0-d4ebcc721899}
HardwareID-12: {aca387a9-183e-5da9-8f9d-f460c3f50f54}
HardwareID-13: {f199ec04-d0d9-542b-b035-209532a4d1f6}
HardwareID-14: {cc0aea32-ad2c-5013-8bed-cede6be8c9f4}

As far as I know, 1876 is also the model number of the original SQ1 LTE
(cambria), so the SKU-based IDs may not tell cambria and carina apart.
Output from a cambria unit would show whether only the BiosVersion-based
IDs differ.

A few more data points from this unit. I compared your v1 carina.dtb
(built with the smb2351 labels Haipeng mentioned) against the
devicetree this machine runs every day, which is based on linux-surface.
I have not booted v1 itself, so this is not a Tested-by:

- uart13 (Bluetooth) and uart15 (SAM) need qupv3_id_2 enabled, as
  Haipeng found; their parent is disabled in v1.
- The lid Hall sensor is missing. Here it is TLMM GPIO 121, active low,
  EV_SW/SW_LID, marked as a wakeup source, and it is in daily use.
- The gold cluster's cpufreq LUT on this SQ2 goes up to 3148800 kHz,
  with 3072000 kHz as the step below, which supports Haipeng's
  suggestion to move those two OPPs into the shared dtsi.

I'm happy to boot-test v2 on this carina.

Thanks,
Robert
