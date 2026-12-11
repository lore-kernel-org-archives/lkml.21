Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008800;
	b=igGMbbz3rhMWWBHNlfSYc+Vx6TCoXea9fqa2tRYW4eNtynle1IO/TeKKHr3HwqZvJGF+
	 WV6g5aWhpVglhFzdIqAzQ1SpuJg65jaMDpofg9yEXStbpRcXnPRb2VXGBdPdcxVImzWJ+
	 3A4bH9FUc5uMzstCDIRkYeGooav/Aib8UrZ/yL2kmsBFINSA48L/OdI0GXvEBVDT4/UlA
	 IgxEa+PsDe3A/795k2gyPjEQNZ9Q6wJiJ2LCfJ+rYCqMi7FmQL79bAB+M6kuy/i1J+1K4
	 1mqlrSj+Z3xrRHz5hRVh5zYuj2sBeJ76MN0PWqkCCBzEML2QqkOCuT93YYlEangEu2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
	b=ofVwGnzfC1i9iP4hWFP0rnVSkRGIwJj9HRAeeCQAlBn2F1GkvqvnIVSgo19GBJwmsf2a
	 7gywaCg0zXYzWV0LZfJVOWxzO5fOIollzduljf5MTJ/yrzxMaFemKw5J8ZIRelGPh7GgY
	 qDFZ2FzheyaEJFVRbuzuLf3BAmgasU410U2Dm9qYpF3x4kWwx03MSBh5OwNB2EhVuq7zX
	 7EIvYYp6XCCngqoI75E2jsjHVhDgPuGZJxEanybLOfC2vBfVXJ7Y3A2il0okVkUL3xOzE
	 ej3GBQ3qeUw93SeFBPZnTE7ydeWX1zHJivhlfiaJh7H/jlE9tCOCF3ITI+03TgXjNVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iNLWbH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC3D606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC3D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iNLWbH2
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db763cec7so984532d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008799; cv=none;
        d=google.com; s=arc-20260327;
        b=m4UfeISjLGvepmu+BrM2Q3gAKSmXzS6fwfUP1fPZH0yY73nrwKoI0WV7juZxvqgPEN
         QDu6cNJuhD7Fb3t1ddK56WLcqUs3OF7OkK38S1x4Q0UqJ8i6Y+skWtTLD7R/Kn+uyfwC
         7+3xiqkw9ttIRuwXCbxdH+0byYUOyz4Ui6YrWYJVEKBcvOxj+Y4mTBLEv3J/InQEL4eJ
         vJIMbH8GkYXh4SDi7xl/VjY7UFhuHRePb/SD21IZC8oqdY+PQD5/PmP9PygN/5qJrJXz
         QGskdzO7SGq1t/0opctpThgM8TpK7EBAYbvcWf0fXg5pJcOjYxSNm+6oUToFERFFi8aC
         iKJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        fh=I/WeLTmhzA6J2VaEjTbebd+DKJdH7fhtYJENvebKqDM=;
        b=sWp+9iM/XQfqIstszgqpWjx89Kphwqy2n7DXrND01iERVoV2HIDR8sNQx8GlqDPWfi
         KTKxtuA8g4slhcrc33h7LBkF5KdEVPSuM819qYZ4pvuwV8r7sblxb204u6RWuy76nFw9
         vZlvnkaP8iiLC0s1NlIbztbM+62uxCwyVlAC1sQYR5DLCq/gj8YURbNQdrSe7cZjPuth
         vT4pfAyzxbDwgIgzbcbk+NBZ2PmY9hqpiZxd21WeO5om2wZ9YW1kuESRZzXAcwtgVn2J
         l9IU8Jl8nKQW9OsSofhxMi2rycH3GkGR8zGkyh6vwbBLa8BM1mEDn8DuBgyIYEhA5fij
         Jimg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008799; x=1797613599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=0iNLWbH2PnKLZ7WwESOcvprW88o4BZ37+GL0hkY7l2zn6L4I9lO55fY66jrM/L0b2W
         8fJac6Sc46sH9hlGYDD1iOFUrbpLmPm0jkjr/EEMxAI4kAIeymDjCdWO5/VvDRWB2YaN
         doPbGcDaYkk7RKnc2IJLeEsmSWuA2B45AYWM4GaFEeDeBQbX+Ob1mU8QlFB1j47zPOo0
         eUGW0vETVGbfL/CSJUcLtQ+rTt6wOOXT9CVzjW2+9jmjwFBZQVltH4UK8xa53UfyiEYv
         BwXB6UHOlQfvxhB/HA7i+za8nVZsvQ7LIDznX1ASIFjCKnmbX2FiGWuYAaJ2gF8qjpwW
         Eieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008799; x=1797613599;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=tHXqLsOY0GymSlR4mxdTZQEyS4URllTl2DqnpnSZ0dzMnkivkMa8Hv6Je2mDRAO5kD
         tLj5G5+BYN+ie8au6T1mn1HLPo+oxg5/jz3jPKPkk+znJO3aGWFpJidCxlPWgjWAALxs
         v9mmoSjyJTSoCIYU5teDtVaE2iKTEbLLn0nVQbmNNz0sJ/AWC/7wA5PqpqMu2NVCl/au
         l6RbRKpY4P+lOEDbt8c4YNypVB7EmtUonwisSjRC12AKMG1DldEMyfcP4cv95Q788zf7
         YBJeJMlqwUUHNc3eMwj4KDx+tCovXCQH8i34Qm7c3KMjf/KZY5KJyRaHhrq1nb/DFd1f
         DkRw==
X-Forwarded-Encrypted: i=1; AL+hErGI9BYjBx4gRt/kbisrgtQ/skGIjNXCR4i0Chulsh5FveUMEAT4ZumqWbeBY/yVQaGSzVJP939t/Gc6Um8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUJNteyva6dlX+86Y/UGhPrbRnU5z9AM4KZdWZ3S+hbbuHTzzn
	KDQKjHFR+WHnB26RFt//nKH74eqwUoOF7fLbDK+9ekHs3PrB8aHC2cMSbx3CuO0DtqvEPmfpKIX
	LJyDjL9V4bXBybegehyA13du2saApWp0=
X-Gm-Gg: AZFdTZdG91lZgKoF8v34XY/Ks3ozE9aC0Q6iFOcxTNNn5qp1Tj1JVRdRmPeHYA0N+th
	GvWojNOmjqFGX+CPCWTA+7EM7zscSfmXY8f3ZJo0IVKZiPnV9yVTpL1NOZX+ouxJb1Vock9f/6F
	tdqqVRY4Ef+EqzBGKbZLH1Odd5Rjtqp9iaj+nku7LSpu2tIZGDQew8NsM6fC4QTxncsiG2MqHCw
	6139AUOHofREP8LUnnUALOdvEjybMi2UVXPssbcoa582ny/LPdLqcMCnTXmAoOAujv+7+yvNQl6
	gf9LMb2MEA1ugAzqnRMlyBem/yCEDyqwoN5neWSUzX7LfXjL8R42TIKAC7wz7WTR2a9NK13PSr7
	fC6MtAAfevgQEqwXh2r3wtkoQ8GFhlV2WD/2g5RcoISPHgeza/sewFxmVLLJD7y7EJ+39p03L2R
	dwgW378tzRFwBzQptqcBMTsgUlazf4flUadJvLarqN8VdBadxAq8ArnP91n4SZNCY4DKm5f2dWq
	Jpqk8Fihbsh4BnQJCIofGpcYhxgZzuxd/865jkFESMzEZC82u65FZgFEM3Tlw==
X-Received: by 2002:a05:690e:191b:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-6805007b5camr1463433d50.40.1797008799041; Fri, 11 Dec 2026
 09:06:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211165208.492117-1-13343032355@163.com>
In-Reply-To: <20261211165208.492117-1-13343032355@163.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 19:06:02 +0200
X-Gm-Features: Aa3M54r9Ukz8mwhxf7VWxFmYh7bx1CNT_QeT-6Ows0-z-ZC6G0LtRDzgJnWTI7Y
Message-ID: <CAHp75Vdrf7-crXNDSWJpq7-Qg90aT-+ZAJ8hGtMpeaxN07jenQ@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fix unaligned access in define_fbtft_write_reg
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andy@kernel.org>, 
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:52=E2=80=AFPM Zongqi Liu <13343032355@163.com> wr=
ote:
>
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf =3D par->buf + 1). For 16-bit data types (e.g., u16), this results i=
n
> an unaligned memory access when dereferencing the pointer.
>
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
>
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.

> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.
>

Wrong place. This patch may not be taken.

> Signed-off-by: Zongqi Liu <13343032355@163.com>

Besides the above, have you tested this on real HW? We need to see how
the problem looks like on the device.

--=20
With Best Regards,
Andy Shevchenko
