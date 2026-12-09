Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814684;
	b=DORxTGOgItUneUmUiWk8LZJLLcMFYvjn0qG4Kl7VFS978UmRNaZ9ZTiP3DEk5dZWaqZx
	 hu/W+BbRnAkMsb6USNxmcfZkklX3xBl/xq3Mree+rmpb27PV4nIg64PlT/6q9nwjsZxbz
	 76nCJG73wRO6Hi4YTU8vCmpEfkjJJ4A29dEQ7FAd0O3NgB1dEePfok2Qg/YhrnKiRTQeX
	 B47tVfi3aivcAFp7PVKx+w3rQPttEIEZu30SZ6O69wt/ReXqcVuAaY5mqFfJ6x6oPji29
	 tal3eudhpt1f/7AIvCV9EEeTyUBWEfAGSyGpRZl2n+axF5hHSOiLmq/4S9EIaqb6RLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
	b=NnDtKdSoHLGkNex/igpAzPo7d2pg0MOkoUZo24kDDUtYbYV21WulTqff7IM9zQnMp8wa
	 lmzBTXC7O3P2qXPRm9TXQa6Szc4nEhWKHSIuplFCA94tUjy/x66BE3EvIZmoj5PcNDyNP
	 k6o7hJ2lw4hN821+k7ajR42mip44rEAIWnsBBGp2ueNf64qOU5W3DMTdIIengkyiJm6Bs
	 HrQusopL6fkcL6wULO71fFNClU0COxHXCiFXLQVNKK2xI+HO9ln98Nq+RGTQ/td6PpSbT
	 OohRJLnnuM8rjkweC9jRt7BaZjDUNwUDblj78tVtTXPevDpIMcp7KqeDG3Yf4s2IjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B906C606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B906C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0kiBN26
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so7205031fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814682; x=1797419482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=L0kiBN26/FEZk3Hn6J2euOx8HHTpvvusvNMLO9hsYRDB17GHD1SqpkgHvDU3Y6RY/4
         x2+9ihiAG/gLec4XKIVItCIC4UTMnf7gx/L5UjgG/EcEdanIYI4StMescaik8kTW4620
         oBmwOc51R7XZ+S/nxoqzFDWCQ7EnUgSLy4M03mU42Y4z6WwxDfeoRs2f+8uQhc/0yqfU
         QoHNanPjcFrmhd0WZiZdvjrt7bm38mqEhdKI3lpwNPJoHu597YJRvzpz3PF2yqIaXMsA
         V1eo1YEirl07vL3ZqBNcVi4oRsWqlnoxxT+4UHL7Y/VbS2brGfTDxlBU8BhsfzBmRu+/
         guZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814682; x=1797419482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh3Muc97m3VHansU+0OtUKUfIJu6kKA3tJMMoxZHe3o=;
        b=QshckZ/OeCtaAxnXpzl7SExtz9r1wMt6pInag8hTyQG/ZDfpxy8v4N7LPOI4LUs9s7
         rcM06sYFxbeuhPhqdlkjU8AVA03nL99zUvpavUzbQM+voUkJGdln8kK0o0OW7/c83Ci0
         7QpoH6OjapMOm9DmwdKEuzdAGAg73063CcU0n7DO0rTr1UVrhWWeBMPiauWQv0rXwFdx
         lRIYx5Oj4TWSsgO331oyCw7SgznQT1D8C0eTGHs1Ez5bpF7KxMTw/NiOBhvRAPVKYmZE
         IbeJmECsrIT2J8imFjxOhvw1I8OxjdEa9Y+K5twsIc0gH0BxCtWoL/ldDDTd45pGupns
         5DJw==
X-Forwarded-Encrypted: i=1; AL+hErGnZccGgef0UDpp+TmZ9xFRmH/yluTXfKGmS6KfjKjSDnnls2QDQusUo22o5ETKIf/kYUThJnMZtAU5XSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNtmp5gPtoyi7uyX9+qm1pUTuS6OPL7IeTF4X4ooXSnb6GQ3xG
	5VhM2phMPsPBJYzemlCR04nvUqjVsS5F0Z4Dq3YP+jlG5A7Jm9gUC7X8G8idTPKw
X-Gm-Gg: AZFdTZeuWLu7MqYC5UOHftuNn6RxQYE/jRC1VDGkmWCOZ3E/4oRynssePDx+A4B47If
	BOCtmIsCf8RpFyyvAS97FJVlrfrFRLCSgCXte8HU/I5biaKhpDhlXlun/LIXrWt+D0kLIPzksW0
	Brj93bIOMs3fDVlYqNZwRRL0yQBh0zjTNOUBLNxpo8eLOgv5BkmScskNweRr7CM8Sn/dZ9thwyx
	8MfXytan6UAZ4MACBJoJqdxjGpOt3jTYHAuLwJB7gt1P7LNByHrMZrp/C/peZpQq4fRBEOx7G3v
	TQOV/fjuHvlQPCxhq8bjO3uY+sBwWM4q2CLzfG1TOntUWrFokiXFECKkwGw4WjzD6VObemySQ5r
	s06JMFp36OoyOxEVGtk9zc0T0pIyFVr2s7VKkAQTINOI1cwGL54CLkJfK10IG/sE6PUYJnD13Fp
	hp0rynhHAUXal5Aaa+9Lr2tuAQ2HDdldHiD6TAfjX1521/BAX6u2v1CW2hMXtf4VVks28dV6CT9
	q+shdBWA8znyqdBKk+4iKP8HEiWtkIH7lrxGsGqzN+dp5q8q5V3NWtsfYr4v/oAluXoJfoJZwcs
	eb6XRVLjIukH9MpnfgF1OiM057edInS7Bm38mewFrNYIda/vZ86B0tz4r1sS+yt64HA2ww==
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id 2adb3069b0e04-5c3b4ba7d24mr685520e87.11.1796814681737;
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
Received: from fedora.domain.name ([217.218.153.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm484037e87.26.2026.12.09.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:11:21 -0800 (PST)
From: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
To: dhowells@redhat.com
Cc: linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	bolyki@bolyki.eu
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms in pkcs7_get_digest()
Date: Wed,  9 Dec 2026 14:40:53 +0330
Message-ID: <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261106200423.37769-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com>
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

Hi,

I have now independently reproduced the stack-corruption issue on
mainline commit 0fbf78feb38a (7.4-rc5) using UML, GCC 16.2.1 and
OpenSSL 3.5.9.

I generated a harmless test module signed with ML-DSA-65. Its CMS
signature verifies successfully with OpenSSL. The CMS signed
attributes contain a custom 600-byte OCTET STRING attribute.

With temporary diagnostic instrumentation immediately before the
memcpy() in ima_eventdigest_init_common(), I observed:

    digestsize=735
    buffer_size=201
    offset=8

The following operation therefore writes 735 bytes into a 201-byte
stack buffer, starting at offset 8. The UML kernel subsequently
panics in ima_eventdigest_init_common(). Register and stack contents
contain repeated 0x4141414141414141 values from the test attribute.

The guest was booted with:

    ima_policy=tcb|secure_boot ima_template=ima-modsig

The test module was submitted using finit_module() inside UML.

The build had CONFIG_KASAN=y, CONFIG_KASAN_GENERIC=y and
CONFIG_KASAN_STACK=y enabled. However, this particular GCC 16 UML
run did not produce a KASAN diagnostic; I am reporting it as a
reproduced stack-corruption crash, not as an independent KASAN report.

The custom attribute produces a "PKCS7: Unknown OID" message, but
execution continues to the vulnerable IMA digest-copy path.

I can provide the complete reproducer source, signing helper,
module source, build and boot commands, and full kernel log privately
to maintainers. I have not attached binaries or private signing keys.

Regarding attribution: my November 6 v2 patch identified the
underlying incorrect digest handling for data-taking algorithms.
György Bolyki subsequently independently identified and demonstrated
the stack-overflow impact with a KASAN reproducer.

If the final fix uses a different implementation, I would appreciate
an appropriate Reported-by attribution for my original PKCS#7
finding, while also preserving György's attribution for the
stack-overflow report and KASAN reproduction.

I have read the proposed messageDigest-based approach and am happy
to help validate the final implementation.

Thanks,

Muhammad Mahdi Amirpour
