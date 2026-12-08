Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773935;
	b=m/MfLaLmKUOio9BfWKhFinVljq5AqsJBa98kJknVUzFxErXG8MaBG+OgX8VH6hvfh+YG
	 KbwjZlhO6RhwPyculSE8goIYmUExeYmVGioZ2Mkb/XwLhTSSdtTyCF5+0fTmp/ZVTwVft
	 7oApNoVCFhYjFF8fNYSytT5yXs8pTH816GW3IFv30SLcaWctYZYlw7uJskv7Re5RHXDRB
	 k1jIcEfzhYCLc0j8Cd5rmwLmu+QrlcPqhO5dh4VR9GdAiZU7F0NPO43qXty5SxSM7a1uh
	 z8R3smGIG2wNtHDHzCZTF4BFZiunfVRd0fiPzNPTMRkEMVoqMw9bG2Q4TWkX0/sSW9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
	b=I9/JP9MfyoZTxqe4YQf1IvLko0x66dZXP3SnzZ78y6uKY6fmA0OBkMcmXir+i24fRi5P
	 V+3iWJDVKeuD4M7mpmDh1JNb8WVguLJCymu5jZW5l3oKIedkV23vBLwMie5DAU3DaJtjg
	 N3kwBsm6/5xK2RqLCGieR9o7D8AOdBNlAZmo38v0TU0gfANP2YBvhk1yWZQVVyE7adMlP
	 Wcxp4nZAHiK4WXDnvWrYwkvQyooRFK+8OQRPgIFAnLiLvT8jMwNKm8IuKh9aiFD/NKP54
	 2AjIKsnlT+49deMm9Hjmr+bdql67IcQ0vPKUVwaHJkwdyiGIEjEgMfAQXqLn4Xrvxzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3632606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3632606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso42089866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:52:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773932; cv=none;
        d=google.com; s=arc-20260327;
        b=gwFhiVsidxrFGKbnIdRJ1UqznhBDcyHvwzopCksyRU+YiZHhs0j8J8ffSzNVe9C3f3
         U6lPELVeMfF/+Q43gIE09hFAJcWff/Oft7o1QRUg0HUUygPDO8fMcWefEoQyETpyAcE5
         UPM+MqIRDYTFcrKIrRhlVeB+5hhCFKMxvZSZrg4jnx+App5wHdB42zzr98laWt6d05xU
         l0jCdF5jq9eLeKMseVLlorqmSpeqMThEplvwgMpItQEHU+pxsNyIGTz5DhTBm8WSu7Rl
         HB/FMlMqngAFK4S5roJw/i+PmnNZZmBt1Z59yFdw1AN/NZNhViKcbcWufOK0YIbgXX15
         6ERA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        fh=4c9x7L5hQn29l9RekDe56LijiIJPlqmhdYYhHI+hfuI=;
        b=NZIa8kDj0GApIGFgtgpKmixdx0FuBVYnMCpOPXdLZVp2+TmK6KF434evd9+HvdcOv9
         Y2vPSPnXIk+BPKZMAEPPuvez8D30rlEOxghV709l7n8To7cukwoVYLrpNiQP1I4VkbrJ
         s4VJFlR+bHC6OEcJRPbadfd6J2iwp2iuzVwxIwW9x8HVOKtLdop3Bp9FMmltoeBH2hxU
         p/nBXyYi3C6bJyVSPB4R8vXkSPz0j+pwMAHY3EEGf3CgpL3eoNWYA1z2a7TMVDO1Z0pl
         WpQP71YESn2PcH5u6zDLCm98Y5AjFuw/QLLLUJyAtFyI9pIzOv37AUz18S3/z1cXU5la
         P1Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773932; x=1797378732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=fRxm9cvzqkU+s5b5PK7EFvCTuwfoutkWNTWk2xxn2qZO1NwaaHvoEOq3p3MrxwS3Wy
         QXjPaxx8McapGoDf1uYRar+KTtrDoV38Rz5jwxpdhLgrfciS1eYagqHeWd0J5+gYlhNG
         EE2nU8zmwPMgAqO6xSdrFbxvF5DTy5ojVKQ00Cw5Ms+N7H+lCAqdPGhqt8JGPLKe/S63
         Ux3QnOBEvMJFtELl0QGL+caeD4QeFAbfhsmoJ54UdQQbEQBlnBriU47RI5YCITDn+Iju
         N4yFMnqGnxzmRRuKvCvQNOrVGHEKaCNJMCN38TeexEwOFAM5dl5rStowzUm3QrIqIJba
         K/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773932; x=1797378732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=GBhIRTO2lXiLojXI5Smb1JzEdq/EAhYlhQ9cM2Ml6XQ4CoqZCEcIyp8saYwmpQ2Jen
         B51VBkvANtEgb1DBxtK0a+kk3071tbUDDnFOxC213NSTbJZbJTrzybRhHUvNmCX3rsC5
         v9/nX6BZ4cNbh5/z+8dwbJN5MY1iH5x8Rk+XGY71iwu9uMUG85McvCptM3e2jMhV1Yxh
         Yb2jYPETk1lRQ4obLLcNVT/AOK86afh//Um+qONd7nWt0iSLgf1z5qkdd8cvHXkh13gH
         0Br4k6Wr5NkqICUnBQ1kXsIvwliVTV2LaJndWtFYd7EsuuOW3b32zO3mKledbhppi9od
         mRwQ==
X-Forwarded-Encrypted: i=1; AL+hErG3pyq5LljSM5K1XknxAQiJ39HqTDN+Syoh2MW1skFqQRHDuaTz40Hd9aMaP1voRExE+eYN2YzF4rH9R5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HjZ9Nxqix0Z4UBo0VfbCq4zUPWbGsPE3E6aeA/XyDgq0NQa5z
	7BeiRY6DYgFfjsVsSY6AEV8cM/aBYE+iqN66TRTOGLLphK1Zqj4NsygEDvlQC4tKzhBeyM9ymCE
	Ss9jC9Vsw4TSCOIBXd2ESCfb0EeNEsgMJlF37Vv6bUg==
X-Gm-Gg: AZFdTZcRsxqPuhHd7us0dAraep7338WWdYNgHNGIehcKN6KuM703NmuT+qZDWfalDna
	kmjh70tJ1/X/Zbzul+iPiiymMS4i9cTwWejqhXjuT2/jQAiS4YAeER6Mh98JtTDBrGJG5vS1/ZU
	GU2Q1CQoAF9Pd/KRawDa1DN5csr35Z/y0tU4SFXiI3e5D0b2uUA6nMrxMC1k1FmZmUPqfwmZqea
	IiMmvH0EkZxfDwLT9Z/QIVLa3H4GB3nd9k2bun7jtJaK7On2F1zkfAoJGUk0eqU7JhMjH9rQo5C
	yU7unpGysDu0HpV7hpBVtTr9rGIYpkfroPtsTymsCQUka3TwFn7D8gw2/nqrysVjjbco2zvR74Z
	QN3xOrzPlvP5/ctQMW8cRACinCAHIDPKg17fFLC1rHWD2x57srxtQn7F7QxTWlRgp5HYrBWoNYr
	ENTWMckIpyxaGbJSTqtQbpxeJ5K+U=
X-Received: by 2002:a17:906:c34c:b0:c55:8b99:e60b with SMTP id
 a640c23a62f3a-c559666f861mr47224766b.48.1796773932402; Tue, 08 Dec 2026
 15:52:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:00 +0100
X-Gm-Features: Aa3M54rjZBHnUXKA7diyeeSA7Pml2BOzNIjEFA0ZaiGv16Rr7wZR0sgQIpgOBDU
Message-ID: <CAOJNxR+ATqaBv_A8uL6LR0KwPfDFPrNHs6=wTnRboQYEkDoFCQ@mail.gmail.com>
Subject: Re: [PATCH 1/8] libceph: free the encrypted tail of a message revoked
 on msgr2 secure
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> In secure mode the tail of a message is read into a page vector of its
> own and decrypted from there; decrypt_tail() frees the vector.  A
> message revoked while its tail is read has the rest skipped instead, and
> the vector stays: the next message with a tail warns that one is still
> set and leaks it.
>
> Free it when a message is revoked.

Reproduced with the kill trigger from the cover letter on ms_mode=secure
(setup in my reply to the cover letter): the base logged the WARNING in
prepare_read_tail_secure() (the in_enc_pages check) 5 times.  With the
series: none in 14727 and 11371 reads, and none in 4932 reads with slow
replies.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
