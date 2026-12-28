Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443211;
	b=4dP/omhO0AcufSoo5Ja3F5aK8dUibLHHnvOVZR9seLgPmjAqjx81ElT/31QHq3Tfl4aZ
	 vuDTyIVMgZX6Sg2EvSJtbpCE59ywaHXi5y08/ErH25RUNGbtjNpqBiqcZp6DMTvcAWsag
	 G9Kv612Uk/b1ezDw91BXftxDxp2msYLxbW65KUsjcQhHR+D5oBYRMHEFflwnlb0FDvycy
	 pLtXL87hNkiXa4S19ePGsuh+USEcRLNDW+bvhrcbsFmyQUbZPoW1SOirHC7ru8KHt8GF0
	 /FGvDdW0nXpaeds7XZzY8yX7+oyxocGkr8Z72BUNLLpndBoVsSIqfiPq3mEOt0TYkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
	b=iqtwz7qvv9mmlLfQDEIrfe2OFvrn8husQ+pwfMgf/ybxhcMVFPqak3RBsof7UVRmdFr2
	 C265WHNQJ5atlRasFwO+9fxiIATgO7TrwVxFiUdthBJtEBDP520fNUaSxYh2EamoBa5qw
	 tWBcSc1bkzMdVuP+59krTHNVFL83DXwIQECrd3lk0QOUMsKic3NKuO1haYXAESII6PT+9
	 ZsINh8/JOKx6MeoUGybMUvWzaLv6xpZ5Ufg6emKHZB89XyOMEipduak+x4ZYxVdoIu/wr
	 RoSnABOttSqBMNgZqnL2QbPSXxAFglk0uZNNxeejHNRngKACNzJqCvQxdKpI4WnWC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B496606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B496606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1071103f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443209; x=1799048009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=Om+GLlOQJS9ab4ERmafqBdICyJAkBQ73zLCE8yX03rBni22fpbeMFM4hpvewggKn6o
         KzGx25r2HjMQqodF5ludiztgSmqQ0mhS+wa6WPqCir9eHaMkKxmJAQm+yyOCd95WUnP0
         Lb3sTHrtyqgFhSxEDmc8UkG0o8mepcM41Hp5/kQnoMPK7bhNAUjzCvBsS7znPLGYQ/hW
         OSSqvmjU5E1p7e/jIL43Fui7RdYpHaO1vuNZ9/CmFdU755KK5fSUiPiPlNym3DIvLN6X
         a/uxegnbRF8qCeAMFZv8VpWTmzhFyqMTlV+25cEkT+GYmxz5ab6X+F28f/UMeIMF/tvx
         UmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443209; x=1799048009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=0TzTDBd6pW4ZzRfjTF4UD7YJ2c30DoB6vH4XlbB83pW4mo5iQ8Fy7eQj/RekY+c9dU
         2H52owTso7RpWw7JjSgsqIzru9m0ufcctFU1a0yAMvGYIaJXlwBJaWk8FIHfUqLwprBv
         X8jEetOqB0eIjxJxGhgF+zmA6W4VINTHBIFTfGrV2q2UfmIfBLu9/eBjMvHMPd2HmcwH
         JywYo+iqYDfn5SpcKIPuKODNf9pEefUY2Ujk4A/HDCvj8CRL5Hank6Q+1dsgXrsFAQ9w
         dYKaH8rhhfPrJFhfJxp7yhmZ9KnUlPF6AG2iNbTtKE0MJejzwPCcM9QrKHRc5ESphZ/C
         bLpw==
X-Forwarded-Encrypted: i=1; AL+hErGAShxfKR72EkA8ABzqX0LdogaziaZ5QnJ9T7k7US8yk7NvMKO27u5sCU4kncO1JlcdGgsYtUSSbXKV8mI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGmg3xQXm6f78WFkGOIamKDAC10BDEBJwXXw8+7/R6RkVvtebo
	6ElbTxmlyen0ou7ziCPEoskxuy1I+v5MWaU6zL8Wdxxdekbdg4Clrz0c
X-Gm-Gg: AZFdTZfj8AIYFKMgzgAGoi+JWczR9/QQvFyWZtzIoCE/BpGpnbfCuKoSaV8kg6BojY5
	xTaHJPuHlmE7IRwk4O/DZIcONu2UfHrqiFcO6mTQR//76YvD4ZdqTSGeIKyZ4ldJdKuHZe/3Lxr
	p+++PhTO9NAo4odi7XiKcVdn779FY377ZRhecPcMzuyjuZtDCM/sB3km6btHWDFxcpe96BF4Ypn
	BH+sGmozowQTMjugNzppCeiz5jlL9qnXSfMM5gpgDV9X0OlCK/6Ud5j4UBAVMk1VNB6t8ZC0LW2
	Cvo3tURBd85a8+69jbZX6px7MtUgkwLI+Hb5XnpdmyGXBi/3KNtYuIbcMbX3KkNVN2y+URJsTGc
	P+RaU/IIWX4pVebJxiejEyJwR4+/cZNJ3eJply4wRHtbz2g7fmICrBazclVCD1ypk1R+Bl9ZTaw
	DX7roBBEzsc/MugsvR6hUMEXKJ2dT3OqCGp9XbemC30IDeIte8/CY1h9C0kQyOC5py/iHBdBvEP
	IyDDhIz5QoCB1/8wWuS/RNOboNpUAJTjXRq88MhdY+ADhpA3y7+qwh5xG+HkTEE4pZ73c8qCxQq
	4wPF5Ht/5vg6sjOzyeo7gwgK+5dSGyBR69BWD492NTOjJoU3aRpQvwnP0sPGDO9B2sBfridAkh/
	wkDYG4ggVbEdvPYfkFoITNaLE/WbHT0JRZIO5hdzvaW46rWU9CAyrB28r/llyQ2iwRUy+QcdatK
	os5NKGGVpOTKAf8mvgHPo+iDpj5GK7hzM/HtX+jhmaC5f4+p0xB9BKzSiR98nLT5KOodIXnnx8L
	7Cbh83W/66r6aqdo+5h5tg=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr31730108f8f.32.1798443209388;
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm36545219f8f.32.2026.12.27.23.33.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 28 Dec 2026 08:33:27 +0100
Message-ID: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221171316.1184659-170-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-170-sashal@kernel.org>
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

On Mon, Dec 21, 2026 at 11:51:25AM -0500, Sasha Levin wrote:
> [ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

Hi Sasha,

could you please queue these five commits for 6.6 and newer, in this
order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

a2710072ddec ("bpf, mips: Factor out div/mod emission helpers")
668508db5ecb ("MIPS: uasm: Add signed div/mod and sign-extension emitters")
47c26a8570d1 ("bpf, mips: Add support for BPF_SDIV and BPF_SMOD")
86187bd3cd5a ("bpf, mips: Factor register moves into helpers")
07ebb8c386d3 ("bpf, mips: Add support for BPF_MOVSX in the JITs")

The MIPS JIT silently emits unsigned operations for SDIV/SMOD and
plain moves for MOVSX, producing wrong results.

All seven patches apply cleanly to 6.6.166, 6.12.123, 6.18.71 and 7.3.11.

I ran test_bpf with the JIT enabled on 6.6.159, 6.12.122, 6.18.68 and
7.3.10 in QEMU (Malta, 32-bit BE and 64-bit LE). Without these five
commits, 11 to 19 tests returned wrong results. With all seven, none did.

On 6.6, I used lib/test_bpf.c from 6.12 with the missing macros added.
Three MEMSX tests still fail due to the lack of interpreter fallback
for unsupported instructions on 6.6.

Thanks,
Josef
