Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939908;
	b=O3fC5JyxU4GN0Xfg62+RkRsKxAyA7VUvTC0biiA6l6lxCo0eNvLSAc+L5KyXMzAssJle
	 NBIqqN9P1hAGNLKfYvhm2E68s33q8wxj6G5jW5uyGGJeGyri1sGwC8lRdbrtQ8SSDF1U2
	 qtpezDq6fiUXiaNBwUqCbzfqNPAAqLBgt+3dNFsPuaudOy+ZEiCQiB10NbwEeL9U3dtyg
	 CITVUowiYU9hZCqzTaDH12bp6o8V7HwBUn89Y2U/vNb5gyQmIrYcgGX/dA6MlZx7oKbxJ
	 7qvNxS4OqY5PrrBOmWp0Vz7uJ/VLzACkS+PGuXKswktzaBjpW5V36PuxVlJMupo4K3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
	b=ZQFkNvALDvki2SOhbTB3eE5CTIjdIAH00XeqLteRIs2mKg6JlynMVqcHLoXxFg8/xEdp
	 lTVc+6MYgSZ16MgE2M2UElyhoQgUz5h9UEO7QJmy4uJdnEyBIGBolD/SAfCv1qngCgiNa
	 OuTvPJUKYNvy2k2O7ZK2sxVnLJmHmUIJeKkxXIjxbGaMev7nEblWggJuJ6UjEs+kopYv4
	 B+QdjHyAKILbU+872XVpKZQFHAcW6QCMtfhitX4MrbafL4Vlf/j/LsnaIZ6JNOftjtmjD
	 4M5oK5a2DykkqiekmgHTnXWgu2LkNdO+PWBAWBH+trd8x4wL2Z36V+CU3P0wh1OhAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQquq7Im;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E70606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQquq7Im
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f146d5607aso19685ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939907; x=1797544707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
        b=qQquq7ImyURcnu8GWj20tLWhq/C+T7YXqUTHk2JbXEG0RMZLYocGToOUhE7ZMiDVfB
         4nnIoK67Y/oQSmi99+17zZOQMVMN9OJJ6z/3yEamxLM+eovP7VKMSDHS3x3ld86WtRsU
         9l+pvJEzClMd2huF3ZRLlDpcXgWgAD4Fsmz6hKELvetlH+NdTf4L34HToGslr1hi5xG4
         edVLUSqDM6Pw0aWnGsuyNaocGZe0csv+bz9/98y9Jnk3ARCJVN4LLeHQFk4tCWW4iKxa
         XpsrpdYNh5mzeKtcktgTdUKVrsJ9/8yuoVtUeri+ioVbuWzn6/bQsIRhcmHHL0PPk5Iq
         DSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939907; x=1797544707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNItB+/baukr564CKyDlk7jETS5MAj1foRiR2GSsiPI=;
        b=rc2gfV4m5DrK7CKOEMPKPXoeIcKLlaRVCcUOfWLMyS6gpSQ0OesaV14ZSHr+/gGRs+
         XadL0FlAON43kqdGqpggKTSRDhX4X8di13x0FUikxwdlHU6sEipiCW7GUx2TESf91FDR
         QAJjUAWCJmVncR9jrCQo9PmcLkIXVQcLBolGdFSmz04TvtcgmELEDJl3sIS/fk2awtgo
         0SJBQrGYqNWffgKkRI1/UY3uPqkCEU2ZHHAHSZbm4iVYOrgZtU7o05u53U3Zz+JeS2FT
         h6fJ1bb2tPeCDV9bdYUF1a0ZFp+9Qq7Pw0ZEypAQ13Z8RjaXoMXOdi0IbBcUsNpuHIWL
         +aDw==
X-Forwarded-Encrypted: i=1; AL+hErFYhELNMJyQv0wwAVpR5NBuuNyLWlunUV2gre7hY17YM5b8ba8NRiFAb26u+NgokJIEH0m0QMDr/ROhfCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGapkjPtwuYV0nKyiVU25kkupeYPrB5fRq8uZC8JSdX7fwnZHSk
	qLc6ssqNFk0TApq5n7mJjFiJVnzHWia6czbFGNWK+QmGzLnWtyxwhafFtWdfKe6VvA==
X-Gm-Gg: AZFdTZdePS3OqRURgABANpzS1zjl4i/htRYZ89A4KasKPV9CYfy882lcG3c1lMy3JEW
	mquqFV+IDxtsQm2t5xX9pZPV1GbnkY0way1JhKdtm4vIcUmjt7LnSODzBpHekMN2Wx+I5k1fY67
	u+743QvRmFWeqrrBT0kgCFxlnwT5FCszx4dPxWziv52cnO/k+ALX6kR6jUPV1Y9rjlrqAT4g+I2
	6qBwYWIifdpqQrW+pFCeFYW8+c66LH2G+5RlodwfQ8qiWZEnXbO5HRcjQT26CoIYGrQQTdEQgQH
	Sy8qZnLWLfV9HFDgT+Z1wisb2J/DyKvWX0A+cLDnGuzvmkHqOtovs+5CaEtz27M4TKzKI3rl4ZS
	pTsBP77GUIcwUQbRzsT3CIOqdJb2qoNyeWMYsAHcEtdVdGOz1jqInS4jmJrjXamFYGXsE0yqpB7
	7w+POlkBQNF+wO0trsn/tRTedylfVKzizWKFi9L5uIxTwlMjZk6E3GTZQHDOZWfUxSrn+LFHXuq
	ikEYxx1Hm+n2IylC4JLCE4HSf3lWPyiwrzIGdr0kkW9lTwTrkMME6Wg7nfv9xy8ntB8KD5E1mhM
	Qfxj2eCPey+uvX0+dBsnywBreyrjTx+VngfDNqR9AyFqH0I15LF2sCqAWcZpQ7DzJA3DfLt2UsD
	QMW7CsTWIacsa/zORUCEbbZ8JnKxq5uZr40YUZaSgvUGZvo10uIl7AVEITlqewAJQMF+5JLdFxM
	g5KN3ENbs2yCiWeDlhDY404pna2GM2KdqIAj/a1EAr1+kVtKLr1I9fLqJiK9sW0Ca4jltAhLXvX
	2GFbOzYEUBJvy7cAg==
X-Received: by 2002:a17:903:2443:b0:2f2:1120:ffbf with SMTP id d9443c01a7336-2f47ce3deefmr931565ad.2.1796939906236;
        Thu, 10 Dec 2026 13:58:26 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm207455b3a.10.2026.12.10.13.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:58:25 -0800 (PST)
Date: Thu, 10 Dec 2026 21:58:22 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Liu <847807867@qq.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
Message-ID: <axsgfn4H0GmPvFC2@google.com>
References: <20261203134353.528455-1-poilandgginchi@gmail.com>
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
In-Reply-To: <20261203134353.528455-1-poilandgginchi@gmail.com>

On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
> 
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

I'm not sure what the rules these days are but if you have a Fixes: you
may want to add the Cc: stable@vger.kernel.org too?

> Reviewed-by: Shuai Liu <847807867@qq.com>
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
> Changes in v5:
> - Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.

Did you see Greg's:
https://lore.kernel.org/all/2026120427-suing-railroad-b0d7@gregkh/

> - Alice suggested extending the safety contract on Shrinker::new() or
>   making unregister() unsafe. I chose the latter: only the caller knows
>   whether a Binder page range can still use the LRU.
> - Document the preconditions on unregister() and explain why the
>   binderfs init failure path satisfies them. This follows
>   ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range.rs,
>   which also leaves a page-lifetime check to the caller.
> 
> Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com/
> Rust safety documentation: https://docs.kernel.org/rust/coding-guidelines.html
> 
> Changes in v4:
> - Resend with git send-email to preserve the diff headers.
> 
> Changes in v3:
> - Match the From and Signed-off-by names.
> - Use Error::from_errno() via the prelude (Alice).
> 
> Previous revision: build-tested the Rust Binder object on x86_64 at
> 89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=y and checked the
> failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).
> 
>  drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
>  drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
>  2 files changed, 28 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
> --- a/drivers/android/binder/page_range.rs
> +++ b/drivers/android/binder/page_range.rs
> @@ -103,6 +103,26 @@ impl Shrinker {
>  
>          Ok(())
>      }
> +
> +    /// Unregister this shrinker and destroy its LRU.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The shrinker must be registered. The caller must ensure it is
> +    /// unregistered only once and that no `ShrinkablePageRange` can use it
> +    /// during or after this call.
> +    pub(crate) unsafe fn unregister(&'static self) {
> +        // SAFETY: A successful register initialized list_lru and
> +        // stored the registered shrinker in inner.
> +        unsafe {
> +            let shrinker = *self.inner.get();
> +            if !shrinker.is_null() {
> +                bindings::shrinker_free(shrinker);
> +                self.inner.get().write(ptr::null_mut());
> +            }
> +            bindings::list_lru_destroy(self.list_lru.get());
> +        }
> +    }
>  }
>  
>  /// A container that manages a page range in a vma.
> diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
> --- a/drivers/android/binder/rust_binder_main.rs
> +++ b/drivers/android/binder/rust_binder_main.rs
> @@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
>          BINDER_SHRINKER.register(c"android-binder")?;
>  
>          // SAFETY: The module is being loaded, so we can initialize binderfs.
> -        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
> +        let ret = unsafe { binderfs::init_rust_binderfs() };
> +        if ret != 0 {
> +            // SAFETY: We registered the shrinker above. Binderfs registration
> +            // did not succeed, so no Binder device was exposed and no page range
> +            // can use the shrinker.
> +            unsafe { BINDER_SHRINKER.unregister() };
> +            return Err(Error::from_errno(ret));
> +        }
>  
>          Ok(Self { _netlink: netlink })
>      }
> 
> base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
> -- 
> Shengqiang Zeng

The change itself LGTM so:

Reviewed-by: Carlos Llamas <cmllamas@google.com>
