Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830133;
	b=EJrHPyEeSLgklg7NWJ8DZY6IUAY56xR6YQaRGZv5Ge2xt9A7ZHuWbdMTIq/C0z8/Q1Ah
	 MXIx0oLaUpqod/wOWPAXsyk5EJT+HHfa9GNcfCG6FpB0YFeBfs1aHbFU425cj+fp+LRpY
	 fLz115nGPKlYfD3uqEQ2KlExbXlSHR7+nAy1phxDAT0WiYUQjIJj60YZ+s9Yp33b9DYor
	 EfL8mXH93VWhFmC+pKwtXeJeqB0nzBmzqcGDEBF90hM2W6iYOkQGkWnNzrFLDauo5/f0n
	 8nqtN5WguOolFQuo69k/OmT3uIG3wo2Z1oHKhkT1URP3GG8/nXiBq3688Vu8gjtEi0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
	b=bgcvWtdtSvNC7h7bn2txq+hveTkzLCcXb6QOhFGGxg1zyvsFoR4lSsRew+4j1qkrdMBZ
	 RXCx2vXpMSY54T9mF65XuVDHJOqrAz3CR5NKgczIr5laBj+yAJ8Zza0C4mLofKzx/O5sX
	 ePPqDjYT/bOPPzYeYDqZXXRcgsj6eOcloDxAXlJCswbga5lJZ1nTSaWHbmv2uzsFQ3Hrh
	 UuuPQ/DhAlVzd4SXEei2/AH0T0nSetNuJdLtfrc/wg+pdk6dTZcwsMONFEbZZTKiE23+/
	 aBLHhDrKADFoiTvfdwyGzIaiP3x05HoTj0/SubiE3Mj5ydUy6cFACeBuUiBPPg/SHdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5C7606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5C7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso14064520a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:02:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=I+6itPGBaSstvbU0n6R3cVr0/sc+PO3Omq6Y4M6z3S/HubSCB7cKZ51kJoRZf7yklk
         Wivaiaia+z6YAMtPS6ZTKf2P2lkOZV6UP+DyIo1LxYUd12XNQkHS0T6OjhC3m2Lsmmur
         OUo/87a8mTWka7yWtvbFKYv5q8hJptV2UCATATbr6HnS4Y2akAPrSl5NczQ2+afj6BkH
         lIpAzMm3yOPFXQ3w4V3/Hg++X5Kc1CL/6dmyR4g5Txw9DGc8XU1wIa4oyxa868ztAWuf
         Hf4g8SzPwUcJsmFXT3IZxMqmMyiaMF959wovw8Of7iMnp5V7oKAGwGrS4p1ZwhwvqjrF
         9Yng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        fh=r/r+9GCyxUBV74lyVEdd8FmEU4v8JgZaL8CsbCgHgjw=;
        b=Q510Gqnw3hg8ADiDuYcL8EaF0jm9YnffBMl84aL8ZbaYIPNGrOloH4UE1207wEcaDR
         aKCXvemjdxEAm4K1QHdMkc3p9Cvyr0az3d5pBLpvsZVrjUTeANL34PRK2e8WfmWeU3po
         g+cEYEcRsFmzswmeDucw4eGVAzq7CNTSG1em81fgofT/ZW4PrytxSSJi6QD8lpvcurOO
         wa3Dpm2zNSFD2ouiHxb0h77eP+J574CxTqJcpoWNJWv7oeletb/KoDizuSewUv555hvZ
         d7Sq3J7w1lhCvaWJXPQantYunL+7nsa2Y0SzAZYhj3ucYinKA93P4tOrJ3TyI4Crwecd
         Z3kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=SbgBny3sPGpI2dK1ur7csSD4yBY0tOJzFiE3urm0Z3m94k4HL9K5rYw7qJ5abrwR7G
         O5kcRK0aEa730QbrC243zBfuWvkmBN/VQa2NCAGKjlEqSCJ1y9LC6BZNwWh08GUFo5DS
         1AyK0j2p6oMATudIPT2Om+7dn3McRAF022qUJ+Xgn4sswTVbvlklGz6c/XZUTnwE62uI
         nMoNjg0wyqeqOR6s2U07muT97DwMFr3bPRysvtaPExwNFAbsm5uBfvndTm2R8OWhWTx0
         eoSTVa1+GamNNb2ud5eEb1eR1xS71t1eQLm93tHFFSSd+zvEh/BWqlXM0uaKc4z5wtRx
         23sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=GT6fvgRIjSldlH/4jYtKP8BNxKb/bqQNdm7JYYI3h6z/RphXaqd6sBtIIDXiLil2Pt
         1jPeXjySi2Rhnrsh6jSouNKYYQBzRJ04KPhf1Hl0JGi278FBeN6gOguR95jNfqjg9uC7
         hqV6+ihVlXZ0dWauKyC3WnznhWXrFemp3QnCUADeTGxO2Oc8i5XroWTpL6xy0itp5+ns
         jj9hgWRDlsfTCvgVCM4lC6oSw/EFIKzv42D8vcaNylo9wOWzcIpQncqhcdtx+GFWgchO
         ENTC373K511SE1Q9I/taMBZKLdIR0YpLBIiYJjBQ6GRPvMQBElLXGmjOd63ahS0wOOis
         oT7g==
X-Forwarded-Encrypted: i=1; AL+hErGAs5QM/q5mwTq9T5v1lKX+cFRtiB5xvIWUflpnITRrdEWHx9nwDLLH9AZqchSEN5W0cISjhxdRSDUXIec=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnIq6m3lFV/DefRS/SD9U+HA6VyeYz2CvWCAtYk/r7IGXPtooe
	Bg6MzVSYpP27by66nebAJSicZuriBAwAWmn3OdNldxijqjURDHxdGp+mEQ83HHapM33vTPEfG5b
	cOm9o4CXyoyFAca49tOHjDGbBJDepIhQ=
X-Gm-Gg: AZFdTZcPF3byB4Tg7jy5gtU7NU0GaFTaxbGtlUCMbw4npLl99/HFW15KJPy9c0NGK1T
	t6PgJugLbA35ECFS0fsyCRHZI4yUW+WjvSPBmuWO1CdbM8B/xWVxQAYXmTWH2vk87bdOL0lJ6Zr
	Pq8/0VmtcxA0zYJsgOnKwRM6tL42hR4uTyfoTwsc4M/QiYcToVVUxeBx/IMzTC+NQ5hqB+dgtmb
	/A1allhXIODxyTESAD8LDjB68JFt99CFxjMiAfuoovBWlpMsL4n0EHEPFCDbqXFefO+cF5J+IJP
	ShF8kTnI1xLqRVTHmE4bShaSEY/0d14wdLC5Pf3Gny83Jv2jf8gyt3HkSgCX/wLvZPXvqekMjCK
	9z9O+o8ZDoYuo14VRaNS87GiYa7ePqsy1cjwhPPqDU9lLXcZtCVcqOE9nW83qpfitCC4CXBLWDC
	YgvQ4PGBzpZfxWRA==
X-Received: by 2002:a17:907:178c:b0:c5a:5f05:2ba4 with SMTP id
 a640c23a62f3a-c5a5f053ac9mr1017674066b.1.1798830130972; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:10 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261230110234.GA2914@qnap.lan>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
 <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com> <20261230110234.GA2914@qnap.lan>
Date: Fri, 1 Jan 2027 14:02:10 -0500
X-Gm-Features: Aa3M54ouJa5bPKDZuS_mSqlG3O2kcuuL7Mcso5nhCQKn8HZjxxVKl6xNaVO6dhQ
Message-ID: <CAHRsBfYWeE-xGXt+rN9ULtjAYsB9+RitSJm_Y1BBLHPOdP_X+Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: westeri@kernel.org
Cc: superm1@kernel.org, lukas@wunner.de, bhelgaas@google.com, 
	jcurzone@gmail.com, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mika, Mario, all,

I understand keeping drivers/thunderbolt out of native PCIe PM. To
test your hypothesis (ACPI GPE only, no native PME), I ran a minimal
test patch on v7.3.6-arch1 that omits OSC_PCI_EXPRESS_PME_CONTROL in
drivers/acpi/pci_root.c:calculate_control() when FADT PCIEXP_WAK=0,
on my ASUS Zenbook S 16 (UM5606WA, Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a]) with the HP Thunderbolt Dock G4 and the
local usb4-dock-pre-enum workaround disabled.

Boot confirmed pure ACPI-GPE-only mode:

  [    1.748663] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug
PCIeCapability]
  [    1.749348] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME- AER- DPC- LTR-

IRQ 33 was registered to pciehp only (no PCIe PME service loaded on
0000:00:01.1, 0000:00:01.2, or 0000:00:08.3), and pciehp left
SltCtl.HPIrq+ LinkChg+ enabled because pme_is_native() was false.

Result: even with native PME completely disabled, ACPI GPE 0x1A still
never fires to wake GPP0 (0000:00:01.1) from D3cold.

- After the PCIe tunnel activated (10.754-10.757 s), 0000:00:01.1
  stayed stuck in D3cold with 0000:01:00.0 and enp96s0 absent.
- gpe1A stayed at 1 (only the boot XHC3 wake at 9.701 s).
- IRQ 33 stayed at 1.
- Register proof right as lspci -vvnn -s 00:01.1 woke the port:

    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna- CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
    SltCtl:  Enable: AttnBtn- PwrFlt- MRL- PresDet+ CmdCplt- HPIrq+ LinkChg+
    DevSta:  CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta:   ... UnsupReq- ... (First Error Pointer: 00)

- The instant lspci woke 0000:00:01.1 to D0, 0000:01:00.0 and enp96s0
  (1000 Mbps) enumerated immediately (IRQ 33 jumped 1 -> 60).

Also, checking the UM5606WA BIOS 321 DSDT/SSDT: PNP0A08._OSC only
masks CTRL and writes no hardware registers, and GPP0 has no SDSW
implementation behind _DSW.

So on this machine (and likely Joe's Strix Halo ProArt PX13 with
FADT PCIEXP_WAK=0), neither native PME MSI nor ACPI GPE 0x1A wakes
GPP0 out of D3cold. Mario, do you know how Windows avoids this on
Strix Point/Halo (for example, keeping 00:01.1/00:01.2 out of runtime
D3cold only while still allowing D3cold in s2idle, or something in
ALIB/SMU)?

Separately, I tested Hugo Sales's patch ("[PATCH] PCI: pciehp: Don't
add devices while the port is being suspended") and it did prevent
the secondary s2idle hard hang cleanly, though cold boot and awake
hotplug still leave GPP0 stuck in D3cold until a root-cause fix lands.

Thanks,
Marco
