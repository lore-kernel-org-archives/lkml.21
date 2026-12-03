Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293857;
	b=EXHrCoEjmmHfM27/c7rIoxjJgV468wNTHXcU9DumOz68F9NvnkVJvrZEhqes79kXHPZL
	 rOaVPXRF6d3Cy6fay1rH5TEUIiN4Z9P1Rfaaj1YYSKkUQ411ovZL67PbJWlmJWuAn35ZL
	 i3E8ms2LFSQ6lA7Xf7Wf5kOhL1mZpJTZDZ+XJBy3PzaTykq4cz+B4aSeYBbaCjWlWSrN6
	 xd/c/gdlHh9NP52KmXELHb3sJv2dOBR4tJFSNObsISCCTa5Fnaugt4JyaT0Py8nH8IIWH
	 Uh2t7blPnGeB0Qqv/z9QtSU5Boh92/0cUR16g4NNwBLPg05deyknY0k/oUhaO5RnbNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
	b=ERYBRjaxAIzCsJ/zMlWpl3sS/1hQjxmAfNnUV95p92prb2ZSIsoKc8BF/GEk7mDVlwAQ
	 Lxw5FMgqZyWbUOYPnkrVde5qlntciGCb8lFQDD9pShY5WPIolNnH3KPCRTFXl+FYtKmi1
	 4BgzKt4SXZa2xWx363PyzFFrHFKELlK9aI5/tO6wjgDMPRiox8aOXi4jTHCCuCKPy+OXs
	 qi+JhiHXGPqNRCs+f2NeL7ZcwxvCT2Ue3cQG2Ebnjld8izbfOtZaVle3fZWZkRtyd4MzS
	 FCE08qdbdy+DW2RJfhrBB7w3cWH5yhCnHlOHZXS/SR1p+XzyQApH1BvOQEjJWj5V/Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFlkRQR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CA0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFlkRQR3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so112211405e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293855; cv=none;
        d=google.com; s=arc-20260327;
        b=euyBLN9gP1eDHFlDwXxfOEcoOx0wpGq9iCt1rKpgaYAAwXbCw2zztfuS6bN3PRpVVe
         cTzTwOEg4dcQlTVeiRhiGSAPJyjL6Iz3RtbPZIm2SaykXnNP2NKgKxfeIb8Pw5qIf8aj
         LmHOfGPGYkraM+ZmPJcnNVX9vcYar2EKoiP+dSG6aj3YVAWCUXVc9JxwE1BJq1Ud2PrV
         xUbXxGCwOfTMFXG1nPP0X7n9rSS++pLIPoK2ljKJGRNs8o8RsPNJ9pqZ+0f4yasJBdMM
         4/43vC5+SLxHR8EKLmQwTKijRMOtvAMdUp0sOQvl60IUR1mfK4fxZG0vG1jLVWO3+ZJd
         fHNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        fh=kndlVLXQ1SZNhJHKHDKtkF14HweGiAS8taTy+FiyWWY=;
        b=fT1OH1RR7vg2xwOQTunOqWV22fBObxhFQ65uGKoo5AxCajXJIbkG0LoP/UF8UiSSVi
         /aLAch5LJI5xSa7gBqdiFhUPs+iaI6w4IwVS2QInomyLUtCD9FF7DQGRnmfMn0vfPoTL
         sRxOWkT+4Johkq9VJUYc3i11oZTlLfQdajwhrDJXeXsJMRd5oO7DS/cToCgTHnSX64pG
         JQWZnA2XL7YNTwMZEhiJID+kWcayhpCIL5DsLeghg/4+YVHfylNXYh0f81Qpzs5Hyil4
         bKnhK6UuOdkaVgtWoVhcR4mvDdN7rYHfvccwPMiiDasvn84etNjDkuLKQKvpc0MB49x0
         QH9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796293855; x=1796898655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        b=oFlkRQR3otsaOSgti3iAv5eR/+x5Tsf3gvNDtAE6wwJiVHDEY4Xda1BBzxJNFMF44/
         CjpQTKCMF5RcncEvGkjCb9CXCdiyZupL7Xiij5njbM8KoiHQTFpSqDKb5eRXAwtubYZC
         2DNmkkcNM03uMvE+Jf2lyfN877Vsey3T2Gl7lIDLBXE2eLEKohTByN3OP7dTQ1e+s3R3
         5tc6vmXNRaFOZYXk4o2AyJ5zXFE/oz47tgzJf4ZPam+vVFP8HnhuR3N5M9zBnxbHAyVt
         lAvoWKW7Lz+Ldg9ZOUFNwS4oOt3sLzZMW5yAIODYW8m3e7exOpUGjAfg1ygyhcsL5j+W
         IRog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293855; x=1796898655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
        b=nfLhUkf6USxjeCzdZJilS8FEDfza3pFKl0GUTWMSRlNMfmn1NhsMeuZbAGE6MOtIam
         PTRZuvbdHBJLtXhIz7Fv8/llfUobjmInDCUlCAe10KrJnoKW8IAr0jFf/TEk3oeX3zXU
         1P22BdVSxvCFB20WEz2c0GukrZI8pVNFRHvpiwXLfA5l02+sK7WtzRmcuSDr4zhwkMbL
         +IkbeoyMEtsrFsil5RBhQF0vAPv/t/6obUgOyya2E8agYMFP1DEUH+WIco5iG7KuPK7U
         0dDJN+vqel9fYUMULkk5QYNiLsXaCBnkhUfX74tUXUwyABYJOWB//r+6MY1raCE1hr0d
         fIWw==
X-Forwarded-Encrypted: i=1; AL+hErHipAicsdT+OlbQo8IiWb2LbEDM+q2KPaW9MaUx2veHzcPya13d33GIuMTywNkp+q8+nTZDb3Wngxh9NTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hOJX8IoaZQXToPR6vYZlOclQcF5/kpXWCieQaGidFwLgKFPpZ
	dahS52VlZAFutngqA0jG3xdPMF5oT23ce0kJPJy/iUDM01aSUHnHpU6Q26ZhKR2XQ94f2P4zURi
	GQ5uq/VDP3WRX/IawHHabvQJImKEmhH9G9Tbw5GTt
X-Gm-Gg: AZFdTZfZOo7vNrPyIN1KdWI98BDAc0jXStxF9DsgpLetgMnA9PO+7LAkclhXemHjtkh
	CrrAl6qbTUeqJw/a98LbkoU0Cm+NWfNfMtop47AyrYqzH4YzrdxG9P7v4HoE9GvL5xoYAc6cE4b
	mA+zWhtEwd+PQdcrEo20NeJaO8zXGWn6DCeFlKwecf4s3nm/YDMH64L+xGLRZ8UXu4pOkgTZDSa
	dtqtt7nRvjGBgTZQirNL2ZJNIIvPX66TydrSJLnrUk/MDSc6BuB2e9KfM1gH0Is+Tvg/2mDpvVF
	Z+kG8dU7dkG8qBBUGVsuPrUeYLiGfOJfurpXlpasQWdXdjxZOQwhCQOQLvvk5R+uaIBlwDDZAON
	5HgfucQIlmBk6qnj2rvWASD+EcmdKYpOqCip4mVnOKeH2YcLDAFaa8NLUZcTA6H6sFaSZiAkc7W
	ydHzwqtf+h4yir
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bb8881b52dmr775854345e9.23.1796293853445; Thu, 03 Dec 2026
 02:30:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-2-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-2-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:30:40 +0100
X-Gm-Features: Aa3M54rBVNag4yV1L-YK9i44hQVENyV9O5HU-rysgUZFMUZSYS6BCQfr7JBtJ7M
Message-ID: <CAH5fLgiAVebt080kacFofoLuTWDei6crXef-3yGvYKF2GsjAiQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/tyr: clarify resource lifetime names
To: Danilo Krummrich <dakr@kernel.org>
Cc: daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch, 
	lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org, 
	bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Use generic names for covariant lifetime parameters and 'res for
> invariant device resource lifetimes throughout Tyr's firmware, buffer,
> VM and MMU code.
>
> Apply this convention consistently in preparation for introducing
> additional borrow lifetimes with self-referential pin-init.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
