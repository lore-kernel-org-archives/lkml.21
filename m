Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382148;
	b=yMcMt3NMcEOwUNA3WhmTSw6iM04mKOszAjt+3byl6+ErRP3iJAj578yz+XNcfbtSw6P1
	 HgsaaPm5gdBIKUDiz+kRN6N/LMRoThPOcK3XLxn1izJoNib5W4vZ+MRfY+0CX/Ch6XT9y
	 RFJ5jjqeigV18nmLhulLuACHTx9uH5cytTfkJ7PqPuHw8Aoa+mCsl2YgGHCBEZZH5Uz8q
	 45GmNFLTiGYP7vYoKZTQw4gKgpBnFHdgiYuEjhgXwW+SyDZs8olKke5eGXoOh7n4vWiX4
	 +j+vTI6DeJr+zE8LXhbkPzZzpY4KTUU/8g+AAXQZ+KQbldkURgJAq/beWHUDRicEkZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
	b=XKD0AwYpTiwN44RsVgSaF5FAM0UMwmt4lb7tjMVNui5DvGfv5zkWSUpc3HVGsKQhJeBj
	 IdnwxMlbMk0YMGSgkQxJrlIPvPUsCsCci5zpDcixsJPT2j5wx8euMdVwiGMRzJL9z0Rba
	 MzQeO2jV0HC6tn9kL2tMAbotLPBuJ1jFLlQTaQM80wVj8SiHHshmv92myO/Kw05etWoda
	 p+LOCyQN2p1WoQjLOEjZ2r1EPVYCoKlrVywFTb/t3tiQcbWVJijpbj3TGLUa43nqT61RW
	 4CZTfHW9r/sA1Qzc9ZgExZo9zuzj1Y5oCeDIk6xgJCdaIgyU0BUqgu3OsX4WNSx2ncA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTGQo+8U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49109606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49109606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTGQo+8U
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-71ad760fdddso164390eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382147; cv=none;
        d=google.com; s=arc-20260327;
        b=K747wu0tiqm47ObfWJV59ZLVKoq7yg6hDhYEALkDdUnUNrBLjuyPaH0v5eGhWLTaYD
         g4WrjeAuqzbqGnb3jZr57Vx8/A47fvWGYdpY6ch80DQS1vqNe5okba9nQLDBE0D6swLj
         Bi86Fnrfb7bq2v7n+lwyZ+/NFIt55jnQKrQscGvSzKUn7DojLVABQRU/d8JKpZ3GY0nX
         u5JRZtH2YVDC7W5KMOI7ZmTfqQMkdKof867w4uSzU02FdxdENGZ6j9IEK8CwWlhg3jNI
         /J/PyudgFZSGRropfJwhjr6cb6grx1AdZzCJkKd2m6ytSOWzc66AMhGFpmqGw+H6vGOT
         H/4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
        fh=EzSxyaBnkCzXPp2NcJypX7hoBBrVEa0gVnEM1aU0JPQ=;
        b=ecVNkBN1jxFb86HNddASyirLLKqxUCbW485tH2OWc8nbML0jiYNUp7TyLjmaD7/hmr
         mn2hoZ3X6rYNHUpj7lJoG/zHuBOkLJO9xuV90GzY5SjfwJNwsda3NSqXJQGzNGu47+xN
         kzt+6Bl0AXh0/Q3jdesWJKaDw0jkCBmbgf3wPV7xHhibzhm013+VgJdY0T8p3jvpRDUn
         wQkzjwomPM9DoSF2NqrrKCDaonwbXtzRBsQ1pZaYAypA845F2kMlhzobxSQJU9oeDhs5
         vEOkin4fQeiemjb5LPqupPBeCch3BOAQBgEWFraqZrwZ6G3XLm/xE/I0ZTgHTqFyeIYY
         2M/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382147; x=1796986947; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
        b=fTGQo+8UJ/fDnyCOlak6xRvCg69mQWgss+lxfXmfKZJFDofxaqjKVMLg6TSRTRNqW7
         VWeOZBYFruRB7v+IMlAgg8bku9nUGUFMMxynYbZvu4v1qy9fwFVCI9/Z6Rk22DdNRcYe
         d870z30+/BjUZCgiwVGCmt9UUZG70dE9jKiLdHmQMSeIfG5JcXfRpSrkppqCVUpqnwvI
         XQfFDMqyKirTOi3UMS7je5Y0UjjZbIvw0tCy3OEwlfE7rhhVf4PoKjw/BFB6KgS6/0Yd
         svDFuru0L12AIoTSxQ8vCEGd7AEhdFM1ylO5h6MC+Mz6ST4r/BAGH5tWXxAzNxV3rvF6
         Q/eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382147; x=1796986947;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ypgd5U92+XiFH4fD9TqFi7hUmwQv96fPoSPbrSkug6Y=;
        b=guUMh4JrzO6NfHUH0AHv+803A0mUKCJUrudHUOwBAXVtqYK1rx1cXFXoL4Xvsp+LVt
         c1LwuMbTTKtOcLEwu6yJLEkGF6lDhl9OU+QTe9cV+gZST16ZOLmR24Rn+II1R5jur4dB
         zeHPJDfhoobulg6i9EIH5ldTTK/z0kmXLuqrp/ktzgKu0AtirhaZZi75AZLiZC0SqUBA
         N43DzRuUjEkD8yGey0UNhEHzoBrhIpA0OBkNtEWXmWxkPhJZT7oRgThUyKs/7/CQs/bj
         kgpWfl6nPvaoHn2KKG2pVN2ZRVxVlPjMq433s+u0PqtFNyjsCkWjfsE3xgvIWUEZI7RM
         mq9Q==
X-Forwarded-Encrypted: i=1; AL+hErF/JOFR/gbwo5xtk7TwUVHXcJSANUAiNZANBXuTYB8SEVMP1rDOTqQF4Vau81X05kDvaJYxcciAjiusCgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z81jZVzthwp8w9NTtuXsg2wzbJHTJnupzfRy++JI73HmcPMOXkP
	5P2658JzOr7I6IHwWG4uiT/EZK9QNB+/XzfFpDGd1hf+gRpgCvm8Z5ybKwnLxO/SMcaJzxs1rH+
	nIWtoio/7yNC6TPcJg9jNnMPI/+JPQyc=
X-Gm-Gg: AZFdTZdGPzDerDlTvMOkf6nqN126Y/sYsBtbYakLc3AiOYmm4A3bAlSr8gpMw1FFvY6
	LcasyNO+UYMMC0g9OIUUlmEybzVCvMo4cYzCTvpUv7lvXyXbNgcBujniKNQM521/b2HhNBPnf5T
	jxC7xJEsONj6rWrVSMXKy6VoJgaJGb/6ZFizlFI32510hKIGOv81SZ7S0sUsi7tLXq1usgROEcT
	8O5Lb83NE2BMTz5K2I08n+CtE/hNC3KdvlxNpgpBRB04Fah8mMeRTFYpc5+gNyuzYzbZBmHwxCV
	qg7IpHLzrb2NrpYgiT01+YGIbV7ovxWzCDu1IW1yQlvRuQtJmKwfZiXj3IiRUW0Gkq+oS+QcMom
	uxtz5pjhLBKV7EfKTa6efebF4AEXf+7pctASMvm91Kjlmz3dzumrKkIQ2lTvt/RO5F2SBZiUOCu
	Hjwy80jedeU0fkAFx+xzgRJgQCnGqt63LB/0EHyJ80wscqQT55oAPSGA==
X-Received: by 2002:a05:6820:a703:20b0:71b:69a:cf80 with SMTP id
 006d021491bc7-71bf20aa607mr886445eaf.74.1796382147191; Fri, 04 Dec 2026
 03:02:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120110213.68391-1-dennylin0707@gmail.com>
In-Reply-To: <20261120110213.68391-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:02:16 -0800
X-Gm-Features: Aa3M54oyWz1r2wBF3smwnxmYAAoGUHVvOZfmSuTuCD8gxLS0QkRC0WxTL8SnVAw
Message-ID: <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
Subject: Re: [PATCH v2] f2fs: read atomic replacements through the COW inode
To: jaegeuk@kernel.org, chao@kernel.org
Cc: daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 3:02 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Starting an atomic replacement drops the page cache and resets i_size,
> but keeps the original block mappings so the operation can be aborted.
> After a sparse write extends the replacement, buffered reads still use
> those original mappings for the skipped range and cache the old data.
> Commit removes the old gap mappings, but the cached data remains visible
> even after reopening the file. A subsequent partial write to the gap can
> write those stale bytes back to disk.

Chao, gentle ping. This is in the same atomic replace area as the fixes
you posted on 12/01, and it still applies to dev-test. Could you take
a look?

Thanks,
Hungyu
