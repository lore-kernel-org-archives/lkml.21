Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580014;
	b=VRNKOYdr22HvxNKuXsvomuYSkvLg4rNcxzkUuVBmbccLfPf5Z3g2iokqNB2/G+AsNZkY
	 CSK36bgyeyvcPIEudMxPs4v6e5OPLxPpZKGRvi+YGrgKdc+X0C3l5PCoh4Lk4edz31c8r
	 GrDYuQxl4zqmYC0/r4tzFSSO4gXNuA8Le486LOQXP+VwYfDdzD6dUZ+iE4kHRmz52zNOp
	 velN3+mqoHMbOmoiopHH3Y/tNGxGH6JaVrv0P2LP7SiMbOlGlW6x67h2KapH4r07snVH5
	 gRrl0alPePVQMGZ/ERUrTVnLxqnGKzP3rCWKJtUR+JXRgQOHV1Nf7uiIPSjbI/yEOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580014;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=3e0ln25+ngqBs/5AOeMgQvAkVh4yBRRYDoy8KTjqDFA=;
	b=PvIOFhSiX2nyCbQ+SI7F0O6nnfI3DoRd9OtZ3n4J0TToAv5/citPKG8ZzNsG2x+yTuuN
	 hWmgdgxRDYSCuQ+8El8Sg2yQ9neIxIzuXYufaS8wy4UWv4d1p2VRCZnWBftPbrxtvgf2h
	 aLy6nwzZjt3NQb4MwhO+T0wTo3Wc17Eo6Ky4i7JOM5wJR7wbMyaQEaNdtfFgXMiCEkw33
	 Ek2mPeJJWItrqYin91rpFTy3GFzpbOOwJPKUUvTTjsYmqhtkn8ACd023C8HsNq2Ph+HXK
	 ZNllgFWb76l3dkC9K+tazcKxeD3huunXIEdOAc3R3lmfAZxgooWTTngmccUiJ6ce1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkfmdA7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC582606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkfmdA7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D18F1F0092B;
	Sun,  6 Dec 2026 18:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580014;
	bh=3e0ln25+ngqBs/5AOeMgQvAkVh4yBRRYDoy8KTjqDFA=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=CkfmdA7yAEuJ1i2Z3BsrtUF5YpH//h8fgAlMhlf+A2O4ViedpKUbLxva9kjXjuDxX
	 cj+jGWlt+LloMU8l/A0cje6gOJsiQPTo9SuKcNWHbkg512Gdr4BZBHn0JfzlVEY7sy
	 mF3csU+KUFXhtM0zRj619VGQrDgg+F/1XtTKo2AAGtMW1BFyIrKnCQvVMS4w8ko6JJ
	 pXYUUR4KYgkFAaN6ninbrox/iLi73olt6Ai9kOMCsxkxH3SxKkIcSiFnUAFoeg4Llu
	 3yHJoo7NPCBnKAnJ2bHvHOdGyfdz+Ozzmjj6syLoxq5goy9Agl7BFoTIpbRpeDFX5p
	 IxwscVKztr8Sw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 19:00:11 +0100
Message-Id: <DNDUGNESTWRN.2RBTWT9V0Q08E@kernel.org>
Subject: Re: [PATCH] checkpatch: Recognize __must_init as a type attribute
Cc: "Ian Rogers" <irogers@google.com>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Andy Whitcroft" <apw@canonical.com>, "Kees
 Cook" <kees@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, <linux-kernel@vger.kernel.org>
To: "Joe Perches" <joe@perches.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206172104.3907535-1-irogers@google.com>
 <fc6718c1cc5105a7bd07699da20912a39b98d9c7.camel@perches.com>
In-Reply-To: <fc6718c1cc5105a7bd07699da20912a39b98d9c7.camel@perches.com>

On Sun Dec 6, 2026 at 6:42 PM CET, Joe Perches wrote:
> On Sun, 2026-12-06 at 09:21 -0800, Ian Rogers wrote:
>> Commit b8a53320a885 ("Compiler Attributes: Add __must_init macro")
>> taught scripts/checkpatch.pl to prefer __must_init over raw
>> __attribute__((require_explicit_initialization)), but did not add
>> __must_init to the $Attribute regex.
>>=20
>> Without __must_init in $Attribute, checkpatch.pl --strict misparses
>> __must_init on function-pointer struct members such as:
>>=20
>>   int (*start)(struct watchdog_device *) __must_init;
>>   void (* const handler)(u8) __must_init;
>>   const char * const help_msg __must_init;
>>=20
>> emitting false-positive diagnostics:
>>=20
>>   CHECK: No space is necessary after a cast
>>   WARNING: Missing a blank line after declarations
>>=20
>> Add __must_init to $Attribute so follow-up __must_init annotations on
>> callback struct members pass checkpatch.pl cleanly.
>>=20
>> Fixes: b8a53320a885 ("Compiler Attributes: Add __must_init macro")
>
> It's not a fix.

What's your reasoning on this? I'd consider the false-positive diagnostics =
a
checkpatch bug caused by the incomplete __must_init integration. The docume=
nted
Fixes: criteria don't appear to exclude tooling bugs, so the tag seems
reasonable to me.

> Otherwise:
>
> Acked-by: Joe Perches <joe@perches.com>

Thanks, will take it through driver-core once we settled the above.

- Danilo
