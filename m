Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167076;
	b=0vlG0FFBMf/oKh1fsDmP7uPgl9iikgFYUaqBNvxXZ7IJKzCZe7uFs8FVXbJ+Wf/SwJT3
	 RS78UiFUc7NJ0cuWpF7zv68USe1gYMnKz1KD1kyxu0zh/akAWVupG0qXyJPlxYLA3WshT
	 dG+I1ifoyH95aDhuj982yuUSNPwHUSmt2a+ifEz+QwqtSMWVooahNBmNWTbbbLpcJ5CiA
	 CQUq4uy+25f/UNV++E3KejgStZmQU43Kc0FMLnOE0KvNDzCOCRTcDXBMOyx/JEleV07wp
	 diL6jrVNPZPo9JSN8tS5LegpHccy839wrwmUy+r1Akv7oxitkqdLjcYQovDTH/JEbOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
	b=lJa9YCVAhNu8jn4MawOHUebUVmp+Yd4PtzWS4V+sWOKH1GymrvL13b5fDZwDoWQyGtaj
	 xa0IF1G1OxbzGfNITzvse3/yH7INnWvwxbcU1QpkrNK1yOcip71YxwIIlFZ16hYPp2qg2
	 EoEidCm3huXTGGMYLNebGVWG+pmH9jcQrfK0St/sNlqhAIhyyDTuAZllWSdiZUhUJQKJB
	 jrk3FgjLiQ9eWknNP+OE3eTBfrrCRTyMAPMRa7ags5CWQS4F4IC7BLnGQeEpYqfIgw93k
	 P4Fagrkj6O/3lMKWR34C0lH9Slwoyx7Wc0FuCosc96r3QGEoD+P+M1EnzvQtwoFEIkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JctzkFdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FFB606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FFB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JctzkFdq
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2b25786d9so1380702137.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797167075; cv=none;
        d=google.com; s=arc-20260327;
        b=N3raUFjIiPMg5mmVtt5o5Kr8rFbe7Uc0tE5r0B4AEgOKSYRWS9PaKtNl22bqbyarSa
         uX7a6NfWTvU3G7WJsURg/KKXDM0oEAkrvQcH5+5j8CpsQeWRbRL7RFrhI4JLvkOcJiQ9
         lFkIZ/iYZFDIiSjXjB8DQnXhAesnj4zlLpfHrhU9FR8bxNOfJu8alXOzuGu64TWslPic
         YQ5l2kcPdrTmbntNYE3Obt2dWXRhl2vd9foMpb1PskUJCu4xFNzXDW5VW3cYpYfishxW
         U7FXLkEP03JpzNELhBgqQUORWqCGRPDpEXQtIWkVwV4vm2iwh8UY1LmNxOZ6t8Jx6UDW
         r3PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        fh=Sctw6CSJOAqanZyH4aRGegX+kAwkNN0bHUilk88VEEY=;
        b=Huj38/Sxb1WyrtrXYG3MHGE0NCwzc1fpZCFg3dgqg/uU5fAbrSvVPERqB+EjG9Va2A
         +ibAX41FXSSZ1pHNx+yTQ6IfSF50u1buoZ3glqkU5oVWPn7J3PaDXIMSvYvgzi7AW6YB
         f4csVWbbnjt9DcJzna44e3MUs5jPwuRSpnh9QXv3P3liEBRjO+8I1SSS0UzeHW1tjjOH
         7Il8+iODG/WDz545O9mjlY/BS362UHaShzfCT9n3v302DOyE/FGcfoC0wJ4HUFYaBOKN
         1FKtqTr4ZPeCDwH7anvpAOSTBttPDM0NGSPBBKlmiSO5YTlIa+4bjm2fNBtuOVKztNis
         k1/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797167075; x=1797771875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        b=JctzkFdqmxHEPqkAFVjBndSPstOg5f9nEmhKgWTC0A6FuUBFSwdbDF10NTNYUF1IFy
         KouH67oUv2eJw0IxNTXB+WT8s9dx8w9v9Nj3NnQh1eVaKDbX4y7baMK2Gru0lqNJEVj+
         rkq4sRn7TI/aVE/r3sSMGPODr3rcKNrbmAxf4kJYo/5+AoDVvJnLPnT0ke3zFwVqZVjC
         +WnKzcZX6JdrpxNhkoEFTuF9Yvmq8sxVUYZC31s64d0P/VCIUNhBeiABetbnBf+SvoLa
         V0Ld7dp3mCPJOuoVLFyeVJoP2jyptEZrGVH7Jrio3ZGhkIQ6mxViWRsIXJrjxXVOnvAk
         Em6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167075; x=1797771875;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        b=TaDYnTV43sv2cZqRtohHsDG0FaTLFQwjIcnlO1R71TuuVNJKnQPBZF7t53FgrshbvT
         Ki1qukoe71PqcvXt4mUC564sG4LbmMbWDhu6hNhXSgeX9oXAOk0k6ZjvHj7SNXEkw812
         ZHPCGsi16p8ldgi5ScaYekPlU4xxMLOY0vim6VncjmzT8NYf3LeoiqjWDYymDx0MKW2h
         0tK2W2rizzTVLm2226LyDt/kPPcy1bYsJgn+TTDcKO03WbhFevwk0BhGOQ3YAxTCFmd2
         pmxGlpTknr2q4OzuAuundO9KvnfNmqpua3MiPL3+SZxf/OSZcHbOLBFsYzx/bWQqMycA
         3Z5A==
X-Forwarded-Encrypted: i=1; AL+hErExW+VvLhftnS1t3gx0As0r1SqMIpP1Zg1ImyYYzkWBUxFl0bFh3FTTlOZjrfkphRsnvc0wWkGCUOlZhSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoCA2n83Iy0HMHd0m0ttbQwKnO2hBX+gLi+UGY42BL5p44qNMg
	RR3+fOW+qL7fAIsfJL0NqIulK0Iyr8dFpKzrzovPYCRyD8Qx+rbNYWybjiCK3o6u4c/MNYrDxiP
	AK6kXu/z+u05m0XhfuF7WYQkVXDkxVydpxus2E7M=
X-Gm-Gg: AZFdTZdrVcgSTej+WGbb265ExRbFAdIOINnbU1KIxUmSe/BTZDGbkui6KshxEH2t+IO
	QJa8vrg73X1uRCCwQ7KDOh55L/NHKz3ewb6Yg+KidVRjQ7k5gJFAoVBkwolu1qQgJzFQA7PcCTz
	p1myAr2EfPnMBMm/r0b1U0zr9D9OZqMqyW4o9NOL+6Kyc8PFjPQaahdlAqUEDXOBw/iMVFlMItp
	dvGv+iU85xv3pmNZ0AI9zskvNQ2GZJ37a903mpJ8612Sqx+wYLKiV5scoETB63EZ5dgKVx9xYSA
	ZSYPrGwzksQjRQSB17Q5nhoTFyBMdEOuLtyTerJ3+ELsVBr2ymSopt21SQutgFq9YwFoN5QDc5Q
	zKza5i6m3XvAlyle1x3OtaHy1zNGv1haM560+izUHUBLk21DpZjvaqqm+dN4Pmew3P+aNZQ2Co/
	OA8iBpP1HKrzF3mWHAE7VHBnUrpFU68qNdlovfWBF6RxPsUbi1FofjWxVvoXVPrEXXWnKWdlhZw
	/coQZPJkJxgSRaENsRcqfs/7sMESjhHDKYkBXbLsVMoGMIVvDHqcyTq+eIdGSQevtWPo0vq5Vo=
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7db8e1906a5mr1971476137.26.1797167075045; Sun, 13 Dec 2026
 05:04:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020041340.447727-4-lucasadramalho@gmail.com> <20261212001439.932415-1-ic.gabrielribeiro@gmail.com>
In-Reply-To: <20261212001439.932415-1-ic.gabrielribeiro@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 13 Dec 2026 10:04:23 -0300
X-Gm-Features: Aa3M54pdQTSePm2_CsloH90jlCDUcwjJkx6XrIcLSmdOST52sJ2IrVTTTty01hA
Message-ID: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
Subject: Re: [PATCH v3] docs: translations: pt_BR: translate stable-kernel-rules.rst
To: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Lucas Adryell Ramalho <lucasadramalho@gmail.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em sex., 11 de dez. de 2026 =C3=A0s 21:15, Gabriel Ribeiro
<ic.gabrielribeiro@gmail.com> escreveu:

Hi Gabriel,

Lucas told me he would be traveling and could not continue this
translation, so thanks for picking it up. Since v1 and v2 are his work,
please keep him as the author and add yourself as co-developer, like
this:

  From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>

  Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
  Co-developed-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
  Signed-off-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>

Also, I could not apply this patch to docs-next:

> @@ -65,6 +65,7 @@ Estas s=C3=A3o as regras pelas quais tentamos viver na =
comunidade do kernel
>     Declara=C3=A7=C3=A3o de Aplica=C3=A7=C3=A3o do Kernel Linux <kernel-e=
nforcement-statement>
>     Declara=C3=A7=C3=A3o sobre Drivers do Kernel <kernel-driver-statement=
>
>     A interface de drivers do kernel Linux <stable-api-nonsense>
> +   Tudo o que voc=C3=AA sempre quis saber sobre as vers=C3=B5es est=C3=
=A1veis do Linux <stable-kernel-rules>

The pt_BR process index in docs-next now lists plain filenames only, so
this hunk no longer applies. Please fetch the current docs-next from
Jon's tree.

rebase onto it, add just "stable-kernel-rules" after
"stable-api-nonsense", and send v4 with --base.

Thanks,
Daniel
