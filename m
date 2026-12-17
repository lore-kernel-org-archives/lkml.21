Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797473789;
	b=wiegNCekdLT3l4nwXpgI75LSV9oBIybQAEG2JOlhR8pbYJNeenIV3ZxmOmMlcGBxVy6L
	 E3Jj9SKrAmCstyKELtLLwh+xzfT7zkcOakCccoHWvPiWFQE1DJ8HCeCQkwYyH6WrrxmkL
	 PQTsZ/NhYT3riut2pT5mW7WSRFVhoNqeMWGQBQp8vJOzHTMglHSKAoKCPcgUqoc3BaFnO
	 8kpRosG6E4QUYoQP4RkF8maNBbbkAUkEsj6B/w/keTjFpGOXuSYJaJ8bNMf00YxqcQs2f
	 YbxooXZPY/xf2d4GJ/gTzK1Sn5sIAx/Pdtw+Z/91hiXS7Ep1VuruOtSNRO7SJOOUylw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
	b=yvyIRcwTZDsWcy7EILQjURSKwulIvk5HxFq+LRuo35zbs83HFCKxqDTHz0JrhHRBTYnp
	 L5k8C3WktZgslRQd0Yf5I0V7EGO7nP09tMVG/3qILWRmMNyXgvRHuz2Org2VMjpZl0C0U
	 AxH5ojqht4kziE3yAnZHNdsrLZ9JBUJk1n/3Z4ju5ShSedwLpGN1rsTodLg4YO9+tLmOQ
	 N8iQAlu60vdXRpTJX4N2jx0Pgh9brHSKezhLUdnMvVz98Z1KQwrx6rPix/wUBYnoVa13x
	 pmDUfhwXB0DcbIWjue/MlfPUCkkydxslVfsQbhVWAeOI6yZVANyiVW39NxO7NKlXJ0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9bxd4BJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ACE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88ACE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9bxd4BJ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso428593f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:16:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797473788; cv=none;
        d=google.com; s=arc-20260327;
        b=ULQUNkNuKWEK/3n6FlUBChu7o0q2lJkjcic6+QppOmvuylWiWY6zFZ+mzM+aX8umYI
         zJnC+Agzs0dlg0NlSEvZvOK4LJBLpYY6vK5G3igH4kO0l0CiX0Vv2qfvZ14ofVXYGuMj
         dhoRxeDL9/qZXbS8dczctiSVyXxgOF81KVTd4neJdZanFWEwBivZALYG0oqlS+osCEOc
         U8lEojiNp0WywzOoZOO1KRIbTNdzsTdCB8Hfd91yJGJMc95WmvyWplcEfNfSDSwhvuxl
         WiKSbgmKbD13RZfXvsewtgDC2E7LnS8u0RhvtEZZwDQyJSD+CLZzEqcXqP9PWo5Z353f
         iS9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        fh=WgCtcGKidm4mO5e04G4rbfgKhRlo16pue+MmHOx5YfM=;
        b=KRmBdGhhK0OeIIovgNJSqivK65z/sYhWckEbXS9xPzBfnLBb0rYmLoqZx2FP9h4M61
         vUOfNsuGc4KgckL+RIejf+c48mCxwC1qKv5H2K0ioxX/nE2L9XtCCiU3O3Y7Ejs8qYUW
         JxDpI3mYSWawfiRd82HuRFY/yTKXJrq5U+DitiFzbXm/C6vhJ6IOXB6TTf/IIawgYCTd
         xqhM2xDq98/NIPtlSPV1j1A8bZIdUZCumLhikFZKjEETg0EUeR7lnfTYvVpBLBxhvmaB
         jfrleoOOCE63uE5noD0Ue29xMQTMhoiUQ/XDvtiQzLxjua5hn9druCxvdvJfBcJFjhHT
         B0tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473788; x=1798078588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        b=Q9bxd4BJyWNU8mPuonYoDhu1h8KVjohZUf+/uGLvRB8KKHu07w5JF1vPMSPfGDORVm
         rXWVnNTSUTnt36d4ELNOnCtDicV2nX2joOIcb6YnCtxdjgeRP6oe36bQF9WoYasjBBZg
         VNTWckjSBTRJILeRsMBJXa8L8BqabIx4C0HTK0x46cehIThUMtRtRGusQB4ovnsjuiWD
         zbVYwiRLJcKq3rLnKus5QCgYC6WbXR0Y41NnsuQIQROLuvpMwm7q585+88xhwWYTTiju
         IVGSMh/9MkypEj2wKYrq3ZVLkOHQhOB9W6WI7shUlZmU2x15K1JnSeT9n2BxmnzimIKx
         QS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473788; x=1798078588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        b=LGeonQqAUVs5ikC6TNhZFRMpNUsx5ww7/PwsYKlXVNVuKlzkKl8DjVp2UPyPfTTirM
         sbMFVIepnbkUBWvUiT6SkXULN9sEDVAwuv/swHyjpQs6TRUnw7qDNsntybApGk9hjnSQ
         1GwJANmeVuOpDFvhX1AKOX9Di+ABMp2MeZ8fgQAcbA5SssQdLLwOFUXqFW5QSH0q9DFm
         EsNWnrpFm/pwZmeaI5TBtYEmy3umRWzensKbu3x5kliQlx6myLwmvVSkK/617fv6Hmci
         ZxhF3JBrlCTZzaYeT+v7qOH9RkeWsJDev7ZxhdWPzPelnEYFIDEk4cd8aG5nAkAM1ele
         otaQ==
X-Forwarded-Encrypted: i=1; AL+hErEKk0lnDpYasTwHSbDTfHpAyI+d0Ry80FVoaZ+tq9fyWb2oZ7XyW5hntEfHS7bzVlZzUHRylWSumg1jg8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKnUYa0XpenqE2I4FfjpuxFOpeWWBtupPbBXcA15Q8+RxUxdUQ
	ZdXSDMKtF4H9DzabLn0qK9wbthh8dV+g+vnDR4tdGD/8OUOjXeHcfP9tJsMexgxRcGAahSLpjPg
	vHzAyx0+GY4ZcXVbAT5Vq/QUGNgSdmBc=
X-Gm-Gg: AZFdTZfkJo5Q6eaiXolAY8LhgBAayNoDP3/4Q76rYz+6/QK8hmiZPtG+1qYbHGEmABB
	Sp/MEG/vZKosZGxZ7LGywmGQ/alRnnkgOIORpRP1l3LgJO0T1vFUOfmqEfg9FYCHeATxQ//iQs5
	8Sr10NNYSA8MDrW1KcljCif3d4XSlAdl8k3Pzh3Cy5pTPxl/uVQiwObz0srsMqCkVvGVIlJVE4O
	mPULgo813bVwAd/INwQKAnoyS04OD3DQsw8Wh78Nh/yYeprBScC1aFO2vY/CpgRd97v14lFpOdU
	LL0lfn5xXD7kS+nweZ7UBeOoeNGItaleNIFvjHW90Acq2PwCO2EWoMO6v56DeQWJ0zxffRHXqFc
	0EmApQxMCFeuD96QqucpiLG1zsQa4yEUBtxWjTIYJ2GdYLG79/AR6/40F3DkMtRr7pAczZGAoMg
	zjjKZ+xSgft/wR2SPk
X-Received: by 2002:a7b:c056:0:b0:4bb:5f12:336a with SMTP id
 5b1f17b1804b1-4bd99002b67mr28664515e9.10.1797473787718; Wed, 16 Dec 2026
 18:16:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com> <ayLaSM4JYrTLNTqY@google.com>
In-Reply-To: <ayLaSM4JYrTLNTqY@google.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 10:16:16 +0800
X-Gm-Features: Aa3M54rLXp1F3TtHdzlB96un2HzHvqFzpwDDv8KTSqogF1v2Imlw0e4JwVq0PmY
Message-ID: <CAGdLfDdWTCafqU4r9KSXci_za7Nwh-CASu1a05cKn5GU7DoxJw@mail.gmail.com>
Subject: Re: [PATCH 1/3] rust_binder: report death notification allocation
 failure via BR_ERROR
To: Carlos Llamas <cmllamas@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, Paul Moore <paul@paul-moore.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 06:36:56PM +0000, Carlos Llamas wrote:
> nit: please drop this emtpy line between tags.
>
> The change itself LGTM, so feel free to add for v2:
>
> Acked-by: Carlos Llamas <cmllamas@google.com>

Thanks for reviewing all three patches, Carlos! In v2 I'll drop the
blank line after Fixes: and add your Acked-by to each patch.

Shengqiang Zeng

Carlos Llamas <cmllamas@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=
=97=A5=E5=91=A8=E5=9B=9B 02:37=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 12, 2026 at 10:42:45PM +0800, Shengqiang Zeng wrote:
> > request_death() queues BR_ERROR if allocating the death notification
> > fails, then propagates the allocation error to BINDER_WRITE_READ. This
> > reports the same failure through both the Binder protocol and the ioctl
> > return value, and prevents the read phase from delivering the queued
> > error in that call.
> >
> > Return success after queuing BR_ERROR so the error is delivered through
> > the Binder protocol, matching the C driver's command handling. Failures
> > to read the command arguments still return their user access error.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> >
>
> nit: please drop this emtpy line between tags.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
>
> The change itself LGTM, so feel free to add for v2:
>
> Acked-by: Carlos Llamas <cmllamas@google.com>
