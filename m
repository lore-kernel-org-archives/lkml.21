Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163060;
	b=SccCNSSAOcYtZJA28/daNfC94pF57+8pSktYJJMiAOoJA74aiVx1Y3RNyDUBW8csrwPy
	 QcjsDLYkDVR0WMG5E/w7+wWclidN/iKQrfBZ/jl8nocyA0ofpnVGirmCPJDyteKpOthy2
	 qccDszUlDAE4lRT8QzW7f0uwI/sztOmDTZHpP/jCO6ylObszfLNFQ1ZGw8+Jqi80kC010
	 ehXhit97v1tpwIRTJscCPOG83N6rhjB03ziQeLzoGF1l+xC7x5j+Tr4njh4MdNDoVTX7Y
	 AldFnha/HXEWhCUll7iYXPghPq6nk7dHZFodvXDGvGNsdOGWjcCIxe8ZaEDgCuPqHaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
	b=zpOlPMJKDZsIJyzWnuCVOG9WRmuBXKq1q95w9HHcC5RWRcYKUFA1uNjAGfQxoW9bwrHw
	 FKa3lDAXeCTLp7uvy/+hoWrnqqiK1E7Dv9mG24HmBYneDNvBBzqVPjZ3g2QEyYcGIVJtZ
	 EchJ0WW+X5PaiiSuzQYtPHG8U5vd12FACjcXxPvrkHaLNj6XX7rTRpjrzyACsvsJuV7Mg
	 yCdE968g9kCpdh25Wp7hVAKkbYzHj5kyY02R5Ulw0UiDCuiqqWlirxXWPrfR6eY0ET2tM
	 bQfFrp8i9LAGybEIRdL/yAimWYDrG0ZcU/KoG6PSqBy8rmDI890rIq8YzeXXPh2vCwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28949606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28949606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Wn7equpU
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5b910c838so2665101c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:10:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163058; cv=none;
        d=google.com; s=arc-20260327;
        b=S7yUTKBjf755vzKCzPA86njCRD3OlHP2GkHDVs+ceuZ3dZL9MK9BuV3mc7UlxnVNou
         cQ2YXBeTHFj04aXQe4yqd/ftrKxzyNvOq64PnfZLG/yyKDlpGNCGPA3DqTwkp3nHYJ/Y
         2og8lkpttBKZ2f+14s4k5kRixc1kkVap/Ub1kvkIhPoiVFtB0nh/rMc6SKJ132XQEJJx
         hVdlawDMDrLn8irjNm5pS8JSOWxnJJjMgxAu8NB/x8YbB4f3duvmpx569F5XJv/dbQ8P
         04rRYdkEbai+F/gVZNuMu/Wnr8Ej4ur2tSV9jUE4MIN1451C46BO/lVuHKHgH+l2hv90
         Dl8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        fh=Gu0f9DNHsm/qAzY0I9nWic4Nsbnl9kNdkSXZJKe7iaU=;
        b=b5X8Pp4otewhx1t3FLtJZlQCKlxcYixeID4nFhjJAK/xcSw8KhH5nag8dTkimKoMAd
         zAJqT9XRy6+jaUlayeEq7FpXuWYILDg7Xo7N2rIffuAL1WqqiJtZFzDr6zWycAf0CV3F
         +k3ni4rsCobpQ8BfB19iKpRldGc/xuCvOdhasAby9ICvHblJEJwuOpvlxYfKU51/1ysh
         O8p3eN8gkwp65jUOjkGJ3R5UQnwUJSaix1nV9BU5WX7xR517EtvVa7ATRzqe5Ps8unY0
         Sv0M7RTsGm3CAdT1hvayp1+uTOz+vRwiKOSrCgPsnZ8Z+E25ZZ1dIczcAlOo7AaihODj
         8wQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796163058; x=1796767858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=Wn7equpUW6JWNpjUZlhsqiijLVg5JI7enKImMTBbUlKSlTu5+ZNo8gA9t0yZ188vVp
         MERtP9Nlw9Qox37P035zfqYWQKjm9YHhPpcXFKQok9LZIwdbkTZDiZ99SFqHORGQQ0wU
         b4EDhD3KHIvTQ3dLAXuf09hxMkLoFAoLXmhXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163058; x=1796767858;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huS9g92QA70MBh+BDljxxq1wcDFvTB6j38NOL2z2oVA=;
        b=WD3nOF9kgYGaQ/TfLUW2qiXGuTEJmkgq4Xu2uME11lDseRmDQuC28JJ9TWyO0Zk2ct
         U0aGvhwknIIGRZbTOFlNxR3hZiNMzuQCiOGZuLsIbFRNux8Ko5wUbVPzn4CnD7w+VSiz
         UwzOzXAW5jAXWCTEch8Az6v3NNwrqa1IpBbHlcCneiEy1FF5LPGoqTJ2xPjwZhxbFHo6
         nr8v0tuA5Lupi4N6l38AMgHqAZI3kJl7Jh7f9mZVpYkxt3XpHCEKId4tVMkNnZyDXZr+
         UDrbeu/rjgvAqR1VzJ9SVH3X4ohHhShsEIZJNE4kd6G1uR06xl+czoZ6Uw8+tThMWGjb
         TSaA==
X-Forwarded-Encrypted: i=1; AL+hErE7M8UZveJgjStRXxJqwBvgeQ+acq6fU/m0oo1/lcZwM9H7Y5qI4xGRw1z/W6wmg52FSnpjSi1iHBYYxfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lQjnXuk0xd0ilkEDSeeTTbZT0oK8zi5lyKU7RFjt79h6Rz1dx
	iVedBuNYgN95w2/KoUvJDo1ocip+7j7Lid5oqt6TB/cGl4QDmCuYVEsB4PuXpCZPkKdqV0g/kdt
	TBbh4aPAHbWNP0ZGwEBpdpM+exuenQjv4Ul3EI/bwag==
X-Gm-Gg: AZFdTZego0uMLb/ETywnGmasNl9LmxtzDOMXIafFwmjYihGO4NpbP4z9rOIcXHF/FFV
	kquPuQvGVlm0igYlM+nRhA0DzU4vLeujeP37srb+k46pyrALAy4f2FaddkypQ81cERY3bPMPsmS
	Zjbxm0Ka4Kr4h33biZx8BzaFOlpcHUpJfiPBQLNY5lbMsrSzKIIqeobRO4T5lkJBcUyNaEo/iug
	QHa7xAaSAV/ZDtjxxJ9tTUAJTSLZ9pFGotmgftGIn9wJ1HqyDzr85pQYnQipVlbOD8e8FPhtMWq
	ZfofaNhyueLUUkaXkD9Hbv+NPHE6PqiNQiArtl3ugRZZcNeIGZb9dLarqndXFRm60r68JZlJyA+
	20Qs/oHF/2quF1D1bkXe3LItvCIvKrdebSefPNP20
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr33825097c88.40.1796163058024; Tue, 01 Dec 2026
 14:10:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 2 Dec 2026 07:10:46 +0900
X-Gm-Features: Aa3M54r9puh2RZnGbrk9pWr_UYeybop54jPV4RC1s0r9MZcToC01ooS1eCp-fOg
Message-ID: <CAFr9PXkFaigV91hEAigLa+pgVV_52SyvxHPLCFM=DLY-Ht4r+Q@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 01:40, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().

I had he same-ish patch in my tree. For me the keyboard mostly worked
but pressing ESC sent F10 or something instead which made it
impossible to get into the menu for Quake and play the game :).
I pulled your patch and tested Quake still works so:

Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000
