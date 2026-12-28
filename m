Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464645;
	b=4GCozc0Ns8rbrFhA/49x/IDQLQC4L1jaXsf0q99vyXm1NSegYI4PDhebo+rFN78qCIa4
	 6CsLSpeT4F4KdsEo+WtHfSj0QyKK4SXHEX3wY+dKeLxHtcBF2Ql2paOjE9BXLhDBFrNWh
	 gdASUl26VpJi0carScMwwr41uGuEFnom/cAoIxfhVhdBe7LE5j5fZ3kIDgOTa52EHUVxj
	 K/1Vt0LJDndprI7Myrb6HjXda99JK5aLJ4j2QsGy++LgTQIYRp5mOJ/wq+gQg37VNX1pK
	 agAAZ+DvF6lVUdrGYxg4Bz/y8je8rr1nLVQhaUPpzaWXwoVmugkLwOabTAWnQpNtimA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
	b=YLtBfBu6+Em3Xs6/KU9vbRMWS56bqWhw3HsXj+1GOTYjldvroqfDg8qUU2YObYYg9UO/
	 sxaBo60vSRVvrUpryncnXQWoOHHtO+v9gh4hzpvZsGnYCBts84aBY1+hD8Omte/KY+P//
	 W19s4+5P35DgUyJWTgV6CRYPgyTzp/34WHemFBs87wuj1HXoRxnadXLJy5B7mcFmI1un/
	 hK9bjMT3XC9QovIMVd6xwZtsK850ujI1iU0pU9yPDtqThEBhnxnnAxj/RZjXGtO/0oheA
	 K82Ky2BEFahju1YeRLxYtx9mmMHnWkOz+e9FgREU7e160kzl3ZUF+o7+BsAzQhKfKIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=crm0nTYK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4BC606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4BC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=crm0nTYK
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6825419e42fso1087424d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:30:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464644; cv=none;
        d=google.com; s=arc-20260327;
        b=K+cFfwwR35oFK9v0jrxH5fOvawyIgamRu16lrKQrQKcp1KxM63HSwWkP0bYXj1nOg2
         Qq8h9fLtvqKSiLyquIEa1zOz93Bfs/1FnGIpCHsKboRDah6MsvMyn2yf10MzUmLeD34k
         mPe9itVh8QCUfXqAvmjJn/3gTbAdMviupQbJqGz/ATf0260Ad0YoWiSLi4ux6tVmEC0D
         AlEeY6g4jXYRpuchG7xW0e/8Egp1MO90cyhoBFx06nnZEkHcAqoVPjLXWNF43VGnhsod
         G/91ZUW9cyF0PBHGre0W0vmLfbswGx/mycXhB6zDn9LEUzx6UqVnS+f5QsHlQKQCq3oc
         HxLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        fh=cFduwjcYOermhOGND6Tn35/oLx8uEEgSdMtlIUWOo0A=;
        b=Y58uACyKQhTJFMneVKy5YrZcOl+M1wrcvh0VwG5S02KeMy4vbXo7AahTfGZ41F8FA0
         dbhinhFhA+QMJG7tWxBpXX7kHNmZh/1vORkO8dxgdvFcurhhYpZZycw5C80RjRgTotQA
         4/FJz6OpyPjkcOnNgC4ooZk0VTeoFF7aFAwyCFRfuTDzdWMXlBt8YtNu0ALuTDiNael5
         BfHHGk5H4Xbmv+rPB9MiWb8K2zWLaNC4RsSKryIthMi0kTbX81q5bTbuO8nkNuiLrLjq
         +rO4fBMV93nThKiuvgC8U9gEmLG1UrBpLz+cXR34m3Ph8I0UUuU+KaJc4fzK6crz3tNk
         aEAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798464644; x=1799069444; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        b=crm0nTYK5vXofaAqYRE1XYF3vXkOzKycGPotj+OCL2t/ewfq4aeIoOag0cGCa7W3bi
         WVMahh9k7ebhgvMdZykY/TvpeAd21Ak6TxEtCJWjcLgoleNOGkEzgr1tRT6h2IynWyz2
         9d52GRNKdbnOBLjki7wA5q9IxQ1Mw0Magu8/uJnjUGp/sMP/jZnMVuqrmoplUCMCAULd
         rb0vE5D1BnApYJrpBqbAh04x9/YczXbBFlJwTdisB7zJWj7aCbXaXqThmgVzfHdQUy1u
         SjQsH7xqMifjg59uMswV76mknnhYo5cZOEyc/EPqfJi4+SySGtDUFzfSy0nrh1bpb9Z2
         EaRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464644; x=1799069444;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vMwzeYaZnSxOXejc9nqSdf0wR0IdMriIFz/6xHqx8fQ=;
        b=U8pEQrrUaCHe/Y2mYqt2iwMp135X5X01iV6rJEj9YixGQR/MihvX+DUJR84aVzaFQF
         OKc0QqBKN1iejxD4CLAkpDKvI674YlY9EbAkgtSBHPKeMXQ9EMbWsOhhxmwMc4w2aKBe
         662te7txIpL1bR9oBySU8nvr4WNOPCJ/LhoeO6GWmDZC5Se+sElMgcQ3rf6jrUxV8m+4
         UwsRRagve+tl3agLOKbbGEiCSBoj80+mlGZ+PC5xE/q2xB7YhJNRPxQ38URy6ImQYMkP
         ye7RE7q3XKoDF6ogj9BMRihW5KfD3YxRMXtOC8s+B5tcwc+t9Cz+QZfQJ0Fzc3uGgfjk
         dUwA==
X-Forwarded-Encrypted: i=1; AL+hErHueXNoYDHmAxa6UI/cP34YMH3pxIvzxjyx/+eoUEQZAMIPU+mXUHJsJdKV9yMpOIUcULn5h4so04GPh0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHao7LvtwEpcgEF0PgUJdbkqInj6AgcGH+HpfCOspCmexAHuHsR
	fNnj77mFvw/V5SKTiZb7hteY5IfcKwVY3Uk/WLUbuEyMGYjr0bXUKCj+s5C+xe8s1HTfpBRLztY
	pmwPKKF8dmYQG3zMo1ztl0MHb77kUaW/veJbjwvcK
X-Gm-Gg: AZFdTZc8Lm4c0dUWvzHwauvPO2s1DcvQbSXvACpBDrAwxm72Wi+F7pHJjJb01VunKyI
	/SK2EE5LNeTBQiMap92PoZVSXPRul8WsvCodM6XroFwP0r4Mgt9RnxcHC1OTGRIkdV608B2QH0r
	FtWX2mfWKcW7h8FDmxTU5gkUVUVukwgcj4n6TbXqL2ENQPCa8hmV4ZY+ntSYHFU/vEf96i3OphE
	AhbSuu+n/JGyAREwgD47w53mHTNKZWH0r1EZS1IzheR39EyXQPjaIcjBPnK4ha9Cblwsgl6f+nS
	43u7e6OTeLvYHcgYcQDcR+Lb7kKr+v/NXjQW7sxUerEe/uYZ0muBOj1miNLyPwATkY2UN6+Ltng
	TVXAkajBjnfAI84HJaYmMsdgLI6suMi1Gc3UvlYwz09HgkmJbIMSax+ZdlwPxD75G4ZuQmqD+dh
	KfU0TVRgat1Kz9Wr55ACJJ4qOSfY/3Zc3c6MckHvScVhentYLYXIvw2Qe6msicYnJaQVit7ZUvn
	/hnEKO3BLv2rWp4yMiZeNP5jdoF1+NlxV7NVfRAp7MFsI7hBqlmCKLdgLgQ3Mo+c7sQ3k6p0ktc
	wDvJRG+92dbCf/AXcuh8LWJp4mWCgfEiNQbABvlFP3X9B0fADHW0/g1VmOT52tRSO5ZrUzkiKCm
	UQv5b8dBfZT2zApLhgrg5zJMwRtc22xxB+yGS4DskM2jpVczlt3Zd
X-Received: by 2002:a05:690e:1381:b0:682:170d:6553 with SMTP id
 956f58d0204a3-682170d7079mr6310432d50.26.1798464643868; Mon, 28 Dec 2026
 05:30:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222225302.1830374-1-julius@bairaktaris.de> <e226d04e3810277ebcc9b7977099586d4a0bb678.camel@sipsolutions.net>
In-Reply-To: <e226d04e3810277ebcc9b7977099586d4a0bb678.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 14:30:07 +0100
X-Gm-Features: Aa3M54qLDsIzCO9J43ikkaP2-g-U_U1zoP0r0dojc3NQr6asioBj2ooXfnXK2GM
Message-ID: <CAC1t37+w4FLHPOKM4UGXgt1Pd_3tSf2Hg8WvcqBJ1zSSQofXxw@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: mac80211: fix debugfs use-after-free
 after interface removal
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>, Gregory Greenman <gregory.greenman@intel.com>, 
	Miri Korenblit <miriam.rachel.korenblit@intel.com>, Ben Greear <greearb@candelatech.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

True, will resend fixed.
