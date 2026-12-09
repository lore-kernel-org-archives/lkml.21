Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799139;
	b=0mFvSOU2Ge3wK/UYSoFucq/hoUxzdCcz8cs6vlKPuTPgekJOIQOeDUsKorvXbGRY8uMg
	 qALBNWcN7kxSwUyfXM9tSQ1G3Y9FRzLkfYgt4xXHu7ISXxHpqsBfcfum8n2T8L+QnKQpV
	 EPZUryI1j8J7ChD0OMYltn7V+KYp0BCToxLtMfrMYUjeajZAlK3rIwmY5eFusj+vmb2zl
	 8GjO4LdlaGgawVubKdkG7pvQkUvZKVBXtxYM5aWAO13kb6okBdhADgteI1mIDfUFav4xN
	 /TLNQ7yrM3CZO3nmq87iMSjnl9ZSMxQiFT6Qm66PlHNrVufV1XgoNyDYofGUpYTRDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
	b=UYe6bEypFQFXCu/DVib6X4gDGqzl2/TrNsDMcPt9ro9EC3vqI6v84ky78f3NQWYfH9x1
	 Sw0X4gWTPwNqgSHkXtvHwV60780UnnP54b4U8mThW+5y2OAVSEc6iGEDyo7LtNfajgDLr
	 lqIN3uLzNP7b5l/1BAIigwk/4xM7ZZZ0m5M7J+xs0Bdwa5UYTg7OgvlqQpQs0/z0XBot0
	 N76W8ABFTL5LX+GR593xOLevzKU2oLKzJwmAlFfPDvuEMZpvaj9cvgQdTPRS/jb27L2pH
	 DLz2cAJkxrzLFSnYyUhKlhMX0EWtqbzM5vtnW37fwOpakKEv6yyxrgju/eUPskavLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK+nrV+2;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE43C606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE43C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK+nrV+2
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1128081eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799138; x=1797403938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
        b=fK+nrV+25Uf6mhQSzCYPoucfHD4z+1XRGcZf/e+hnoPPRkqC1i6AqPB+1eg/Mxzyju
         eWv/qmC2JqI7v2P/UARLxzZNl9jOHRwxVKb1FezwDxZ5FnuZ/soc76RGaJ1/CAJPPEYH
         WOKFGagFselwCCJA6OXYCGg4XKx3rjSoffDVGpKGTqRYxc4kWEUc2xbfLT0dfMS4wckh
         h+Nox7T2gzvqHgeIT6Awlge6UxMFSnxk792x9z9WN3abo60eGAOfE4cJ7I8J2dEMQS4C
         ts4EC90hnRkkGtp2ZNh3np5XHAoOI6kbkn8wHlSclkd5Ka4M5iFHRuG41OA9jIjlwV4D
         dYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799138; x=1797403938;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
        b=axIfZ59VoebQPEfSS56N6huTOALsRlDURVFfc7G1XQQGZh96ZSEM1LPt+7lg9KSoLB
         8xEWOjBHR3Lrvx+7MRrY3gNCWi6HE9Oc+Yzgot550Bl6F3TuCbFqaPSNzQINgihsGgYX
         ywVuzX0/E4/xu9YhNwZpAvFEAyoxRc+g4Ra8x8hZqQubdYYJP6fjII4ds9A9yc4JRKj5
         VONVvK12XaDXCbl9eFdC4JOXf6lthxldYqd28hZkjyLYHtw6FQvq190fo8K7zZTJ0kX3
         97MwP/FnU2/D5gSdKu6cgryTn854aRQ0ebHlnXFhZCJuFyLonTFqYz+9xkx8/REHmgWo
         FqHg==
X-Forwarded-Encrypted: i=1; AL+hErHA/e4fwiFnwxCKJeqWA9groi2j5yTskfaXlLdvLGnHTosVwn5ZXJHouHIKtxsKoYE9F5BbdmY9+Slht7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGZnjTYJhUs92XEtIaF0wgmGbYm2YzxoMS6/PMZOmNPhKrCk+f
	UhaPumi3BJP8Vp7KDXaEMRVrbE5LGEYEA7XLPe1etiDeOo3Whd/8hXDE
X-Gm-Gg: AZFdTZctD7tJKAEQDUUjiVEqfJgetLGABsO5BaufQkdstZvzlEqRfkjwGrOVa9Nr1+E
	0DOsoToQO+Gx6XfBkv6FLWpZqtWuAI0Y/a2dalNquMAyG/3o7bhI0F4AjzkaMUA4FLtzuynP/dw
	Ikzq/vSKG1rlknvoliNPBO22VtZRhLtBLrlNqAKq2QtI+S9iKijNVj6QTaaHKDB+mgYaDyh1RP7
	rZLg2PLaWTi8WDbU6C/314gTuq+ktkUfYD6MOHic40SRrwRXFInjOlcRrOEXIdDybkworRSrZSb
	GBrF83tkSfpVGTYN7MtRexBo2catUfmbtkzuWEJLoGVGc3uD/zCs1Y571Y9c+r6v4YWQBKRbs6o
	BixRcp2Tl8Uxh5GSqt6MDexTuTt7piM2iNXRJpvxskb7MDqkTE4RexHjcgb8gC018+yTK+63Rm6
	YWdCsOgmLQRsjhjPHjRSRTxB1IaNI+6Gch7yQmTqQ6FzQ3yPKeBWQ3u+X8B0l5GZ1wgKifJlHMs
	JDz1y4pA2v2D+dvPbpEB7ifCzT2+1vW2zPdkVY6v2CanaqMP13zt0ra8P79H+qXfgRyJanYB7IP
	0D/ktZ4qnc8VTaVdcF5AP3mbFsbEWa9uJo9IRcn3Jg==
X-Received: by 2002:a05:7301:da86:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389bc5e784dmr1712954eec.38.1796799137789;
        Tue, 08 Dec 2026 22:52:17 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm5100789eec.7.2026.12.08.22.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:52:17 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Ashish Kalra <ashish.kalra@amd.com>,
	Atish Patra <atishp@meta.com>,
	David Rientjes <rientjes@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jacky Li <jackyli@google.com>,
	John Allen <john.allen@amd.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tom Lendacky <tom.lendacky@amd.com>
Subject: Re: [PATCH v2] crypto: ccp - Do not hand a short INIT_EX file to the firmware
Date: Wed, 09 Dec 2026 12:19:23 +0530
Message-ID: <20261209064923.149316@gmail.com>
In-Reply-To: <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
References: <20261201052947.2306233-1-gokul02k@gmail.com> <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: reply.sh

On Tue, Dec 01, 2026 at 01:20:41PM -0800, Jacky Li wrote:
> A truncated file is expected to fail the PSP's integrity check, the
> retry path re-initializes the NV state, and
> sev_write_init_ex_file_if_required() overrides the file.  A zeroed
> buffer takes the exact same retry path, so I don't think the current
> behavior violates the documented contract.

Agreed. I had missed that the SECURE_DATA_INVALID retry in
__sev_platform_init_locked() is what handles an invalid buffer, so the
changelog was wrong to call the current behavior a violation, and wrong
to call the buffer the platform's saved state.

> this feels more like hardening than a fix, so I'd lean towards dropping
> the Fixes: tag.

Yes. v3 drops Fixes:, Reported-by: and Closes: (keeping a Link: to
Sean's report), and describes the change as hardening on top of the
design in d8da2da21fdb. The code is unchanged. I'll send it shortly.

