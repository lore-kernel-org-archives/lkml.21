Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877100;
	b=Eo/qzt/QXkMtGl+J7MDUFzUwrdvrnww126vWRdi36ec1LCZXmPTSD2p6L2oaS/DCT1nO
	 lW7FXaOFCikQLs3hIumbRl7vXhLrM/9JIE5JlYv3w3EHCNO1KGg7Y2z8uRaVHv1oFH1l4
	 X8Fdz+MHd7GMLmmWCsRoDxnHdxLTMda2CqsNc9BPSQlm0Vec1JM9VJEI/YiiwKLknfbCh
	 Dbvdew2yjTdEwvxopi7dwqu/I+Rjdd8axjLIhhqRh8gGx9H/oIGTMmlv9McMRQ1eKBO1X
	 aDTxEd9D0bDttYKB38d7BlVc3V7dErLkuSXKdMHs0oYXs2HXT7l6LVNh5ltu6iS0img==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
	b=VUqepb6kiQ5DAcHN5dvjyonj64jAtFmAj9+HGR9v+SYwXI+8sWgecrWcwFbkHkL4QsqH
	 TjJPxXmfH2HBJa7JuvJvLgR3mCkyiEFXq8xH8EbY+cCCmjPPi9KKjwKEJn2VZoMbvaoyn
	 8716r1jvjkh3hSoYlrF/MsIpYDHAlnGLtJTgfeNWDVZ2iQTYEsIy+NC6hWKox8eR9WWii
	 UZPYD7V7u4+5/3hSRFZjdyRmT0YLMAgTCl0YMBmUyr1Pig2SVSWE6jQaS7KMTozpxPvoV
	 E8nrjthsbl4Sl3Ov7KFsHljfOGhMDMFVVMMah9hjXagnNYoVdbtfW6FxiXAuK/gFlrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvniuMoZ;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F832606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F832606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvniuMoZ
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so9199025ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877099; x=1797481899; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=kvniuMoZByMWt0CH/XNU6xpPZa3eVaA+5K+5IC2Cd8oTo5/o5xMeu4RcBfkDRNBlNQ
         NCHJLdiaf8nNeO8LFgS0Ig82Z9+SHAdotDkLX2JPh/JgDh4QEERbvESNAzCZn7WIrMlV
         kk6tmoCn/uBHjyIraaUrHfoAeMj/KUXxdLpMKVRt1/JrnT5OQkLGf5Qw+zjOfoKrs+4E
         wPbCYHNxsXWVN+rP6gibRyo3r1r9n8qYOjXu3+C9zGvS9vgdyYisJwdCyLjVpnhEYa2R
         576nph59E475ETdv7RIEEOHnX0P0Fhuh5KLRXJxKiMadIIK2ePT7zS2AVW2+Ll5PYgay
         1a7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877099; x=1797481899;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=CLyZMzcPKF8ra/Z6obdXiSJx6EhcgjSbkNN/V2eRPxITXQo1C3CpljkCOxee5291bb
         bcYI8GQp6fZKbscCfzl/CqbSfgHSaEV7HmE3fweg0d7/Le46xPVKY5e2vPmhiDFXDozW
         e/03QCInkpptrp6uS8mvXbe4cZuGxqBIJbl1ITwcvcJ58ASdocRYos8py6iwsmSMn70c
         9lZ1p4AyQZWKTelwcf0OynoLFi+soOY9elNmMyYmdT1PMDkPZmHS9LQAtkXPj1RaNLfM
         7M++fUSfjSkfWZXBsTKxZ9Mzms5ToJDa6fBsJxUCAfC9xFYg47jsizVD3/9ek1znhvkL
         kXOw==
X-Forwarded-Encrypted: i=1; AL+hErGtASn87fpCGok22ugVm1pOq6R5s61pehBdY7XuXtLV/0UkxlkpYIjzHk6L+lJKVHxPifFQpW4ivAiAMp0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SU+ndBwW4az23SWJnhBpeWLgjwEbZY6vtrre/8m8KsqRCpziP
	jdQA4OhisrEoUje7oHScasWozsqtj4iECgPa2JwVCShlC2WrJ1bVja4U
X-Gm-Gg: AZFdTZeQecx9fpFGgROlLqucHKST9yH6RwAjQ5hUSVMeZyjW/zNRFkqJoQfUW7LAf8G
	TkHiPTO31u4TvPr9Z65N9cG22hVVD4SI+qeS6k5WmY5G/FO5Ed5vOZvyktWPxoS7AWY9X1TPp4H
	ozeVsaxS1exAGw5InH94wiAr/8rJJqNRrrqaNCfGxLVB/P6GgPAZHn94z7qmvPIONOqd9ZviIRD
	GXZNck+Y0Yy7X6fFbVR9tJ4lXct62UJaK13XWjNg16yD0U72tEe9czQWDlhHKk/Ya5Zw9dC4ryc
	7lLD2ZcJZ1C4d9utQRhRxGfGp9qIMSZ/45Xdhy+qTesWdltnpU9q5AW7Bk95ojlgKro07SpCm+u
	pjFDl5v0NP96/ss3/zotqF30gyI+HvVUy5rVLGHHntwx6OeAf+yY6l668pfgFd/GYOFxLVOJiXp
	6sNmVcBk0wF+HtqFQpQ0zP8ML3BJCWRIaQm6GNSHvJCK9V8N2ORXzXHlUigbJyhr+deWkROBPa1
	Vtg6NveWYgTat7U2CzvUDOabPkm3qHVnDDnzl1xISd9xYnfANjlSbu2qLExTvdv5BFB5JWpLL3c
	b8pVGl+iXrYzeShgfcfkdsb7oab8RXhar/nPrDFhcml1hxyn0yoHcKC4c3Wv2eBPHYDokoQSqoG
	CaRTlhpS3RpNlrt99FV1Ucp0JKZZn1ECBj/B48oeMYeh/VnR0AZiu+88pjeXxAFA=
X-Received: by 2002:a05:6a21:3511:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-41c5bfcd6c6mr5855674637.52.1796877099321;
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2614645a12.13.2026.12.09.20.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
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
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:18:18 +1100
Message-Id: <179687629864.60754.6217964265399275104.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Kairui Song <kasong@tencent.com>, Enze Li <lienze@kylinos.cn>, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261210023410.94530-1-sj@kernel.org>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
 <20261210023410.94530-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 18:34:09 -0800 SJ Park wrote:

> I feel like this is bit too much open-code of MGLRU internal.  I'm not
> sure if this is the best and recommended way, because I'm not familiar
> to MGLRU.  I'd like to hear what MGLRU maintainers think.

Makes sense. Sashiko also suggested moving the check into mm_inline.h
as a common helper, so I'll wait for Kairui and Yu before sending v2.

> Any reason to not using the simple and useful folio_test_active()
> helper for non-MGLRU case?  If there is no reason, can we check if
> MGLRU is not being used first, and just return folio_test_anon()
> output in the case?

Not a strong one. Reading flags once keeps LRU membership, generation
and refs in one snapshot, so a runtime LRU switch can't mix the two
representations (and isolated folios get skipped). Probably overkill
for a filter though, so happy to just return folio_test_active() when
MGLRU isn't in use :)

Thanks,
Aveline Noir
