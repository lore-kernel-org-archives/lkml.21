Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=kG2tbaF/kXjpMflp3knTFU5/lqysCoGQMEMY5YPegbRRgkDgHdRLQChPCLWXz8uOzK/c
	 R6xoA5Ecu+Imjg++pyajrH+b09P0uh266jcW9k5hPYw6qA1LRBI5GC9oDVsImMWreBv9j
	 Et0d7tIlj36siRmdxZROXnwMiULkfxcjFQKLuY+XilPewsFmY8+C+fuZlERnWF3MGu+2S
	 5Epn7+G2F7krSe0Qem902qGJwW0HHXkzS+0iqhWQbJaHo7A+JEXZ1lhKvmE/adtnG+n2r
	 dDqZNagr+kwYcx9DJOXDXh1VtjgCXHgXRlYF6GXRAwoLwpjZSaq1RyHeL9vvb1dqgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
	b=fjCV8PP4NB303wJot3wchoMwu4ZQNi446mmtXK3v1fCU5dpNBiUhMsjxYMAPtNBLEk2P
	 1wJBZxyKAY3GepNg/U7iDEXrsk6CAAjT+ai+4396icScKh8qw7y6nxZYkm6MXpPjNe+Y5
	 ttcBytSr4RZdPbEBA6dwhVpMjGntGaIwUgBSSZNH0vMoTYM0BMB+sMrKgjrviWXjxu8pY
	 ZBWhM4rS/b2yTT9MbfwzDEGlR+hRgE4i6NLSQAAqP2MAWdfv5+2sQqRJO9tHlWvEvqDLh
	 U2Bzz5ur83qgh21Og7CL99jR+rg8ITq3ph+D5zGHM64pnoWoVTShk5R8b7GF6cgYINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42962606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42962606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so10925202f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114380; x=1796719180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=RlBb8RW0TKa2XRP2fMTfHeuAlWEkhhU4ZA7G/k+/2BITXzPuivE2/6NQFuSSIFM05A
         mIUuZi4Q8c8llCF+XM5e4s0XaX4dUDl/VmnW9LDlMQdiZZjlUZb9GgfTL8Hqv+ER2zwo
         SYu+eY4omcNVlCEGjtQHW+Y2JdDuORKFDWhB0BfawgQCmxTB8Ra53s4/VqHzoeV2fIyv
         Bl+JqbqoQAE7jbj/tQUbeOmOjccXFO5LSEC2fPqq2m6zvnKEV8Ipv2OSlpzD9AW6jxXk
         UGdBDirV20cX3Yf9LMfDYRZZU6pgHiyvV7Ga25KDs1tjSmKonnEkJ8K6Z3eP6g2BBYgD
         sh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114380; x=1796719180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=BLj3uT6o6lR299QBR/S9bGgOdGSdeJZtDKIth4gq+T8wn8xJoddKLxoL0vbYw9lLQf
         uy1HUi6CuTcTDTwdZXXOvSdYy2mQfMlOswftdhKwI14/VWOalhMBIZGzmHwWQEzXdBKF
         efr8D0Yc+SWpVRttp1LRM9g75Lviq0NzqEgbfoQm8VXAlmFWrawMjacEBVF3G4NWUA0z
         ImppUuTigYMtOQF9qJMxoZVMVPGDbNxn1qrMGa/FjmgIQdZtiUNGDr+0XgG8x7mGSrq+
         VtHb2NrkrTCpIZJSuMBOuU1TbXWxDEr94553tLywYFNrENp7XUhCdPSw6j8RIauVFo2E
         yUtA==
X-Forwarded-Encrypted: i=1; AL+hErEkLAK2z5DXz0w0Fj4EgqLXBcwBlv/YuQH9nf/KysM5BsqIpvoJXNZiryrsJkmhoBaoNzYzvGun8NLPy2A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/mbbwMf+RRV9cM+CFycyAhIat0Gx3qXACuGNRMFPhsJD8ukHC
	tG9an7a4ZQC4YrcIKuxe2IazqWBrvaJzln6kuyv81zdni5qOlRFqSrHDeB8TyAumL58=
X-Gm-Gg: AZFdTZeKm0yTdJBK+/lqWBA7/UQJduWqqS5uKS+qKTS9izz9bH8VxD2Q8GRpKOugm7E
	bX/JuL76521PhOpIMkJcefw4JGFalT6DQiV8d9aSAS/s0GW6UrDhb3bHYoWCJ37rX3QwQdzEoQO
	Taw64okUdkEhLkDSdSyNMzknM9cpwqhBRMxuosciSYozA24akynQUMjOeiBLhudLxW8BXzswcQC
	ZfdZQFf3G3RP5+i/YNufB6dxWMxPy10+UMSfJ0U4OofRgjOnPigrKBx0786InQ+Oxonae8yjrC9
	vvgR27BA+XLrIkGYXixbk1GBHNnWNotA20cRD4228/Pq7oY+/vvyX32Eflt6OMjDcra+1HKVtx6
	jSsQ9w+FajrPkwgks8mqs9fMWLvOqadXf8ixDnvN8JfQBTcufrtXc26mF9a8ibapRENx1K3ZqNI
	yJoF4YZ0dOv7s4w3yXluWTuqK9EmjUPNnY3JMZY4bu5d06D5jQz2ZGgkO53qbMxgl71+SFC9YAd
	PaIvK8d8rn223kLmfwfOy6Ai3bvkIoAAlkDL4AHNbU2Cez3NC1I5wxe2/kDgr18i7ub7vw4YOr2
	jtd/Ev8Xjjnog0SCjJyRZvqhe0OX5ADkr65EBYQuwTUHp/ZXP48lVhG+Hnb0WuT+P9N5Y+AWlH2
	3ZX/ODHApRojy3vPRKqCV2fZj6v+XAPNyrq1I4s6bR6P8e/wXJztV4ek1cFtr9MWa/gQQIDTb/+
	CjGr1/QlV/KtR16qLcQwmUtekLoqIK+oVYhC02VYzXxEOU5pGjr1Ac73A672XU6aPpIw==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57240015f8f.38.1796114379553;
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm70181883f8f.2.2026.12.01.00.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
Date: Tue, 01 Dec 2026 09:39:05 +0100
Message-ID: <20261201083905.2-reply-ulf@aheymans.xyz>
In-Reply-To: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-10-arthur@aheymans.xyz>
	<CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:50:25PM +0100, Ulf Hansson wrote:
> Please fix the global_plat_data first, in a separate patch preceding
> $subject patch.
> [...]
> > -       sdio_enable_func(func);
> > +       status = sdio_enable_func(func);
>
> This deserves a separate patch preceding $subject patch.
> [...]
> Other than the minor things above this looks good to me!

Hi Ulf,

Thanks for the review! I've split both the per-device platform data copy
and the sdio_enable_func() / IRQ subscription error handling into
separate preceding patches for v2.

Best regards,
Arthur
