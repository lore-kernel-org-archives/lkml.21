Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937560;
	b=31lhYNLziXGtXnjMq9885GYdCKX51d4qa49Rn/xo6rRZIKTh2sX7jgrrHhyXJIGCrkaY
	 hLjC2uk71WD7agvtDZhK9px/tByfQHnu6Xg5o1nF3I8iAduGTPWdWA2Lx8woWMQP+AJrq
	 jswUwznoqq11EYURhVPKbGWKcsJTqc8aqwcM563dr4Umk+wR1E1xqoSHOcTY0+KiS9KBy
	 WW0whwIPjbFrNcmqu0kKFqIPRIhAJY2ARS3kDKPlqGhoNjnws2MpdbMVfcaHs0NSn1maD
	 wZnkqNBWKmktNhVvKm/ZOuq+a4v7rCuDfAyG0cVJSQLbYc3p7pUX+GkaQGokdcbscoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
	b=Bxvx3WRqjPY6dDAI4l3Wghzntcgg5e30SvNroOXu6Dk1QkPNTAVqotoU2A7m7pO+Tac2
	 IxZAZcpjLee2K67BHhgb2AsgxYXf0Q4ncLrRReLvWK6tYnrCEHOmxSA0yOuvvD5ExEuB5
	 4zETM0FKt8Dla3hQEFTxgU8Iq8PWx4MAKulHlKfdSky16XQqIMpzCeDpzXq2rWMyYV7Bj
	 DlOuNf1IS6rWCcV1DEcTXIZbpY1uX2WcfJkqSEk+ZOKfnX0XaYKZUdpsK1KKfG15nGRNc
	 zZDRt9MvkmrzYn++Xyidfp6psoeqwUPN5PkX0H3IFwuR/4e/qz0lN1pMX2mw6zjpFYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="T2B9yS/p";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538D1606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=T2B9yS/p
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so387979f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797937558; x=1798542358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
        b=T2B9yS/pPoHd0ly2YckSbPSssGBzOqmRH76M4C5JbApLXRLB77X1f9VxIveoPEsuMQ
         fxbbI5zjmkmM0jdmAHcMVWJNJE2DqM9G/ZY777RHcH18DE0KSvNBeeY3BGF+hR/bWRoW
         A2875s9eW+JmIHD7lOMwNOkXJElUwIWqRsP3KNcPVWxX3jya+MHBbsiis36WwAK0nYPK
         CQ2eQWDP1nSYE6soUa6KO3O5sbLYAqTb50oxkG59/KxuXwPeZSWnUFgQGqXdsc1lYkTr
         gDGGT/319yUqr+fv8zb9ypGjaS043BSzJI86Q7yoO7EeUushgVERksAriMNASly5oOd8
         3n8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937558; x=1798542358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5d1oC+aZqEkHhoyPOPYsraezXufpKwlPTMrNeJyTyyE=;
        b=SHFUO5ijqoRBqPyjpijPyKj+iBjB9Mu9oAo0/EuFfYYi6G6bEgfuxiNFpLg+ZOsbJ3
         lcgCaSUL+PMpVTgY0TyL2ajqfxs0TUE+SjLOwqd7N8Oz+e+dLyeAw3JRMRAymNh7Bed5
         g3PbK4QZnDitkg57ETzPORTQe6LICTQ+Z18mfEJw+NALpJEFHe86JJWnbs0c6Vu9O5W/
         ABn9qYa0Eb1eBFNQdhTArqsGRQbvvRiGC+J5+5JNlHUlYzQ3aQYR9OViAPydPMg8CUil
         qTWl+SC+UFWvjJ8gO+0G+8heVzS7jDDq0pDTLT7kOy6fLBAU+Jz0zYmj5/A8Mp/vbumx
         IkWw==
X-Forwarded-Encrypted: i=1; AL+hErFvIafR8Qtan0WondW2oO9rPSxs2QGR5iwPdtUBaAM2LgtA56lHa2QhQxUUKlV6+RNpev4gIVs6uwkz+TQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQxwMqBnY/K16dAXYR5o3nLlUMR9DYlXgconNnge1VTEfAChBN
	JNerDrqR/sssHT4Cfx6zMgkJS6EQvnS/Myl/7YGfe1R495APPie5jET5UEJ6CaTnXk0=
X-Gm-Gg: AZFdTZekbua4z2NcOnW389IF9crdVqX70XiBaknvIqBfaz41akDpJ4kus4t26XnWuDi
	0JaWOtewHX/IfuOkwyREjKz0L1VX17Ngqp+R/Bb0JIHSnXQNJanp3SlUmTQq2bzXFgal1oQpoZl
	1yjCd1ggFsRByUgs94/+apRAQ5RiB/FeEYrga8EYxxK1yUK/fx3sj7VoQbOl2jzEg2uBEphFLGj
	3CnRpxgfzF/1lHVeGZ78/nXJcq8s4q6IkjvphfuRJbKWF0qmt1yzg/5/+hYsYGaAvAaRBOsmPgk
	LP+DJkpgGC+V82wrmrWGYmN1iGeLFfnF8euHjZqFJMvJ3NP/9zjcMatxUBfBH+BzOaomjOwx5Aj
	Cv9Vkf+KtmLHvGf3ssrD00kejYQovXenK+vAxMKFkeQNxMF93h1d8N7oZHRiKlcPVb9uyA09rQu
	S9pEMBcml6DA/qCdkVy4eKb/xJm35A4p3RX+ct/mPf2UyK6PBzRsqhqFUktjj2pIZ82EX3JG0mz
	9KoELrB7gxKarwnbTbSvExe+kQd3775GOJN4XyyahA/TpN9qBHliQ1GcAlaaL99P86nLDlwTGIZ
	5gjFGK9rh+iXKo7lQyNn1XXvatmmQCNpg7ALekKVgjcGmHxXGReOzlBkxOeC6Y/bWnzznPle9CV
	uKPjImM22hFHkH5g8YRUBf7sahhqyNrx49KjsyHkYwHmB9avOOUMu1iMTsmHpTwxlFBSFsMzp/4
	jvWkjx1dx+
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id 5b1f17b1804b1-4bdd10fffd6mr30831575e9.31.1797937557661;
        Tue, 22 Dec 2026 03:05:57 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm66224735ad.60.2026.12.22.03.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:05:56 -0800 (PST)
Message-ID: <ba4dfbd1-16db-477a-8ed9-68b7029cd169@clyso.com>
Date: Tue, 22 Dec 2026 12:05:50 +0100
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
Subject: Re: [PATCH v6 00/64] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v6 on top of ceph-client testing (52117d176e39) with KASAN
and lockdep enabled, on vstart clusters with 3 active MDS ranks and 2
or 3 standbys.  Test-only hooks injected delays, allocation failures and
corrupt MDS input, and counters on the changed statements showed that
the tests reach all 64 patches, including their error paths.

Both problems I reported for v5 are fixed: a delegated number that is
in use gives a message instead of a WARNING, and an unsafe reply that
races with the teardown no longer leaves its request behind.

Two patches need a change; details are in the replies to them:

- 30/64: if the target session of an EXPORT is evicted while the EXPORT
   is handled, the dirty caps move to a session whose MDS doesn't know
   the cap, and syncfs() hangs.
- 35/64: an EXPORT without a usable target now discards dirty data that
   the base kernel keeps and writes back later, e.g. when the client's
   MDS map lags behind an increase of max_mds.

For these patches, the tests fail or misbehave on the base kernel and
pass with v6, or the patch only prepares for others.

Thanks
- Xiubo
