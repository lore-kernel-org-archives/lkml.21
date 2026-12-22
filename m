Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962094;
	b=ZVJPXJKbBwORYVLfqoF4J+7Y4s2XiPS006gBIhP+uS/A9vIQ1AYHE0eOkmUiGOehQogw
	 isfQ7k+HBw0zhn2OXME0h3PB/5+gcee7TTA9KH8aN8NHVzWELlifbHyOsiJjQFuIzVJ9E
	 Lz6QSZch9hPlTvBxrc+3Ky0RHCsocniGY0eqEJhoWnRxlZDfjZo+K3XLLVrtTpLMo7NYk
	 b/jlegfIn0qUKdk9abgNXvfco6bCrz4NdMRQm4MV7Fxx7WGZqOOKeQ1DbLZmMlVlGhBUu
	 68uVCzM0igQ230ZIf1MGa60zZfbSTue9QVQrCqlL0cfNs8bMfDRB/Te136r7qe2PYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
	b=gpy7l/nyoqzQhkSyFYSrVIpk6VBhZueUQ+ecjP1Jmtu8pm6aB387Hg0vRXX+9gGn+plp
	 NeTZl0wEbqOMbhXGIy/CDMebCVoqfqAhFMOcW91akgFO7k1NZLhRObbqF1EfuzGyHJNuz
	 zU9K4dfzrSp5+LABhT0EqxZ//b4vFqyVJCf5pmBs5qgvBM2V9oQyC4O9ttQyf6CFnNx2u
	 x7g0xqqI7db+C6TvfLXV6Gpgka8h4WsCbk+dfv078BNy01CGK0/oUgxtsTv/BQ/0+jeUc
	 KWFE2LA7ap7xhBQ1IPQQ9Zi+sb9IQQ/Vc4KlEchC4nuYu/0Kl6DZfz5njBu2+nHUjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="IU/U5gJw";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6786C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6786C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IU/U5gJw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2392827eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962092; x=1798566892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=IU/U5gJwWKnH4jJhqbjT3td3zPTqBCDBGfcgMcQNnm+4x9pL24E6sjIKXsDK9BUO85
         Jazd3kh5NG1DbZzz1Lcv5JLEH+JhOIPcERadjH9om6SZKDW+WEg6PRdc4osWHDl0lM/p
         nCGqBL3gZrk929KxKBwQpebVaK7N2/Tu4we7zUJWjO8kLEargKCbWZdiEdwHCvsqTbpF
         NjG52S1ymsQ5UD3RXw4xZYO4XjMbrNUGSqpKX+wmAnndyhn89DVKp71ooatDHQ21q4Dd
         WaDihB2A21cn8O6LGA3Hr1DU5/YNQXrRI9F0JHB2K3lPfgQIw4pnXlDhRtCbAlB6TGuh
         +Rvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962092; x=1798566892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=Ds6d+ieqjoOwE8jJW4pV7nmNActDyyxzXKeMvLGC9S6uavKrA2r1OuhSRt3oJLvREX
         Sz1A7JWXNBBqBapDS53vlztNfVAJXcdBmLBEkE1e7Jnijniag8nC/uM9ezdaTj5CojVm
         /ds+OAVeqrZCayzMnwr5ZEIdNogFUM0bA1OBv0Jq7vHnppvt7b79eEWkCD1Yv4Dh+No+
         EGgjdSGSr3iATB6vW1U9DIlyNeL+Wjfg2U2n8t7y21vysVrmulDeKEsXQNmfWQvk4U9g
         kcJURIr9WjF93cEX1CkAO0cEYZMT0KJjdfQgaqdPqz0euFlUwYIWWp5RuBgOE4D9lTbC
         eHRQ==
X-Forwarded-Encrypted: i=1; AL+hErHVY/5J85ROoKiLKgA6/Z9k23VR+g5SNlI45T0W9EzZFQ1GhQZfF3AJjf2/RDfR/eLyGFETpBFPkOnp2c4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvIF4XlDs5oMnR8GZOAiR9dQqDjBpKVebkElwq3WrZNpzK2eLM
	yYZwrBTzo4mpcavqHGdzfm0akGypAuMPvRBJf7V3UJwVA5R+tJDfcy22ZyXcYsMA0sQQc8c22BK
	IC9lI6bQ=
X-Gm-Gg: AZFdTZe0YQSpHXyNYk1KJBE3+pIkYPXsivXWmA/d2TU74q0ygiBViwDNZ+dAnpYyRTL
	Ud3qd+WWTm7DJnqkDkicYGlSGvZlzXHB9t4KGSwF4+DGWxHteE7pwPjaZcTpygh0M0e2H2esEJ8
	wpHyjQwXyaGdrQexkVzXEJebRTba9nKnxzPY5A4z5MVi7VSKBzwcEGgX8A6Dcaiz9w4tzpDTYLB
	62OID/gQm8cWLRmjrzJIOa3EJIx5sifIs1qvZqYj1q8MowRKMYTDQqro8339Ohnke7+5qJntGtV
	gGMOrGFElRq8onOJJLwlx/hiM/DKhEoM8VZcOMe0MgvWaON/b1Bt/amPYq4GZruO29bEfr26nZc
	zGhUc2EI2ynUoiNyccybjM270nxMhBJYFsMIN8DQWpBOI5JNjaCTUEefvD4pd1qYXsDb54vvSIx
	xNJvcXvpM/snPTAMk4W0MCzN0PFPE+cWuj+n3DBK1u5SKVjqM9eLVDcpLEX6FZuDXwNkvOL8yVp
	DwSuNahN47b3xoCa6Hcb2E2FtqirKEpJdcQooe4vtmwyssrKQmADsPZS8nbq9X3QYlOy4GLf4ja
	OMGGWWvHpiav33kHFnXGtD7TnJsCQZa9nki2SMuLA1i9OIXXptSjX9+fgSa3FULrj4aYyBh56cM
	DNoXaUtTT/fmkW9sKnNsplSSdy0bYt8B/q96i/GN1SP6jnuAbic42L7jt0R1rCj9S7LKJaq/Q/r
	FnVAZCFEty
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr3695924eec.21.1797962092436;
        Tue, 22 Dec 2026 09:54:52 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm28867657eec.4.2026.12.22.09.54.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:54:51 -0800 (PST)
Message-ID: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Date: Tue, 22 Dec 2026 10:54:50 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Stop spamming with back-to-back revisions, nobody needs to have
multiple versions of this patchset in the same day. Give review
some time, have at least a few days in between.

-- 
Jens Axboe

