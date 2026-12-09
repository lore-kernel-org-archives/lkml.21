Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776338;
	b=fAZL1OQ9jCp83IMBbdpihqUMaykIvDJHuFLNJuw6FLFLR43BLzZ1XC7twd3mf/FtLe10
	 TAV0fszfa3dvAxjAY15cAJtk0HQPen8FMRK1TSqfaMc8i8dDq1LS/Jg6MNL2AiUzA10VH
	 7FOfUYsd86l6ejtHhNG1iE+kSfvh56w36Gw7RUdeSajKm64ZVDUtaI+hT683AOM2SvNSH
	 /TgTtrbNIwcoTFKzsMois2BrdmdkvI/bLMr37lyS2aVrnN/c7kA4ct3bJE+aS+WcGeItO
	 MWaJpB+bep7y3jS61yXsrSKj4in3yofcN7MzwMGF/XXvgDNrjOCNdHmdFU5QiKL3QfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
	b=nJubJ/Jlap/jQbPG5PxdjMIWV0SIHD7OLJqETv2uw566+J/hqe4RJ5NWkltw8LLi5ioQ
	 viEuAICHC/Ju07jNiCfHO9HvaS41yQ0wYPUguQtCnZqdM2OJrefRUXnG0V69EQ6u8yVIz
	 iwFPYMUo8Uy6lsLzjv+7wErZvKM/Hopdwps1hSYayUnabPYsJyzeU73PxKpEKsvJnysH/
	 5Fd8c5cAguGZXk1JL8O961lGKzPsY3wLeXXXXDD2wnkdQbY26HRNX3uUQagXEESP9Sflh
	 etq0deEcU47lb/9bu1TgsF7sE5VKTS7no1EUL4kecddFo8s7YFXBG8hZjXTaUDb1foQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="hgH/iCNt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB52606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hgH/iCNt
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c553eed3da8so27240366b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776336; cv=none;
        d=google.com; s=arc-20260327;
        b=P9Az7n0+7Q6V+sHMDjFf4V+ZYzNZ2VhVKqjPk+VDsATgGKpxxKQ2wrL6F2k0i6QNiv
         89mZ1wXrwdBxkTcFIjB+OWogHRL5EBgE3OsXEoUG+fNtFUnV1wMR/VmcuDfAeX/U6wlm
         XIq9+l9Rpjl1AyxkG2/bh3P98RkKqMRxpA3U+6a6BamZEu4yh9k2H4sUjpI3HsbmsOgd
         aZ8zEDBhkqIuPuw9a86IbJythg/LXZTyux50v8RSFBNGKbOzAGQxgKJnk4+LH5mHwJ18
         GoFDHS8+NGGcDf6TvsjHzXvEkexi8KNO/YidMBoFAsD5QMRSA6fL7SSQmRGYikg71lHb
         c3GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        fh=OSa85Wa848d0nLLAd0IeXDUcvxrd90Q5kmxhOWbICwk=;
        b=TQFbJSaJmkDnsbAZg7MNT5N37r0r974nKdTp9t5ZIiNQeiHe+XRHFyAmKcpRjwm+7f
         BhO0HfyGn1OZ7UNfjh3taU9uiMzsrLcw/wVpR1f5YA46aUO8DuzpRteBTXEpPIVdmrHK
         rZD2b9EkvA/M3CedggJv7tyIYDBCAn2dtHRLq2pJZX7q9f4SKiVtXUhcKirtvTJaHlSU
         p+NZbjnzLEFWoqm2HT4SE5ynndtJaHYYHwBxSXqdN8MEJ6bTuZTmfrRR5M2cJpwgU0a7
         yv6P5k+maY1SnLwiTTR5FTFy45eNKXqGI2QTQvKGILIW1wp8GchKPFyDxnAJPzhoVxLI
         75+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776336; x=1797381136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=hgH/iCNt9xZw8qmkAoBoWf39Xjlf3ULHtA4JxUWm0KbwZQzaNjzf5+RPwKNyacms52
         1JFcf9R9hRRh5s3MGPPEALL4lCGrtm8HJmwxiUTEbNU1+DQ9LtRdUqhWK4djjKkgDDvG
         G744sANHGaQDGPluWLVTw/8OyBC4+amHgKB02Bew2d73fmYbYMcLu+Ekdub1ZxiBnlXX
         JCA/ZUDD1phvkUZY039pnfYWJFeGNmYvseHTWTVvrKE2myHu1/KUm0O9fkKl+RczRvZu
         dx6cxCCTkoHw0XVhJqZAB/lqL5DTD6QHHxrdTF/ArcEM3k81jjo0rTjDBP6pN5SzET7w
         xAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776336; x=1797381136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMqI+MsEk6zqiMX7rtkDRCUH0bYuwtnCJ9AxoWVjsYs=;
        b=OH9Ye+UxK6XBDMPs1w5wg844kgGog+GFaRWWn8xVK4qYDqLeeL1wrRl2h6nGnfyFES
         3hqu2UGvFCVqJ4d55qSBxNoGBKeI6rWlFHZLqj8t2782LCSM8Jr1ZbqTptttnercIg0L
         ZUj4UFDg7OeZqMQG588lPiKvwbspT6gaqIwdOM0Ge9HQMIhYgP/21Tv7aZdh4YA6RxHp
         YL/pipwXRpl61RTS37egO2khDgepccnN1VyCPR1woaIiUn4gnMWFoO7autyQI4JwaZ9R
         pkkHfOmYptdAlgLKd4cL4dNTj4qRbVJXMqwv6fCcCcAyusBJHSLsPYHqJz/4SEv3qZgF
         QyIw==
X-Forwarded-Encrypted: i=1; AL+hErHy//NascQXB+l17o6+7EJR447NJFqMLXNiG7vhktdFnurqk1cMeSckwgYzMyyUtBE6XHrQ1Mvnarloy5c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z+UMk6v4Hn5zbWa0ST6o9DoXWreJXHAiJeWISeVT2ERWYH4Ah
	ISgCYRziefR4BqFnpZzD0thzhA16tve3hQOnjJl5k1T3xnISPzNhLEOHQ6fCCsC+h4KF9cGxzVu
	c7B2adChpf5PrnW37Vz7hk1gE5h2B06IViSdBtpo6Ag==
X-Gm-Gg: AZFdTZf30B7sbQUI6Sv+3qKegr/qrkQ/Aw1/FfdYO3QLqyA+n7ouNLR+K1onnRt66a8
	T8vAMRg2ym2JDmS+e4S6o9R7Hk2NPWrzXSAZv2NGZlhxrA/O/0g7PppU7SXnrR4dlmtnhcNq7XX
	ui3rkyWgk9ocHc64OtKpu/ldKzsmOfsgzTrFfkOWwMCqYB2tciqTsc4FGc4J3o66L+m7mhOkdXc
	w+UKr36WIYSoMrznk8OZ52ez/ClKVVnGsEE7PGWS1BtEJivXHHWeQR7bAvGNpTENqE0Mk/3DUxw
	bWYAsREf2fzWjz0kjwFh63Mt4NMFqwHywJdLULvIUF4/U/M2ZaPR0AJPjJfWT+1CqPQzEf0l2an
	j0AdJDuji3c0bna+cXP+7Uz/wNTkIXsyYEbAgH7MxKuRCH4Iu4dgwDy7kBTeVSZuu2FdfG0juzc
	rsuuulwNEblW0ISmq/ExrSAd59MJA=
X-Received: by 2002:a17:906:7314:b0:c55:7292:d6e5 with SMTP id
 a640c23a62f3a-c55966f8529mr71723566b.46.1796776336596; Tue, 08 Dec 2026
 16:32:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-7-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:32:05 +0100
X-Gm-Features: Aa3M54r_lNN9yOaHw6MMD577MXQSYlN0k_iwYlF1diB4fdXG5jwcqzpaF6n3RCE
Message-ID: <CAOJNxRLwQk5W9FxovKaKkjUu-c_VVt4UikUfbzy1tGB60QKD=Q@mail.gmail.com>
Subject: Re: [PATCH 7/8] libceph: revoke a request's reply before unlinking it
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> For a sparse read the connection's
> worker looks the request up at each op of the reply
> (prep_next_sparse_read()); it doesn't find it, fails the connection with
> -EBADR, and the session is reset with every request on it sent again.

Reproduced.  With slow replies on ms_mode=legacy, base + patches 3, 4, 5
and 6 (only this one missing) logged 174 (1-byte writes) and 202
(64-byte writes) "socket error on read" faults with no errno per 2
minute run.  They aren't the injected resets, which log -ECONNRESET or
-EPIPE, and there were no garbage tags, so they aren't patch 4's either;
each one reset the session.  With the whole series: 0 and 0.

I also checked the lock order this adds (osdc->lock -> osd->lock ->
con->mutex): get_reply() already takes them in that order, and lockdep
stayed quiet in all the runs.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
