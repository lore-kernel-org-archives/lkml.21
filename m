Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734842;
	b=VbwYw3BV6eg75+cniu8FoMYGhzXXtU3i2dFY6ulOoDEfBteB1hCGERSDOihBBb32Ebin
	 cBqTq01ZtX/+dgtGUrxFzg1CIV0C0nTT7ILf000D1rXHnPX4KbvsMHDuRR9fqI6L+M/vG
	 8z0JJh1mbSPxJRKFvaZmBb3lF5ZfRkgsacU5RPhQNCPQXY0uGnUgwIFLG631ggmmZPQCL
	 sNJLQ+2POfughv59OrTJyBNDFsAX1Mzdk99NiZiZf9eehDihISdWJymhQxCl9fM+8gMjo
	 oKCvJalINy+KEp8N5R+ea2IgWFdazEnsRbib6Qlow/GyEgIdNOP+GJz7zuSmc9rRl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=JusBNsMC2WeyPPlNR6JXTqtZNbiH9frYiA5mVjhqOKFgv8LqX2moSmVBsuYE7PXadQTP
	 6DlmXwEfKc4Ssk3AFRx2l0XIm67DeBYIQFmqMNs+jUupTseUbwdLiC1wNENcM0SDz4MFA
	 i1yh324hK80Pz4U6JS9AML4OVJvvGyxob6TJb74rGPs1GcYl+uCgGC4+CEoLCI3J0DIov
	 lC+Vvxlo1gF3VqWbpHhdetnHcf0OkN7AVw1b4azOuSPzK5rTmGK7C+93AFruvVBU3qH+B
	 uXLld58M1H0J07jsSXsUkxQgOWHkwFUZuz+353twpO9dGzAn+iKiBUrWLz9StyZb36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="cE/xhckD";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F022606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F022606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cE/xhckD
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4588760f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734840; x=1797339640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=cE/xhckD2X4dgM9GuMPa7AdRyzA4nSK3CL3fU7pKK1p6nSLuEn7LtyiQ7zu4K/sdqA
         RscH231FNBCtN1ngXdo75sgacaFpAZzc4CTx1crpyLCMj/+0DPo6xpnBn7quLQjLXQ8Y
         1K2oNhegA1KVW2x/7xVZ3mnsq5jjjn5qTNNN/NHo2er9X+eeguQv29W7rTTNQ7wlda+p
         8+B6iuXzfS0UaYRERVrTU8phMXN2Vs75SBmJmJz4RPNJ97PiccUA4BaQ5lkz7PLYczNF
         sn9WSNpnt9X+yTFQViHrKgp1w0xR5HbJ7Zpcd+wmRsvRlVGmbg1hQxGZjdKGUyASG63T
         rXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734840; x=1797339640;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=AhL/miLrQEsp7HWie0hnjT0Bfdd1rjnLdgN2fz5kyRiLXP+ENYiKAC6lxYLPEyAQZL
         YasDQe3fw/ibWR8Ffghfi8t3aWrWzt2nyPjaDPmH/ZUhdBDlnpCdoHhCz+OfEflxoSuu
         vCTC5GhStNg5oq4xM3WOZsXgNStuiCSBXuXfoweVt4piNmIRXndKxMIZhhx5iGBB7UI8
         rcpGFCAE/zMtTQArsGySNA4aXWCNMhxLGPRjgixlT3jXfr7zEI2AqCfpdRilY/mE3RDQ
         CraCH036DQAutjneFTCfXzxsKSIlaP/WHL+pIIU2J5m41ofeflS7bVpuODS/I9mLrOhA
         zQrg==
X-Forwarded-Encrypted: i=1; AL+hErHyRZdm/AervAReer3XHMv7dedDe2lw0E4Jv8uQChfuYj/m9qLbusq4KqVvDk8Q7qWUTtjZrpyVJztW+jI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u7QdxYVVfLufDstYO1/LEXBbDC4biAgKCatMjZ7D5rUoxVjLb
	H/RZnt3MMgoTuflYtvQ3+KNE4BDJeCMPBShMuMt2q0EfMXHfi+qcxHecx3/zmIkhJ3w=
X-Gm-Gg: AZFdTZdrq6AGjqlliNniAwvwv9KcZ2GRmSsdUzdemC/Xn/mF7WGk8nD8nirN2zKlBns
	FsSIoLWVtntkyELX4824X3WvfGkcTMkFzvWIugi9AvQf4i4W2hqL2D45Lh2ZfCQ5FZ3jn+6ZsRj
	S1qq2pePaXHkZL6IhOYT9ocHeg0zcNY3s7KHrIPCEYYJcnFPMmO0CkItUq4Lg7MtcFb5nj6UzUI
	JqqSMky8pYh6GrP1Mrhzg7Z2PynBTQBfn7ZWP//fyRXmpuyXb1IPwO1LwY/4rIVuoQH5Ov4PuIQ
	kM4uJGhW7/TGBgka8e85f5ch+/f07GN0HQwzT4X9JMXKWDvUzSyVSMfSLNBwgdE01K4E8ZRdGcW
	RlMJUfm4G6u1lcwchVYgkTLwBKUlwIEtTOZJmqsBxhM1nM5ZnTUfPZ5uO1OGkKO9NTygspONAl+
	rWrxjjHiNoIA/ldAFHKbY6yETFSnPIcXHSYOgTBrPS4f6XYnbBng9TIYjxgya23dLR/EG9R964z
	65UrOwJzxniAKuMeieCyyQPb9SBbYkbf+lVolkfTnlBMcZ8nQSh3cdLEQvAOYgyqJl1j1Pi5YB7
	Hymz++VE17xh3YIeUX+tvevOi/JgGZwCGbYWxfK1Mw9TB+4dpbLa5Klr+46/0dulVdRyoMu7b5H
	hxq4xGJ5XJg==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
