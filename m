Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704906;
	b=H1QZG9L5o1igo9tb8RBSgLSkqvxOXb7mCfCFfnStWuZR//0U5mkSv0cFU7t82ETtBK59
	 nY6E5bX1qlMu9FMMUpaww9KJ/zRlek6l0kKrkMcWcZzLVeYrmzylkw4VB3CcUWXPO0TZj
	 PDSkYrqMs6xVPkWosKT+StfZ/L6Gor89ZVLa/uuV6azh8TRcxcyxoPTWR7JfdwMvu7YH7
	 cC8l7sqrZTqK1eR3FFnBUscLvc+KZIOKvnJv3pIkCCjmmp07RP6jYL5vDNbaPYEkSSzwN
	 ub1otuQJQgCOXKaZiBZarvSikkEj/NnA1GILo6d1kB4Qv6pSBQdFMhymzS2iR/1Kn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
	b=uT8IO4iqVjR1fAmqmhhoRSRXBrYTXaDWRKVbKiZOSojeag8tUStm8UWesMe3I9evMJ3N
	 HAm9QL40OB0NlhuEiuB9jWdZ4RvVccI1XYrd97TxaLhWaz6A91SdDdrDUB8FsbPs13RSz
	 9lWK0jXVTV1HFnuWRaihgW261NTGDXwnC3osP+VsCwnPI5wcWaOUGPZdS9geZpdIHwuHF
	 9S5+2678/fDTwLEzPXx0AA9+SmPc0hJZVl9XKRt8Tg2BAdQQ/1ECb/HsJ/1cu/osfYvg2
	 AtXcvywyFJpXRYiCuthgaBdIGlL7qS5scGhbucnsJAeijfMqEgpK6WNrC1XbetxBlag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7F4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67921b515a7so3912722d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704905; x=1797309705; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=ONCd639d15fF2CHfBnUxzfwBzhlSJtRp07ImuGO4jGvRRWzHrh+12phvLTluAkYqJ7
         U/wPh+zCJnSSSur/ysCXThoSUpuONrtxNFSQNyWek1AQoDo7XHdtdKlFFcYl3jUTebKz
         Q7K0oI3kqaIby3qAHNarfzzocMzkCKDXK3Bk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704905; x=1797309705;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=wQ7EfiCxqRDUwrFxJ5wk13ZoxnBO39SFwXrT721AnP+o+/NTZMdHgzyjHchK4szXGJ
         SPINDEj3wEBGvisEBYJtnWRj6JpxZeb7ULRtYsW2EmRk8n3ZtCXeJOCLLOd1tHd82UFA
         uTLWI+szccWqXOY8uvHGQQypheGZOg9KT/p+uERhMPwtX7XNHImthUxd/5MqlHssZSuw
         8AwS/6c7vpUBp+2F/JBTY50AgG71lkddbfMfLhPxO+ic58uGLl+EReKtgFKgYYlTbRyF
         Ck+c7AMYB2Zho8iV5NeFSSs1cTwCbb+z7FqQCJbO4u8yGmEDCLsWh6eOTtBNlI9Re2V3
         g3LQ==
X-Forwarded-Encrypted: i=1; AL+hErG6w+gkPgofG4wEa3Bmb838p8ObifJqAFvZIJ+ZMTRwMQjFlFJin6mZVBi1zMMltiY80usOHLcRwn5BdHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb013MbsefcWPjwuIvaKH1D4s3zMzhfNODVWxSNd4frPopNKF8
	bav7QtmVuVVtmL4C5rLzC4ODGtNU/MBcOYHHepMf7tbToMil+/wQ5eY/7iUnvolwl8M=
X-Gm-Gg: AZFdTZfZ3esdmSIDzgGqnrjCw1oIVT4+ATTOej02GXi5dij2L3kx2m/t7LGgZ7ceUgB
	CbxTTDaKvh+VqSDdYFI8Z7tpuLy81k+VI/nnz5bybr73/5nsa5Urq50ZcKHC8HpPE+csYXaWXuz
	LsPFZ8+BGBxVFsHNGoJvTz8heZ8IEgeAzpTabynX2Uxj2hQcwbGcxYlmeRucB4mvJfzdfrq6xLv
	1rjMiokGwGMb4KCum86VY2e7/7Luyq69ytabsxqZ/aeBLMjVBMaxrG9puDjjudmzJbv/7SdccKL
	cF4CE7H8NHB5T0LAA2FXnYn8mfmZQV8matKE9klQshNTZ58QZBHHsETx7wpgOw3yp59huRGcrJI
	MBVatKaxVXbx7+/Dvu4SUH7tpsz+sOIZBMdiMzjKQDK+jdrhI0kk0BgvucjnExiiI/ittvi2B8x
	v8z22HwCkoaHZHr/Abn7pWVr87LJCDdfU+53SW0QbDoTL23Iy0x0utpzk8+aLWj/Y2fSpShKFYl
	EIv44ej1iRU8zHsZBj9anQ6RQvpdLJp45e2RFtivMH4miNuHxmEqnlSAbxJFc4AD5/9L4ujiQ8j
	lKO6lWLNDV4npdkscfmrve0ymIvnzBP/HnNGzCi1UX0kSN9vD+JTSY9/IYlYpai/1mq2yc3cz/p
	DM4tNkATtH1VMp4ErEC43LKgkM5KreaGBfsSnJJL8LzORF27t4rYeruG/nGyqsxrdg3Fy6Wreyb
	hWWlJv/WUIzIWDlZOfLP5XBO5J6BZLqMTvsXozDZnn3elP244iiqGOVlcWS/2Rc1X54i0A9nX2r
	VtfPWlM+T2x1SnUwjK5lcE=
X-Received: by 2002:a05:690e:4790:10b0:67d:af72:dc1a with SMTP id 956f58d0204a3-67f72441a42mr3290915d50.80.1796704904621;
        Mon, 07 Dec 2026 20:41:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm5777413d50.10.2026.12.07.20.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:43 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:40 -0800
Message-ID: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] docs: coding-assistants: Tell assistants to search the
	lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change. If
you don't like this for some reason, let me know and I can drop this patch.

Patch 2 is the real patch to tell the assistant to check for prior art.

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 27 ++++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

