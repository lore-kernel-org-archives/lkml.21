Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192997;
	b=LfnrEY2mUAzwyMT59Na5/GlcZ2zOFqDrNSxG1tnZzM5wQDA7PmpuXzYf//Fmt0sPB6TQ
	 aeJGKkQR5CQfZRt8yiInhFlyK7jkV6KcYTV+Y8IyRa/n3A+8/FN6bwFlhsbKYlzsRCara
	 OKm3BY4mMbxxwV9JJgTbso69LqM7y+AE621cukwCkd/HsM9u3VB8xjy2YpqQvUOieiL4S
	 vL3ydZ3GzJEu8nwFVWBoffaFHNbDCiDGDZ/NvRwczD3Dgd7dida8RKmiboAJCk6WiuEID
	 4OhpzDkNH+bnkpRVu50N8uYREpCYjUvo8bt4npc/a64lnVB+Qma+IlFEfYsn6RqNqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=97qmU8e5hBy+4UqlzJAFdXidvQZSGo5ODvqgWRbYhR4=;
	b=a6mSUc9D3bdnfS4N1rk6f+uV25wG57ojpcQxQHurc5Xm0A9hkbq4fF6Ss5fyLVLIAowP
	 CxbxXz02YNYPEtqJQ3FtiOpH49JjOsWOelFl7ch31n/g34Bzm3F0m7rs5DvTT5QL3uE6x
	 KWRaF2POOkjeghWEj2gYg4JbfIDgZcbkU+CurO3/853adI9Em1UAi/G0R9q8rIkJj1/Gh
	 5OK67GeDGjGmTAi3BB9O5p3ekrQsa/Paa44zDsmSYXQZLISIDSu2nyI3rEHVWIUABU6+a
	 ATDLTkyqSW200HbEt7HPmOp/JfIZLmaSnlrWFUvfjmR1m+5fn20fk9vK3lDcDT8+KpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAxSgVB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B1A606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAxSgVB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71391F01562;
	Sun, 13 Dec 2026 20:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192997;
	bh=97qmU8e5hBy+4UqlzJAFdXidvQZSGo5ODvqgWRbYhR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAxSgVB08KyRGZVgEfEZqF71dsPVbbbMdw284Tt08NnBxXv2NhbuKr03OTh3Qbpvc
	 SKZwi1WlzVopupnYhZD7zt7PMhyy7FIUgfF5RyGBGLPODKwVQLPJM3dyDmGvcb1cGB
	 UVAXhjhVxPLAxqfprGsWCDbZGOwCjA1s/pVZoTMNf/idOrySVPNZGOJ2zLG6kANh+8
	 zlZuJqEFbTcSxX/Y/jS6yF37hd0jB6vB+xiyLW0DPJCoHpT00+D+NdI+YsQ5KQVs5D
	 C0wjkioTvVwpLYl/8oGUaPwMHx+b+Og6V18A9rnY3BkoDImXbypepD9nYi9bCRKohr
	 es9plQm4NZNBA==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Ping Li <leeonion.muyu@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: boot: handle all compressed image formats on install
Date: Sun, 13 Dec 2026 20:15:38 +0000
Message-ID: <179717940225.1330944.3732323018532656639.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
References: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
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

On Thu, 19 Nov 2026 12:19:45 +0800, Ping Li wrote:
> "make install" installs the kernel as vmlinuz-<version> or
> vmlinux-<version> depending on whether the image is compressed,
> but install.sh only recognizes Image.gz and vmlinuz.efi as
> compressed.  Any other compressed image that can be built and
> selected via KBUILD_IMAGE, e.g.:
> 
>   make KBUILD_IMAGE=arch/arm64/boot/Image.lz4 install
> 
> [...]

Applied to arm64 (for-next/boot), thanks!

[1/1] arm64: boot: handle all compressed image formats on install
      https://git.kernel.org/arm64/c/8aea7ef6d6d6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
