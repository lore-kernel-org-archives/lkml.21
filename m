Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955798;
	b=GEPgSzFjI5RmJtCh+elz1SYTU3ojoUSxDt8CEBKpPLe+9h9t9pc81CxsCCxeWzW1C5Fd
	 9mGhdZ2hOZCCIUNDyEQ+KA55W59vc8ifVp0aEh2mVOYUL1KGy3MZx8b3n851UygigCJFG
	 9LP5OgLk3zH2HyPwVo6A7vy2EV1kChDAON7QLU2t1q4pl8dPxLbppM2X4yCSERsn52NXb
	 M8CbQf/2LmnkKCcOD7ab8dxMt/to2QeeYrS82Hww7Th9cXFyDvP9rsaWkpb8OR4fqaMP4
	 cTKne0eZd6GPfZANaIuhVD3KYXJhDLBd1BsBtXA0Lj/lDgH30aZaZzrGx+rOxgwBnaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
	b=tcRMCM5gL6F1Z3Czxiz5eeoeq9CGzekZ7yXmlBPiA00qI6IAXgFZRkDCAMXBrxAiDP6I
	 NbzV/wZmpemmsa+fB4CmjeNkXmzXokwdcMMJI2eQsDa6k3Ussc1zRN3xqliFoFjj55Sue
	 gYym8a5229Zyw9720vYb5/Mh3oKUeAP6Mr370lEPj97PG+BcbIn/YF+FIQMjSgNTocW7h
	 iOu0Z+Fm0T/P3D49VxYOvmn0ZlcdkwFMb9MvHhwQrBuqKaDl+5yKF2ghZ+KnMl7sAHSNy
	 Vz7hOU41KuEzp0Lj+pRiFoC9seh6SWfMotLe3GfrO6LHD7tmp8PiqkKRzf/4xqc5zBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl10PWWh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A307E60A6F52
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A307E60A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl10PWWh
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so326503eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955797; cv=none;
        d=google.com; s=arc-20260327;
        b=VmyjSureSF+yDgsd1hNEJpgl4t6hgWPCkAmnDNfwm+omivS4UErINAY3mlqgUmfPNt
         Atp0XAMrMp/oDc0CAtfN1xxyBk9Ymmrt921EPXv20MKcGZwk4raa339Y2sTaLF6HRP99
         bzYQKFB30o3RxMm9Eex0xQqGRuRh4NtHIsoOIflcC9T63NI0GRRz8vtHbEPofQgE72iI
         AHo6aS5xDQHrDn1L8uh7dg1lSZA2DZvRfCd+6JnzCBCWCOCf102Z8miPaCTkbzP0W0tC
         r1Aod1vWWY/UexuQrMuRLK5JSEdSn/aIUhCOSvyryaZGIPrQZyOmWGI7Sl2mrOBWn5GU
         N0iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        fh=8QGAevy/ct8x71Z/pg1ZytCgWP5SGcTYtFxejWL1Xes=;
        b=DI7AKiB4ABSem1obYcjZsfxp5WQOtxqlH0R63qM3B5sRIZ6xP/hsnMOyuVXnrp9teS
         JsFnLNZnD0z2Uhwo8oHo4HTCkrgNEmZMdWif/Yfg8n25KfY5zzXe0dXf7a49YtAhcF4A
         UoaJXsg5ryQy3h7FUNCWqJTrBJgAaAcMj80HEz+vNNK3Y0sCBkamSsXbFsUgHDKtWkeu
         mCsthtvHtfRfIyfkrFZY6r5VgBLAoCE2U8EyDzftq2WGmxjh3YUpnMRoO7HSHzOp6kl/
         e04p4xZvoC94dGrY/h7BaSanK8w/SDj3pqVM0jwd8G6NvsnFPnHdJdLJZchb+gsjpaWs
         SPoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955796; x=1798560596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=Jl10PWWhpHvScdf2p2htycLrqtWf6USzrw8oGGIxlk56HaBC4thBpkuUy3gT24Aq+U
         8PUkM/1oH3EJJZC5lf9uZFub5VuZpotEyYeZmAQG3+6MyAVhIA5PBVhY5dbBLdl7v21x
         tb1fFL45XnYdKHHomCzsO69Qemw+RcDpQNIRSIj3VItaFmPZVWRISkXTQDZFf0cbi9w8
         ijopvnHWXW+bHMCCjoUaGI/wgoxYgm16H9GO1oPqoS2Cre3+nPey4vxAEmgBU7L+9ju8
         dpXJyodkVIi2MBiHiAk5TQVE8a2I9bWwRMwbRw5XkhRRZR7je3w/OEUaO5TEZxKqIhO9
         jRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955797; x=1798560597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=jhQWeuPxETLNCXn190Lc/h0SUDrpHJfAL63Vk/N6mCzT6jNJCM0iQJw2EoW2qcnvoF
         KKgHXj11wAHwdWgVxj41J7DL7WdiNN9UOZt7CvlEU/n9R/h89k76gaZLjrk/jFBVbaA3
         Tryvkep8E/lKrHezxT9bs8w5d0TTO/3qtc9fhpLzUqHvBuyexZQLyz3z8QoW4cjSw/3C
         nMG3C0xn6RphyBD/RuT+awPeFJ+Y7Jr+NCcilTRP8zblehvDXUteJj4UwRwFeag7OB4k
         I3SAMp/gNvqfuDbiULXgex+RaA2SpC3uP7oP2TkU+JQtdP/UCp+AesqCWu01qrJXj7Pr
         qs0w==
X-Forwarded-Encrypted: i=1; AL+hErHbkoTF//15LrQgp7Xcv0LKXGgykmlS+A1LCoh09h3SRKsYSzfx5eVR35ueUFzm8TKCBRRX/T2wFz4fSyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3DoF/FaWt8dVu49qDfrP38RfycPKGCnZTe/rQee2SyQURN7Ay
	KSDYFpRr2YPDiD9Q3VV4P8jDcX4pJoazafbNcWy3b4c6Vp91dJhY1kzZYJ4QD+jldzOL/mOHyYI
	YDa/Oe9UjTWP8aTsgwJDUuxNKcAjr2+4=
X-Gm-Gg: AZFdTZfrmup/LGxMtb3CZYu7kT02Pr7633a6AZGcwvYeRTRm+bURiYvsq0A9MbXFKLe
	gzwpYKRKGyWuNNsCH8BGa3sVZoU+BJ33E9AicBXLmuZkX7a2cfC3wMT0JjJrCU4LcEuavce6axn
	mbIggeonJNCrZ9ZVYgL733v9nuygFoEnrS44B9rz98N226I5VQG1c9blt+aAn1m2frg0LY3OOTx
	dzpY3qtLyFnpCta/30V8gHJaCMIeyQJTgE6jfFJ8iBqmIeUekxurzg2cKQECYvM4d0UgZ5CdkLo
	cNlxfXHTBQF98CCby+9JkTqJ/+thzkfKmXnCn33EJTQnv0XnxnCbbX4EgIiY7XCv6G8fII1HKkx
	kDIB6MRks0+RFtn3bunp+9BC+M2mOBKI/AQ9BwNtqiSfNXbJO1X+e8W3y
X-Received: by 2002:a05:6820:c746:b0:71e:17e:50cc with SMTP id
 006d021491bc7-73ac6d3581amr1677164eaf.67.1797955796674; Tue, 22 Dec 2026
 08:09:56 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:56 -0800
In-Reply-To: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com> <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:56 -0800
X-Gm-Features: Aa3M54rxedAhtwNLBty6ItTza955OMhH8VezGc03ft6r4GZ78sEsbbUOOVpENgU
Message-ID: <CANiBRxePiDPhM73EN3XRJhQcDhQO-gEe63y5mrcnWqSKTpZrNA@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
To: krzk@kernel.org
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
	cw00.choi@samsung.com, conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> I do not understand last sentence. How could you even change any IDs?
> What is it about?

I was referring to appending IDs after the existing ones. That is
already required by the DT ABI. The sentence suggested a change to
existing IDs and I removed it. No existing ID is renumbered.

> Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I applied the four patches from that series, in order, on top of
v7.4-rc7 and based v4 on the result. The header only adds the new
IDs. The counts use CLKS_NR_PERIS and CLKS_NR_AUD in the driver.
I should have replied here before posting v4. Conor has since Acked
v4 3/4, and I'm holding a local v5 draft (which also completes the
CMU_TOPC suspend save list and fixes the CLK_OF_DECLARE comment)
until review settles.

Best regards,
Jiang Tianyou
