Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054805;
	b=mgVrU5oWT9/LnLtRlhPNDgc/COuSrd0z/y15O68Y9rGrWBoLnf3ykzq2p1kx42jWX/IC
	 hUXRAB2hhOBpi9YttMBJ70gtqSRS92oklG8+beALUIVnjdofRh2aRJUDRBTlcWf6wc5jd
	 lA/EG4IbMlaAv+LeoIsd/uXQVzNRtCrQ1z0ZMRY2w7MYLKmM3sV2/uHC7fJRKBKx+wglo
	 FAk7ND776Gfxj0Voy2fRsHaITH1YskxIcxA9k3+vDJge3Ps/FKt1skdN05D2vod5g68+3
	 icdRVfWVrbx7u8cp4iCtAffbB6emMOOVqNfs71xcLmbd748hv6meQvmpzyLhfFqT62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=0Xou1XqWmMyjzNg/GEk/Pz8v6g6yi6sKpOfY/+NILiE=;
	b=watTXWZHHFW/uUxv3WpwGtiXRqfWexqjvFAMzQqJ2IZq7DZfZfT+YqDgN5sJU/y37Ojc
	 lBmezuwKwgkF8zOHsLh5IbudhQxL0Naw9dhaUbp7DYAKR+3pH8mOncI0l6D5xXSqZkGEP
	 y5RBY1PjQOkbaVjEmVWKYKHZZKLxqefBNSnu6JCetLPkqqJi3ClwmnfC+u2m8LwKsdzO6
	 5qQWY6jdeBnO1xIytNiEYR38tpTjpG4nEDkyB64yeZz1/pwDiwHAc0SkGGnJQ0sUqwsU1
	 j9Dka+xm9tCMhHFHR4VMp3E8OZvUBRLUsq80CBQqFr9TNunUtQmmbzkhRjKkY9ofwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6ONmwIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE45606A31C;
	Mon, 30 Nov 2026 16:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6ONmwIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A7A1F00896;
	Mon, 30 Nov 2026 16:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054805;
	bh=0Xou1XqWmMyjzNg/GEk/Pz8v6g6yi6sKpOfY/+NILiE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=F6ONmwIN6fkCg1bvHq4j6j81XO6Gc8VVHtRTJAZEpFez1CACIkSQQEMq/jRAJPC0J
	 vEzEUL9wsSyVaSHObGo5Fq2jyG8KWYW4bebBJLA4QaQRby7fxYaG6Ta854P+NASHeI
	 43WyD+pF3uMUB1nPf8BWw4cYgjO63jMEIYbsZbfZn/W+oX97ThGLn4EjN72IBZrPmk
	 sividK3XcJXYz2NBabUEa2TSGF4AMiCeotpQkASbP6bvh3yHHrHDy4zTnQzGVNP4p6
	 iHjlJC83B/wvclDPSw3gDnxhcBiT6oaMYwPhGXCK3nelHavMQZyZAFtkTNw3fu7LSs
	 U+K8MM5NpG60g==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Linux Kernel Mailing
 List <linux-kernel@vger.kernel.org>, Linux Next Mailing List
 <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the rust-xarray tree with the
 rust-timekeeping tree
In-Reply-To: <awg6DVNXrqmlwbfu@sirena.org.uk>
References: <IgAPBdz99DCIVxPiqYt43rUDKjT3SnMVqDQzw2x3PBzAMyieOpCrJtj5hK0wqZRJKbPQFyCxnqQZX_CkOFCDZw==@protonmail.internalid>
 <awg6DVNXrqmlwbfu@sirena.org.uk>
Date: Mon, 30 Nov 2026 17:06:28 +0100
Message-ID: <87se0is3qz.fsf@t14s.mail-host-address-is-not-set>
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

"Mark Brown" <broonie@kernel.org> writes:

> Hi all,
>
> Today's linux-next merge of the rust-xarray tree got a conflict in:
>
>   rust/kernel/time/hrtimer.rs
>
> between commits:
>
>   8a914f7625e4e ("rust: time: remove leftover "clock source" wording from doc comments")
>   6b391eec2ddeb ("rust: hrtimer: Remove HrTimer::expires()")
>
> from the rust-timekeeping tree and commit:
>
>   5c057c3a0b980 ("rust: hrtimer: add active() method to query timer state")
>
> from the rust-xarray tree.

My mistake, I removed the offending commit:

 5c057c3a0b980 ("rust: hrtimer: add active() method to query timer state")

Best regards,
Andreas Hindborg


