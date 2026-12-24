Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109688;
	b=d0YQX6Qnb33K/yreRiNkQb1oK2VJ28e6miFzSlrJSHFiajPFQLy8fZBxcY6kMFMliA7G
	 pIx1WGmp2Rrls3ARtQbVGDNw65kJZJhb+Fho5JtA4bEzI+SW+KDodZ5zcvdj41jm4fhaR
	 mStFjxlOMc7jb4NH2TGucITxeChQ0biCVkdm3RArHbO+cYdp79V9HUOlVmN/V9nMuF/p/
	 1BDkFqGpTdT6B7a2xMx6LGm5NA7ojVI7nMEQJMWJW8gTQBBudP7f7RlQU6t1FtNgNd/d2
	 y34GzjQm2vdl2MkHXh2H8eTOiMnXvJ+neWuY9gSz2PAEwpPO/uQzru8U6YEdEY1HZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
	b=iWrkRUgmFXX6fhhwnSBC1k0oQ7+NjnpV2hwplnE43HYtahd40Gz1yUZwV/gdEGCEvaBO
	 NhYB0U+IIGjN47wUhJZd9Az0yubzZ7jqOz4I4oNjGo8ihEQDLFUyQXrjs53dCrhukzVPe
	 Km3JQGiCe1y1LD698cQw6qaVXcZQWo4ScCmYy7hsQEMUvfKF71fszyHs++h1xb+6cxJgY
	 x+RkCRfQj/pT98X6l5J7eBhXFCs+5zFWszHKG11g5+BYYg7t0nqYaXtrHAhfY9CUzywyk
	 CXtxaaVLVi8VWVMbRZtHm2z24rgPz6RhUS3Um0PGNwQXcqC/CtPDPzY8lZHVd33RatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJBZYGLm;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJBZYGLm
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so888221f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109687; x=1798714487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
        b=IJBZYGLm7YEMnxonoBscHJw16cOSJFkaUAwGqpJ3k8gKwPMNJSh0DLlOF97Vhabzte
         HDLc8JeC+wst6JCYmlOpaVy+fHJb5r/zlShygdiy+WdNYOcW0wbXw6qwWf3eliXY2GWE
         E61JCcJhseS9PULTYRbUJpSTl+Bia6B3QQOQlLZLvLyLXQtGX8xxhDoTwM+IVKyPiP1g
         sDOVMIqKDKf6mXWzegEH7JvoK723Wdd+fkO7nMncigHY3ORwjRPydR3QCHIRyDN2TRfX
         JVQu9T+3GJNdwBWfWfSgXqQYG0n+35GOKED3kwYsr/U2Ap9Qjcik+4zd7E8TXimjN5xh
         WXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109687; x=1798714487;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
        b=NQOdpEaM3gZXbRdzb/yLAo9tbYiKKzE+vFGIgjTuwpHwuMMQFZlidAIGO8N1Fg6UrE
         d85mJRwTzpGBiJ5HmkjLbIlbD43L01RrBXJgWnr/vqD75QNoliRz9W8cF1s/Vjc3IihO
         S0mxFRpWDXhG3AjYcmjjedktqYbsvGQMvwa4B15O3CEQOGwgU6Uqs1R+CU6ck1pXdJxW
         GPHciRDHw5xy8sX/+ExjOOhBpkI37BMVVUGG3I3kXRPqAoW+wQ7ZEYTEu1fg2cTgZwSa
         0rxwbPlPPP9Gn/EnqTk6LqB117bV9699vH7oXeaw61QXt1qeWLrx43AJ8SkYPjLcLrUF
         Efiw==
X-Forwarded-Encrypted: i=1; AL+hErEmGUUjfnoYK9ycOz4Q3fgejcooI24+menjV21SSq17sDtFQd223nKdAKyLaf7XMmFu1EodIIIUexUX46M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5RndMGGsZ343DgBo14cq4NdYMU7T654bhCVX2fRYz5lVNaUa2
	1MaekYC63gD1RrE7o2Og26bJNsoStpv3KM6r7AIg2MdiH8lEMW7NksMy
X-Gm-Gg: AZFdTZedclvhrltx5G8SUckCu5gVAE+9v06Q/7PADA96nToiaT6mjz4i6idptQ7wYwZ
	F20Ce6asr7nj1DPNiDS4YHfaayTqvw+LT/3O81wMUAHjAUCjTbuN2VJwfdAsF0S8qBkqtdQGPKv
	C8ExT296zd5Z4OBecqDKBfFBgIgyLEPK8GIafIV1r+hNf9WhNcPoWp9f5b3Avhl8yqSh9004+Ov
	ZdW1/0HfMQsuayQAy8XhsF4Bb68iT0LXpFNnk3fZCl5o3llMJs08xmV6jgcaYziIkMgb4Om8kaL
	okwW9icsM3K+DNUC663ns4yuI0dBQVlIj5tuepUWYCdVTe3mpdhqLUlksvtoTiDRMyS2OarjygZ
	oV9TImUHQ+Q7Wpy/5qHBKEIT8Nw07m1TANFodZXtHzxB2W+4sA5rTURCnA2tzdxhZ1hJMFDy4JY
	mBEqTFK00kCfI0upTdIDobDwuW9LZMZOc5jt8RR7YEiyEluXcoDVlVa3inPKeU/Z4bUObVG+q0G
	IG7qlLThHbSKuXEyNS5juQFl09TgxYa9u1fIEjEsAvwb4SolXU/izNP3UGswXSJHDXOQ7oBAIV4
	ShXNH+Hr9tTee8ERMNfe8PYlI6jZZK7NeujTo04lv/bnJDUDvKBU62Q7sospreRVIMt1cndumQx
	T288I
X-Received: by 2002:a05:6000:1844:b0:4ef:efd7:bb82 with SMTP id ffacd0b85a97d-4f00dee9093mr14751176f8f.28.1798109686642;
        Thu, 24 Dec 2026 02:54:46 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm37609446f8f.9.2026.12.24.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:54:46 -0800 (PST)
Date: Thu, 24 Dec 2026 10:54:45 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Trung =?UTF-8?B?TMOq?= <8@tle.id.au>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman
 <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy
 <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Ritesh Harjani <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 Segher Boessenkool <segher@kernel.crashing.org>, Julian Vetter
 <julian@outer-limits.org>, Madalin Bucur <madalin.bucur@nxp.com>, Sean
 Anderson <sean.anderson@linux.dev>, Andrew Donnellan
 <andrew+kernel@donnellan.id.au>
Subject: Re: [PATCH 0/2] powerpc/io: Speed up the I/O block operations
Message-ID: <20261224105445.471e65be@pumpkin>
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 10:21:03 +1100
Trung L=C3=AA <8@tle.id.au> wrote:

> _memcpy_fromio() reads the device four bytes at a time and executes an
> eieio after every read. On a POWER9 with a Radeon RX 6600 that makes one
> memcpy_fromio() of 32 MiB, which amdgpu does while probing the card,
> take 12 seconds of the boot. The same copy takes 58 seconds once the
> desktop is running.
>=20
> Patch 1 makes the three block operations use machine word accesses.
> This alone halves the time during probe (12.22 s -> 6.11 s).

Does unrolling the main loop once make any difference?
(It may not if the 'out-of-order' hardware makes everything stall
on the slow IO reads.)

IIRC some ppc have a lq instruction (that loads 2 registers).
Using that might double the speed again if it uses 16 byte TLP
for PCIe reads.
The little ppc I used had a dma controller associated with the PCIe
master interface that generated 128 byte TLP. Spinning waiting for
that to perform transfers was the only way to get sane throughput.

David
=20
