Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966138;
	b=yn7qfWM/gfwiJtFX3Dj5vodLrXQzCvt4aFqzdJnNw4g47pfIgI5EjQUOw+gfzq38nVuY
	 i80O+FgZ5G9afsijUivsbnAcQy/RVoon2OWfpT3Vo6l8c4hiOrQxKH4t/aIsRSba+vBul
	 7qKiVEQoukpLnPHnEE5jashGtsZB8ZbnLPAm/OffwYTSbbTB7an5AUVRwCUvaasm159sU
	 tEo/Wnlx/YmbKOwaCrBa4xUjdsTUAh/61o95PmNVrLVZa5/G9kpi9PtM0nrPuF0FhEqpg
	 pm1AL2SIiTEk4kasASUrKgtZzjm5nBaaUlzBT5LRYTH4lPITDabSJOaq4NgHHQdtpVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
	b=X6qYHwnAYf14bYdn0imANKKb9kfiqc02xXwdDCQyzRZLPJBJ9Pz2nhSvc/qgbx910UU9
	 1WM/ptE6y7p3JtmToLoUmi16bD+zvKjmMnCmki7H4Wrdbu1y8XU/pPWvFRFurCio0yxSR
	 5MLM2PxZ5IlO8dlbBqarZM7ffDmhnsVF1GiR9Ag8TOFMjEbaYXBRgtnVn8wTJygGyiggf
	 dQeAtYCTKLC2v7SLsnoeGM8YGqpZ9L0dmc8k68doyjP1iKaf7sH2RyWoLi5M5MizFHJvC
	 6kpHMCOu2HMEN8ZLTt2ByAREI9qVN7uY8VuBtNMY+29gBIJl8Q3p7TtQBfvuvwUH9Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC83F606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC83F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so8013205e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966136; x=1798570936; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=oU8Lh5VNFb+M8DxEGZJjIzI2UxtOrX+8w6MGZ/KO5TfMaNqPBQAs6W+8oJMjxBSbSc
         Z1FyASd0PP7iH43dGy/1XEX64UX7zAPRuoZx2ECx6zyQI+N6tjYtck3KxkWLv2k6W7Dj
         do55uig298sxoelRZ374AqQ74dwSKeFao1Tic=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966136; x=1798570936;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=GagYigcroYHi+BN1fGb3+pim94avm43Ux0L3KR+qYxR5qtdSoZMNHYyo82+K1eG6Z/
         yj6vkcSwcFl2GPwMEkwlBqiPol+qgjbUo4rn4PNCjd5/bIYbHPjuji/4P+2Ket5qhtWO
         YAojS3SYcA3Ty+oWXiqwXlSnzoYSZ2WXH45B+XAqP2owIeXZxJy58ThkG6d+xyaelrvj
         WtFA40ZRrXi3n9PB7lN+OMXkE3PjEGC6K5VYnDnOSuQY0ODumc387MXcUaNXoxSv7YKj
         qmLm120sGn0Zduqb2vy1tCjGqMwZy7ECHs3rKxUYm9QQxaQwBI9cgDPUCFo3HlywgvZX
         ccpA==
X-Forwarded-Encrypted: i=1; AL+hErGP5qWVLtQPhSijIPwlzIXxecWN8CNhP37l0+KEObp5DU8Qr9FltZdExQk/SL2FztcVbU8Jx7QFjZ2JXAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XFDQUNxJjrc7CgWFU/UIYkLO0V2Il9UHuBxoxYQp04v7o6jy
	idy8HREyo2HMIfN4/sMezaJXRL7wY1vNTufL1a3X6tz3Vc5lKeJDXTx/+sQ6TuJhOXc=
X-Gm-Gg: AZFdTZe7TqBiywrWWU3s5VW+lR/5IdGursTsxh7dKcM8q8Xvxf8QTPEkueQWDPzDQj8
	4V/hP4iTc6DBJMaRhk7CuVdSKgg0K4niX4arxdtKFuz/Pn6dpTADzwyh0lqdaPe9+dk23E+assQ
	ffu00OV/g9wAPDlS8f9ZOCSTa0p4HMA1DkhQrUTA5E7VQ+4aTPQesvHHa8836y1Jc9FV4aRiE+/
	k5G7QDTwT4SuHzOEmfdP7Tvcs7J+PRV5Ne4sbfU9fA4eA9NL58NM/lRLNJ4Rz0nzVTpC0+snnBF
	HhaYgdfAUYQagVjlIF+60enhZUysYB9Lw1tYi7qIVap69KOTQxqQO1gx+VBVa+U6fbafzlgVWzq
	I5gccAcvhagMGGfEacSKf11bJegKOgmRKCmurzRkRIv04lx689GYMfgA8LxF2gVEkDFqI8xu6MY
	eQfCiy0Yk5873laCO6B6+8b4heQmU7eNqdWkk4JKbF/ieP6GcwCWQSujIdDdXwGaMgAJEaP412w
	axXegsYLR9fpYdSJmWBbahJasS3rywZsyxelymdtXJKjJmngIMmFdtFu1TW6SjPSu785TmOroku
	FreRrfsuQ7kPHAmPoPZIJKHLFOJqiLwAPGqSsjG/6/mgO61OcREjtbUg21n9wXQQa1KFcB99Scu
	ze4SndG9DiX4bW32BnqLvEz66pVqyLAQV6X3cjH13ZpJ++qY9QdxadzJA2q1D4sOFlhbM2YcRUo
	c7JZBVuO6I/yF+LrTocqp33MosgkaAqVb7/NmFmUco0R64BamvnCrLlv9TlbqIxOWiK4dWGK33H
	6UMIsUB/B1l
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr62272235e9.24.1797966136016;
        Tue, 22 Dec 2026 11:02:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm20843028f8f.58.2026.12.22.11.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:15 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
Message-ID: <ayrJNRpVkxj-yqwS@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.7543600994601118990.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.7543600994601118990.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>If we populate these in luo_session_setup_incoming() (see below), this
>simplifies to the number of sessions and files handed over by the
>previous kernel (as recorded in the incoming session metadata), with no
>partial-count caveat since both are fixed before sysfs is exposed.

Good idea, that's simpler, and the counts are there before the first
open too. I'll do that in v4.

>Please add: Each file is counted once, when its retrieve outcome is
>recorded or at session finish; lookups of unknown tokens are not
>counted.

Will do, and the includes too.

Thanks!

Chris
