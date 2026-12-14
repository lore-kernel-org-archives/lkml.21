Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273851;
	b=29ugzJI7odjW0hl1kQTaVNy0nnQa1N5LoUL5xxqlW4ZX9K0thgxVVAIEdPKNl3OZQUCh
	 LGEgSk/Ilivbk+wVzeydyen2Z3w380HI8droMUfbplW7imeaM89xwUsHFK98B5C1x0Z4F
	 S2OBDOaQfQMzXvQ3guGlCiIpWqEaDsx7RTqjrz1NnSgH/b3KyMWtkUnBdtjgLZ3Z2oW+Y
	 xJ5bk3prXEaBRZcqKC21moQUwRiBtIOKiLsSGtDkwKHm8C2dZIqRJd4DaBC0JEHbQYLIU
	 VdCV4D0bRQyIDGGDSxsZTMzkgAT6JuRJTurJZavDzzNdo6xdq3Iz7/HlWjIeqyZX8aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
	b=DxHsOsNato5RavJQJ2CW0KAmMbI7cNmAtdalSPmoFw5aqDyNDp6SM+2EMJxCGjYxyWGw
	 Q89Jws3YRj4J7P6PQGSLrZUbfwz/Y4eggkbwbmkkN8p6btpbK6Ct2HjQ5JuiJ9H/m5ZCy
	 +UE0bBK6g3p3/z6UmL6dvHR/5WpGBc8j9de/FLSHSToNcpooWBJRbLFVgMfXTk/Zu8Wb0
	 7lyZxNZEDhwmIT2rDONc5yE4GSOPMHlvQBVYAFyYHAF/bN9d02ekUq3uiBMUd7wcJ3x1l
	 VUvDHHoFpMA4R6YY8nqIxs57ZUG/AHCM+jlqjG12OyHOANaYh3yRBgoXr1862BSJswQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl9Z+qET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6950D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6950D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl9Z+qET
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92123971d1bso30772686d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:44:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273850; cv=none;
        d=google.com; s=arc-20260327;
        b=ZeSKbUMA3pEwdgfW/PWfRHzgi5mMdAuzC/yGz76QXVeEaUIJfGK/yItIZ2rlLKwZHM
         baorqH7vrDneRTIp3yprj8pWZzpXgbGHoo7o8wfNBMOCBIUfHwCuYtVJDFFn/gcFW1eU
         QGQd2cmvFm/jz1bQCie/OSdPKzVtN1zkE5T85PBb7qyMgd6ddfOGrzZ9rrhMhLoEJMQP
         6MzCSCByPXtSRMahZyMbItTD5pOSZuHfrEFAkTlt22wbFdcmPzFAbflzQnAwd8HqQKET
         Jjy0TXza7cnURPupTtn4Lm0cHAIy5PcABVqQr9vdBD3zv5AdsQjWRKcFxeUVXB4zH38m
         YdVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        fh=kh+dahDnhiYhvSLYhLyfvKKdwHvjjCfNuJTe+dWc1wY=;
        b=NBj4dzKwhyXn0engM8GyVIW4Ti7ei/3+S1Ta4A13tE1Og/NCdGNZvj0ZsvviNUMFIF
         eTAxtDenaCzT0gkD+v/d6OcQtVhcvy6uSz/H36+yKaab53vmi8wu3KBZgQTo8M1I2yvV
         rOn0C3bZSnP4hoNZIQQTqqcLSjNLQKRW3Hgu0PX9TCxo/hirc6UjM9a7F6R9nBCH/rMS
         QtTlPr2EcLLiHPwPsGkVs/Ml/tWz05hPyU1ZIRVLu2IhHJwx8UAf9iiWf5rI2AEQVJAQ
         TiOZkzC+pzSSJ7jgqQSUo514ETtMZufx0efCkYYKKK7vtfFe9BXPGSN+4JMXuRZjI8Sx
         Qf5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273850; x=1797878650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=nl9Z+qETYBWoU5XagXoF0PeqTWLDm9dw05LbUHtG28owgICt0caJD6esYo+z2O7woy
         pdqQvq/tZQWqoUwAD0DMv0tU9Ak0zKhJJPSHhBPdY5j+4Pilqmi9gipu7xpuBzpnFgDa
         tOEfeXyTv/pO/4pS9fxwtSQEkRcmsXfThrYQ35ysZxXgzuqFQ9OneyyYYSsoAgbtOfn3
         hcqNlUDvA8M35KobPuk4YpVBE0MPlz+zQ3oMeMYHio8amGWcG8NoPJnXl+oQ36zu1QUR
         SPIDVhbEylogAuxbM2VtcJ0j5ABdirzA82qZvRJ1Lu5L+GIy6F85kx9Y6Mw/jMdSkH5L
         7INw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273850; x=1797878650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcEzo0znlrTV2NO+y2ZMQwKosNV8DOxrRzNJss776Xk=;
        b=IZHdj9k9DDk+b77UO5lm9tExLlGH7x1hAqUmH5fUjgEk2ubBYmPIEFEhb3gxlqgPc6
         iy7gzrS9a1I4ehGAlpcDDwQ75is8Sl/a2ZmU7RFuCje4M4Lsqx7aO6nM5o0kIe8hx+QC
         epygywATb0ifNCpMFKqEICO2woi/VPJ3+7L1k5DCWWmrmVWZkOkeKQzXadroY/teRLm7
         fTUzesP7oIANokTxN5VNlES7puJ0Cbc6GTqe7fpxH/cjrDo+R9u5/xiwr7vMqmlfIvqK
         WZI0VIRH6erpFFpXbdj5f3f455oQzPXvw6xxBk1/t53Je99jN77Vuok0rzzYntykDI5c
         rDQw==
X-Forwarded-Encrypted: i=1; AL+hErEv3PSzDah0tK0DUiC7qhqxc+MHE4L6xRbuuPBK9AIfUAh8RWC9xKHBoRMmWtF42ITqYzBFsBteRqSaaSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IdzX8Ba6rqg6QYJgl64rrsTANO7VMYSoYmGJ4UAxHgxdFa4lu
	8tuKgkYF1dFhVxBD62zwT294DHVAb9paGe7By5bhvgPjFP9OG8CLtseslO3/5/vkrv25MIazv0H
	JSwAQYQDSkmUgPO2C1YwOGoYzZUZWX3s=
X-Gm-Gg: AZFdTZcjl99KoGjhpYj0IgskwKu73vqywomIz8H8JNNewf96u17BCI9RAQLrQbHTOqH
	Me07lWN7PIGOEHzf+jixfrTQsxcx15z/NRNtEAH7L6ZhoqhXcotUM4duCrj3s1db+9E+UE/Kg2D
	8ghgDKMWAFyu77nGQt8H6NE+zF9vdIz201RE35G9H8H+RJEutNHdnsxVi+7594VaNNtEgorelzP
	I25kD/3BC9zA97qGF2W5j/K4UFs/CJVx0sosshNUzDr9EkaaCIVjP1lYmsWtro6G5dhW/+UJeLC
	hEgTv2RxdxJVPwBqjnGGejwc7vMbXJ6zmXyJKdrfRH5pTK5oE87d2QIJoZ6QWNBJXQ5xfxEHuz4
	rShRgoZ7G52fF4sNffSHQ4aFWEwCE83W5FdJ9YEW1b4arODnrWQy7vFFix5+MIIeL7bPDRZahLH
	5Rhjzl02ux1nACZINWbjSKOIEEDG7TvNwOlFX8y4k/n2c7mOc9QcMLBoQ=
X-Received: by 2002:a05:620a:410d:b0:94a:8bf:19af with SMTP id
 af79cd13be357-94afde89ab7mr1388550685a.30.1797273850367; Mon, 14 Dec 2026
 10:44:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171941.O8nx8vgR-lkp@intel.com> <20261211161348.GA26527@lst.de>
In-Reply-To: <20261211161348.GA26527@lst.de>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 10:43:59 -0800
X-Gm-Features: Aa3M54orAVExA-PWEC0HkrR9o_6JpMucdqNatwHHI4344pOAnIwke4S7WrPiRnQ
Message-ID: <CAMo8BfJTWqbF3+xe=+38A4HQF2fHo-BP977vUWsMo02F4wqGHw@mail.gmail.com>
Subject: Re: WARNING: modpost: vmlinux: section mismatch in reference: 0x711c
 (section: .init.literal) -> ikheaders_cleanup (section: .exit.text)
To: Christoph Hellwig <hch@lst.de>
Cc: kernel test robot <lkp@intel.com>, Scott Mayhew <smayhew@redhat.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Anna Schumaker <anna.schumaker@hammerspace.com>, 
	linux-kbuild@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:13=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
> I have no idea what this even means.  Adding the kbuild list and the
> xtensa maintainers to see if someone understand the warning.

I'm looking at it.

--=20
Thanks.
-- Max
