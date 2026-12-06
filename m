Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578960;
	b=Cxh9bE8k3vZl1i2CXm2Tv1e0ecLjY+7PGxMM/GCfuPXS0BqZtaei5VnYQtGL6bexzFMo
	 QzszSC4UAL/o7Y4nRsYxAf4Nz4y+Kbj/jOUrvfn0FbEzgVrXmK1wTQLK76KQ9+vqD9hRe
	 MLvZy4nwIU2tAILW1TFyQhz/eYtFEXOvr7kH6APvoT0KXeDnMu34KQc2GA5aogIOW3Rzc
	 1/I5sKBT+YiXANGsgYzwLIaISJQTj1f74e6KiT1rkZ+sjt6BS1B6qHbWu8o39ExnIdSu8
	 NhFqWJPC2CF3qkoEZGnt+Yau/VjrU4p5uaGr0rNGWPx0+59awShcM7nFfRjZQ++YTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578960;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:X-HE-Tag:
	 X-HE-Meta;
	bh=Qz8WwTX4Le/upn1XeafbknqmvbqCa84ZnRsAUCcH8WQ=;
	b=3+sHqTsgbKPzoyP9oVpGMNsCSosxfTAutxfQ+nfsErLlad6bnu/bgPlxd0/j5w0rtAEN
	 x1SFjqNsnVL/0ZOI2/uDjJsjJ2coYL55oNpZuurFp5F1+Rp3dG6z9iKhZtfFXIIdLulmV
	 0iy4JWLm7wwqgZ6nRyUR98j4dXQvcYRq35OC+OLXH/9R1pDp0okOP8xyQgZ2q5mq1cztQ
	 ZbsXyuUycYhzFOggiTB8gQwU3OPHpkMGko1GlwvaxJgtUko5SUhcRMRIp7Tq3075E1/GC
	 CmS5JMt7VWjzz70H0KxZ6jdzqzU3X3X2m3w7AJsEKExJFUathZ2jyyd3VvZJvXzVbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443F1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ACCFE1607AB;
	Sun,  6 Dec 2026 17:42:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf12.hostedemail.com (Postfix) with ESMTPA id 3D99A17;
	Sun,  6 Dec 2026 17:42:29 +0000 (UTC)
Message-ID: <fc6718c1cc5105a7bd07699da20912a39b98d9c7.camel@perches.com>
Subject: Re: [PATCH] checkpatch: Recognize __must_init as a type attribute
From: Joe Perches <joe@perches.com>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Whitcroft
 <apw@canonical.com>
Cc: Kees Cook <kees@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Date: Sun, 06 Dec 2026 09:42:28 -0800
In-Reply-To: <20261206172104.3907535-1-irogers@google.com>
References: <20261206172104.3907535-1-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 3D99A17
X-Stat-Signature: s5m6ni5yd3ufkdxfnkjtsud4rnxraddk
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX1+W7GzahkkzW9mK/IEjf+xP6mq7HEFokDc=
X-HE-Tag: 1796578949-619506
X-HE-Meta: U2FsdGVkX19lgaKt0gNFqKe61Zf2AAGkj84V8ddym/MIHNWBGQN9Reoa7vJ7ZNz3YJUIYTV9uCXdQULaV1fsFub6l80RiPbAc4U707fw1o8HyghKHsgdrQR13JIiZX+eoD5Sd+MsyfhaT1SwQZVNtR6bmtI2E77COAVyhQzWfe/LtCAnNen3+U6bloCZz1lxwaNkNZSMcZ+CzURDu8uK20GKl7TW1P6E26gHRnQiCi2p9N7E4s0YYyB3/VxQ1f2DcfoxDeimMguGPnH3bJK7BuYD7QYTl7VSwYHe6lCcDGdKWpFJD/3eoQrsl8WrguBHPSfdkFroGPgIvkZJfoBDPJT7TQMLDZE4J8SN2IKXcidoveOXMptUPA893i+4Pa/oigJH0Z2uqHBBWKQL9czqGYGRZWNvFQhg47Npixu9MnGw0yOF3hjzoS3PWsVeoxXo8/nZGmPbavjHHC+AKkHlz3o+q8MKpaaUUIdIBI/d5kg=

On Sun, 2026-12-06 at 09:21 -0800, Ian Rogers wrote:
> Commit b8a53320a885 ("Compiler Attributes: Add __must_init macro")
> taught scripts/checkpatch.pl to prefer __must_init over raw
> __attribute__((require_explicit_initialization)), but did not add
> __must_init to the $Attribute regex.
>=20
> Without __must_init in $Attribute, checkpatch.pl --strict misparses
> __must_init on function-pointer struct members such as:
>=20
>   int (*start)(struct watchdog_device *) __must_init;
>   void (* const handler)(u8) __must_init;
>   const char * const help_msg __must_init;
>=20
> emitting false-positive diagnostics:
>=20
>   CHECK: No space is necessary after a cast
>   WARNING: Missing a blank line after declarations
>=20
> Add __must_init to $Attribute so follow-up __must_init annotations on
> callback struct members pass checkpatch.pl cleanly.
>=20
> Fixes: b8a53320a885 ("Compiler Attributes: Add __must_init macro")

It's not a fix.

Otherwise:

Acked-by: Joe Perches <joe@perches.com>


> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Context:
>   Following the Linux Plumbers Conference discussion [1], commit
>   b8a53320a885 ("Compiler Attributes: Add __must_init macro") and its
>   initial user on struct kobj_type::release were queued in
>   driver-core-next for v7.5-rc1.
>=20
>   [1] https://lpc.events/event/20/contributions/2392/
>=20
> Notes:
>   Verified with scripts/checkpatch.pl --strict against follow-up
>   __must_init patches on struct watchdog_ops::start,
>   struct sysrq_key_op::handler, struct lsm_info::init, and
>   struct dma_buf_ops::release (eliminating all false-positive cast and
>   declaration warnings).
>=20
>   An AI coding assistant helped diagnose the $Attribute omission, verify
>   reproducers, and draft the changelog.
>=20
>  scripts/checkpatch.pl | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index 6a091c45b1a1..67b0e3c98854 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl
> @@ -556,6 +556,7 @@ our $Attribute	=3D qr{
>  			____cacheline_aligned_in_smp|
>  			____cacheline_internodealigned_in_smp|
>  			__weak|
> +			__must_init|
>  			__alloc_size\s*\(\s*\d+\s*(?:,\s*\d+\s*)?\)
>  		  }x;
>  our $Modifier;
>=20
> base-commit: f62fba71a846ebe59423bfd057af023b418935a0
