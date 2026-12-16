Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443840;
	b=Xri6uXYIBXH96weZBKgTVKb6XvcQdrH+yk6eaWPUM539zTb+YlHnkoSja9+lb13VX4+9
	 733ivz3ie0Wec/hJFr6XR6X/M2IM33CpZMqZtxklFyN1BASBxvg3yCAC75gOKWGw6WjPz
	 peLXna8HPriuWhP92f5kfNH3w38t3+5yCJDm1A+MEHUNrHdL/VGvCV/sb4+QpTiom9Z/b
	 O9zg9FNTxrq7Kzgo3brnFcZG+QHbSMI0s2fCNwtYTrgCNUZxjVg1rII5QxL6qZg0xn3PC
	 qDyIuYIl/ngN2S82D0/NFIAm6JOjCBxQwgRbUDEXCv+ZwpRsuflmVrqQOgacKIOsvQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
	b=2nz5lrOUEpEbtT/rYlcUKadkQw0ZGIvxPA+zNujhO/JgD7nfBi7Y9ENOR7TEgYuUfitP
	 bJFb1A9aJ8eK5eaZtuB08Jw/q3x3ocm9eumh57VygHjBIAERVmM1cmBq71shSnSGiawNr
	 f8TKXPiuY9L2VuA2nQrY0JSnDvTlHXJoB2Iuok5ntJDQByXwUO6JYRwr5die9dZavBkc6
	 EIpOfz+qHahxGg0ZElgzZlxoMSghq1Qsgeqy6y8hBuHDI2yaEjzOIZMCy/B4cxiMOo3E9
	 UE2rz7VN9GZXWZU+00PLeR7ktB4LQA9wy2TvAyZkr2QzNPP1HP0i5wpNElJENToaNfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgKsKLhz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69050606A698
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69050606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgKsKLhz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18333275e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443839; cv=none;
        d=google.com; s=arc-20260327;
        b=pM7XSzpeqqPiuE0G2uhbG9UlJTaDdYJ0P7dk4hY5cmw+Zg3thKfdFGCI4swx5f6fIU
         q913keFDeM/agXujCUoxH1tYrqqQ9Z25h7lCefRaFQIks8gv22+/cQdsDXV3xUuPfX2w
         J5E8Z8GSLS5uybwXOMEoPPOBcavdxosAJItoXqeQ4VkQmcq9jFJFpmQYFMQ2cT55HDNX
         zTiDy9yiC8Ym5XGpCX1T8pJU8rphLLtF3gUIoJqxTFj6KaRCPCqr/H2meOZG+YL+ohXK
         BknPJPSR8eFBUqwGE5BMpwLNqA2Q3kp/0FAzx5DXMvKrxBbB9nLRaXch2pYt4a7S137I
         ViLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        fh=EkL21zMOeuAqzqsJx4ujZMlMRvLQyAW8ckL+cpkoEgo=;
        b=GM2oC2bDQUAdnMhIF1CBqjDs3XRnbqRuI6z7CjfSHNtu1vpYREUuCxB9084Aw8HxLh
         FK8IgH3qZb/6jC3OnTaVC+pdQ5Kc2Mnr9ldZ853uEDqKQCWygoxt6gU1z78OoCnyVXSl
         KaFPtqwhedZGjiHku8E+LJUqBjbkZj37YUV+u3rjIMLcDcxQnhlg20+9ndr3OEOIXSTb
         PwWfoxnUh7BZTP9H2dAiEleId3pVhabqbDgvgZsInWxKANyrXDa5zWARwJEAupQv6Ii6
         ejMZYwnXeeyunyxTIZHeprLt8z0zuLekZaxcT8b4HI47OZoLdrr2dpTNXj7j4KPJaqMR
         nopw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443839; x=1798048639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        b=ZgKsKLhzJwpDpSa3L7qIvo/FXoGaUZAnrdb7pAbfOcqLCKpnVx0Bwf2HIykSCKLKR4
         yiJOAWUVFfL0Qs6S5FdioNdfEyYmco2yHeh84yTGjKGAwObXq2JMIHDCMbSMvI2y7feP
         fHETfO4Nq9p4cIe4zDU9H2llnr6bbP6YrqzXsPphViUSG+UuE5LRSvTj9szL/yB0z/xI
         DIY9c5q8W8k+s7BxlSbR2dENgb0JBZ69qmYFl88F18YUnLNhOdMRCd/9A0Ow7rJnbwNg
         b1C5dI7ov+ywdE3sTq67hfqm9jae82Xt09kKKoOv15HmwM+SCrcZ0lPGUMVP+v/V49sp
         NmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443839; x=1798048639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        b=w+wFUwT9jSqiEHOg7w+b6Wr0W6KCxmObzQ7lukbPVXG2WdYBnFsUO/ortMJA9FcfNO
         PLHCXRZsiunAhKsgmGAG+choBHxiq1kZWx4iJiPF4KYtb4r9QYDnYgLRwZDnKBRQzBtS
         6FhqJyrSzgxz4S1nbV3I6QZr7527JWNXdm4PKLBMUs9uxYPLmluhW7/kRdjP0W7knKdY
         I2nCr6mqEKiwmIQgsKABye0w6uW3LPR6GYmXw96AaLklur7iGqG7b28xOvVQ9+aPbPeR
         9EDUkQ5cLhPP7F1pGFLAI3bzOdULJ7JoleeuzkVjy1wc4uYYAtegEgnDCRp5TnyfzcUB
         H2OQ==
X-Forwarded-Encrypted: i=1; AL+hErHAlT31ZzRDO8/RMvRC6FOBb/SGV7UUEtY+/A9zJdSmvy4U5kMa47cuTviIybmBil+pUI8shQn5LxkcjQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKHdr17D4skbla7WDixXe4AqV7hmZ04Rz9SZ6SkbGodhY7RwOB
	6rbjcN8XwnXTW7QAWxTq7xGFsZhDNGWU7du+E7XfQqJJHKamSuI19Ql3WtnZIH7xtHZV325FOOW
	ZfElML+DKnmSIWtbT1KEJai+Sa4/Uuz/KZifiZQXv
X-Gm-Gg: AZFdTZe0hiVVs9DKomCWtwOY8JLRiMIiV6zw3Ly4b3ACCUyRsQ9jw+lVnK80Oibf25G
	0dbNlGnhGPRZkQVLzvbastCWxkUVYjhGPJ2AjjKGTZe8NbbZDAEtcDC/rq8lHOgNIUC1SmVbfi0
	5dBd1SxYQTZdcTDnqxdXJPfi4O0YRdmPJqMgZBln09gFDDYTM/cp3TDMNfFXoltaSY5BLlehvYZ
	XOWQ5ULNbd+dPyoHXPFTmbvMPA2jaw1ofIZzpJCK2FPTzgHWlb16D34/WUGwSZ/+Yg4JAoJHqtS
	JkiLIjaKXm6Uauhva+vbFbkmlno2sbBY51OYQSHe7rY/QnP5U7htNk4NmUluolNKOUTkkKqDnim
	ykX6tnc4ua/rpN2q3nd5IbcnvpLnmImiSlxvb+56VP6PzH4guHwovkyVftmGyurV/LEt0aVJPWt
	BzkMs0QlfBXM7iOxeUrJff9dOjvcIEe8lX+GmF0OrmJdO1nPoxNOpgjv/S7Fh3n1r+NAPFqfd+u
	rgI8cPGHaIB8hVmtXjAt843IsGfRugTAl0qe6IJFAeg3JpGhTg5sQMlMU2eAcVYMTNWTxJfClu6
	i2+S
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id
 5b1f17b1804b1-4bd9417dd9amr43413695e9.15.1797443838334; Wed, 16 Dec 2026
 09:57:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin> <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
 <20261216164631.49f6b255@pumpkin>
In-Reply-To: <20261216164631.49f6b255@pumpkin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 16 Dec 2026 09:57:07 -0800
X-Gm-Features: Aa3M54rt2LxFVJzkb_94wmMCLBvLBSVXyX4fL-tLwlUnLn1Ja-nZB9_AAMDnHyE
Message-ID: <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: Uros Bizjak <ubizjak@gmail.com>, linux-kernel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 16 Dec 2026 17:07:15 +0100
> Uros Bizjak <ubizjak@gmail.com> wrote:
>
> >
> > I will submit a GCC PR for the issue.
>
> Thanks.
> I looked at doing that but would need to create an account.
> You'll make a better job of it :-)

My hope is that one day, kernel developers just start using the issue
trackers for the toolchain bugs they find (rather than cc'ing folks on
threads and expecting them to deduce a sensible bug report).  Christ,
if creating an account is a bridge too far...

Is it a matter of "I can't be bothered to leave emacs" kind of thing?
One wonders...
--=20
Thanks,
~Nick Desaulniers
