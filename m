Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241477;
	b=QcfrZG1QLbixMWGrG4FEqddlCCJtc4fOFTdLIy9OfRt7r8MPkWm04ivjEX0dqM812HSH
	 14kdJ+zXX5bIu0m+j8331G9G3i/SQ4m1tpqQYSha40j7pnlRNKwpVEiRQkjKh+06uBCJV
	 n2Vsh4nTpmCu0E0gZkXIuZGm5QIa6WDyan6N9BuK0aUkA8O8j7NKaWmEMA3pyOyzqAs4j
	 BzeiAvbsiSqoa6gvza9SJDP4H+yjPmEXR5tJlJtGeTBehIDpMOk8PK2zfnN3XcQ09ejAX
	 tZ8MLye2XNUVQX+mEDRBiJE+3TinvDUKjWe1uvYrP5fsz9Obk9nvomMFQMRwNSmktbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241477;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=FcNjzxF5VZSy14JRorAsHlKkh68q/JKWgIj0Vw1yssM=;
	b=a/EAYVrMhkR5+yjAu2nkPocNFsm63OZwPhpIxUK3lac8N85Dymfb/7O+zGERptvjeKpM
	 68BIVsz1iZQ3ZIOlbQBj2TtY/6WEXBHs/4RhqHTYmx+yssZEILPW0BQYYMV8hly0UiJjX
	 mB4HpfqrZ9SvDdHIQWLPMyCOOdrRIugpjkggQRA05GJgiJJPFO22tf1FRyynVYpaC4h0K
	 vuEfie16xSu+vHJ0y9PCxlF7gcTz0Ci7qqwJZIecaTo2m9RBpC+8d974UfLD1bw3kuFIJ
	 ugzxh6OCuypqNr0i2ZJmrNvszKA6/ljwC/6OBuEGA8M7+y9Nn9dpoGBCGNDFQQ5l2sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=DC1DzlZe;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A612606A322;
	Wed,  2 Dec 2026 19:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A612606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=DC1DzlZe
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 7461B40904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796241476; bh=FcNjzxF5VZSy14JRorAsHlKkh68q/JKWgIj0Vw1yssM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=DC1DzlZei6f6ewaPe7HkJbrBJeo23FbRMv9YwkMvmB6xKiYvq1FmDhb57qz8hGnCJ
	 E2ypFU4KIYYXaO7+zJoXGB9M4qGecTbdK1Z8U2XxzkQphBGzxPqFJ0/Vohj3ZPcBxM
	 qa200cOVF50WYgh7H1qSKe1C1yXUw4DttbmHQtAlI+PtFgb1xk6VUpj7QKbUy4XHzw
	 Oq1ZlUak9OkZGxWYwRfQ3z+BGe5BRnWZiwXXdJZPVcxO6f5c9ASOUNFZvYVNJpdcmI
	 T6L3WP3j79AWa4JdXhgYD+P4ITp0uiG4bbea1ZWzartqKcLF94obi1vyxXDYBJDsqc
	 /IZVHyQXAhCHQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 7461B40904;
	Wed,  2 Dec 2026 19:57:56 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Manuel Ebner <manuelebnerli@mailbox.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: doc-guide: improve language
In-Reply-To: <20261115210423.1089716-2-manuelebnerli@mailbox.org>
References: <20261115210423.1089716-2-manuelebnerli@mailbox.org>
Date: Wed, 02 Dec 2026 12:57:55 -0700
Message-ID: <87v75ba20s.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Manuel Ebner <manuelebnerli@mailbox.org> writes:

> There is no 'kernel process' thus change to 'kernel contribution process'.
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  Documentation/doc-guide/contributing.rst | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/Documentation/doc-guide/contributing.rst b/Documentation/doc-guide/contributing.rst
> index f8047e6331..0f0804f82d 100644
> --- a/Documentation/doc-guide/contributing.rst
> +++ b/Documentation/doc-guide/contributing.rst
> @@ -14,10 +14,10 @@ it needs to be to support a project of this size and importance.
>  
>  This guide is for contributors who would like to improve that situation.
>  Kernel documentation improvements can be made by developers at a variety of
> -skill levels; they are a relatively easy way to learn the kernel process in
> -general and find a place in the community.  The bulk of what follows is the
> -documentation maintainer's list of tasks that most urgently need to be
> -done.
> +skill levels; they are a relatively easy way to learn the kernel contribution
> +process in general and find a place in the community.  The bulk of what
> +follows is the documentation maintainer's list of tasks that most urgently
> +need to be done.

*Shrug* applied, thanks.

jon
