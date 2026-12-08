Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698448;
	b=AizR/hmLXoM9AiAgns1aeM7yQV06uVjvTsnPvc8smrR8/8XaWi7EQRMdIpNufK0enqMY
	 m+8RU5CUS1gSuj4NtmZFGn4D6KrLZfA4tF2V8yHWl56JCuNlFcyG3AEBDwVWSOcfxfeG9
	 Y9+jascHppLUOmpqG4WHgkKa9kuCEQM7aFGeu2AF6pXUglutndbw43y+XeLiMZJLit8uJ
	 mMCyeMp+LSlgnQm94MTBDzA2nU/+y13ajVgAgmxoWU6PbNcqKplNz47s8HDelJacqtnQO
	 6uUZ9IH8+ioPFbXmiZJGkqtcwnxEO5aDOLQ92hJiv2eV10QQ4NZV0qzsIMfz7KFLp6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
	b=ZFO96JB+a4FncW53uR4xsDPWAeo+vxWCGzgP8qk5yeciMlrHbDfDIsfGKhZuvZrVYjzR
	 HuOr2WDsOT/8NFNE6kpIW1wvEAxsrfji+nKNEcYSD2Q+3DnAsXO+xnri2SFeCk9RZhPXU
	 d6DeFn5kAARM6vRz9CAxJg8JcZWDBCIR5tqIU4kvu+nY9zTEQtOrjz2B916KUK9JWtNYW
	 0lcRCkSwkG7wyo2oIVut1+CjMjKDCAoYl8Ak6CQqs3zgo4koDjAwfRB1WNqJpmMECQwy1
	 NICoUgMeioA1ix33rhBKxK/7SCf4zDohoWQtIuoIpQ4b+lGZn/mYqEJskZ5RjPKQe2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pt0FTRw8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E08606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pt0FTRw8
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92123f02faeso47962676d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698447; cv=none;
        d=google.com; s=arc-20260327;
        b=kpDblV5wpffmej6o/Bk34Ni+oL/WNJCrNIrFf5peYUsxDU/iFPLmyEXAt9mSZh1WYZ
         qWK7Ow428SOHkVqor4KTSd8bAqENJ7Lb6ltKHeW6fnL6VddY70Qa+KWs5lmc4AEjNhWQ
         FGAajbbF8HGSfZ6GJoDyEddLK0y5qWufVagWXLQmRagm0uyQb43gzUGSsw/XO2GkcjEZ
         cD4ApfAGZ6ncurdhGFT4m/lQGZpW60xp/tju74qeDipdwWhZYjMHAfKjQ15q6fZ1rmJ7
         Wpme21n93UBxXuIztj5HNbppqZXE1ahpo30riOB2vzrEJ+Ztk6jwv65wSNicwtx/XVBF
         1GbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        fh=gLhV6LgBRLpHouBd+YlL5j40x9GduEgYwTPRqO0Tl2Y=;
        b=VJQT66i5ad3aH9xA1s9CD5zXayfJo+6u+NhdwSSog2RPXP67X5NzW75985Hxcv+JRb
         KvGjAQVcyY32aKcaTxWQnolzemQqJgUd9rdpd2+f5LQAYKS1CEZ4K7BVsqkwVt+wx9W6
         iAJGtEQjill72aXGytosG9y+3RaW/Ss5jfufg06iXVLbiqgJeECDThgisO0RJhDcQMXL
         tEur+S+xQhG9wwc7PZ4pfpz/qOwl/9on9/DnWzr/Rg3JXNOIz3K1gHTAc8nypkcKl/2O
         ZdH2P5GGvL52Y2LPfvYI1djZ5TGBZdAsSJfXcTjgGq9uI1PFzIWt1Jkxgdndem9HDYts
         nTvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698447; x=1797303247; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        b=Pt0FTRw8ULPAR/cxCii1I33IE1WV48V8LGsBTeTA1kbMCvGSoDSY5KoKtozyvBCTrp
         UMfIgp5ZbTzd/XKBtTP1H61465sLmQXSltosRSKAQ/tF0V8+Z0syMhxWLv3ynAqi/P8X
         NfdivTysQItHKkn36Zof9kMCLLj9nDspO0MlrYfPeEo6SOvDu+2u5ttpcOppU7HkscZg
         EndBU+pbR8aDULw3JEbtLRDadwKsqfAufJ11SlXlzhQ8A4/N0Gh5cBUmRlOJjJa3b0T2
         vuKt7R1WseOEKNL/KzygRlqcSPEFfovPMSjcObm5FUupu/BQZ8pZnCWrCPj65kbifyI3
         kZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698447; x=1797303247;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        b=23hSi5v1iqpuQqz0mHNuUCHonw0wbEV2nsZdG9v+HfMD3vbAO1yNF52BtPp/X7ATNK
         dDp80RT45MXaNFIRhXKWhcJG7dZid0/1c73kGqd21dQOyklmupL4y6dTVbirNvZl3C2i
         lBZ8v66Vk2l2EwU0I0AqGgbTid2N5bZzhu2ntuMM53Hi/T/fCVZ0Pvsx31BmJaWUxXTe
         PJ5WYFc0+hRIS6MgbImXA7GrGUTEgnPptNGux4zR9fBMDzhG2GJnwStQCj3HHMTkGz8n
         eap/ZZ8k70C8lpdKIdnsAvQg8wEQDEfUDIPzRAqX9Tg6Idg+xbEaPSA0rAz0OMdyzymy
         V1oA==
X-Forwarded-Encrypted: i=1; AL+hErGTeeQ6LV/vE0WiqroJIimMYh75CAl9QX/SlZv9AXqxk9kGFc3HabWvzn7Ypj1QYJcKhlXH0ik+7+rQ30E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+a5Ux0K4rR1nFkWCvfURAYUMgByqPjFjSXKQYt75+NNHr0Lu7
	8hhWIezxU84UtGygBd5lV/fXMOf6yIsuU8YfMbVpkGAs/nOpt4O2bIGhWYbwwmlSf5lGuEWdJLn
	tRBn7373s927rk7H+XO0ZBsNyFKA3jVSdfwrc
X-Gm-Gg: AZFdTZdj1O4RyI2zVpmAFt3AXQxnRVSQOlOdebZ2pMKzOa4rty2ubpm90oEGnZ9RQPz
	5ZfRLEVJ9m9yn6FhIWjHquUuJnxKiO/2bIPLlGPVy1C/y99lOBE83CdD6FMZHAZvgk9f2CF8jcA
	21R6kkk2dxpb6BN3kys5KVDx4EXHZYplrSvgXrBhW7sKwaG31p82VVi8s0f87g7g1eMScYFhNJR
	CoOmKdd2FtgBeOxMUSqy5Lfh4YJEekltkm9+dE/0XuXYQYaUk2KMwaYODQcgFwbHX02iUVjHAcj
	L+0hV6V9T7dkHJq4f/01cc1TML6azJ0O7fuMgiqxlK6wF6pd5rQHHOkse8Sz7Sk8tkrN8Fp8f6Y
	UIHEWCP/5AiDblKLWhqyBEj99RsCNP6EYl0PzrA==
X-Received: by 2002:a05:6214:8512:10b0:921:fbb9:9290 with SMTP id
 6a1803df08f44-921fbb99f4dmr76372786d6.57.1796698446896; Mon, 07 Dec 2026
 18:54:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:54:05 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:53:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:53:20 -0800
From: lianux.mm@gmail.com
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
Date: Mon, 7 Dec 2026 18:54:05 -0800
X-Gm-Features: Aa3M54rqOBLsp7VOv42A7T8V7QD2cwpE2S6xKaMjMrvsC4ptCda3iE1VZy-CTqY
Message-ID: <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yosry Ahmed <yosry.ahmed@linux.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Youngjun,

On Wed, Dec 02, 2026 at 05:48:23PM +0900, Youngjun Park wrote:
> The swap queue of the per-priority allocation series [6] is such a
> per-priority group. I think that concept could become the swap tier, if
> the discussion goes that way. Kairui, Chris, Lian, what do you think?

I like the idea of treating devices at the same priority as one swap
tier.

Chris has put together an initial array implementation. I'll follow up
with him soon and rework the queue for v6. Chris, Kairui, I'd like to
hear your thoughts on how the two series fit together.

> Whichever lands first, I can rebase on the other.

That works for me. I'll follow your revisions and help with the rebase
whichever series lands first.

Thanks,
Lian
