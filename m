Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867856;
	b=J508U1Wp2ouaaNG8sWE3y5rxyCNM7CemW+/KAzgg8WWcSTA2zN3dTFUYzTdCnxheolm9
	 rfxD/UCT8XyyJq1ZHoeS6bSYKh5c3AQxxH80RcTVMiU7jIsZsEJmAtPTxkWjF6hMEb9eY
	 iz8rrtSgsKXTrZ54vrvJdYPJVoUpqwjg5IclYHxGdn6lUhbPnFsvT2DY+ypwb2GPWLcqS
	 br2C/chbfohrxT7fU0+LtVIOdIbWFv/RCU39M10SSKD0BF7PbkdaHb5dhiZMDi5vlk5qZ
	 3qBRoegC8IRhv5cBLH0Ss0eskbUtbAbArGYIWpEbgOCdteWO3sN2eAuCA34ZuJlbebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867856;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=tuDeFuBDDzCMq/I83kuaKWg/CCu5EEQFnBiWBeKmP4A=;
	b=SPRhbuCODsEfZP92/3zjw7YzjOHkiUg0g4SNSvjX9cviL8sDysKG+xBgZ+VkScywwbwW
	 3+v3YhhZ6LzWlvTl0IBPDaTGIB4LHI9vXDWFYUkV4tdxRkjNoDLsrW5Rp28fiQgRYZNG2
	 OHz7lrFpA5RI8gHFX2Iw64AAXCU7RG4XT/1D7gJth0T6+KY+1U+kiv7lfimwwdXWZWQxL
	 MHhYLGKjh6Tafh4KglMacRPqd2Kpn/cARTscAA/+Kghjq9IU5+l/+uq9NZ60PzwW4p366
	 pzNJ1XRL0DuMmeIx3qOwx+zwRCNN8Mi9+vdlfMdEG3PNUqo9J4rTiJWod3nxLsv2c8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK4YmLhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6C7606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK4YmLhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111631F000D9;
	Mon, 21 Dec 2026 15:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867856;
	bh=tuDeFuBDDzCMq/I83kuaKWg/CCu5EEQFnBiWBeKmP4A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LK4YmLhydw0KcuBiCeJNkTfEQTCnmyC64yU3C0eTc39fXG/LA/INB4QcihOhH0Ol2
	 1JR3Z31OGpAJ8yqjt1GZbkwKNWsqjhO6Mv7bzHPWW7GZZ8vs7xpmsROWuntu3oF25W
	 D9vkbdc0ODkaRFc78UIHHOu3iADBaPTKX7o0xCTx4oGHUTWHns3whdx8D1ctbfCER8
	 7WTMQFZrdWpnuCV3ilQNccHd1E3QgnzyMdiiG/qgiVQrHT6h3JlMVwQz41aigSuf8X
	 5UH/9BS/KbvPHFp8BKAzgVxCblcsnrZHAjixtEzBXFfyBPAo/xJq480MMM6ALgQNAV
	 M9nXOsV3cAqNA==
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
Subject: Re: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on
 error
From: Mike Rapoport <rppt@kernel.org>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 ruirui.yang@linux.dev, coiby.xu@gmail.com, akpm@linux-foundation.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261220125633.6117-1-davemadmaxxx@gmail.com>
References: <20261220125633.6117-1-davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 17:44:10 +0200
Message-Id: <179786785070.2732184.17591369342771788082.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi,

> In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
> (which points to the global keys_header) is freed, but keys_header is
> not reset to NULL. This leaves a dangling pointer that can trigger a
> double-free on a subsequent build_keys_header() call.
> 
> If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
> keys_header to NULL without also clearing is_dm_key_reused would cause
> the next kexec_file_load() to skip build_keys_header() and pass a NULL
> kbuf.buffer to kexec_add_buffer().
> 
> Additionally, in build_keys_header(), returning early when a key lacks a
> description or when read_key_from_user_keyring() fails leaks the newly
> allocated, partially populated keys_header.
> 
> Use kfree_sensitive() to wipe plaintext dm-crypt key material before
> freeing keys_header, clear keys_header to NULL on both error paths, and
> reset is_dm_key_reused to false when kexec_add_buffer() fails.
> 
> Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> Changes in v2:
> - Reset is_dm_key_reused to false when clearing keys_header on
>   kexec_add_buffer() failure to avoid passing a NULL buffer on the next
>   kexec_file_load() (Sashiko AI review).
> - Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
>   key material on the error paths (Sashiko AI review).
> - Clarify commit message regarding kexec_crash_image and the reuse path
>   (Sashiko AI review).
> 
> Found by static analysis; compile-tested only.
> 
>  kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
> index c685497cd470e..bc40fa69bd885 100644
> --- a/kernel/crash_dump_dm_crypt.c
> +++ b/kernel/crash_dump_dm_crypt.c
> @@ -388,7 +388,8 @@ static int build_keys_header(void)
>  
>  		if (!key->description) {
>  			pr_warn("No key description for key %s\n", item->ci_name);
> -			return -EINVAL;
> +			r = -EINVAL;
> +			goto err_free;
>  		}
>  
>  		strscpy(keys_header->keys[i].key_desc, key->description,
> @@ -397,13 +398,18 @@ static int build_keys_header(void)
>  		if (r != 0) {
>  			kexec_dprintk("Failed to read key %s\n",
>  				      keys_header->keys[i].key_desc);
> -			return r;
> +			goto err_free;
>  		}
>  		i++;
>  		kexec_dprintk("Found key: %s\n", item->ci_name);
>  	}
>  
>  	return 0;
> +
> +err_free:
> +	kfree_sensitive(keys_header);
> +	keys_header = NULL;
> +	return r;

This does not fix a leak. keys_header is a global that is not lost on
return. The next build_keys_header() call frees it, and with reuse
disabled the partially filled header is never used. Freeing it here is
only hygiene, because it removes the plaintext keys that were already
copied. The commit message should not call it a leak fix, and this
hunk does not belong in a stable fix.

>  }
>  
>  int crash_load_dm_crypt_keys(struct kimage *image)
> @@ -441,7 +447,9 @@ int crash_load_dm_crypt_keys(struct kimage *image)
>  	r = kexec_add_buffer(&kbuf);
>  	if (r) {
>  		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
> -		kvfree((void *)kbuf.buffer);
> +		kfree_sensitive(keys_header);
> +		keys_header = NULL;
> +		is_dm_key_reused = false;

This replaces the use-after-free with silently dropping the reused keys.
reuse is used to reload the crash kernel after CPU or memory hotplug
without reading the keys from the user keyring again.
kexec_file_load() has already freed the old kexec_crash_image at this
point, so after a failure any further write to reuse fails with -EINVAL.
The keys copied from reserved memory are lost, and the next load falls
back to build_keys_header(). That fails unless the logon keys are still
in the keyring.

If you leave keys_header alone here, retrying the load with reuse still
set works with the keys already in memory, and without reuse the next
build_keys_header() frees it as it does today.

Also, if you want to wipe the key material, the place to do that is the
kvfree() at the top of build_keys_header(), which runs on every reload.
Changing only the error paths is inconsistent.

-- 
Sincerely yours,
Mike.

