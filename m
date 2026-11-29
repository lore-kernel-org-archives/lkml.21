Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924036;
	b=jRG4+NBbdnC6kukGW04foIHcrwhCpZiwXKGSwgMhctll+pWQdfCQoZdH2KgoI9DhM2Ja
	 7XRMD2WlncW9hFKq9V0+F+hhGi/ID/Cqb4b8rwIenGYo4zHCNBQdq2QpnGSlocVirj4q+
	 HC/mQpPRMFMwY/9l/8pGl2S1mDoIUDxbxtbG0qamNF+4s5tobLIv8T4sGYSey3088+a4t
	 h3leydXnjA60cQcqa84exUMZeuwYqdmyNWT+O7QMTo3sTnmQwAJ2zBUWNRYyidr2vaVuC
	 UwpJ8mQ1BNK+5DKB9A9Set5mk179tuklKC/R1C1pE+1+cq2Mg5J4DQrGrjnR0PDpCDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
	b=hHsbeRwYh4gCXx5l3OPF/a6lhVHjEQeKwIoF1wEm2+XZEa5aRg//CoKhkHe9idbziehT
	 Z/TcziRV6IL0LSTjf19GkdTJZG+SxKmM/98CKWclE2nc25+DdpMMUbvoLfc3zC11sKXiz
	 8zMFsPlL72nt/ulzrPN5nggW5DzdRvGGWOraDkrnAH12SKdyfKiCRaG+a0apEUXur9fiT
	 LjtmHzIHp0q9HH8DpTKHJnj4mPTupRut44ij8oNRWPU1E9LzqvZchA8l+MiDrh0w7Ghxc
	 nYRVNpMP/pu/A16Zxpfj6oKIiJ4Z2GXDsy2DtlziICOj2koTXVMqW2icpq3h+e0f8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D274E60A3825
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D274E60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-380c28f9e35so10233877eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1795924035; x=1796528835; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=Y985qc9QTsi8XQicxRoAvwDdcVKtLkvwPYn4bwnvAMrsQmGdzWP9mJPn8gaVedqOSs
         PquTBFP5XiZcx86C27/EeOvy7yW8PQ52IKi63EHQoXbeuzok26hmkuNrk5sUsNzIVgff
         65y0jkYqvBh6TO5KY7Tv2ANCvYUmMs2+rELYGBH/klsN6yv5nY4318CTs+1k0SZCfWVX
         VXd61LhxgVB8GgzLdfdkIj8JqcovwHW2YFrEhdjy4Bx+IYyp8I3mvSLULsxlyHbHxfqU
         4Nq3egg4glmJZMkQ3KZpTsUYOQVuKgGF5f/jXLTHJh97C4S285npHVPeRqyET/1wpHZu
         z4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924035; x=1796528835;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=VYFM21gorI1BCXXQLG+abx5o6uN4j5Gq+N3VMiXKWyW5ZfzojfWFWyEOMhKp85QVK8
         JWf3aZC40C8pu4smV58fodSj9Y7zaXb5IT8VoG88KQ6KgkoGEwJI+Nc47cUKIlFEKLFL
         4dcLXuzHWsWYmC8gBlI4plbt9k2EKsCm5gXlS677vZW/QSODswtErs+288U6zYdqAXnQ
         trYvVWfdy82MhQmCqYc2+JsBLmqS5DhRyC1OI+pj8HmyDcuIddciw5c+NOmdHgPhUWau
         Q98l+3JgOy2uBYguRpg5LMpPsLgWx+JC5hTSiJijNiVgfvCE/5cBtuIFzPH0ytyvPl0y
         LLNw==
X-Forwarded-Encrypted: i=1; AL+hErG2jXdI31A5B+8bt4z3UnEwEdaTaSsM3TUeu0vpThDm/fYOrTVZ0kWPEYQJaRlOkiyoPJVylNoZf+aHKPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nzt1cjBPk4wSL/jRybI78Y8sQ4TRXhsUgoVRRArylFNiGOWw4
	rBT0QTivBWTRe9smTnnaA+EktxWKJ8SEgbRZOqvkE6TRVlfy1+F6flGvM2bdNO8drQ==
X-Gm-Gg: AZFdTZcx9nppaDrTTmA3Ozuc8JVTSV+3XGOmFV7lmDBvRH/uiaoM2L5Z3MGugUsXeE4
	P0RUij11OqFp72ZlFcqG0Qg6kfjcw/aRHZO3oTrquC9f5yv1U7skmUMBVPAhqwKD7QrVN1rUAYY
	2sEPF1C4+wvCr7EhSIo8PeWvfMV3UDNrOrOpcEh1nD9Y77ms5ZsVBXPq84wAf7tXOjlhSJOMUZe
	vW8ABj1DmHZLoac5yb2EzG3U56+MvQ2MTfpyN2MTYdydWHs1InOjH1Q8akjJEchLL/Ft4m2M6m2
	+2ECHGoZBYj7USlE11RxeM7rO1JxW4Mqk4VhPTBySSfKGk24vhOUyZY/ukBgE5Biszg0Ih2OtgT
	iAkFGSKdsvVtXvw1cgwlipO3xSQZnlDS2ysa4gwZmgF95RfO7ayU8Z9Uz0GAi5nFMM69BWKohcg
	tJoT8dBBF/GSslerYVAMCIvqwAA0NJe7WBZhCFJEtEhrh/tR8mM3DqP6fJUq9ExrVEM1zSldJeB
	u/+Is0PeJLa7YAthyOkGWAQd1xXCZb7YtcCRWHoUrSyrNHHstZG9bJosIXdogAgp7uzQpqTh8MZ
	OZefmSyo89M7J6Z2/wTlsxwAEKu1pqpHRId/3n4/QNsrwpQ=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr10680511eec.2.1795924034991;
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm91276018eec.6.2026.11.28.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Sat, 28 Nov 2026 19:47:02 -0800
Message-Id: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>
In-Reply-To: <20261127183351.952174-1-shaopei_1012@163.com>
To: Shaopei Zhu <shaopei_1012@163.com>
X-Mailer: iPhone Mail (24A446)



> On Nov 27, 2026, at 10:35=E2=80=AFAM, Shaopei Zhu <shaopei_1012@163.com> w=
rote:
>=20

>=20
> exFAT has a single size and valid_size per file, so clusters can only
> be appended at a cluster boundary of a fully initialized file.  The
> destination is therefore first zero-filled up to the end of its last
> cluster with exfat_extend_valid_size(), leaving a zero-filled gap
> between the original and the appended data when its size is not
> cluster aligned.  This keeps stale on-disk data out of the file and is
> documented in the uapi header. =20

This is weird behavior from an otherwise fairly reasonable API. How about re=
jecting a request that would require inserting zeros into the middle of the r=
esulting file instead of automatically inserting zeros?

=E2=80=94Andy=
