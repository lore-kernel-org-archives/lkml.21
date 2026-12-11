Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981627;
	b=04DA44duQXricujBDrd9TEijArb7R+m2RQzPl8+i/yq40IXRnQElMGO0pAXB/vzPxAaG
	 6tUE+zBbTHGXM1n3PIwYW+RI9jWfeVO9LAm0PIzp4yVYsw9UMkT86/2Ujxtd2k719G7CE
	 2x5HCytSlVHRnHB3t4hQxHjBqSvavkt+EiWuXoLzAUabt8LpDalMl6tVotkv496EwuJyE
	 uzHCssjplqfSUjODCUSi/H1z9qgvrllDZZOa+9MU0cNfJGCZgdEJM4MjEpWpG/EaIl0wI
	 2YgTVfkBzUjbim4kbJCVtMEedM/w871blgzcMwuMl/v21y5vO+jTngkI7KhnkwBfBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981627;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:In-Reply-To:User-Agent:
	 Received:To:X-Lms-Return-Path:Content-Transfer-Encoding:
	 X-Original-From:Reply-To:Cc:Date:Mime-Version:References:Subject:
	 Content-Type;
	bh=Z1Bn+VofzXUDc5keLq+et5Fxu6UOXHE7sITwNbg6aRQ=;
	b=1fty5Hk34GqCDy+cSi3MXFbtOGIcClPCIa/MjbJ/RdjcTksRjokEwU2VXhnxx4Qm6ADx
	 J+NXQICGit9wDOSY9Y4dD4akYGN9FwKdwZHe1PNLw/z2+mwoloYroJC6vYkJkxWB5dDOl
	 IJxZ9BX/HebhYv131wutRCpPLfuJrE2HMRaT+EYdbXIqrq/ebqJpSechs/tm/Kzk2ZxU7
	 jakjn8IdSNMgsFZXN9a/61XW6Tm7cDBIQiebsbPciI7F1EkTV4Ango22A1stlrLvA3MSe
	 WYv86rhhb/riROmIpYM6tdaKerhU75XqhULhMELPkfjpXkilRq2X2N3omz4EETww9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=SJJhLzW+;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5360606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5360606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=SJJhLzW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796981621; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Z1Bn+VofzXUDc5keLq+et5Fxu6UOXHE7sITwNbg6aRQ=;
 b=SJJhLzW+KOV/brBoMRuYuFkJUWxAtWtLDtFQ6p+RFwyvhfIE+WJwc2ytWK2CG/kFc90hy1
 zQGuAfT4vW12+gGDgCXPeOlAYb8ym8uYlH/b7mDMzkbFFDvH01UahJE3UXsP5KszJnNS39
 xNn+dlNcxZR6RMUiDGHmBj8RlfMwwXd0EG96S+HzVk6TaGCW5C0/R14OEAmM4QIuM1wvXs
 AgV0nPyMlBMyW5S3IJxra8ERXOg3RO1aC/YMGTHz68TJwcWX0jVsIjpptbuSRfdCN2eH4t
 ziHi/pP4Ol7xbikRpMIjeuwbdKcyAEy//6DlHZcI9pqOGV7nrzfRL+osvQww1A==
From: "yu kuai" <yukuai@fygo.io>
Message-Id: <642a37ad-9084-422e-b3b8-727125bcdf45@fygo.io>
In-Reply-To: <20261118081421.2004-1-chenaibing@cmss.chinamobile.com>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 09:33:39 +0000
To: "Aibing Chen" <chenaibing@cmss.chinamobile.com>, 
	"Song Liu" <song@kernel.org>, "yu kuai" <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1bc374+baf753+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Date: Fri, 11 Dec 2026 17:33:35 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117235714.1101-1-chenaibing@cmss.chinamobile.com> <20261118081421.2004-1-chenaibing@cmss.chinamobile.com>
Subject: Re: [PATCH v2] md/raid1: reject oversized raid_disks values
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/11/18 16:14, Aibing Chen =E5=86=99=E9=81=93:

> setup_conf(), raid1_reshape() and r1buf_pool_alloc() size the mirrors
> array, the r1bio pool and the resync buffer pool by raid_disks * 2.
> raid_disks is set from the user through the SET_ARRAY_INFO ioctl and is
> unbounded, so a large value makes one of those allocations exceed
> KMALLOC_MAX_SIZE: kmalloc emits a WARN_ON_ONCE_GFP() splat (syzbot:
> WARNING in r1buf_pool_alloc) and returns NULL.
>
> Cap raid_disks by the largest element size involved, and check the cap
> both in raid1_run(), before the pools are allocated, and in
> raid1_reshape(), which updates raid_disks on a running array through
> update_raid_disks().
>
> Reported-by:syzbot+c0e700c08ee88f60e54d@syzkaller.appspotmail.com
> Closes:https://syzkaller.appspot.com/bug?extid=3Dc0e700c08ee88f60e54d
> Signed-off-by: Aibing Chen<chenaibing@cmss.chinamobile.com>
> ---
> v2:
> - cap by max(sizeof(struct resync_pages), sizeof(struct raid1_info)) so
>    the mirrors array is covered on 64K page kernels as well.
> - add the same check to raid1_reshape(), which changes raid_disks on a
>    running array without going through raid1_run().
>
>   drivers/md/raid1.c | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
Applied

--=20
Thanks,
Kuai
