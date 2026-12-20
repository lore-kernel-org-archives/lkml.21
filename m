Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802814;
	b=fSjSRHFbNuVzKeKPUdIUSxhUH2VYRHLnKdhxscUD/z8YVemXQC+p35w0BMtihJ5hUkxw
	 KgOSpJmqKlsj3JWcEoW43KrebLIlYiM39Gg4pw/f2vLuNQMJ7hDM05/wK3BKrUO4Vj4yR
	 AsgYQcq5IxnDXakKF5lT6EAIQxEXYBcEFb8V9FeC7kcimfzkbL/pgnKUZU0lXTSKnZTQH
	 CJwXbfgVf4i1EZJD+F9jhHbfW15ANarIFWPBRalPSDrmMH1sMSlv3d4iRcHeYm4ynZcev
	 4fucqk1HXgJBt6GjJX6SO8YvV33Oc4Jea+/ff9DmN+E+4gkS6ryMumrICR808zTriww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802814;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:X-HE-Tag:
	 X-HE-Meta;
	bh=9T0Hl/gUBENczh9VEUBv6BplRmTp+DOsYYyX2tEYTaQ=;
	b=f8x3RwPbZXzug6kMTH4Jt3hipttpuMYb4+gQWDz+06RW3EJmxD51ea5Qma+GQsXLU83S
	 rETbgo5ngrQ4+Cf/7PvdwEb++y/dQNOKWsadgSJwWPV9NtJLOAU2P4O49f2InwVuBjY1B
	 b/7Z+QNMCcASzh7CR+4PXppcGhhthqzX9IJPbE3t37/MhU2hfJGc2wxiqa+Fd/Hm2A/Qp
	 XZD1Xw5soNEqB9oZ59xWtiLPISLnQ72AXzu2tN9zoPzZQ80L6fVf30OxqHMscRTMy6+e1
	 TDwgM2OS0W/vLRsqdNK9SnAFlOqWdnxXzBz6Y1RvbSkQlq++phJDbTFavtmWK/FX5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FB1606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D6DEA121235;
	Sun, 20 Dec 2026 21:40:11 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf17.hostedemail.com (Postfix) with ESMTPA id EB30A18;
	Sun, 20 Dec 2026 21:40:09 +0000 (UTC)
Message-ID: <bfc8b912ff213357bb262ec2877a338f71d142cb.camel@perches.com>
Subject: Re: [PATCH] checkpatch: don't match __must_init as an identifier
 prefix
From: Joe Perches <joe@perches.com>
To: Danilo Krummrich <dakr@kernel.org>, apw@canonical.com
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Date: Sun, 20 Dec 2026 13:40:08 -0800
In-Reply-To: <20261220180712.1586392-1-dakr@kernel.org>
References: <20261220180712.1586392-1-dakr@kernel.org>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: EB30A18
X-Stat-Signature: 8uzzpz67h7cuzpizbsgnw1kqarr7wmg3
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX1/yupJ+nKmgY/955KrHk3BtHd85Wy9RODc=
X-HE-Tag: 1797802809-463180
X-HE-Meta: U2FsdGVkX1/uvpS88YJJTdCWXXiYKVQzvTV5mkzsWLH1DOpHMJQTRisS4E4rVgIgCYgF9Ax4mLZwZKaJ6zTjsIz8Rlo8saP/HatzCdfgnHxfOkY/89mPDweTYIo4TssnxpOYpXK3AUiRk2TQUPveVFSiVYjk7HAmn6sTtGpMOrHMYj9rn2tJxvBVR5QouO5/BQODQDnB4qoD1IWKrnvQknHQ9KcLAhv38VLmTKyjGQDwf9Zz2WQnxKkLwZWZm7xHR9zP7yknhbnzOGP3GbzhuvWugzqIem/b8IAnz5VmaV5Yhn1ZvrQcQYOItqT9AtfaRWlncaaWrRQDI+xOqxVtK0bODd7JAOHe

On Sun, 2026-12-20 at 19:04 +0100, Danilo Krummrich wrote:
> checkpatch treats __must_init as an attribute even when it's only the
> prefix of a longer identifier.

Presumably that's true for every $Attribute.
Perhaps add the \b to the $Attribute definition instead.

>=20
> For example, checkpatch --strict misses the space after the cast in:
>=20
> 	return (int) __must_init_foo();
>=20
> Require a word boundary after __must_init in $Attribute, as for __init.
>=20
> Fixes: 4a5312eee1d5 ("checkpatch: Recognize __must_init as a type attribu=
te")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> ---
> Andy, Joe, please let me know if you'd like me to take this one through t=
he
> driver-core tree as well. I plan to send a -fixes PR to Linus before -rc1=
.
> ---
>  scripts/checkpatch.pl | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index 67b0e3c98854..0d291e3030af 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl
> @@ -556,7 +556,7 @@ our $Attribute	=3D qr{
>  			____cacheline_aligned_in_smp|
>  			____cacheline_internodealigned_in_smp|
>  			__weak|
> -			__must_init|
> +			__must_init\b|
>  			__alloc_size\s*\(\s*\d+\s*(?:,\s*\d+\s*)?\)
>  		  }x;
>  our $Modifier;
>=20
> base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
