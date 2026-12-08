Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715658;
	b=fYsGJpfjxtL9Nm0P44Z50IHWdbKqwPhfMWNVn+KJFNPJ5mjJ5oSdI+PC+gNaJBm0NPkP
	 oOQePspfd+ohIR+uceoQ6fFGANXKgY57IONUx+palfNVL1No7GaGRxM7PwMAXnj1H+vaE
	 T8wcVgUpY2fRzSNtH+xqQflK4PongPELpfWB/yEPlGhHy1xE1ZL02ingHRKpo2NKw4lTQ
	 v/sIGolSoLliio9V/bwpvAooiSXFY9jgyT9tP0Ur8I2p4zFygsX7X0dCPuSc1y9z6oVZU
	 sLkmJjbUMZzgz2UbR+5Eoycq/P5E+FBOSNlqUO/1pEzzWLb1EpL4WTEcVabCgwi8xZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
	b=Q6FJRa+Hc2HDSTcH8h6/C9pWc5OXj2zXdkBIAb9BNzyDMcvxlA3Suegg+z9ga1XS7fKC
	 bdTgo3ud2T2I142ZOYtIlYOsyD1DYSh40xukIqtvHvoeXjLNhCgMY75zeXV/LnXsFRWrG
	 ME1LDEZLbkadAmUXqzh7fzUWj1JFnZ6nCGSj+QljiY3dNYJFsowfjXUMYiOSAdvKKHMtt
	 +5xz5/IavPg+JdlArhE/WiRqdBj4AXnTi663jfqaft31jzX3oYQ3nAsK4YGQ9++JtKEDv
	 4GeYzO7wJJeckzv2IQh5PmnAEyDEGllMy/9Au2sRQBOQurkI+Pslk5cICls5otTfFfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/q3WCEq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28ADB606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28ADB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/q3WCEq
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so37712417b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715657; cv=none;
        d=google.com; s=arc-20260327;
        b=KKo7ygDXJLIjFkanm4c1Goq7ezDh4LKkrxRkkPgEe34zqKgje2Hca9bUVivpLhtW6s
         sK5lp9ByFUWzFKUfKoZ8+EMb83QaFFa3y4ZlGZe6TmWGDeP9ItUTLLKDzogIrDNtsJQY
         9T8N4WTY3Qflc3jD6zrlrQQ20igECBbDjT4LAPE7MgUGnDYBmxMjGF83zCgJFcNxtD39
         fAM+k7ep3Y+yJpP093mSo50F5V5RKygOddzh1VzMcA1bHeuQ5vDTQNSo21lRT5gpKlDH
         iEpyrL+uhK8NdalpR5pP/aQb82GPfn/1gMjZGQpYsOOBraNHbxPvUbf01TQJMBPjuNcI
         i2jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        fh=5qdtuhQy8Hk+AvIKP0TspNed6KndMDjZMPQdQaqTwN8=;
        b=TB8PhE8mBgktO7LrhfStY8YTyWpjCG49PUVnUmdf7kNfLpImIHb9iX82sh86lGCENL
         d54CGsfb8eJUruHuB/Er+EaQLz0lE93PyQOYQuSC+uCK5KllnL1nn3g1RaPwzNvyg/4A
         IF0M5uJVzeHkyAe4+ZILeb2p0mhbKALzEPdKng/xSpQIgLOhw2mUs9o/4rxdulR8dUxq
         KC1YsRTjnz1NF/Qi5W/4bfLlsnCHiC0Cb9dUIh1cbIjgY95AIZ8zD7Uc5MKAWNzEJS/K
         o3EF8d7MCx83M0AwJxW2qTSvabA0kwA28qlhbH41x1joiwGcaNHX0p6T+D5boxbypH6g
         UEng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715657; x=1797320457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=X/q3WCEqJ93XrSGBsUAgeFamTH3F6rRim2kEjGTet2ktMvUrkKho/dB6kBD43d5awX
         iZn1tgJrueB+KHvRqym+Qdtl24hZ2m4hLFJpf/tO/v5rrP8rUsNRR92fzmakA1Z/XQa1
         oSgzWZiErTBTJnetfz5S9i6CWelU2GFRZRqxjXAjih4F4jCXkP4nlpO2MvIV7/304B6y
         y72SWmJHeYxnww4qOAU6QyZ1waE+DgtONhYXIALmpD48Be13ybN9b6P1LzhrvMc+V/+T
         2AOBUpFDSCFYyMfoTMggxt06/PVeM/xJh1MUDD8FBaD+iuvL7J6zhQPnvta89JJCHWuF
         E9MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715657; x=1797320457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=ga3oDnUiuN8Wisjr2ndUO4JYeKx8A2oJXHtgGKls1bNBDtjjESYSekVYuKccKL7QFc
         kmraVb4INj3SwISu/v7kFHNpWrGOyGZrXenA2BJwpsLLv7ssoj+M4IeHuxHchXmp3u5k
         kjy+lrXqw65o/hAJ5aKnIv9U43l6nAmOtbkvFaAy1m81reJoSm7XovhMvu2ZArhQsYna
         L89bLVFBSbA0QIzBaJ7Dp1PpmO0LTDagIBfGSXwFDv03/y2L0pusy4EmVvaRJvJrAsOp
         xhou4MUMk0jghsFzSEN3urFdgES7+Wiuhg3xfmwwWhk7YwZHe69sbd+GDmyVdB7JjuHu
         1UvQ==
X-Forwarded-Encrypted: i=1; AL+hErEQPBAAoV9QkTgz4HxcShM9re6qZNXwRLb0niXJnDafvHQm1ock9IglGBIPFLLFIkTTTMxGeBS5/LwQxaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyFXMDqjF/SZ2MshZ10QidBmrDau7i87v4eDcwTzhU8UVZHtHB
	EXRYcv2oySuOdyBEIlR7TSqCa91rA0tkTe2bqZEXBPkafhXmlrjNEvOIbI7nvtWozP1ucxPOZfF
	VP1nGJAL3TN/iCpN+Hr+166BLJUFSUVA=
X-Gm-Gg: AZFdTZdfTpwbBiOVpycC9oXU1FxGh9t6tty8HQmDRaqlWAKxbAaQIdHS5NdxUoqht5U
	qVltcYaRrs2A/0zr4OCQmeF4YowRszK+Nq5JUTTxvq9uZM8VPnF+fhCeg2ooeZ+ic3X5T9SoCuq
	pnftDjd4a8KR6i8hPEIKm/8KgxGvZZlygZokhJNZXkZtEZbsswm7nYQELKSYOHQr/j0cGJqgnLu
	Lydw3zDqvBj/CYPsz4XCn39BYFR3A0SMejxCtpTDLkDyYSO88NpkUppBtDELGp+Nwe6NtwIzPox
	mIYc19oMHuF5XfT9IFAvGa8/9E9cX/7pPPb4kUw8GfkhgpPGK4DMo0aUcalVHf0tpAQfSkV1juu
	vxEljrMKTVjl3WVqKMvrWD0Ehj5yPdi+oqDLHW/2jwiRo4kXn3BN0w+8eQDDSdn0MRvGKXHa237
	i4JSGQh9oPMmk0DYkCu8o0wq9YbQ==
X-Received: by 2002:a05:690c:7205:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b660d4bd4bmr61234157b3.32.1796715657076; Mon, 07 Dec 2026
 23:40:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com> <20261207-untrimmed-justice-525cc8fe8bed@spud>
In-Reply-To: <20261207-untrimmed-justice-525cc8fe8bed@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:40:45 +1100
X-Gm-Features: Aa3M54qKY9b2czTLNcpJFDyqnUoNm5o7WwSeyTsBO5B1cauj8yr8iNjH3lE_avM
Message-ID: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> I'm curious here, where is the actual variance seen here?
> e.g. what causes a, for example, t8122-dockchannel-hid to see both trackp=
ads
> with STM and without? Different SKUs of the laptop?

Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
has a haptic touch trackpad (exposes STM and found in MacBook Air,
MacBook Pro) or traditional trackpad (does not expose STM and found in
MacBook Neo).

So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
device external to the SoC and Apple could pair any SoC with any
trackpad depending on what they want to do.

Their current lineup pairs less performant SoCs with the "cheap"
(non-STM) trackpad and more performant SoCs with the haptic (STM)
trackpad for business reasons, but this is just a heuristic and not
reliable enough, as a discussed by me with Krzysztof [1] and Yureka
with Rob [2].

[1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2Hk=
kAtoSuL0Ow@mail.gmail.com/
[2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-30=
4c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea

Thanks,
Michael
