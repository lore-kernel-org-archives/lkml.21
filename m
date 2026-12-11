Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000383;
	b=PvCmoJoxvrN5n7pUS2JnE3OX8fvMyaJDHMyZedGIvhfabp+7TetCNCwzDhZWHz8wXWQv
	 GZ9gX4P8NmEEkgMB3MFzTDUxe9ps7p/rhBSXvnq1wihBw7nsT5Pdm9Bxs1JT8WTEG18dn
	 ZR+ztdO+iUC7P8z13jm8O7slGFB7SlG2ZGeMLl8nQC3kU07gaqRZsvoIQHNfqmvCoebks
	 lhCcD+QZ8MibyDCweeOYzBRuiwRvtyqZzx72OFx04pfBgT7bzZ/9PkObwLm7tH85hT5V1
	 aM8uNxjrJ1oxRXgyvrdI5BuIooQ6S187mkGhuALHEKSwjXy0MLhs6cN9j7zhwrC179w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
	b=HyQSm1HUt62XH7v0skuQkMvhtJ8Z4qiSx2Dlp6qgEEcI5TUYj9oowYQdqlQ7pbPi2uBb
	 oNMcDMVDmwNSQbxPgIBXSOvCEDhLyrbzJWwlcGwwDO+Ka0uNizxnNQpSo95BgXuDcIuyq
	 GGXeq9sHFrV0rh4Drw+gZ2kC6eLzl1YncbN8n09V2cKWpsmJRo0b2KzaZ24U7gSFr5DL9
	 XtwmO8gviUu2MQvJIBh6kwpTthsos7fOomfuCKB+9Q8yJmV3QmK13JUyldv4qUX2CRuoN
	 l7F4xWF5zmwEobIkhIS4HWj2feRx0fhOpzn9OYc7xq36QPEPC4UJG0olLhez7/O+JEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dev.si;
	spf=pass smtp.mailfrom=dev.si;
	dkim=pass header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qe9jrs0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8C2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8C2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dev.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qe9jrs0S
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f3f8e00920so4278035ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000381; cv=none;
        d=google.com; s=arc-20260327;
        b=N5VPgAFTbMdMuYOMpOQfG599NiLOhpTndNAsVYraz6RZF2HEh/Rj1Lio3zxi3AODyD
         WbBR6Myxvx3VbkzlxU2oc2HUhO6M/zJvMeD7FGzEO48h0zONHrAvdGKEU+Tsv9SoGMcF
         dEeGGIBE0ExpbXrbhj8DUlUh5hTEXFfBG+JihGBfc+TqCr27h5deW57MIMJQACsiW2M+
         /GT+oQxdfVdep7pGBxiuf2ZTGKQthmReRpgpoFy0og2/fM6dS8mgbUp9E1/Vzg3ENn80
         IwgYxfAYXVF2hEJDntJvU1y5Wv3uU4eybYFqAA3LSHER9+YTsCD/GtVFP46iKJUugeWe
         QpNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        fh=iDo8hwolKoL08bRjAzNi7J4HAdqPACw+/rGUA50B09Q=;
        b=c3PzWD1nVyhr/jBJqiIWBvqPVOjnQfyUQjEalV1VRMiWwSd/w5JItjIbobgU5pJX4f
         aLj2V49KZzoFawRbkjTC2WcwFw0C9yrEJJoIAoDYTx82PAiqibSJ+C5uxyLCfU02w6EF
         OYdMqANFt3VmLQq/AQysKUbfFv3McziD1BTH/lNV5F+kMAgux+UjxfY4BrwnnDxt8f7v
         ZftxJuoM5BW1eUEkKeWczStKUH+rN84F8WLE0AKVtIQcVSBcEryFWdqscCrObYbWzxic
         HJp5UaQkbz6oLGFmL+tuvC6AfvIhuZquX5wcd/zHAtlMailUn2iqvnXNMp1oNxF5EPr9
         bVHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dev-si.20260707.gappssmtp.com; s=20260707; t=1797000381; x=1797605181; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        b=Qe9jrs0SdWXH3ZKiAPwBiuR2bc0vsS/J9/r1VEfsHOdWZiJffdvRr2rJQlPqeV3rb/
         2NbCCviv/e6oRU17EUXZtcrejEWy+Lhf4iiJWfEvf62MxWgMgeZPrTn7C3WDetpINq3v
         3Y4IC6tCc6oY4J42nelHVQWrEVdsG/n5jnDCaEZ8eBtSuVZs+xtzU2SMdLeA6ChrPNnq
         HeKF+ApabNw87+vVu+79xni9UZI1VKy375zesxnaPqYa4qNvzdOo42BVVkSmpJK0DZPo
         E7/GcaqLB04cqNXOpBiZayEUrVwID+YHUzA0MQNZTJqPCzWAIHYlGcWKzpCG62wh/iC8
         1sew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000381; x=1797605181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        b=h8oOuX4gna6b35BiK0CZpEcZfk4ZwYHbUB69JWioEr7Oi+X1lSXt+RDn+zoCD8jFVa
         qPKSbKxrhAahzNrA7PIT7F6AujT+3twtpOAGUKbuqoaHnWV1qgRShLpK1r7zQRbtkZwG
         Dygfo1uH9a8oWZz5sSRffBme+N8nDeurxB5UvEa5adhuNdOHKW6P4X16SPtvUU0GontM
         s8husgMfzr9hw1oUFFEGXpJRXNl8F6u8Ox7LKEzFJcisjwDvSSXvrp423jJNbrrTAd5W
         XxHcINey+VeMpCB29HWaS6cjj7pWyib8WdwI56oDmIw2XoxYOUIrsCQ+HZRJHZSLR5fM
         Wspg==
X-Forwarded-Encrypted: i=1; AL+hErH/gcEY01DgC14fRWgFEObbJMCcdO4Xx6NvFA1vWy3uhhd7fvdVb9IdTWnVsGN4nVU7yIdS8pMo0EGGyyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkUXVFByiHa2ldV7BLyUibBJWNu04ToOYIGJM4TUpQgPydqvv3
	EQJbQ8MGWQqdFIuSNefvrHICQO3DBdSvA/nU3u9nEB4fKY7LBVaFk8PoAb2kTqVM8whvJQV4hQv
	KRa9NSqTp0ptj/HYbrrujav0N+WczV+TvhwcsDouW
X-Gm-Gg: AZFdTZdvqqu2G4IS1swiUHyhY3yTzlifMm8xdYrO8RdGu1DeXVZSZcZ6NQw/w+Y1g9Q
	8nssvZ2VGMen7sUdtLr5fcDSGPXisiRqP7DNDC91+Lp4vKP+jRPSxYypOlfEvyI2LPQnYcxt6OU
	Mu8b42nlCnoaIvb7CxGIji/HQM1iLKBq8a0it5DSvLTBYqupX9bAV+9tTLGZq32PiViTB6sYqXH
	WU2B3JshDFgKtvGCeWxz9/yjdD6m6vi4kmrEaYh1ZfiOta5vBtLaDGNXve3GFtLAkNy34xMknAF
	ZWTvHXHKySyyr273Fpe1i/mPQkJ2LlP+NuSo35BcRHHGTxiLRtN/T0/Hc/XGm4NWSyOCqjOQP47
	Bhje/7+Rgl5m4V5NvoFOVr/GAwX3/bazmnnTd9B5A1wLsmNlXOdSglKqE/w==
X-Received: by 2002:a17:903:1987:b0:2f1:19e3:f972 with SMTP id
 d9443c01a7336-2f4860f25f8mr12966205ad.39.1797000380829; Fri, 11 Dec 2026
 06:46:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 06:46:19 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: domen@dev.si
Date: Fri, 11 Dec 2026 06:46:19 -0800
X-Gm-Features: Aa3M54oD5EsTwF5JF8wkavoqmvj2G2GrTI0tMBS5uGgG2Lit23OjNRaC3a7fz3c
Message-ID: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
Subject: [BUG] usb: typec: ucsi: Lenovo Yoga Slim 7 14APU8 rejects SET_PDR
 with bit 25 set
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mpearson-lenovo@squebb.ca
Content-Type: text/plain; charset="UTF-8"

Hi,

On my Lenovo Yoga Slim 7 14APU8 (type 83AA, BIOS M6CN44WW),
connecting a Samsung M7 S32BM702 over USB-C sometimes gives me
working video while the battery continues to discharge. In that
state, the laptop reports itself as the power source. Reconnecting
sometimes restores charging.

Writing "sink" to /sys/class/typec/port0/power_role fails with
EINVAL. On the same failed connection, I sent two SET_PDR commands
for UCSI connector 1 through debugfs:

  0x0301000b  Request sink and accept incoming power-role swaps.
             Rejected with EINVAL. The laptop stayed in source mode.

  0x0101000b  Request sink with bit 25 cleared.
             Accepted. ADP0 went online and BAT0 began charging
             while the display stayed connected.

The rejected command logged:
  ucsi_acpi USBC000:00: possible UCSI driver bug 4

Connector 1 reported GET_CONNECTOR_CAPABILITY=0x33e1. The raw
commands were written to /sys/kernel/debug/usb/ucsi/USBC000:00/command.
Bit 25 is the only difference between the two commands.

The capture is from NixOS with Linux 7.2.11 and a local ucsi_acpi
patch that assumes UCSI 1.2 on this model when firmware returns
VERSION=0. Without that patch the driver probe failed with ENODEV.
I also reproduced the original no-charge symptom on a reconnect
while ucsi_acpi was unbound. The cause of the initial power-role
selection is still open.

Would a model-specific fallback for the rejected SET_PDR command
be appropriate? I can provide the local patch and the full trace
if useful.

I used OpenAI Codex to assist with the diagnostics and this draft.

Thanks,
Domen
