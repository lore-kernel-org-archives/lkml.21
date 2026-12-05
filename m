Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458879;
	b=CEVrrlrsxcgeD7HunDLALnUD4ARlkHPgooOEKF7V+Rztm694oSn+eOirERKUwRMgcytY
	 1pSeVaaF70pcCL8o+FQOdyDEA32LVHghHXNGe5ZNvYodtArl6Lg36e5pBNj9Pa3LYT69e
	 /uuO0VfpRUnhwC/PkBrrB1A/2VNV8sfXIZg+AqbH4lg4WUjh6jZCub9kmt6aNc7xtouui
	 DGsQHr+uMzcqUvSwddBwkHEyh9bAPq7KoKg42/JiCUYeOjJHitURtdhgQsqybxMctQ5uV
	 5AwTZ+O4b/Z1/Cqs4kC8na6qKeTEIg+1RdfOwPdOT7NURmJiK0H4/ly5izDct0bUY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
	b=QWwvlT2UWRoCHIlKjAcky5fKNXFiCV6dZDb3F1v2PG6u3hszmRUSoMO2w61HiCTFH8+r
	 HqFbKacDmcW6Ttk77RuOdN910p5+uEsGtsvEa89xB20YctDKncWx6a12kzFnxdMSQGOEL
	 vitzh3pu3fdnsp0el3oQ2YQ6I23/Lnos7jKhGjB3Xh9+Zi6TAvDUcxMb0/0I2ZOy28RJH
	 AfklOrZ/GMj99rEnR36ftre1Ga5NSfx7DFoTdBNkL8r5oUUsIVODCyKY2okj7nj4L/ywi
	 zPXh+nwDOzu2cnDZijF0nDDBdzwCxt0hBKqA84MAIP/EGMd+9NEQa8ATDlH2aRH+NTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R80D1t8g;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D38606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R80D1t8g
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5adf7eacdso74374c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458878; x=1797063678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=R80D1t8g8h+ccNIbVC6FbVSjfIS+6noZJEJrvrm5GHV5yZ3tYiU1cSSMSKQeaTwaWD
         EjaBGdBroX+5pPJ8lkKhY8/a6VIkOPszVjDuqtksjYwHpfn/cZXOxT0/qi4Dr2CzoLNX
         KHd7WVRZh+zBNceKwNlhyftEzMkDWsnnDpfkAU1CMhQgbUcOSg7DK8W0DyNSiI/HT9Gl
         fFn2hcDe/ebi+BbyYKKXuyuby69Dr+C8mwUriTTFg8t65JhezUzgJwi4dpas5Yr6yIIN
         nk3C0gX5tkbygsjuD6ezXBViHxzzP/hLjnVGbMI6AzS18/906T0Pz0mk1vkxJYBrpc34
         Wv9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458878; x=1797063678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=UeXzQZYr3wQxWDbkmvYW2RJ6htty2585QUWRHP4eErG+M9c+hNaLPaNr18Y7ZyVvro
         OTL49fhQJZV2Kt/SgpnoH1yWugCjat0ovmZogyqkpm4WGJzwwE8XJRx9DsphH6nwd7I0
         qT2pSoCdMDiSWerRswJ+96Vc91iLXsgNwIIbD+dsbiDNCDOR4GrVLxHYb/CoXgnA8kLZ
         UwazB0Ke/n4Ar+PJ27+2o0pkLWh0xVI+ypuohfyJVhDZajzwwmT7rvhyIrcKwsUJ08HF
         EWoTCN1yEyIRtuY3kWPvnt/6VYh93mI/Y2ZHGljrA34MvB/OuNex5V42BAymXqMyLz1K
         xd4g==
X-Forwarded-Encrypted: i=1; AL+hErHf9vylBGpjA4inByi9xgErd+IUxRvFAaVMc+nequvzYHuCix36luCyFZCvQRvrP9nEC6I54IkJpKu3MMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ieTxYV8XoVJeJpm3/Poo7oVL7gNhgc0JqBBRAAs2aBGVDwdtH
	RKiH33U6JXWaLBO345ZonXn+rRLmsXcRGIwDaO+HOduRx45BMt5dJC6pLCp2jBf2
X-Gm-Gg: AZFdTZdwFEpdIcZsMuIXBeG8d1JMu5/sancyJaEfqDMgwKvqyc9M24rgZ4aq5c9Gonp
	qSWh7YaTIST8Hmi4pVf91fH7tnqr1itn+48dLAIGUMDU9/4eeKpYC4g/Qly85qt3ZSHlSN5zepD
	1ME8aROyx2rqwjSO2jK9IpvntdW5oYM29zlbrZpbqftd05A/6xJu0KW98Ney13hwY0eZlI7IanC
	aIVV5ESFKcAmS1NlLoUoBYqjcRgeY5K15OOveHpI2r8FuoierGaM3lACue4mCYiRyB9TsjJyFyk
	IYgfC0Iq4GQSMsoTNdxNfH1v60Xh1O+rkjJRt4QxI3Yn2n03aWiP8THgMXsBo9hbUAdR6bl58kj
	9aHMP3grcIxp6ppdke/AT3uz1531lYf9NElcfU5MZDiUoB27ddivKLCuC/QCXdI7aRfKZkiFyV9
	29Tm+8ElGzSt3QYC4BWju8/T2nfwUA16ItYc/3eu3rPYiVvgXgeC6Wy6cFLYkew1Cy7+3oESBFq
	2UJd9m8wERUaNxQu4SXa3DsQqwPRfkeMiuGt1iBIdjVd3CGhVIcYx4HiDvdrQeEpKBmVQOg32Wk
	8oZorW7YwkLUSDJr17Gk80jgrWwlq37U8fUUBiI0rKOJaHTIPbiyNg/QpQ0NJPUYNQX4OOmBxmW
	EhxtpDjZUAGXH
X-Received: by 2002:a05:701a:844f:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b5d70e3415mr4771034c88.13.1796458878238;
        Sat, 05 Dec 2026 00:21:18 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm14439454c88.14.2026.12.05.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:17 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: bcm - Reject requests with too many fragments
Date: Sat,  5 Dec 2026 00:21:16 -0800
Message-Id: <20261205082116.2597262-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251182@kernel.org>
References: <20261205064109.2526623-1-praneethb2002@gmail.com> <sashiko-outbox-251182@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 07:02:46 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Can rx_frag_num still wrap to 0 inside spu_aead_rx_sg_create()?
>
> This check lets rx_frag_num == U8_MAX (255) through, but
> spu_aead_rx_sg_create() takes rx_frag_num as a u8 and increments it again
> when data_padlen is non-zero:

Right, thanks. The check in handle_aead_req() does not count the pad
entry, so the count can still wrap. Please do not apply this version.
v2 makes spu_aead_rx_sg_create() fail with -EINVAL when the pad entry
would not fit, before it allocates. The other sg create helpers do not
add entries on their own.
