Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726234;
	b=qNDpTgZU8+OBLiHopodUXqwln3XHQYbAglkB2cAIYRJQXtE+MNapjaUXJWt7LuFEXL0N
	 VrF0FXxUAeoJIMP+kmdTZVZtQuG2hSF1bafbm/PullP2jdezWLnGOzLloW+0XZUJkks3f
	 GMJeAkTarKqGatygSQ8Efw+1yJGbV2WITG2812++HhFWnhLZW97NWuMMU0lq8Z6eJl2C7
	 VlxnxLWS+CZ4w9ieijRL7nXtAyZjZPDKgCENyLuVm0Wn4dj6jwUvaYAdEqJHIXtFAQROM
	 YZEWVQZfMYi7V0ozFcrzPwEVP1l+ZoLmDDRDDQ+dK6qUI723mJTl4ZfyWmOStDajryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=;
	b=nS5ayXmO1OoJftG0rN3Sc0v82fWf/zjREDl3JDy8wSSZwSyB73cwWeV1FxrLKIQWGZTm
	 H/w6w5OStU+oiwf310/QtVmnsU72H0Ser4riQ+8kPfVWilTjeb6sr9jEkFheBnh9O8tz+
	 +LQK94vXvEQEXUybjGyCoKJ4qPBxrzscyG756GBmT2KZsHi3RZwMNc46kvjYwCvIRKDZc
	 sCavrGHoKc4ghp2NZy9DcZ13vUbhb25D43F7z0DrKAWLEueKw04xk+h5mchh7TmAxX5jv
	 6xUzuETWi1Q2UzmSLnxZoDI+ht6PKnQCBsy4bbJsqiVKQZqgKCCACLEDW58ksvhj21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi57F6xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42389606A31F;
	Thu, 31 Dec 2026 14:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi57F6xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6272A1F000DC;
	Thu, 31 Dec 2026 14:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726234;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hi57F6xo6HZhbjHx/cnC5JLrDGoQNXOMtI+k1aaAB/CKyw7V3h2i+caGD/GGf8EXB
	 2coU0130MPF6Atc736vvIV14yZODntJmWWtGdfo+in4bcyb2HZwnrBe1SzbvMgTKqr
	 5sU8kKohOYox+GT2LXJqfarDI0zhAZMzxzhXgx/J+Ji315clbN+YZK/yNB9vKNjSp1
	 C5nvv69LPGW2LhA0+yB0M5y5V61EK3ip4HnOsRyiMPA0w5CIaKgD/gpAARCkd5Tfhe
	 qoyOBu9HGGOI8y+t9CDjBfECscTU50bIppPBDC3W2gXZjL9NHoiOeTywWSw1H2xEQH
	 1Bn9eT+Qyd7Ng==
Date: Thu, 31 Dec 2026 08:10:28 -0600
From: Rob Herring <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	rppt@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Message-ID: <20261231141028.GA358042-robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>

On Wed, Dec 30, 2026 at 01:53:23PM -0500, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().

Sigh. Perhaps I should have pushed back harder on letting this be LE 
instead of BE like standard DT. Then all the standard access functions 
which deal with alignment and endianness would just work.

Rob
