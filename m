Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908727;
	b=R60IHjGBRW+HWUv1GyMy5BRyYS6OpFWFQf1d2EggMPTD1LmLD11ZTaw+N5MZ1d6FUWwp
	 1vllexOABNIGwjFGksxClujrfuxPpyCIrcE2dbik6WRky5PzV2dHWzKb3xpeD6TGOeug5
	 Y6kE2FNkrCFJ+U0R+K6guOIVrxsuuKJ26mcygDcpbXmcSMaWtLZlaMvxyx0e6B7yMtzZA
	 9GJhDcB6OORRivqFhvNYj7se/sqwupzqW3Vw8CFKqwU5D4e3+FoV6GdPyj24UAC407tYT
	 NWohXKxgbUWdu3o//0CgxqwxRQH2TWOTkj1ACGAUaHh3v49ceLgnkLdHzGbb9pQ1SDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908727;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QBFv8wwCTTBNKTJ/Y3znxq/vT2PFcQV5JHK6HRr03bg=;
	b=iawCZsvj9uUzsjy8A6WgHpljns+m4veP4d/HYOKmL5GfZFwPV2H61wsBsAUomw3ou5gS
	 ktUxViySp9WnUSS4TihIrccx3vVtEKtPm0jcOaITc0YMCcnXgZJs++NEyXKR1uocjdAVY
	 uDYKmfsrseRCC0xroQcD+5y7FIylShoZG8TmtSnaV9YwtZJ5kXSEdCJXQmQJ/AaXKAzSU
	 BfZh8ofeV7HOSaZQpr43bJnbNir+9UjxCLDwJs0m6+FLXGXfau7rR9ZI+NMSrMpZgLlY0
	 HYWjacbzW+0wwjmAJRsdDeBZvI8/E6DaQjzjNykQoKp4qvFQ6LSCF++HFEnSgMkFIRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKpFziQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B6C606A333;
	Tue, 22 Dec 2026 03:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKpFziQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22D41F000D9;
	Tue, 22 Dec 2026 03:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908726;
	bh=QBFv8wwCTTBNKTJ/Y3znxq/vT2PFcQV5JHK6HRr03bg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nKpFziQfasYIN7ZzczGCbhWmucMsO9piX8VyQj9uEEhbU2/eTPLH6mpmL1IutG5Oe
	 rNDV1uwg3nWcpCf8ex7OznElWCj5xnMN5Xw6vxOm3Cz090l6V0gU4D0S7ItIFnPQdk
	 LyDxGklykf8rHeP/ZHVkgkIHHaq8st8eROml72ERPq+0W/VXG5aAw0IAAYJ71c/alt
	 qLSy92ObFHo8UTJfrettTTiRo652cVPiVpm39TgMiyWTCPkdXzGKSsDOmTAIpf3DPi
	 US7akrhFXClLXbfjwQc13ZJoPuJpkFRp+AprioTvlKPRnwmWC4FZ/y0zbE/0soFCAw
	 1QE+aF0516a1A==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] liveupdate: Don't leak FLBs whose files are finished
 before retrieval
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, liveupdate@lists.linux.dev, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, leotimmins1974@gmail.com, 
 David Matlack <dmatlack@google.com>, 
 Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
In-Reply-To: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
References: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:05:23 -0500
Message-Id: <179790872310.2593083.12652009595067039508.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=513; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=8ZDSqlkuLNo3y4xd/LY86GhlGlaiju7if03dCgETK98=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKej0Q9woEK+XL22bdY31Qmx/t3jpaRtGATSM+
 7lNsIQAIc2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayno9AAKCRC7dyhM23N6
 3rCfEADI04ZDO6esx3t0+lfXGPKWY/ZsMtbNGInU5DiGVuQTiwJB12ZBC9i+d3/amf7UcWWKeUu
 ogFUo+Ao9mj7px1qezBOqQ7NTPLB/dSYnxYsNFAhs/kfMYp9CGG1+lYUqxSyMawRGW/59JCvK8g
 LuzPmhQEL9Vp+7GF7jPhgBhUMMyv3ZCFxn4vD2imXtTP0AnxYLcEOVcfAcYax81WVjFSFMyDjOO
 AAUMUXYK7pMdRTSyOm0XoYfDDgUe2Zh0/7ksZshu5gnAK+JLYlRJ1EkrlwxQsabTCXMCauD5bR9
 QDn8UtBeQBKRoy0I1wZ/msvV+JP42x/pTHig6/CB6XKDxq3Ryfhx+5S7dQh+NhVJc3Lv6E4XNBY
 Q3MRQhs9wPfLyRpHMTppM7NeIm/selGe9FsHc462Hjgftbkk6XNlHB3qXOnT9jiqdktLEGeC+9I
 MqBo1Xj939NzvuKjjm8T5G208tiz/sdgMh4HmONitfIzYPmAl7I2rtAaUqNRNarHxmb1O8ibhlH
 hMQI2VzCcHDGxg71GDPruXZxNEBcdH1kZekgpdiqfRwHRdG1fWYJDuGGucEAFhXCt+JZnsQiQ4d
 eJcHeNE3RILhMwlv+XYOJcfdK74knP3li2Hy+iZxIF6nOi6uaH7yxSyfL9lDirKTw6gFVfxDjVU
 s6cTDMVEBDhjOxQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 20 Dec 2026 08:41:22 -0800, Chris Down <chris@chrisdown.name> wrote:
> An incoming FLB's count is loaded from the previous kernel by
> luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
> reference before it retrieves the FLB. If nothing has called
> liveupdate_flb_get_incoming() by the time the first file depending on
> the FLB is finished, the refcount can underflow and we never call
> ->finish().
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

