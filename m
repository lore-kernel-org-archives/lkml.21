Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083734;
	b=yqjQn6MMZOLrDWdmsdEdKkZ3WouM7mcmKalLxr6JeqYRNL3Y0RPylJEuoOco9Prn8LoQ
	 AafvQgHU4Ix1NqmAVwETsAiWQcugTf3sylueSVkJOPNyfW5WVCsD17X/HSiAXUA8UDVPH
	 Vn7iOy5+bNRYEYzW3LhzqmpJA1/V8XIGKt1vew4MyqntREjJvdVngntF7g6+dMPIk6X6W
	 6glWYGAV9LbwlZlISBxU6hLUvHKUvWSd1u4ZfSJyXo5p80iQ3YACTdpwb8zVhIF4qR89x
	 OOnW33/xLAdMLzgMVCcsbhm7hRQ8lNvKW+RZMG5Y/hQXW7DaEncbthLfJzc/ujRexew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
	b=pJ7M6rZfvUJBy7VFEv2mY1Xvlz5P31ilGykbo0+nClIpAf3vFperDsROVD7E3EpQLN1b
	 GlnJEqkoxueBhPwG+D2+7R3T5sCV04hqGjGfqpfnJWBc3WcRQbsgBnGsAy2g7g/lVgid3
	 DHg6TnJhkT6lyQMPwNmm8dOolfjXl8mw8D1A/pbDth5XUIvMQ42QcDtbD2zbHGsAzFmBV
	 6IZjC1x5S1xVYhlN5TRQveIHaLhkA/9cWzwYtZyk7PmCqv8TX3REkxvVveb7+dDabGdjq
	 G1895eY9oVlecI40RNHtLMDnNu+Up3jcjF6VICuUXL9vBtnIHSX2CIUlYW4mRc5G61w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dev.si;
	spf=pass smtp.mailfrom=dev.si;
	dkim=pass header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Y/hRQPe1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C7C606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dev.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y/hRQPe1
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1180053a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797083732; cv=none;
        d=google.com; s=arc-20260327;
        b=ZNIDAZOqQRxWYOhC+w860E88Qk55HTTpxw5/CE19f+cnveTFd5NYOccqUkrjV8N/WF
         dgN2OBFaijl3dN8sc8dnpMu5Y/Lp9eM/9DBILIV1Fa2Z+1FnuNFxajMnCvbmdL1AzIZV
         W4mX2NR42ri1fUAghAZfyCMhIbMrztpo0lJ2dMbt7g6eCohIp0g75xtTL0pxLhSIhC5C
         GzDqhRGFDdHKYxPJjZMVohUqQ+2PNjmgrIfUpf3dg70Ij9Nsg8E1g3tnGhwM5Mtkk6/D
         e+4Pzu1S0nYQMvKnZN595qD3Ve4L+ItdilDRViODq/MmR9QX1y38U4umpDfkFP5aK/sD
         Nahw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        fh=ioSBQNA9nobpQe2DVTKx1rRZbfHVKXIm1OWEhHLlWEY=;
        b=EhM3xB4HcFp8cmv7ddalWwGtzRbK8VxWUNoWI5UdLFTYXTdIyWhvySVDR5ZxTnxW2k
         wmSW3/BPieyKkVE2jMWvhPTIAQ6wNmsEPjc7IXtoyIG2uohJSPstwdprzJcJ0yBerRI5
         +s07COj47eMMtehh2Ln+Dv2aSAa7EYUgHRZmP30qhtz3kRZIzGSFvX4KE/HQ13Vzbt+N
         DzmxOWKN6Pr6GrHmSAZCeJemgFp9HJbflssGu/zrGp/QCWWc2q1YDGl8sLnUSqsL+dVj
         3nR8ObJw/VWS0udQkBgTvKT33fxoDJz1HT/tE533sMDnjVwh0yWh0sR8qg4DLdm1YCTf
         7ptg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dev-si.20260707.gappssmtp.com; s=20260707; t=1797083732; x=1797688532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        b=Y/hRQPe1fIE0VEoj+ik5NDhhj0vKO54Fy0uhHgvZCbCP244s0bTLqNVRdLeJ2DJhaa
         FDLOUEHnua38MX756hSISzBFzraiZqhefGiEFdLL0iLt54H30hOKE8DucGYlPtYOktdV
         GQpBdO1AhoBTD5yhImtc4afx3W9/y97ewPMT3VCaUa7XtaHlbt7UqJkTr3CfXaR4/VCP
         7L5yz7FeYcx1tZxZlHkxu/Wg4S/n9O0aW52ojfhGp+ctVBUhs0/wQjfT/jxpa3WHJwKm
         C1IjEdXVMi7NNOjr1M3s/RbqIOQd+kTpaJT1lfJ3LazkNqQD6jeT1uXiO0ENg8ujvVkh
         NE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083732; x=1797688532;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        b=Z/dxKW6hL6TrR5wpovhirIIVx2qw924ItA4Qb0tk/1oUtRsDiWXTgIxrSC5kmHOuab
         1sLpe/yLmnRLWO6to8VYzlaDjJJXgDNdKPAmy2Qde3mtZeUXrut6LjoHEM+JbjT8TBX3
         n1R1+LRYTamZG+k6qvX+vAoclWhbZW94mQtUCtzWrg+b5r+LTSFAmTyIhOInzYgKPZDm
         HbV9PZOTr8jwhqkWqdaMDsg3CDJeHMW/dhht0xPBEH3U+6KmGzvy0EXdzF16So3x5CcE
         gPFhPAplqeGKgFZc2y9mj2yiB4vEM2V0kzx4/eKhmv7r4mmdy89gr8/S201mgZv4BooH
         ZMPw==
X-Forwarded-Encrypted: i=1; AL+hErGL192p1mMXIrV+02n2rvANFXRFDRGqzzE4Bs6+P+UlWs9ddGopA8+0EhD6U4tM6YouJB1SCxfdwtCoP0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmO9dYanlxEXdubF9iwo6Jwtaeea5sd5bR7pubzyzJWSUh166m
	orbL5kUSjor7GItuTVf4FfZTXtorWJdA/Dh8lnj2UKA++TZ0BwNVvxHRJVGPa/OQNcoGDh2mhGF
	chRKYIjSri2lpW4NV1zuKlgHqiMiHpVJPGwOnCKzbtzkqS22aEyg=
X-Gm-Gg: AZFdTZehHZ0vVi93BOHP0zLYq2lzDU2wtNWVdZrhHP1y2SlwyXnKIIdel/zL/k9OmIr
	fyoobGRUhvHckQ93ScPx8HG3bPOEEtYtGM91SOWOZT8RVWQnflE6vdsDq+q5WabmMTpCjSvhkW6
	ACA3pmy/VmPLET1u2iTVLMZofY20LjS1NzzPNRAqPVTOnxrXWW+eNOiUjJIOap02lFAxJvAjldY
	QkWIdigqq72weYuU7jWvtZRtoFkExJHnoT9erAuxuoIzM7FRw27+x4e4UrO34KO8y3ZsnrDt6Az
	bSX5hyquu1FELlWIGhm0eGXiOXRca2xBuMOE3n1nqR4M5kCqoyImrTsARAKz5/p+hhqGvonbAT8
	D23FHkb1vLXjmNgQiBtIEPAr0RfGip/Tkaous
X-Received: by 2002:a17:90a:ec8d:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b8e9d2bfcamr559754a91.2.1797083731809; Sat, 12 Dec 2026
 05:55:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 05:55:30 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
References: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
From: =?UTF-8?B?RG9tZW4gS2/FvmFy?= <domen@dev.si>
Date: Sat, 12 Dec 2026 05:55:30 -0800
X-Gm-Features: Aa3M54qPquaycX7ytcy52mu92c2Tnm-XlMQzg46J1pjcilQ7rn-7T0WCLncv2n0
Message-ID: <CAMvcdZRNqT8LfxVFAybqy9P0X=j5XmscD2rA+OQcDWvSpf0EQA@mail.gmail.com>
Subject: Re: [BUG] usb: typec: ucsi: Lenovo Yoga Slim 7 14APU8 rejects SET_PDR
 with bit 25 set
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mpearson-lenovo@squebb.ca
Content-Type: text/plain; charset="UTF-8"

Hi,

One additional finding. I repeated SET_PDR 0x0301000b while the laptop
was already a PD sink, receiving external power, with the battery full
and display active.

The command still returned EINVAL with the same UCSI error 4.

UCSI 1.2 section 4.5.10 specifies that the command should succeed when
the requested power direction is already in effect.

This makes the rejection reproducible without waiting for an
intermittent charging failure or requiring an actual power-role
reversal.

Thanks,
Domen

On Fri, 11 Dec 2026 06:46:19 -0800, domen@dev.si wrote:
> Hi,
>
> On my Lenovo Yoga Slim 7 14APU8 (type 83AA, BIOS M6CN44WW),
> connecting a Samsung M7 S32BM702 over USB-C sometimes gives me
> working video while the battery continues to discharge. In that
> state, the laptop reports itself as the power source. Reconnecting
> sometimes restores charging.
>
> Writing "sink" to /sys/class/typec/port0/power_role fails with
> EINVAL. On the same failed connection, I sent two SET_PDR commands
> for UCSI connector 1 through debugfs:
>
>   0x0301000b  Request sink and accept incoming power-role swaps.
>              Rejected with EINVAL. The laptop stayed in source mode.
>
>   0x0101000b  Request sink with bit 25 cleared.
>              Accepted. ADP0 went online and BAT0 began charging
>              while the display stayed connected.
>
> The rejected command logged:
>   ucsi_acpi USBC000:00: possible UCSI driver bug 4
>
> Connector 1 reported GET_CONNECTOR_CAPABILITY=0x33e1. The raw
> commands were written to /sys/kernel/debug/usb/ucsi/USBC000:00/command.
> Bit 25 is the only difference between the two commands.
>
> The capture is from NixOS with Linux 7.2.11 and a local ucsi_acpi
> patch that assumes UCSI 1.2 on this model when firmware returns
> VERSION=0. Without that patch the driver probe failed with ENODEV.
> I also reproduced the original no-charge symptom on a reconnect
> while ucsi_acpi was unbound. The cause of the initial power-role
> selection is still open.
>
> Would a model-specific fallback for the rejected SET_PDR command
> be appropriate? I can provide the local patch and the full trace
> if useful.
>
> I used OpenAI Codex to assist with the diagnostics and this draft.
>
> Thanks,
> Domen
