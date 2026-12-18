Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624885;
	b=HeJwvSGXvrZtCOM5pQJec1v9KwadnNwyZrx/PGJfAykkO54ptP/aJbDH/7BhRe7n5tY2
	 W2CDTpGsxRaImQI9vdzvWy3sgYg5gisAiTK6dbwXycBvwFe6uSoRO9X1oXfFEGXBS2sZa
	 K7F7nHPzVG8TcJnls7ArSt0ZFCR82B41q3ACM7gUUU5+EZhMrk4GycRfa5evjPup6nkR4
	 EUdqzl7OiEs58jJ5ig30P9Io8BLg2aBc18C0vGOA6DT+7Sqvd2k7gmWuPUkL3bE5cgiRb
	 p8AY2YZnAVlhzF6vU5GZpHrNU5l61iaxDrPKprG6U6IZLn5KOtc3421ejemaMhymliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AuxoW8Q6KEKjQpLsEQNaVouW4PQmPxhTtsxZaQcZNpU=;
	b=W7ffr2/jqRhAHXsItPLaS8rpm+rfoZR8IXL8+zzj23TSlY0cIUzr0XAFpg74/PxSfWRG
	 YAVeQ7BKZzajD4N/+9U/pbpAbnnyDoR8PnHG/d8aZml0frDCUJltXPOmJsFgPCDQbjAlg
	 psCiLReHWS/cREUB1H4FBo0W3JRqqnqHuw3TQ8EUwcP8nxbiZpUpAxC7hVX8OQUKUjUXe
	 4Ys6I1bm8trGvTn56JTUsK6YUR1HaOygQWhAlI2dDOsZJ1KBMRqI4bMefIXxOnTb6xCFL
	 xjP6M/FhIlML/mSv9VCDFL+ZdMWkY9H828h6rSG04fo7Apy7IGu5rM+cOR8ZEcPA6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAzcHkg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4A0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAzcHkg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F58D1F000D9;
	Fri, 18 Dec 2026 20:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624885;
	bh=AuxoW8Q6KEKjQpLsEQNaVouW4PQmPxhTtsxZaQcZNpU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SAzcHkg7TMAmACEdxDUzhXmSdvp4QR1iIKy/9iGE9DEAG+GRN7GwPBxCUy6mnXu3t
	 b0LW19oIe3xfmiYputRQwmvSqHm+1bwL7elUF8yQ/IkvG73jaVXFfgLNXauzJIWN52
	 GkriGjSLDDmIwwG9tM+Y7p7VebYK3XO1RdWiyOCsMpwPdxHHI38lsfiL6aRHqEJLsm
	 c/OheRB0OXKeYHQYcK5gnNwFVqgbp7uNWgGj+0E+3MTqHDQzRifNYiBj9SLwqrqzVn
	 tQJSkPpJdyzdJDTbKmYDx7yAdLUG5JbXy5lyzi0wqkjBtbClTgwcct4FTIMSLScSJq
	 Rk/rJEW/3fu3A==
Date: Fri, 18 Dec 2026 12:14:45 -0800
From: Kees Cook <kees@kernel.org>
To: Coiby Xu <coiby.xu@gmail.com>
Cc: kexec@lists.infradead.org, Andrew Morton <akpm@linux-foundation.org>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Dave Young <ruirui.yang@linux.dev>,
	Pratyush Yadav <pratyush@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 7/9] crash_dump: Check the function return codes in
 restore_dm_crypt_keys_to_thread_keyring
Message-ID: <1797519300.0839daca024acf68@kernel.org>
References: <20260909003657.1570544-1-coiby.xu@gmail.com>
 <20260909003657.1570544-8-coiby.xu@gmail.com>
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
In-Reply-To: <20260909003657.1570544-8-coiby.xu@gmail.com>

On Wed, Sep 09, 2026 at 08:36:49AM +0800, Coiby Xu wrote:
>  	for (int i = 0; i < keys_header->total_keys; i++) {
>  		key = &keys_header->keys[i];
>  		pr_debug("Get key (size=%u)\n", key->key_size);
> -		add_key_to_keyring(key, keyring_ref);
> +		ret = add_key_to_keyring(key, keyring_ref);
> +		if (ret)
> +			break;
>  	}

What Sashiko wrote about key_size here is right: if the saved size is
damaged, user_preparse() reads past the end of the buffer. Under QEMU,
with a size of 30000:

  BUG: KASAN: slab-out-of-bounds in user_preparse+0x120/0x1a0
  Read of size 30000

It's the same for a key_desc without a NUL, in strlen(). Could v6 skip
such keys? With this in front of the pr_debug(), KASAN reports nothing
any more, and the other keys are still restored:

		if (key->key_size > KEY_SIZE_MAX ||
		    !memchr(key->key_desc, '\0', KEY_DESC_MAX_LEN)) {
			pr_err("Skipping corrupt dm-crypt key %d\n", i);
			continue;
		}

(Found and tested with an LLM's help.)

-Kees

-- 
Kees Cook
