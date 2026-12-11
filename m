Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961745;
	b=JXDyhNJ0TYd8c/qhwOLqzcBlGkLEPj7SDa60YLz2s8YgeFntpnl4dKGdi1uIrfMd051x
	 /rWLp6Z9gRUx5LjEnvx/gkkN3sO2BiZINVLRrOqSVys5EV0WdN6yv8YF3aB5pymXOuXdD
	 jdSzkNF8lzxlwEIIfDtaw7dZCShY1TcTsx7oHeVlRkB56xMb0RG9YkVfG6fJTdMKz19Nj
	 fvn/8iLb+FXZlIhijj7wJjhI+Jb8QI4NjMgi01L5eDKF+NuAocYL3D3dBka/RvZZqeeP2
	 xK2j4WIa5wCeQBRXFiFw8bX69e0KUlizIZyrAS++WQBQ7izFaYIGbOLsklO3NYNS0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961745;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:In-Reply-To:Cc:
	 Date:Content-Type:Received:References:Message-Id:X-Original-From:
	 X-Lms-Return-Path:To:User-Agent:Subject:Mime-Version:Reply-To:From;
	bh=tXMZYkqX/SJKgOCpBEfjdM28e8+fOb523K92eaiJKOU=;
	b=rRdhaSLWZ4dPjTFex1fDLQruP0QYdi9813NoitGRJmcg5q5tqDZzk0SPNT3L0syyD3Z8
	 qD+a5EwNandiyGVcx2q7lR8PyUin6u4y6bVmbSGLJrWFcD4gg8f+ys4MAAS0gBfGZ08wy
	 HhC+sjSeUxSnHSeZR+s2JyyMUyuEgA4n/fKNeO/5cfpNiEOkQ0MXTt0b6wpJhgU45JI8J
	 8NCl75FSuBAt+4zb/IIpbpSrIjQKwH0JyEarSEEx/pbgrJM+54cl229d9BrBvIUILGXiv
	 eavZuSF6Z3Tn+gvxLuqyh0LKwqXqbDqUPzKtXtOhlq4AZm8MzSdMyj0wHEjbDwg6McQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=odA16mLh;
	arc=none smtp.remote-ip=209.127.231.57
Received: from va-2-57.ptr.blmpb.com (va-2-57.ptr.blmpb.com [209.127.231.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9138606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9138606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=odA16mLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796961740; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=tXMZYkqX/SJKgOCpBEfjdM28e8+fOb523K92eaiJKOU=;
 b=odA16mLhq+1K629rwLGMgZffwjCdC9KpfijMwzCC6+B3wKtbFig4UcDbYohDnaaGvGCpFu
 qlTURURFQxMXcPXHiWjhQq/A3c45dFOkbTkMJPpm23ljn3LPtkY2vPKSQP9xINXFBkUgr8
 LIBVlVWBaghTiBcI14AWnxSTmHSi9YCSoG1xZXLvNELauD/WnOjO8ntVYC49ms6pc+91Cg
 cbochk8Cq+0WTyoigCblDb8RvjMKVldO1lctBuInO7kCAm4O/Vqc6YD3SkCwnUFQhiBcta
 FSGuqLPvw1jfuRzFJJmED44AyOKl8GPho51Rg0OzBM1OjlnAnUrwnKrwgqsjeQ==
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261204003348.1219170-1-mc@raidlab.org>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Date: Fri, 11 Dec 2026 12:02:15 +0800
Content-Type: text/plain; charset=UTF-8
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 04:02:18 +0000
References: <20261204003348.1219170-1-mc@raidlab.org>
Message-Id: <4bc30323-8458-4997-8d66-d8f9ee7e0956@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1b75cb+a53f4d+vger.kernel.org+yukuai@fygo.io>
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] md/raid10: wait for the devices of the write in wait_blocked_dev()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>

=E5=9C=A8 2026/12/4 8:33, Miroslav Cimerman =E5=86=99=E9=81=93:

> wait_blocked_dev() checks conf->mirrors[i] for copy i of the write, but
> copy i is on device r10_bio->devs[i].devnum. With more devices than
> copies, a write to other devices does not wait for a blocked device or
> for an unacknowledged bad block on them. With a far or offset layout,
> the bad block check uses the address of a copy on another device. The
> write can then complete before md records the failure or the bad block.
>
> Check the device of each copy. raid10_handle_discard() does not set
> devs[].devnum, so discards still check the first conf->copies devices,
> as before.
>
> Fixes: f2e7e269a752 ("md/raid10: pull the code that wait for blocked dev =
into one function")
> Cc:stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> v2: sent on its own, v1 was 2/8 of
> https://lore.kernel.org/linux-raid/20261127003231.1180197-1-mc@raidlab.or=
g/
>
> Found by code reading, not reproduced.
>
> Prepared with help from an LLM.
>
>   drivers/md/raid10.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
Applied

--=20
Thanks,
Kuai
