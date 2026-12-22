Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910600;
	b=BIvbB7CnsXK11YW8pJ8ct1SXssa4GFpQz3swOeeu7AQtp4CpqwfjLAY6MvRCOcagQNFv
	 EAPM9AAyduVjdClsemBtsCtpxz1QtPKihJIR8DXoV2/epBjr5osLelgp+5IW4SpEiWj9H
	 5tueC7S3OmC6w6eQT8fnwGWMZadEJ9JHUyeg1SPjvL7Zx+jqz2INovv8nYZ5eGG0fJY+P
	 dz1QlAmGSJc7Z3Lcfo6yuQk1f8lhA3KgBqlXAfno4cTrdQTr4DDRTgtk1Hx8xn3nKBW/l
	 L4NsySeYt63dJzmqsoVKCVHe+1tdceTK+8F0bS2Ng0q2sNZLWscWKC8ojFXfmcAOgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910600;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zEd0niuggeUYp2QM++4yYVvGv2xNiRcFWcILClCEIS8=;
	b=WRc0FlAaMLrxoFrFpiTHO9LwiEfEVzhjrCwT7blvXicU+o5PR+Iw+PTmC9bp2Q9496w6
	 0XxTgxa3yz4/o0HmU1MdMHC6FdBLBX0KCsIBgzXCyK5YoPgLEfG0AQReLs+C/RYMChvlC
	 WNnRv13d/1P0b/Hh+8mrEXvqgOStJkG/qx06aHHj0N9+GR0fh32qbyln2Zy9CKjdJNLDN
	 kztEAeaHDsvVtxMi8e8cCLlVvwXx9p90vLJ4SIjZlJQyDtp7hof5vqq9U9o0MG9VOGJEL
	 37PdGHURvU7CH3k8pH7qUgCqlsXojbsf0os+bLmoxg4C+Nw4WEzX04N8GURlWUWuNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OjU8S/3N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB42606A334;
	Tue, 22 Dec 2026 03:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjU8S/3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A071F000DC;
	Tue, 22 Dec 2026 03:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910600;
	bh=zEd0niuggeUYp2QM++4yYVvGv2xNiRcFWcILClCEIS8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OjU8S/3NdofUo+QFvNoyUV/AKprtLp5l3u7+RZRmqyhA4igtRFs0X97kx9MvOC+Vr
	 41RWVx/zZlNrNCeSbDQCE/wrHKgaNnRuQgm4VT5Z1KxmHp37ciAVzC6feWFp+YnUUL
	 jEqWULFvfudfOjp7RkiVpsMrrnrbVQMUSQURV99SE8i73G9s+sS/8WBwn52B3tHMRo
	 6YALVj3lAKC/D1T3HnJEkCp8V7gc9hkCJFfUmUhD/xL5cNpEDvvpe62IM/2s+EJHTp
	 0efk7MauRWS6NXlVqOnt5FkmpgM3TnTvDakl/dmmYrhjOcrRTOAZKxO/0T3DNP9ysh
	 BXD+FWDDQEulw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel-team@meta.com, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
 <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:36:33 -0500
Message-Id: <179791059380.2593083.15318235090991922020.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=489; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=jifFnhIAHN002cHX7np2o8MGyF7aEJpOA6AzHGupCqc=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGsp8EShZZGlPH2NldzmxJAeum6H0h9Cdg3bzpNicA9FoGokS
 4kCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrKfBEAAoJELt3KEzbc3re4kkP/jtT
 9sc8SWheEhNWKlrM+NF55Z+cBTBGchgPHUnEYnzUBaDmq1VnY/HOm+ZU6OLVLBKnyNYW+9VC0IN
 hnU9aNpUAK2zYB7xvbxGhcDoCa0lCsHVitNkaSJRmDwmaC3Xo+zJRCIqn38h1icHp2ybbaLbSTZ
 ox0qydTE4ewiwhvgp+kAhmqjyhn/Blta0nXt9In666PLWtHI5dRW5Pd+QJE9HMrFxkvK+Tw+ize
 cUEWkQ9QwNf63LbJiDVBGObg3lFwNDU/aE9lP3EfrBM8h1qnC+iu2EogymAEgBforcJ0ys20Dye
 wKtypVJW/tVJmOPOtGfdev1DJ11Flph6BxuoJyPDpiGiAPFblGRGygI+0O/3TAC00zgHZ906WLQ
 fwVuzFKFqi3AnNTBY+4xJ6Ab4+8sVg8W3tNqENJesIMmhFrEr4hERWqIK3TGockzIwVtO29/w/h
 hdy1j7amKZuMjEa0W5BcqfnDhm8p7ol4JYJ8aNYwAoUVOh5nI108Gxf2dnUPzTEHFVcmuqb12GA
 +tYGqwOjiX7ju3XrE+5M4yQO2dSAchvGtbWrFwQ5jGYFmwnx/KND3O1CcafTYgt40OUQ0fukaxY
 tHwEpPm2ZPwhvujcNPhn8SSDYWMCxlPBKugmCPJHDnPCnH4HY++o6ZKdP6eNG+omJSF4hyjVoTO
 hkGog
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 08 Dec 2026 16:38:13 -0500, Chris Down <chris@chrisdown.name> wrote:
> When the offset in crashkernel=size@offset isn't aligned the way the
> architecture requires, reserve_crashkernel_generic() can't reserve
> anything. Rather unhelpfully, it then prints the following:
> 
>     crashkernel reservation failed - memory is in use.
> 
> But the memory isn't in use, the offset just isn't aligned.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

