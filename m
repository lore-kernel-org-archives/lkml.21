Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=kCPVrgJfk9vZgz9dG6JH54teylJ4jNVfPmB/PHPZmze2+K+qZ+RNL2K/l6Wp91EqBoGW
	 GASoTzZs+4XzZgeJZzv2qQhhgApBKj57XT4nJXZ4SEK4Yft8oT5VdIwaARLP9bbffRHOg
	 DstY2IZZS4q//yIyqwy42oHNkapzB4mFrmR7m4MiMx4ye8ePZJAiVGcJWvojkP+T3+lig
	 qW0CWoWHrIIg+KxyZmgIlX/PE2kU2SxOrgCtzBsYQ4eBm65ud2tCzYdWbtXG8XwWKg8wC
	 +8G51Wj8XDNw/FMYdPdboT+8+9sWBKk5SJjqRWGq1kp5JL3bkTpTS2IsKBIe5ZFsDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:DKIM-Signature:To:Cc:X-Lms-Return-Path:In-Reply-To:
	 Content-Type:From:Subject:Content-Transfer-Encoding:Reply-To:
	 References:Received:User-Agent:Date:Message-Id:Mime-Version:
	 X-Original-From;
	bh=5yoz3fgD6nVWy+tNWAUyTJK+srNAvFPdOb5uKWydYvo=;
	b=twpkw8m9jdKiaJIxUhoyBi04GtXDgvvWuchwk6R7653qCMSXjSkmJxgRN3xCJ0snSIUl
	 s9UqLsAzukGFe70JovyQAaldlz4U81I6GSSSTcjWCDJE3uUOLG/c7JQlQCgYTKK2wwWo7
	 IWLZUTzc4jkG14qKMaJmoAlbVN8fBOOOWjNo1aiuuLki2W91i1BIXRNZ6aG76CCArwvy2
	 fvD4wzcTdbz9sVHROUIr6j0wNPiVgQMOS800pi8kWAT0+I/4eGHYkmskGGKy0sR4jmy/g
	 cZud5ADKhwUw2oJVxK+kg8J6aBNsG98FLhsp/F5TF27g2mWiiiwR0Bev4ceV8eGQRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ieFloQdo;
	arc=none smtp.remote-ip=209.127.231.47
Received: from va-2-47.ptr.blmpb.com (va-2-47.ptr.blmpb.com [209.127.231.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92BC606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92BC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ieFloQdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796701533;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=5yoz3fgD6nVWy+tNWAUyTJK+srNAvFPdOb5uKWydYvo=;
 b=ieFloQdoHjqOSAD6arf2BCQO9dVqxvRlSYIYeUKKvsrJVJcu0Zfz4mWEgauyFnaCkPFQh0
 zYGpPRXanUqMrlAYb0aixbyeiSHA1EH3ojRDwyO7Xg924y7GxH0YB6TgkhNmlzodWgVC6l
 Q1cbUVMheTd4LVa0+Gdd72r42KTEIkh0XKeDLNrYGLJDRJwl3Z5jOMBZIzx0fJmQYaS8iV
 RMZXYV6lf/f3di7iLTXvQgTz9/onRMwNj+km0Aj5qT33CkJvC9U8OwpIeoDsesKcFXy/8V
 GfbERyZoTwDgkip3yJlBPz9CT1FUhgHJsoQAhVoR0aKkg0z43W9x/pXkpAw8xw==
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b177d5c+9beac6+vger.kernel.org+yukuai@fygo.io>
In-Reply-To: <20261204015835.1258975-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH] md: suspend the array before slot_store() removes a device
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
References: <20261204015835.1258975-1-mc@raidlab.org>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 03:45:31 +0000
User-Agent: Mozilla Thunderbird
Date: Tue, 8 Dec 2026 11:45:28 +0800
Message-Id: <bf5720be-d3cb-4b06-ad59-c3537a73c18f@fygo.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: yu kuai <yukuai@fygo.io>

=E5=9C=A8 2026/12/4 9:58, Miroslav Cimerman =E5=86=99=E9=81=93:

> Writing "none" to a member's slot removes the device without suspending
> the array. raid1 and raid10 rely on suspend to keep a device in its
> slot while a write uses it. A write that read the device before the
> removal takes its reference after it. The write then dereferences the
> cleared slot, which is NULL.
>
> Suspend the array for "none", as rdev_attr_store() already does when
> "remove" is written to the state.
>
> Fixes: c891f1fd90e6 ("md: remove flag RemoveSynchronized")
> Reported-by: sashiko-bot<sashiko-bot@kernel.org>
> Closes:https://sashiko.dev/#/patchset/20261127003231.1180197-1-mc@raidlab=
.org?part=3D7
> Cc:stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> The new check uses strncmp() like slot_store(), so the array is
> suspended for every input that removes the device. Would you prefer
> cmd_match() in both places instead or is this ok?
>
> Reproduced on md-7.5 with a test-only delay before the write takes the
> reference: KASAN NULL pointer dereference without this patch.
>
> Prepared with help from an LLM.
>
>   drivers/md/md.c | 6 ++++++
>   1 file changed, 6 insertions(+)
Applied

--=20
Thanks,
Kuai
