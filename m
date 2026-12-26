Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295076;
	b=SXGymqb38ifPjRZtjmWEd+7Jcq5irVvgyLHrbCXFkn9ZEyvKmCYr9Vy22X+LaSgu2cuB
	 iQRxsdFafpUHbuED7RIXM7oT8JlTeJm8c486SVSwhadBwy+c7qTgWVeYlJdIGf+nhpqpo
	 wXGtnriqcRtDLpk6AIAKwF95cVPTnIkfugC5bhDOt40i5fzkVfdMXPj0+IZb1W/iJ74Uh
	 83td0C0zw2JuB6CC8Z7nLNlRv173zoh+VaswsKb8xo/jj4tMIa3gFbkq42yHt8ujKPcKC
	 vYHNh4SajE/TB0+cgfoU01soJSBZ0Vvv8m3szOsI+IabMzqzxRN+RAYgVcdeiOKR+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
	b=khNqW7GHs/uwzOlwDFIyejJB53BRykRZogaXHQz/BZbGhaW0Kq2uLf3kva/843FDuYsa
	 LfwxcJ90gkL78cpnhhIhvgRYcc7iLmqU8Tj096I6cXs399oNOa3jExTQb7bInF2lnJUlT
	 HzrtypOoKN54ILKJ4coKVUHNyUBsNdYX8fVRiMM12+w4aqJueuDj3R4IR3pBd7QL5TjKM
	 o49gwHEakbMkOFgo5anR07mqVR+J9aREta9XnGVOWAut60xR5/VGu0Ci7/ytUJ0PODdz/
	 7BqJpl8nw5lnXC/zP7ibU5xCkj9R0EdqXLc2EVuUAoTnuvDIcL5e86/l2mGHRQkgcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B1F606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B1F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0Tg4yOB
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9243e459b1aso55908156d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798295074; x=1798899874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=J0Tg4yOB0qRx+b0m/Pkk5rzw/LDfrKt9kBUEKMJFPemsH7ND6ifELgrglEDQWLPYt1
         Nbzha/Yj62lZVjMVncPb0Oj5Pdr79gUpRiOJg/xEqrnT+ngKa1FNnSsSLc+WFNCICp/9
         cSYPIkFQ5C2mCMN9x/5NYpbUp3bB3N/jlMPaw9uT4K5RPfrQile//nwpNTC390dFJclQ
         oqSVPhtd1h7KJ/xlfqdQYISAm6Cpz6wL6vRanGMe36giT0ht1Izv7Ln5QKwm3KzHFHeu
         yA9zvjRWjQYWBHwPJahn8tYj6dsK9zSjAW2j/YrCnevFeVKdNGOgZ0npf2dVqBIkPG4a
         kKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295074; x=1798899874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj3sbPEZZKUd+FF96vq9kVD2ldG1PnlpsfSFojbtQ2A=;
        b=oIFIKhQzE2yJwgxQfKsMes15PCA9trE793G5cIy6YgcOGZ3UJPpuc9AyNPJmcu3qvn
         Y1Srg0kcmPlpxUdBHo4JZMo8zMrOyASC4gEXQ/E4mLVy7CBcbj1IOi/i8lUDn3bUY4Uo
         LE58orNJFsiTqCUD3hqNk2RNQ5p5k7ht9QrbJoWmKtOsH2uIL0ylyij++sc5N1iPYJrC
         Yv/8JAuqZnLVdjlya++NOVlsofMCsmevE3vQGRCdugtlsUeJO5Jn/Xt3SreejWcf5B/K
         E0kdP6OjdhCVzXmF+dtZbF1yLWq2sf47J5kqNu0VjIvYUVI98S24M65uvJA+F1keiI0R
         0KZg==
X-Forwarded-Encrypted: i=1; AL+hErGrfykletd6qSZBq6x93KdFBQgMApWVyw7MjxYtVMNU6jOR2bvDlwYii6Yb/w3e6u2tpau9j5CAJpXA7qQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Et/HOXXwZqqGVPNzBaJwTCXObos+1eClMOIVltnobrXpu+oU
	CXIHT99Dx29mi7EWiX6rNgWQ5zFU7zBpq43VFMJI8qJ29gJIJtuAl1LwHHsKHnEWV/E=
X-Gm-Gg: AZFdTZdZJiRUAYh0SEXsao3xPQuLRi7ugbte3hSUKHqQ8FyBIoMMNcslGH2262Fs97n
	hcm+841CZEjHIIYuvQuBJ5dXMPu5XwkXxe6FRIA4BtQHGHFI6iiyAvIOaFrLUvDC2lGbdcEtRho
	GmYvZPxIAzVv9UzDiopY19QTZgmqq5wCueQig7vSK+cyM3oDoSaTcvoU3W6QunzPgxgitONG9p/
	mQJu377l0S83pxAaVfC23IOcfyt2VCrI8iRJaN/kq3clKLHiqPSjwyxiK8QWUFRd2saGDa9Av9J
	kvSRbvqFnNgmnB+6EFsTdG2obhgq2EYewfPIesAZfbxZAMB7I7u7mC9yA/T0uuUOffBP1rhpeaa
	JdCdkUbV6Q7TatQvc5FsRXf31IamxuhwepWI4L9NtxM5TefKlsOfL8bdcBTdEocCQcocVLk5eKD
	Bs7rIkzYbaJoos3b03kwb+HMi/ywrk3+pyUC7WP7H6zy+riduW/paKGOWzyp/l0suGhzb951bFa
	QA51aIvVIFBUoyptRD4nDiIuceSHHFiiob5a+xnszZ9ta4Zrz4yHPMx5xE3XS/qT/1Sar18GoIT
	X+tiU70bQzpRqlh/3xy6on4/R+U=
X-Received: by 2002:a05:6214:8348:10b0:924:9e7d:185b with SMTP id 6a1803df08f44-9249e7d1a14mr158397056d6.24.1798295074669;
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm182383556d6.36.2026.12.26.06.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:24:34 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 09:24:30 -0500
Message-ID: <20261226142430.6112-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
References: <js9cgnIV77Amw1Mj9LiufOPQ19bKTj7P3x5uC6gaRpK84KnqEkIlMbhIUfXR32Ik7atr_rg9k-BnUVxuBKIJOxEjM93G1w7aiAYCmRU8bg8=@vinarskis.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alex,

> > +		regulator-boot-on;
>
> Is regulator-boot-on required here? Confirmed working
> without it.
>
> Otherwise,
> Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
> Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>

Not required: gpio75 is dedicated to the touchscreen, so nothing needs
the rail up before i2c-hid-of probes, and dropping regulator-boot-on
also avoids powering it at boot on non-touch SKUs or when the driver
isn't loaded. It was left in taking after the other fixed regulators in
the file (and to avoid fixed.c pulling gpio75 low at probe if UEFI left
it high; though a clean off/on cycle via off-on-delay-us is harmless
here).

Thank you for testing it without regulator-boot-on and for the
tags. I'll drop it, give it a quick boot/suspend sanity check here, and
send v2 with your Tested-by and Reviewed-by.

> P.S. Just curious, was this tested with or without EC driver?
> I wonder if EC kills power to anything else besides touch row
> when entering suspend.

With your dell-xps-ec v9 driver (I sent a Tested-by on the v9 thread
with the breakdown as well). Adding dell-xps-ec on top of the
clock/sync_state baseline took lid-closed deep-suspend drain from 0.78 W
down to 0.60 W (-0.18 W, 29-min run), and adding this touchscreen patch
plus the qcom-rpmh-regulator initial-enable readback on top of that took
it down further to 0.435 W gross / ~0.37 W net (8-hour overnight run).

So the EC isn't cutting the touchscreen rail itself (or the unconsumed
PMIC LDOs); those savings stacked on top of 0xb9. I didn't isolate
whether 0xb9 gates anything else on the EC side beyond the capacitive
touch row.

Best,
Liviu
