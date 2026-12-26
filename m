Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289669;
	b=iJh/ZfbHBPDqX4fUOnZFFkJDKjG2qyUGsdF3lG8RfKFhKD/kfy1ChB+sCZt62hLs8U6k
	 /epFsfch87hCu5Q0Mx3yTFq8T7gu9skm2f0eUSOt+gHN7sWHj1jz0mpUUO1r/uhd1X0TA
	 gt2mHBBMjc+4UoP98JoN5r1dJE18F48pGk5E0+oo3ItTRUhEDuYLbGobSBDj06MX7o4mm
	 CBcLH2enFtL/REXai7aB8tbsHVUMERGZgjlIfCDPTdB/mwxIFkkmgTYlW8Kt3TQjdHtmb
	 WfL4VZPUE1E6d7M5oZvSH/Kzqo36rY5VXCCWe6Ueyp7KYaMWYSjlnhXacnU2Sf8zA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
	b=cUw4oMLYHIiBiw/mSbMMeGnjO5VILgz+E/bnf4ox0tNSiaeQUqtsguYc/SeWRk9WDK24
	 3OdWEeyizReGIH4+wh3QwpxOhWH7ZBRGWhcNG1lwvtn/PJc57PRFyXVWGtRwKhHrPfI3o
	 OxWU3wS23Zu1IDjABsI7Nu3edp/XDWcPhFAQtJ9O6EXa0i8Q7OPzmXTHx7PZyZIv4DF0L
	 gctWrY+iw4b/ERvlUK9k5dHkUtlaV5+8Q9Pbuxs1TsLJA/O8iF/bwNO8oyNYT5gHUuHDp
	 wdcNlkYmWajH107aktk3U2VOgrN6scs7B5MXKlerQD9JFr6//X+5I7K4c44cAlHOdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtQQ5Amj;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90951606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90951606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtQQ5Amj
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so853536a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798289668; x=1798894468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
        b=GtQQ5AmjcCO4Y0eRKAPDBgYuefWd2Ga6/qFpE5V1LnI2+0s0+WbvSbYrcf/pZE5hcW
         FkgQ+oRYkKLqUS8x88zvs+lHZykkz/jNmtkWNHB7NJ2affiB/9QwbMZx8OAO1qK3r2GA
         IFg8igScmgGa5PmhY730af2Qx35UFySzRefkyclx2+WaVsq+43rBMTSO16GLriwCZNg6
         1JzxczDK4JrAx4AVlbZMn/LVl7r9CUjmK3jOQT306IGOxwjZpR+j7JMnpWMYpvMs/YCj
         QaHwXPe7DcjpWk8u79R7Nwa8BE25FtImS2Jg53OH27eAkieFKR8ZwDjtquYL6SZhO/eh
         qGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798289668; x=1798894468;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
        b=ECZJ5OL1hp6H97bF445AVd9kPHcXS/Umbt1sk9DgOHhzG3tuuheCAjGpXNuvgtq3gn
         kkhziyMB7GYx1gI2ZBwydtQHAHtDgIIDhCUq6yQPadhqAK9ixmnX6Ugwduv0xS505DiE
         1cKLVqMjncmT2wAW82q1BnpefVMk4mO5e+KElQisjvSrRowPdlQKJrzVeduqxa3SBGrb
         f1TdKEfPZGSZ1erlpBmX4/qAe65JClkpGQ12u/J1Df8v73vJgxMiZqUWjO2TmR5F02FX
         Vlwk06spDiw3pneigxnJwWwYks5lSsE4LMQ7UXcFmI2kVOO89y/XI8UsXedLSdEiOEMj
         6pRA==
X-Forwarded-Encrypted: i=1; AL+hErGUOrx58G3R7YRSVFC+W/EExvDMO4ndgtFQcs92hqogAWHZAqFzl3nK8N1MxCzqSX6FQ2nhF1tuAbG50XM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHvcsvlMrUT/AJrhxAy0ySIirpXFCgDjb/XsCFnIKRZDmhZren
	LFmwTQCLRobGRNA+SfqS+6hgYU+ZAfp8tXjdhBLsMUKp+0T5MnSAdZ/y
X-Gm-Gg: AZFdTZcPLAJ55nHEXgbxIvCFzCb1RFhbgQoi/RjqfLAtqc63r6G8mBaSvqrHrn4owip
	049ExTXGHAH4Mocz+uTovHnpuvBU+vE/zBFQRHjw61h9jJPGGAD8YKt6NcMcZaBb0AqVV/b2wGF
	j3VjK1erKgTYY3kBHtu3MhJRh4DGIouanqfKqf4ZBhwKcxZp2K4StshvgkqRUziYCf+Q2/+eYmF
	kqBq0+4coDkYq/mQE2m+jh5YjJ875FoyrplQPEKLkzdZ9yhXfTDN8WItiAO9tpIfK8CAh8nD6p6
	UmSMWN+mNhf1hGsEzcqjfNdDhII3JsOLUpUrtYZ7dJUqPlRQTQIBJJsIeYrwdN1cY7MMzhlAQOy
	K68Fm+ABJMt6klvuh50XwzE0v2iYq/VaN86XLEu8yDaVsH7ZBfVl8/hhFJwog1HkQa5WCkJQBe3
	27CkzYWBP8H0LCIu/fou7lBIOPiP/J7QOEaBJT+VrULIppM7d2txuIXkBf0ZchxWXWshgVXVT0E
	hhf/xqLnxF62mPRISQh3geWAH7e2V8Uc6FBASA0ixP/2xF8Ru///QSVxyVE9VQFIk6Xjpj6Pqyz
	mWvVBujdnmvWQs71ZIHbvmpvY1yHXSvdLThtFC8SvCH+cOX9jy3nK3eHdpI4E3UcFtOQvMISAxk
	1pA+raFv5ZtZb
X-Received: by 2002:a17:90a:e7d1:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3bbbb4a15a1mr11959857a91.20.1798289667809;
        Sat, 26 Dec 2026 04:54:27 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm30533713a91.5.2026.12.26.04.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:54:27 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Cc: jaegeuk@kernel.org,
	chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED checks
Date: Sat, 26 Dec 2026 20:54:23 +0800
Message-ID: <179828954959.3421046.9597153815119122000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com> <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jiahao,

My LLM says if a released compressed file is first disabled and then
re-compressed, FI_COMPRESS_RELEASED is not cleared, and subsequent
fallocate() calls will be rejected.

Currently, the only places that clear FI_COMPRESS_RELEASED are
f2fs_reserve_compress_blocks() and f2fs_truncate_blocks().

I think the root question is semantic: should FI_COMPRESS_RELEASED persist
across the inode's entire lifetime, or is it strictly scoped to a single
compression lifecycle? That is, disabling compression should discard any
prior release state, so that re-enabling compression later begins a
brand-new compression lifecycle, completely decoupled from the past. I'm not
entirely sure what the intended design here is.

Hi Chao, Jaegeuk, what do you think?

Thanks,
Nanzhe
