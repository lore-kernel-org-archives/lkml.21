Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193001;
	b=BooBzAlRaV84hx1ec7/X8Tzz+ai/+0ej8lIYwgZgTd8ejPnUTyghlm23fRydv+v2mXSi
	 GZ/gZijWXwLOS8Gf5YtEDWiPH5JAdhyA7x+xknDpV3AKTzSB8bweiYl35pVX3T5z+exGG
	 iPdoD9K3BzeXLSqNfnUbr05Hv7mK6edbt7dJReMlbHi8SLvQ1h3mjqjHIkyWxyYV/WKdJ
	 AlNKtqMgo+uWLlsODAcS3NPCHFXCjMqRQRCqgoHW7wREhpCHnc0LcQ/YfmoLyiYl3eUdX
	 +Sq4QygORPWf/jOkN/kqhQnpJDjeoJ/tzIoHQW0esB2fJJl9/C1h181289gQmqxL5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
	b=P1sqAdgmKGhC4VoSQNzITJHDM1ye+UBX2BKkRg6Co8vXstVKF0eQ/DX3rRwZc70R7GGZ
	 k0ywYfnRFH8oSbCTk+yD8l0Yp+g7g/VKabPj7Bhmw0HANf4+ed3zTq0AwwbG0klzuK5Uj
	 saPYGW0nz8Y00Cbqntila520/n5VDs2jWOXZ4nQR5vHqJ3GsS03DRIZkKhvIzBouNhfjK
	 hpcPgb1XyKD0hmbBd8acbcK3FpF5o/j7eZS9NqZIEzPNBy/T8AUJD7L9XtZSCTEVR34Wj
	 TfsEqowXbHz/ltRlIaYe5Muv80mi8rpxncSdjdbL6vz3sqUl81N+Tv1vL8lQb6cRtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1RqdxH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1822F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1RqdxH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27771F01565;
	Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193000;
	bh=f5y5YKyExVyMsJPzrDRHccwdfNVRNSK+rrWB9kEQZ+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T1RqdxH3nbAlcyceSglxsd03UlHd6lE3Z61Mntahxj1TPphVsekhDA53pcg5cn+q3
	 v6CdAZLzY4/l/Ib+tFTUgFBKaASoxMsRrY5j/KeRElLNWv5R4AhNXfVueyXgEq6RxW
	 f8A7HxFE8/kYAIzLKIT3APtlnOYV25rabcgy6i2ooMr9crouokBaNj2Q4c9Bw2oz+g
	 gdhBOQpPaUBAGsrCJlZ/i4OXNzB6bQ2VwcvOkM4kywklkSmTAI2AajhU3ESco6Jh/8
	 63Z44A031G9M5YbXoHyViK5WX1F6+YZZhOcXybSb8co4Ff4BSN7RhcUy1evqVDK75o
	 3RpZazyeJ+p4g==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	palmer@dabbelt.com,
	pjw@kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	cyan@meta.com,
	alex@ghiti.fr,
	emil.renner.berthing@canonical.com,
	masahiroy@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u-boot@lists.denx.de
Subject: Re: [PATCH v2 0/2] arm64,riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Sun, 13 Dec 2026 20:15:39 +0000
Message-ID: <179717961062.1334241.11443982487283503419.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261124065650.1968930-1-leeonion.muyu@gmail.com> <20261126030233.2546274-1-leeonion.muyu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 26 Nov 2026 11:02:31 +0800, Ping Li wrote:
> The shared cmd_lz4 rule in scripts/Makefile.lib passes -l to the lz4
> tool, producing the legacy LZ4 format (magic 0x184C2102).  The only
> in-kernel lz4 decompressor, lib/decompress_unlz4, understands exactly
> this legacy format, and all of its users - the self-extracting images
> of other architectures (which compress their payloads with the
> *_with_size variants) and the lz4-compressed initramfs - keep working
> through the unchanged shared rule.
> 
> [...]

Applied arm64 change to arm64 (for-next/boot), thanks!

[1/2] arm64: boot: emit standard LZ4 frame for Image.lz4
      https://git.kernel.org/arm64/c/d5afcc877f1d

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
