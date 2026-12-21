Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825546;
	b=nJCYtaKay0R2ry7PCznXEw8cjalVOQ77nNcGYFFXYsuHhv1A4YWFFX2Q4lLhd+rMTuPf
	 Rg+LZXu8NravjdFn27HWPs7126cLaRwkIvWiSUJiR0bTY9JJmG9O2JXzV9WAEvCm0wbEq
	 6VHwJE/crDWcS9lEqcoVxKdJpLSoHcaLAPriwnaCE13ytGOby9p11ESBt3cP+O51y3cwj
	 p4iFjmLSPlZU7x7lJ4J/QyhixiINp8IEgyW2cdJImEEnzbguC57uafdDxNLDutYG+T1Tx
	 Hl0/0JEDVIRwj6qYcG7fAoKVfLfcnm5sb26+nghp6G+dFqNW76YnLkvVkX5kNULSGYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
	b=Hr+HAP+nzm7gV63SvEPl7pidL/DoxRb1zauByoAYrvf2d9fLT8U6laXS520z4UIfhQLG
	 8FWk15+EHkkZ/m8C/EFutjFFr9dqImlPSk3rp7yUrw59qH2AEnAC1Kso7C3ggZLKQ1JfX
	 8NPFRWDBj7zQ3673cNGLGf5/TwDMz17J7lG3nXTHibqYSKfdKeexmB9iQCFpYMOLgE7gN
	 hQuAqfk/XRQnFRmCKqPS5W+zFPyCOJBC2qgdIPGq/mYWoIMh/jsVNqUOOS7BvfUdzw0qG
	 y4ehibvB2WEG//cbGqIm4f5jOooGWTZRCC/qv8r6e1gVO8VDAy0DssvxjKDnIzPJ4BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3008BLh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB50606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3008BLh
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so4029621a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825544; cv=none;
        d=google.com; s=arc-20260327;
        b=ajShQ8kd6tAinhKcznKTVhQ73lxvwwzLHHCZ4kvbOV4IDVEt5YIHtstIduN8kL7FeO
         GuYSe8XiRK1/1pgVBZmch74quvkEZE6G0PYXlMx2UBCx3p9l2iI2B8/T/TwZKfov16s8
         Fr2UEbxc9+0P8/GbXFmXX2aIqep9B2dTkaP3euCtdgd19SSdmatkDAbXwAKqMEYWxETe
         HjhHasa6gVGWSnfy+K064fTGHxg6QifMC2LAm3ofl0HkZ9W1pC7W1ioRTDBfH3EBNMSm
         gYHx6Kam76ugkcm52F+ZMTc22gCj1RCPPFc4CE6TMxhCWp+7pEWKfdbeUCdoEVHImBGA
         3o6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        fh=G5gIfG/dgaq+kWznwRjkvCDd0oagheaU1iAoxy2vTuo=;
        b=sAmZ7MG2hvBO/e3QjecipLKNxxvoJMeEA98BK3lTcTIHaVa2LDeqMdOfL+huqrEuZo
         o2wiZMeP38v4uUzvTrZ4uynm5KDBBsPJ0oXE8BPMU7Tg262xY2OfAz4DT8+cDD+kBe7T
         NPnmYiH73YfUKOeQWGcm677YxOIqVyA7xRMAlGH2RmnEZOaNeFAQ2O2RkKvPtVHRydSr
         kY3ktK/gC1DVkFG2ustU1cQPomN+DCiC+wnRo+zcnCJ7NL++9/34qm146wQSAf9Ppe+O
         +Z/Qt20CG123CAtwZpKOHZ0Vg78XSq4IvcZlWJvkIHUKK+Fe1GApPmr9f2HMz8bLvoio
         x28g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797825544; x=1798430344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=W3008BLh8XfFdt/zdI7yVb/wJid5Bma1bmUY94ogAvhEqXXwRduseMuZsCU5dZJk+y
         BOhYG6OGA/Y6hqvYCo0zzC5thrgge8L8Ajdllp6ymJR5jJrbrz0l+EAOShsJvo7vqz9u
         J2Fzd7zPG1AI00uKBwYODu22BenyoPe6xr3zo4SxFgk5GNn4dPoWFlOvsmmkm7n0WCwo
         cak3T4ATdx9y52QWXSwshVtueYRAQyA0eZ6VoUq5Pw7U3z8qrlfcojHVGOxCpmXbYAep
         yTy3TkK+pocoIz1r8fWFRwrLqWH+viTI3WtmN1fFdwSfj3EnGMIjv9oE5Kg1RYl2p4o4
         WEhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825544; x=1798430344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=T3UGsU6Ku5AJkt3F/AiMl12J86V9AWJFXmohm1etD85GlRRg/BjwXp4HQcqelkw78o
         T3DbPpTphkLHEYozXQP0duIsbck4KhhyKDI48AEp86uxnl7sgkKrOY4D38ZZn+qlS3i+
         NcJUlWPbGXT/P9fONrT8V6Jtds4x1QAObYJWD1x9L+5hTzBzKP2OJVvC3HpYeE28Mh12
         hzAxsUqE3DOM8tPLoRf+J2IG3aVHvAcWEs5+FJQHzbdr8MeMDL/91iOURW4Qn8utkA2l
         90kUuwuQsdehwGt2/H4SDaTxDZauRJRBOsu/SVenxrCAvllnG3iuxeB9olxF1k1GDDgC
         vpiQ==
X-Forwarded-Encrypted: i=1; AL+hErGfY0MJh0UrhwNjRvgGoGronjRHA7PJ3qFrWUenel7Gz8pHM/chddWsqvIU0uNMPB0Ets7kVvfE3/u/lAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWLDrl8xg8+KzpLqK3STKqpEt3Ed8DqEkPyPU7TgGfCaAxwusp
	5m5Qvcrz/4uwGyVrfGcuGs1yvtZA64nmdMj68m7sPegvrW8GXW6E/Puh7/LaSQYp3SilvY/bnFB
	zD2KR35wzrws8HwIzRVYcUKyPHi+Nh5FPplmEZypZ
X-Gm-Gg: AZFdTZddmIWFxYe7aAqZf3ZzjYCQ/wgloZ7T3NvxSYXwXKisX5jihaS04B1w/d+zZ8h
	wpnKZWOUBaH7S8X4s9t7V6ubgbIFqnPfPrikcObPQ+OMJyJ5a+rE0PplAXNMVdNL4piwGzAEUgm
	T8P2QuwnwGzMnqnuaRAqjmKJ0JU9llbNNPwvOCO5UIr4Lguw/ayMYet5cG/teQreCBTAV6BGxU+
	q84GFtJ1bPyijpMdIgQtqc1doX/7UmrhVkx4rFtn7YnuC9/Xp+c4zzMyo0x0fkS+1JaeyDsnDoZ
	iaYNKfGbcXwA/BVz3BD/kvNlBV2XkyDeb7CnfCJnpQ9MFkOEI5sYs5Q1sNud7MUa0HmRQBfiSeD
	6ma5knPrmQcMBVEXNR3xAqUw2I/Rf3MEXOvfppoGP3GjUU2O+CeAnuyVB1hwJuwRyxH1y5GhR/O
	8nibGXrDcl8kZqh0I7wWMyBExuXeoP/WXDfF+HR6quRqURdnUTDuHX6o+fLEcnRKYuPQru9Ntif
	+X7MMmzpDy+2gnhTql+z722XD/UkYbix+/5hrMf+Xng9WZT2CseOp8RJWc=
X-Received: by 2002:a05:6402:c70a:10b0:6c9:11c2:3baa with SMTP id
 4fb4d7f45d1cf-6ce6498a7b1mr1779163a12.23.1797825544205; Sun, 20 Dec 2026
 19:59:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
In-Reply-To: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
From: Sarthak Kukreti <sarthakkukreti@google.com>
Date: Sun, 20 Dec 2026 19:58:51 -0800
X-Gm-Features: Aa3M54p1taP7QiYUmb9HVmPR_Lpyf7mlRwfOB35rkln_Mo2_UK-JLInpTY5LkT4
Message-ID: <CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com>
Subject: Re: [PATCH v2] dm-verity: document the scope of max_active
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org, 
	mpatocka@redhat.com, bmarzins@redhat.com, ebiggers@kernel.org, 
	bgeffon@google.com, stevensd@chromium.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 9:47 AM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> Administrators can tune max_active through sysfs, but the mapped
> device's disk name does not appear in the workqueue name. Show how
> to find the current limit using the device's major and minor numbers.
>
> Explain which work shares this per-CPU limit and when verification
> can bypass it. Clarify the try_verify_in_tasklet description so that
> it also covers inline verification and fallback on a cache miss.
>
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Show how to look up the workqueue by major:minor and account for
>   changing IDs across table reloads.
> - Describe the per-CPU limit on active work items, including data
>   block verification and hash tree prefetch.
> - Clarify when try_verify_in_tasklet can bypass the limit and when
>   verification falls back to the target's workqueue.
>
> v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/
>
> Tested on next-20261204 in QEMU with and without try_verify_in_tasklet.
> Checked the sysfs lookup across a table reload, changed max_active and
> restored it, and read from the mapped device before and after the switch.
> Rendered verity.rst with rst2html --halt=warning.
>
> OpenAI Codex helped check the review comments against the source,
> revise the documentation and commit message, and run the tests.
>
>  .../admin-guide/device-mapper/verity.rst      | 29 +++++++++++++++++--
>  1 file changed, 26 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c0..8669d8671795 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -169,9 +169,12 @@ root_hash_sig_key_desc <key_description>
>      can no longer be turned off.
>
>  try_verify_in_tasklet
> -    If verity hashes are in cache and the IO size does not exceed the limit,
> -    verify data blocks in bottom half instead of workqueue. This option can
> -    reduce IO latency. The size limits can be configured via
> +    For I/O within the size limit, dm-verity may verify data blocks
> +    inline at I/O completion or in softirq context. This can reduce latency
> +    when the required hash blocks are cached. On a cache miss, verification
> +    falls back to the target's workqueue.
> +

Thanks for the documentation fix. Slight correction here: verification
also falls back to verify_wq when it cannot complete without sleeping
(e.g., error handling/FEC), not only on a hash cache miss.

> +    The size limits can be configured via
>      /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
>      correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
>      IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.
> @@ -321,6 +324,26 @@ is available at the cryptsetup project's wiki page
>
>    https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity
>
> +Workqueue tuning
> +================
> +
> +For each dm-verity target, ``max_active`` limits how many work items can
> +be active per CPU on its workqueue. Data block verification and hash
> +tree prefetch queued there share this limit. Verification that completes
> +inline or in softirq context with ``try_verify_in_tasklet`` is outside
> +this limit.
> +
> +With sysfs enabled, use the mapped device's major and minor numbers to
> +find its workqueues. For example, to check the limits for ``dm-0``::
> +
> +  # dev=$(cat /sys/block/dm-0/dev)
> +  # grep -H . /sys/bus/workqueue/devices/kverityd-"$dev"-*/max_active
> +
> +The numeric suffix can change when the target is recreated. During a
> +table reload, both old and new workqueues may appear. Check the paths
> +again after switching tables. To adjust the limit, write a positive
> +integer to the selected ``max_active`` file.
> +

I agree with Eric: the workqueue tuning specifics should already be
covered in the workqueue documentation and internal workqueue
naming/lookup details should not be in the verity documentation
either. Adding it here just adds more scope for drift if/when
dm-verity's workqueue usage or WQ_SYSFS tunables change. The same is
true for dm-verity using dm-bufio and dm-crypt also using WQ_SYSFS.
Please drop this section and keep just the try_verify_in_tasklet
update.

- Sarthak
