Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070990;
	b=oWGgRkZNJA1ev/kqBCRzQgKTYWWWsV2qJVQK3J/TY3OYDR2FDGA/KJd/zOZW0gbnywlb
	 mMD6yi3y64poLkAnTWXPBNrpKm88fd8UbZ6+ScBg771BpVQbw97aeSVXRMsxiLLIZOfNS
	 thRrVYcsoANeh0ZgPmjxOoc4r9GBwkWT0qaqGW1DdHjnrH+RsF+PfgTssJa27VKkDYq19
	 jyM5J+deWyfdm+XPsPCej9k7frljgqkKnI6Veqvy3d8c+BBGc3wYfbT3qAIeQfW0C6bd9
	 Ys+Er9WjQFUTUZHxW8OpuyxAevoRzwSZ1BAMwAUT59qchZxZp9fc/pgqy0btqFLkKbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l0ppK51QsdPMLcvcyxeZp7LY3tfo599W2VQ9Y51kK1U=;
	b=4/4aLQhWeLJmNh9Pqq6wGkhvRSucHppjdIk+y93KRFt3rhmFJyR0lbg3r9n00CA0l7c2
	 +Vk5QW2JXsPDj61XuPVfj4BCyGkSI+cMKwOJvf5XpE8Yammf8klGuFKHJOW9n06xvN2/k
	 D8JdJkHVNCmvWYXi180Ec6Oc9lCkdbF58oHmiJDW/x7CgiqE2N0LXKRJwlxUjpYQg8h6z
	 76n8cU9oUsxeYGKDqeMp5Gsnc5lNYw8hXcD77FUGFLbi5hHgVpBdMxv2FPjKmpqAK+JVN
	 UX74BSnlzYQkZmVcKZOJmmjHn7dDSfPuQs1pU8QXH2xXoALFSdU3nqHgxdsvHunAKjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BGg/rJWI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1420606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1420606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGg/rJWI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6993130f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070988; cv=none;
        d=google.com; s=arc-20260327;
        b=k3t2zY2U+kjivKeQFtrl0BIBeK65RAjQWhHg2EbH1Pqq/2M+mXsLvz0NBUh/vIgQv+
         aRoDOvQAeWSAMjYzaJ/oay5ii+PoLWAYqRB1BWhS0eVdE9HXq/twNPQMAqTApgVmJmGH
         iJrr47lekyLFdHO8ZM8EO2Uv31LmEez8TStuFZY4YD3NtB6IWmTYFLBa95YW4v/r/+gP
         dLIBCuD5n5y0sHH53hGK7b8UmPlJY1wc7OqS9jpqhRj6ew/i72dHTgSPTXVaW390YzNf
         btWsB/+fu7gWJ/NpBhPCi1QFGCwWHD89gKai4iw6DM1Zwvvahm1goSkXc2DE3hoi0wvr
         Uv/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0ppK51QsdPMLcvcyxeZp7LY3tfo599W2VQ9Y51kK1U=;
        fh=H0Uc9YdNJToURESstQizPRDg7elzx0SXMyz6gzBPN7g=;
        b=JE3BboTt7iwdz2l9aghFWaUZqHqP+J9ob6vpgQKW0OTmpBGcPZI4LLMM67Zx8GAjNK
         Qm3D/zpSm0MTCxsgC1o+NnngFZniRtLVoNd9ZdKJFVR8NFzjr5FaFEIJPBSP/3Agvb0Z
         esHZUxpLZQJY6QFATB2VALV0VtNUODzWZprayHn4tvgGPOM76oNVyjU2KVp2/Ff9dP9T
         USquRLHNhpadNGGTV7zp8OaA5xBZwRrLvUZ75LIfpogQ7ZaFtjx7wo4qxH9BMYWoj+/o
         rJK6ulGDs0vNak6CKXzkykIfzvKfKgo1maLhIU/GvtLO14QCnp4/9Dtt+fS4FkzSO6qh
         N5dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796070988; x=1796675788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0ppK51QsdPMLcvcyxeZp7LY3tfo599W2VQ9Y51kK1U=;
        b=BGg/rJWISvFtzJhPJ1ozBCoV8zE9Ay8OIJAhFnkxP/qugYuBbhRJ13H6eRxHxz1nxX
         k2BlQB6grhGXRNX7LkFU5EWRrVke7iKTRNhZVacfoqS2GrJzOFoK9reyV4T+Lw/ZbzTJ
         /8qiFDUXQeFCIO9r65C/kyomOUDKf52VUjHBSBQlPimAdDNdnXGqXEhDLOLH6HwLsrXr
         XIzzPLOFYZdg5a/9lTEUltGWlMCYBKQ7noVwChPjHxT/SMwIKHgMUkXJnumwr8LOq7io
         uiNIXwzTOgfIJ5dQe9oJbWR0R6cqjSQD+jhE3rqscnAn0WrTZdDK2Msfukt63hhTM+LJ
         cMUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070988; x=1796675788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0ppK51QsdPMLcvcyxeZp7LY3tfo599W2VQ9Y51kK1U=;
        b=DgUqx90KX2KUdzmuzarEE/oFTMnTDFHomiYIQddyi682X4ItplTIA346nNHAKNPFnH
         fEH1twakscETI8USrDcw11dFkt0IfmqAJjNPIiK32OdY9nhHToDtN5JObK/RgbgNNDux
         1U9T+DqVjokQ3s26LJ7QKNCIiTPSaxDVINWvKcodI0InfFclIaXPyCHlqa5ESWS2u662
         i3xfdy73pltV17LpR2jeCECPSRGSb42eKOi/n3cmqNJLGRdQh4YHW3uuMgYg9eRKR4UO
         v7QjBccH3QmiSB4es33/oiMRN7Mw/XQMUTwFvHBfmNTvsxPi0OwVghSo1LlUdmid8iVL
         +m9Q==
X-Forwarded-Encrypted: i=1; AL+hErGGv3g4rVV3l7H8SafSw4s5QgBMHc2duBRPY+Qi+jEjACj9la8hVWTj2TDeullh32+gkupqGrr241hcfUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z953CEw6qzdCfftHEIrrRD1YTLHhgu7Yxy3Yt4v/B85jQSiuz1L
	J+aoVPZ/zK1KWxu7jq5x7QmbHznjJxyYb52JJnkaa83Es9rdeSm2zAT8rGWndKcmpC9owzLV7aR
	gkmLrR9P8utFSvH/x0IN8I9C8wREVToQyBJOVgvU=
X-Gm-Gg: AZFdTZcL4/zbglv3Siw9w0nit9ZtGlzx23syQIxXyszD0Per9U8PPRZuZv/InPhenPc
	/0EFDPT7SCFqf50uPXkbqoIjUw/JQCgJ73YfBSQdrwOzJS+PCYLvkBqREVjFgNXuqjNXHizFlSe
	vBWw6K6wpyiWyfWwLQocjMiLA9kPU38dhVf33YgV9SzeX1gmZOwj5H0asVkohkIq1g0KD7QVfK5
	z8Lw+73uEGsZUPieirkLbTA+5MKXcNKRyG6UFLSwwAEahlrp/EjYjvg4XWsNinWo2G5d6NJ8tAt
	07fuvTB9wwELBmA3RqAtG2KGx0faxUE2ssJitbGVnamyxOjze62NSnoBKA6dWrj8+mpoG+TslKD
	dUi0QH0+SIyaclcRjayi2UkPR2UtTMYnG78XnkZkU+HiW2sq7CNHj8vqooiZaIsnYY4bvHMINmd
	bkNIKxzc9spo7s15M8/9ndA5BTRKUq4B+VYzxPvicXEgzlewZYiWtNCPM9nyu/XC/xRIPvnOjbE
	+8MTinMklGj8A3poLEvAPy4eE1eez0vAc1k+DfikmiU3CdiGWvqcnModugbI33U0wAmkV0AVw==
X-Received: by 2002:a05:6000:4304:b0:4b7:6d41:f12d with SMTP id
 ffacd0b85a97d-4b76d608a13mr44712290f8f.27.1796070987429; Mon, 30 Nov 2026
 12:36:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-timekeeping-conditionals-v3-0-3f95edbfec4d@linutronix.de>
 <20261130-timekeeping-conditionals-v3-1-3f95edbfec4d@linutronix.de>
In-Reply-To: <20261130-timekeeping-conditionals-v3-1-3f95edbfec4d@linutronix.de>
From: John Stultz <jstultz@google.com>
Date: Mon, 30 Nov 2026 12:36:15 -0800
X-Gm-Features: Aa3M54oqTFiZbEAEFzp8UMS5CCFWwaKQAZ-lT6FA0GgkU4wDXk7fZp-BR2kJemY
Message-ID: <CANDhNCq8cV441r_ervwsfC211hQ=YFmeD-iRc-5yx1j+46ViDg@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] timekeeping: Move timekeeper_is_core_tk() up in
 the file
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:50=E2=80=AFAM Thomas Wei=C3=9Fschuh (Schneider El=
ectric)
<thomas.weissschuh@linutronix.de> wrote:
>
> New users are about to be introduced which require the definition
> earlier in the file.
>
> Move it.
>
> Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weisssc=
huh@linutronix.de>

Looks reasonable to me.
For the whole series here:
Acked-by: John Stultz <jstultz@google.com>

thanks
-john
