Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005832;
	b=o4WSpOvyKf/Cr8cIiNYm9gZWAHy00Eebz7PU+Imzst8hXM/FW0BU/oTx/sz1qsBk0Yfv
	 +9rlH33GpQzKPkGIPboQFMyCA9itLvlk5+R3msdPiPz26oQmZAxGOFV72dMJiRbKBbRZT
	 6eXa/oFerXgIjKL89L8uaX+5SDTfBdhjU+RIcKnA0XgitHfajfQLOl3VvehC9KRY2yl8D
	 5PLYT8BQq4za92Jg2P2X+7F15mGL23r12rRgRqMRR+qthPhLKhDDo+n9fk2nXxZOcal+S
	 xzXHYsWMVMM6qpghk7qGtwYC4Hy+O+XXFuPMHsQGGETTMRC+0H9fqxWhF+6Fh0eQ6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005832;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=;
	b=Nz07mnkQlwTXjYAfYM8AJJaGmfs6L/nmBbtkMjMlNm+Rs2v9xe3a2IcNJEe2SW0rNpPh
	 0ac4QO7Ou8YRIRrGpVNsrKSF9SbeRGcVeZ9M5tEz6b8PZYXW/D+OxkqF4qYifJy7LG6CB
	 u/QsfPhb4mWZ0ajWD4a9rvbp0yPIK3xWYGvfucFV6zPrtlPYnPSNhgwX48X27zMocNm5y
	 8HY7uEkdWU+lJf3i+6fU5rnYj5hJja0am9XN4buSzVGn4bM5uTlSQXs8gRKhaPxIpGFit
	 uTtguYVYeKP9UcMNCoZGVeRjg9nXe52nvPlb8B3jXb0HQ+5OUJJhErPVFdksBZSqY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nBKJDwIT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hh0VGJlX;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256B0606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nBKJDwIT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hh0VGJlX
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 55325EC03E9
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:17:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:17:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797005825; x=
	1797092225; bh=s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=; b=n
	BKJDwIT1PQlp6fqG1ofaRZpKPEMMCRsQAj+ng1j2pScsxD5aDCWceML2Y0YxwW+y
	tCWWOd6TT1PvxGm+wq32GDORqtEgBTL5vIze2gYUE3ypyCCKG4I8SgqZy+5SRqik
	knOAWybH8VxVwzB0Y9D0fHYNejLmsv9mlKUlOyWKt9ytuZBcb3f095+8x3MojvgC
	d86NSG3NlQvKaZzegXT3YileBa16f/UY4Dc5zVNHQkZi39vJvbMHLKMDWzsEC6rC
	tzxsav8UNzSYVvvbn3lKGT7lhmA28iyC9o22UuYQHb5a5q+IXx8dNsRG5FCoR9Kv
	Ge6PO4dm7ukirCpBB9OEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797005825; x=1797092225; bh=s
	6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=; b=hh0VGJlXaO1B6AQqE
	uXLLE8GHZv6ZRji3PubZ4u+NZIMCPwXG/i3EcWAKQO+h5VwOPd6Y/wMEkaeIFHdN
	Binth2hJhpabMVQWfMtWulT7DX7PyxgtAzBlfB6iPXUfoL1DHxvq0SZ5/I/LP4w4
	8aqJ9vGs76QH3x7Z0FTbn712PYNUz9zAC+gFqr6ueDvUuhjVitGu9HA8ZMNO8NUQ
	iqineo94jXjiamSp0sECmnc0+eAv2L1GbHMlTSQKKRwnvKRqHQs7U1HDyh3ytiHS
	t70M4ZpEoxA4yENzandXsNSQLRP0DdAQtRvsZ3TkQ5g+sricDl0onr6nPZVDJkl6
	y5oWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005825; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WOTK/6CBGXXgXny/mjdYUGTHKVW5hTnbAPxoA2xllcaKYCK
	Z1AYvcZQRI3Es4ekLaJyw/OjWXNs/Fw2EwQQqr3FhWhHVEs6P2n79eADBY3Lw+Pz
	Ymh55B8s2uI6mozUX9Sjo0lTWEYXbVMhizFvwT4dC8JejoQJvZgRIQXxW9mm3484
	OkiACVfHm5Mrk0HLq6hl2rWJU+T+XZ15eRp2q3Oy283ZQ1u7FwZtsZGM/iyC3Hqb
	wP9zkXoZkO4bwOlJHdw4Utf4KL0MvwIOzT86QttgEn4Xd+XF2NQ2YRXPVfnvB0RE
	jG/fyMDcUcDIRKGx3jnGZ4X5CTFRVO30J8KEsBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:58sqy6NnnZNtkpuK8jueCrH656K2XpxV8rRF+2mnkdk=:s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=;
X-ME-Sender: <xms:ACIca3ST5E5KrhpzH7k_djkw3oAW0XTgW_EsClddCsjUoGIw_fns_Q>
    <xme:ACIca70BMqveiMKMCEEoEh82eEtf60alUiMzk-hOsxJtmMg4oMhZDxMTr0FyHXfxW
    3noxWS8ctKwVyhYihzbtLu6k05mF8fMBZEod336--BUIl_GBdy7tIig>
X-ME-Received: <xmr:ACIca3djNK4Mx8MKqpJx4jiybzu94RXhX31lOUMSZJ0V-dlVietFA4Zb52BrF0pe>
X-ME-Proxy-Cause: dmFkZTE0ZVpgCTjbtDaqVT7LJjewFD5s4v1cQxoz41cyaKhj4bmODj5Xhn9PK21tVgv9aq
    Re1OXCEVZhABAPhtDwCOrHtAu0bsoxjpHkuJ5Dvlj+ldpJ6ElHpNunrRqv8vD/LBfKzvl+
    9ziT4WmMl2z5lcoSLdD3ttAk+o0tnHZj+jlwP8tpxB7LjeIYvqso+eGt3NP/sr6D5Kwxfp
    VsSP16PRrMSPkDPYf3ZPG1oD3hHORHxlSutQBcZB49WJKHNzGve0t6wL+5Te6D2KYg2n18
    afOo+UWMxyu9zwAdPFZjl6Uw2Mv56RLwygJ1lTWnD4VAf05wfu0Ego2C3mNsLXeu9VQPtW
    YwqFyWHGa/wbePbJvNyA28TL4IfYij3bLauj2RJZB/sLA80J0U/hg7Or5+c/ZPVGmEn/lz
    MqIJwqk5RgRGRdNHirPNpWKnIuB79RdGrNzjN/dRpxyPLX30CNkZaLdGa2NkZlqg90l1QW
    OiW3XCKxhIMI5JUp9ajMuULxOGQESnbCg397TspDkuwlFG5urQyYtsu4KHW3OTOCuxqc2J
    j1vY3yqeOJWHWZE4z5c8eKFmI+Q3zloYGCDOPArNuY9nGCI4r+oj7vhOIoax19+Dp5xahb
    y29KaT/OaMO313QlxHrLPd9QHMTNu0SxER3Raz8tmQfQtIwbtrWh4FBdJr1g
X-ME-Proxy: <xmx:ACIcazO7YfqPX5WLyQruddUcrz-uSEc_B9Xgoyx7ZUB1YD5XMIOL9A>
    <xmx:ACIca7XvkMpavOYaAKeP_2AlPTXG4a2W-DPVJo02Pj4t2x-F9tBVVQ>
    <xmx:ACIca7y-YCopfmqaaeADkbIKvOI53gpzRqfWTNFBkOurI7egi0Usww>
    <xmx:ACIcay_gWF1nqO6qWwAyywJQa73RqCXMlAfaxRmx-oPDIhUKqpFtdQ>
    <xmx:ASIca4MMHlHF-jaNkT8ibBMallxTzkon9blbNY1Yyuyd7FKxsEkixAxu>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 11:17:03 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v5] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Fri, 11 Dec 2026 10:16:57 -0600
Message-ID: <20261211161657.3582003-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
References: <20261207224833.16631-1-dennylin0707@gmail.com> <20261208171349.86769-1-icb@fastmail.org> <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:08:43AM -0800, Hungyu Lin wrote:
> Without the patch the READ fails. Without the block it returns the
> data. Should the block stay for that case?

You are right. My earlier reply missed the guest case. The block is
needed there only because a guest that asks for MAXIMUM_ALLOWED
matches the Authenticated Users ACE, which it should not. An explicit
FILE_EXECUTE open by the same guest does not match the ACE and is
refused. So I think the block can go once smb_check_perm_dacl() stops
matching guests against Authenticated Users, but not before.

Thanks,
Ian
