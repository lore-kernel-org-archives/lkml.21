Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797091637;
	b=49PgQjpdFRK07MOZNHaVzCed5XtVxgSJCqjWN55O74f9oVCgfr6iqQ/nJOEPEyc4aw+Z
	 TUyx/Zu7PbhxM0gxzlpXGZ6WDe/tiLia1ulx6tlhivj0GCl3h6hcPhLIoyWF8yJUIKUgV
	 TCwbzjsJHMnsO7+6Emlwcprh6gfalhz5LhQp9gp880z10kMu9xcmbeWbqo2Wj3lTQelDR
	 X3ARbuhBUB/17NVFZ6IlG5ZgEoykVbs/fjRuykoPa8ySXfuMiwT7r2n1l8+JfIL1R1ox+
	 c0AdNyH+pO/Cw/UmLsgdvsuAJNBlinFVSbYgcj0NCgKqnNSEfk63HoAIKw365c5cGEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
	b=K4chAjmxj1JqehKyiuToYGxzj11iVb2M7D/8Q/rrpAYvVZOSTu7Oke4BzgMfEfVtsTnY
	 p2uVH/XIPmY1s/wS8XzT02PAq+3f6HaP93TrKlbeQ2tLA5PxprzNWGBWGLz0Zk3e5CzRk
	 eI6fAd5Og0YautnVDMFWd5AhN2KIXXT9Lf3xGRLKm+K/o5KwKiF5lytIwPWsLHQK4+3C/
	 jfLLV3rvSNfFqZcXvUsfsutv9Mm49LaXjY88OwXY7rNRpHv0fpDZvCi0nvw2jCLJmU9qz
	 511IPHmC0bdhcpjVXed4VPVpBFwdLLPHpt5ZQyEaQsFcRlXgPvvtp0R+ca7kqR4OPrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnjOMstx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EF9606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnjOMstx
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a0ee496e6cso57312241.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:07:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091636; cv=none;
        d=google.com; s=arc-20260327;
        b=jNdwdMPAhs+LxkwDdtx7JexQjaxz+jABirNT59Tt0ZsbGVJ4GqKgBjDd1c/T167J0U
         k4BvQGV1rm1DvV2E4dqdi9OwyKShLK6+JjxrdF0UHINY9Tv1QrpszsTawckOwTBPbnvz
         b0HRQ9hDuLbDpTRlEsEKZG4Wp9CGdlfZMm37q5OSefHq2fZ28jM4cWd+INAW8c+dC007
         azPOxgChI6VaE2eHNVshMnmAzEjpSAFBGgBdU6CeVVDy7xBdM3gbyC9d0SltgVYI8LoD
         nj9B6iASSC1nvlryzMPvaqfdVfkdhXJWS3obi8GD80NqmUTJVvNEroz7vsDerKODRRm3
         D1UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        fh=4mYeBNXv/gqC8gn6zWVTr0JkCRCe73r+YGsQcGUykP8=;
        b=YIM3y+3Uqi2QI/uYcog3E9j2BNzzoYOnLyIhYuCZCgu0l1GxwWZLds9I9wa0YNbxxA
         MSVzyzVxVF5FlJa9ErWuu/tbsi8szdDAW6VSp+q+lNwAv/Zh/zyF5PsQr2TYijxOsB0F
         wLXn6HapQ4toDwIoaSaiCKu2Er3r7o7vrgnVFXnylXL8TPsHAIoEhQ9IlLRVi5l5LYF0
         ESXKnrSawlxCNDkcj576yskTwuuEg3faZtX+cngDnE60DN5RC2kCGxkiQ3EGiti7PJGK
         /BaXpMBMYQKBG03FBfQvqB3MA9qWb59Ng2k2nnLTP/uYDoV9Ge9uqjBtRQJBLh4Z5FX4
         xwDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091636; x=1797696436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        b=hnjOMstxsKNvHUTxs+k72BW/4rXgeEyVU0QHtACdlqaKQwvHU8wBGlFGSVZ5xKG2kD
         Hz0396oEF0nK/6DMxRTh+AgO3+TUxsUYDebLF9eIeggFUVGYpdvEB0zFDNY5f9oS0qYz
         lbFxNSAqlgOq7CiwDQ0SQ6tBwERgB7lBFf5TkIgh0/ttuZj5CCo60di1T28AWrek8guv
         5HEIo3OkxlLuRZfC69mIM49cHtFEXZMk8yq2I56yCbJ22c25n1fGyYuwde/78UKXc9Bi
         NtLzqwVbtTv8Fs+3Gy+mbhseqrNZ3LxOytG1zGlIkBcWaezbtyxfgdbl7C03FjLMR/7q
         gfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091636; x=1797696436;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CIgxbDrHtB4qzlJuHtPedRj3ffYPHSXdmtmT1Ol/EEI=;
        b=LYVTOtnBLNwM/oNchqtRBZfX2KrPjIpRor8RFiINW45PTVkXnksGeBo3exY0xPFNj2
         6vheLz1yVMxrYC7cP8Sdgj8r9GkJiO/CfG8Qyz8lZq7881lg6m34285xgTFu4g68F8VI
         LELzmopuAUQG96kLvYK0wynsw5k9oHXMjiUCClPoJndRrr41jcEM3kfm5I++FdYmvy6H
         FDHG0yQH1ClpYuBn1ultO3mI1b66sk2vX89aVTSB2VhMl5JidE/1KUZ6O2lLCRWQAjwA
         CtPLnA48Qs8QJ29jM+0Qdt9ifCXNC7poCjVgBgGpAkkPPTkXEnwLXvI2dDGpBzO+cGKE
         Ujjw==
X-Forwarded-Encrypted: i=1; AL+hErFwVs2sxYBGuygUOdsSU2etPsBXtcM8YirqTOnZCoeGygrYJl6SZCEj8IbjMfHhKW9V7yIhLGKm0bt+Kl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDEPgxXYNmVyggGNabNIwA5rodCfqkVNtwrb8Ugvunmxmh+7rt
	1hgW2VgCaz8clo7Y1opAbAnH6ZKJgrHDiWRhMnjaUeXPNY3WjgtXWhnl+o2Qva0cp8Q7uMS7AE/
	hZsbFuiF3uDutwrfw/ZbpZtW/ay+45SQ=
X-Gm-Gg: AZFdTZfyGCpscypq6fx4awHbnJBt7Q1Ihw0O5ZPOAMaAeV4ZPv0PE8iBAbEOGKWJYyw
	Upiw+GRG/Ipqu+iW081EjEz+wdY+DiHAJ79gbFnkWyKPH+4mixlZPRXctIPgqgxNATbl+KpqU9K
	grkB8kTkjM311yXoD9ZAu4LtnqYiA852OMT3FbR6x0Y5Jg6SeL4GmPp96QC1OjZOfIGdj2yO1bl
	SaUQ4B4VmDQzbq3IazNgy1x63p1d2PntvTYTl7EvD5zltf6eWvxov3gFpIef966O2DpLsdLmmne
	jLuVmD4H1kj3T+hvdduXpZjPZnFkOAlI3clKrN/dCkXJeijkkpyzzx30EL2SbVOtGP4YHMg9y+G
	h1FkB66TtJlz//h+eHhXbpQTcB2pJoL0IY0l2KR2cwFXr+GTRtzQZEWQP5rglnc6aqeaiQ2e7v3
	tLsW7pCDQdb2bh/ET907bqtyc+//yEDdA2hPGRzZfRQArmncetwUuiAUKZTb03lQVPDi0ZrdCcP
	opidZI=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1a6d:5b2a with SMTP id
 ada2fe7eead31-7db869eb8c8mr1299669137.0.1797091636177; Sat, 12 Dec 2026
 08:07:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com> <20261212004454.18773a0b@jic23-hlaptop>
In-Reply-To: <20261212004454.18773a0b@jic23-hlaptop>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:37:04 +0530
X-Gm-Features: Aa3M54pXdEzf9uCEqcPER4_qlJv8Wn5F0iowoYsr0Q-tHwy1szACTmXXqPkd01Q
Message-ID: <CANGTaSrgkebpVNsjeqUAV7cciLZhiqweXDk+Xf3u3Tru3_M3kw@mail.gmail.com>
Subject: Re: [PATCH] iio: accel: adxl313: fix out-of-bounds read of sampling_frequency
To: Jonathan Cameron <jic23@kernel.org>
Cc: lucas.p.stankus@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 06:15, Jonathan Cameron wrote:
> Already have a fix applied for this from Lee Jones.
>
> Makes sure to do a quick query of lore.kernel.org before posting.

Sorry, I missed it. Dropping this one, and I will check lore first next
time.
