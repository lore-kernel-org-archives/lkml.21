Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688897;
	b=TETKZBlQ03X7pRDhPF1MW/eQPTujtTy03T+yCHiVB+u8QqpUHZso5cf8P9Cd6lpI+esg
	 /L+oWlJcu8sVrymDbbTi63Rxqg3KX0xRK9UEMwdk3DHzyrcpHMYEbJkovEpF6MIFor6QM
	 OiPAtcqze03tcF7FOXep7Bz5DyCXL8COcigElQ02SugRmJnDALh3exE6pOpOpU4lgtggj
	 ml03m+UwElJQz904B2Mkh7PrEIWjN0q718sSFq8yf2jdFWVSN5Bqux6Qcs9OatFvnVZCh
	 taW0NbC1S5jPQ0f69pC//7b5QYvI/0mRcVYdBGwRrHywomXH3sXjtDeRDOhvzIRlvbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
	b=cKMPIZXVdBIw5JqIRc8AuIWDrI/HseIkafOHznPL9sxbJSGQvWJD/ZeG0OKelrMY7BEL
	 1lkUSa/weSq1KjQ1WLDCNQEyB9jJzF/+OC1BtVML4EPU9vVzjOMZGzFpndHDdg3zAxd+V
	 6+88EyhF+DzrdxynwbiptV8+cftDZYqd9a+WCriA4uxIH7GuNNATfppXnr5JFXXk360K7
	 6hfZBkqBLAVookBJVSqFXBKq0wc4gXjRtfznXXqZWUyaG9NxO/a8HJRnCaRj8lkRDG+AA
	 xkzRlsfP/kOaLAWEJ7rcWMi1wfzGfFp+IkfwZZGYg3kNFRop2//jjIrIDI3XWUer+SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iS6CZKsS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFF2606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iS6CZKsS
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5336a72359so328272866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796688895; cv=none;
        d=google.com; s=arc-20260327;
        b=eZJimMg/wucZTddFKj70Nn5PjwxiHHk1AMLtr+LMugXUtDLWXVrUpbI+dJ+iRA+Iq/
         E+5JuwNw/33jMAT9DhNcgN0ffGsVGo4Y5ibFvjiGFOsPteYhUE6IsrDV68ZyPDQqP2yz
         5D/sPdE5zUXLmbjD0sTPOfQEyn3esoXR/QDMtR9ku088ZAT6t0BkjJyn7uaZc+5W+8QX
         bnP+kIV/ixvUyxNHTMvo4FcHsLDCU//FVB595cF40LrPLbDBJP7jByE3SEqlfcuGlM8Y
         d01dFIkRR4D+ZJ/aLMJ7akv7i/z56IkX4cXRwx5aacLfYDaLKHtojeSlXVIM+7vxoLDc
         XCng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        fh=5R4dmsDSqARw3KnJFxnV+EgoaCWcVbo1dOXqW6odsH8=;
        b=LdEKU+fXU/vltKZoJFHRLjcvBqGqk9/DYrtfjkQYq4p3kE/Q0rxA/O9fHUE/dRulPq
         b78f0du29Wu9Vh8WUnp0Nh+GuBI7wyhDwXmACxc+RSLU31p3p0u2QB/ButpRG4QVH/zz
         8ifR5M1++3OTc5Qa+BID01XnjlBPJydsW72H2fw6IvAnXB2JSTN7e1m8KRF7mMCM7Bvp
         QI+9sbPqgnn0DEUkhCHSI4C/SrM1KIsgytNzyYn+GeJ2jJBQ647dl/VbNgczavu3/rrh
         l4WH0m9TwOWGI+u21XaCmQd8bHbIlSqBiepg8yslCqEgY5/flmpkQySM8SHbYOHZd8kU
         CCkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688895; x=1797293695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        b=iS6CZKsSg/EEOYuatq44J6FZxFZ/lu0+19fBTTF6Sake+zKico7FgmII8vwqrYtjie
         DcL66siHU8X5rqIHfGbRO+wrT0zus9d3zn2hAZW4DKWpUufx3FcSw+nrZf2OyqH/ECuo
         YNlgt9+Mw6ZxSFZidurzXiOCRrXT5PvpURKT0DH7zVLUGhHXRRqaBPUARUnDOzurHpre
         +AMijQ8OXRSfN7Cil8xjouR10aSVxQJU39DOibW92ftPQ/PpHLJkOWp5eJs7Qm47xhT5
         kGFThmObeKkBBqgHnlaIGlo6XcknL/ti10LwDUb9h7pHWeFOfH+MYNoP2l/rNIaLKzDt
         r6Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688895; x=1797293695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQ+sdtoapbRBh0YeZwsElyyQhGvJMVP095WA4MAvLjE=;
        b=iYX85fnAIdSr7NPaVWnrcScghfpFGg6Zt9OhVmVYDPRissNY8uXmHRRNIWhHcrIlHa
         ymOF4Rjlnr0akEhnsFXxgalXyUufC8xOVUQ5/dASbSINEunwAjOX3rRA7kiNZu/qAQDI
         1/loc5zGaRXq5YO0BPXm2f9e2rEw6J0h4Xwhf9KaouzHZmxvOi8smdv7ukJZsk8cFH4x
         WkktVIQHAHoYkEdbcvsN33pC5OZRqWFzpILgf3l7b7c3C9A+zhd6Ye5xLwUiF9eyZY7h
         oTJxcmGSV49rqOM2Z6Du8NYs1nWFAdnDLuB2sleiaw0cCPfwaA0/KesEuXT7JlXWpoP7
         Am6g==
X-Forwarded-Encrypted: i=1; AL+hErE84bRy5FedS13URIkjPUYCIv2J5kZUp5bpUArUNFYiCVg6bMU2XpXsS70ZlaNdm37BFfZa/0qK3WAU5Nc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uyihROZZeQUrYn1w7ZQ086QGxtJ65TR3Q4CCc4XmI8099icIq
	ZGssndmoGX89FehQAfiX3i5LrntLl4GgBUDiEIwwRR7Rm1nFLtI1qeL1OSvV0zcNyZCSpAH31R+
	Nh2U2ORixtpkBI7LkUNyulXsq1iaEm39/2Ilyn9sF
X-Gm-Gg: AZFdTZfX2DVM8kn5NjJXOsJsegXYtkhDBJNqkK6bhvp6ZMkvSUwyHXIIVHGZWAId23K
	zzepz5cIKdsj0eKI+PPCTSTGk4dVTlCtd82pC2NlDJwV9qESu0t+MrajzRGDZg1EgJwo+/S4/2m
	ADR1jV28NmSZDBbrJ2r7OtMOjE6rqAXJ8d6rswDrYHCTxNUDWcRRofqwgY8TU3TbWw7Wa8fhS0/
	k1BuO0UJDNJ9RTYPe7AW1ZAv8990dpqBi/p5RqYh2VauExTuL6tghZuHRhc4VTwAX1r4GaLWvvC
	ChyAOhjR1kodv1aWh+IhAh+wpbt26pKETe3vSCFPiTwDAtJR+2WiqsAPoziZB2ubP8/bh5jCkKq
	ecCGDJyr+3Gidadq2ZgqdRyxs/snKFEWkySskgcsBhBaASWQuGs2Y21uoVvXD9lyjJHh9zTp2ax
	77RarI8XI04DVTjOMWGMzmxBGBBBKZXQeucAGp7BlIyq1a+0sV6OsTND249ENoFvQT+8j4R1hdx
	tGEUWbFIuE=
X-Received: by 2002:a17:907:3e1a:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c526185ba9fmr698599066b.0.1796688894746; Mon, 07 Dec 2026
 16:14:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208001008.76958-1-seanjc@google.com>
In-Reply-To: <20261208001008.76958-1-seanjc@google.com>
From: James Houghton <jthoughton@google.com>
Date: Mon, 7 Dec 2026 19:14:16 -0500
X-Gm-Features: Aa3M54p1c4jFf0oEpN7TZT6UOmjsTRkFF-_MtDD1Ai4Jv5O29H_TF6ZZV4Wy6n8
Message-ID: <CADrL8HX=wPjVH=jGk95aO4tj8VVeu90sUjSd-nPN5-LaQWex-Q@mail.gmail.com>
Subject: Re: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by
 a refcounted page
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ulfar Erlingsson <ulfar@google.com>, Stefan Teodorescu <fane@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:10=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> Drop the WARN on the APIC access page being backed by a refcounted page,
> because as called out by commit 65af5b974fee ("KVM: VMX: Re-pend
> KVM_REQ_APIC_PAGE_RELOAD if getting backing pfn fails"), userspace can
> muck with the VMA and point it at arbitrary memory.
>
> Fixes: 93091f0fc7b7 ("KVM: VMX: Use __kvm_faultin_page() to get APIC acce=
ss page/pfn")
> Reported-by: Ulfar Erlingsson <ulfar@google.com>
> Cc: Stefan Teodorescu <fane@google.com>
> Signed-off-by: Sean Christopherson <seanjc@google.com>

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
