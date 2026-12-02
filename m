Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232435;
	b=srfkBHZvsfSNdq3NwUmHIeWGTy2pwDGXbSnGYdhGuqt+7gFsa6yLphSuWC9E7hUiT+GL
	 Hhs7U9Y1Q+yhvN7UsoM92hX7hK8Wu2cTA324hthhO7uZ/Nx962NrzkcdMMjs2NNY1Niqz
	 pzlE6X9GEFTjDHUUDCqIMipemvkQSMRH67oC7KElUzVp+BOBfUGu7AXaGsXi/99egSikb
	 Z7lmdqenjF0r9SN427n34djAdUiF1wKRBah+98Uq5EdM3/YxlwpZmKSXg2FnEBDBOO+W6
	 7GeUCIXdX6x9FTpCLEUQKlerfKwFdQVe6wcDT0eCNshJwuaP/57Itrpb5pq1PSHAgSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
	b=5SlSGQUtxE8C2sMU6FhPppKWxcfX8mq1amhwJOy1EvtoQVKSDfwLY5gZeULbKbDPSx30
	 VLIGkrlbs3CmXu1/UK7iafGbe0PY8TpQ/d9muhajIul1fCl0lm1xAWkMAZ33vIa5T76Ry
	 rUjxWlvff00nZjnRM2X2SyEFVGdeB9jQZJJip+ScE9vGenthwn0Wou9naL98Ff1dlXXYc
	 wIEplLZbkOgnglwl9aweeN7LJRVtS+kgjQkQ/Y/6Y/w4g7OpX8dGGQPboHk0RPCAS2dH9
	 FyyNGRlnwitlEU2DFX5Vuv2fVyVh7sgdJownwb3MO/IvNMCWqM4EmIUsDJMfydH9DIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqN6BVC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46501606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46501606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqN6BVC
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1202468e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:27:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232433; cv=none;
        d=google.com; s=arc-20260327;
        b=aIBUyF+mUz9NAG8Q5gvriDWivios5b43UCkXymRCiGiKP5oqeTX3Rv1jRQKLWr2WDK
         gpMocXF3HBFww7kaASYD0jOVYWrfdqf877SaKtKveeL1eBfrkJFL/+wmVlwcqD4fyXi/
         Lx1xeeqaroDFu6ZGR1G9LgpL9+7aS8b4h0r/OAAtqIMSPWwirctauOBR9SzSzA7s5Upq
         WXMsa+djgOa/fT5hH7IMOpm2RD0brpreLyWh84V0fAo7J9erBj6csasmCzzsozfRzT3t
         MJnLxwbm4hpMzCTATvkOeL+Lsn16CDjE9BkwkQMv6HRFrjYuWj615/l1ZkUWRDJY8hka
         EUMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        fh=OX3JJXdCS0mzXJ5IRdmjIjNHkN8hql9FMDvolGB41Zw=;
        b=MnkwbDvr3BpZ5uBSoSyMLZd2NbVKWe3vqpW+WXQfjpy7j8uGqrnCo+czjqd1RWknwY
         ksBpwNjZsuwAdvoHV7Wfy5zpjFG3jraMF6XeVVP/C2ezz5L0wVlKNOtkpmgsLCcXx/Y0
         e0Rp8LXO/eVOWu9GjMHv5STD47qwdh9S+X5tMm+JD/lzAWFX3s9l8ROGBTDmZP1johFM
         H2ArCvzM4w8dzDyMeAihl+CYSHHQelMuI4BDX4WsBKf+Yu/WwzWRn2rb448CwiwxG911
         qJZagus42Ei69H6EbO5KdIjiOCPmyClPiBPKD0AB6U56jKmMdd7s9fGBvmkltldM4jey
         eCqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232433; x=1796837233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        b=wiqN6BVC9GGjNW48/HN7Qyem8u9FvDMIXtj/WCTm6h0qTif7ew0biJGBJNRni/t+0j
         clpJ+Id/kqfcYuUvyj2afMwug5EJehDtAkH60Y44GjTkuYkxKi08HLNQPiVJ3oLO87k5
         6vtPBRyhE/M8gmaO/W+d/XM+UA6rIMb20oWproW9OXE+pu0H2QVJsUS/0kXNjIFzrKtj
         sQe4J/T9LKXA6QGpGMkV7ZteuF87F0pYnDc1ekFIYGZUqV2BebZJD5dSrvXu3dRsZe7S
         yhGMO+XCv12gNrMogfHP/B36LGTQNlSqany4Pto9tK2C2+J3vXiSLqpkmBqoKSxxlUzU
         LKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232433; x=1796837233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TXe7REHW5EJOydsRhpB/NKFshOG9NQRRgmZYzznyamk=;
        b=tpsO0HlYtpN7eGheF1Kl33dh524BWdMpty86tuzRjNP20Gc0Dp8xeqKzmontdgTYfj
         oHhuVuegPulvZyxRuuLk2+JivxfTRos8xcCzzIEWQ03evzhXLUhANAuJY9gKlkR7CHlb
         mjHRrDTMyNIZDExIR4D/A2yBDxuJhU33wosLlFF6dcEkORJNV7CO9HCkUyFpm56WgPf6
         K2d7MLYbh2oDypekD62SytXWebFGg9lPY6jVru4Dqcej13P7U7JQGH82cPtZlDHUm8nM
         /W28TXAyWxcfi4P/rL1K1jbuOKv0ME8JPbowVoRajELuoroBdF7U5tBkl+ij2geWupJa
         V3Tg==
X-Forwarded-Encrypted: i=1; AL+hErFxjqcL0FCCHaOsFKqHFCaNQb8cof0KrYhL85Qs94B/dJMWLmD7GXrdm7YFIeCabcbpqsrN1Vn5OaOoDkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R5SfPTU04y8dnShzFH1Szq5TC+6JV5xM8m09QDiX9tlblA5pw
	wTDFWkJ1sY+TiBVULn4NBDI0vlI45Ye1BY5MujfhIWFxW+UDH1PtZvTQe42pvcUo3vgc917KgPZ
	gLgAkU54PkxuADHf1hWfrNIIzEdjbH3Wyxg==
X-Gm-Gg: AZFdTZfqsp4ZFO/JfzDN0Rl8nAtwhG2F3mjMJtVaiLRgTMR86eIv9NSOXFYJocndXxV
	abI1ZmHq4J22HrDbU0SNTafB0G5LaXnGi9tCz63kiEMHIiMeEdv8AnZDX5ZvlDeCIV85YLij/UX
	HzML37nSuO5o9TJOkd3qWwhOEjg62FuRyUz3GY5fXV//jKqKqe2jU9I3y7IOvdskWPuQ5x1TkmY
	wd7cLGXcxhlEroJkCOVKjHwMORdiErqAL4zppA9QSvAiIwkNH83IwOiiBM1mzD3l/VJ5HMcZiTv
	3XyjhR9OJtR3II9djpldXjQiHSwrJYxicuCiXeInTz4iyXRlVGUrviGs1QQLK1TIg4dU8PMA3fb
	XjSJHi573x0rXeWGm4pdUBO1Ge1RRDkE85El9gEo0q/LsOp6XAJpHTGjR2Yp/DP2Kf++Xy4PpOW
	ivkeKND8qVTr+7HXueufhh52clOUzPrp0znGxYdvukvPI0JORQrZmqKwhUULziYGH5m6KwOGEqu
	Og1ZEsxcKiwuSK+TpZFQOed2I89U9LIACxFtV4e8huj0+LBeykAi38tEzRXoyepL6IH8i4hAQ==
X-Received: by 2002:a05:6512:6718:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c1bc55528amr12101328e87.0.1796232433239; Wed, 02 Dec 2026
 09:27:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAbqV0pePZWqctY@sirena.org.uk>
In-Reply-To: <axAbqV0pePZWqctY@sirena.org.uk>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 18:27:00 +0100
X-Gm-Features: Aa3M54pGr3mcEGxb3cC7zf_I4t68pXMTLiV3NxM9NhqDOxNOn4p3bcHimSfXW8E
Message-ID: <CANiq72nYC64Qy8AK6hQgF+8xdRqYVH4RjW8mzGftFvvTQkRhiA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-rust tree with the rust tree
To: Mark Brown <broonie@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> I fixed it up (see below) and can carry the fix as necessary. This

Looks good, thanks!

Cheers,
Miguel
