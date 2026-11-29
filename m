Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937820;
	b=sbWHsLKOi0+rt7pvkx+oc5e/P+WhR6ZmAyM2ZuE6qGV4ds4f/Gx9ni4rp1a2jcZFUoHX
	 9yqTWpa1VkWydFp4ZMpNMgdQ036LtP5vGoxi/dO9W5KZ13l48Ii15f55sL/AmKSUF3EaP
	 iX1u/NJBemA/Wy4CPuloXIQlpet7+aDU1Bonq18/e8D7Yxbu1qchsQup8bGBBwhweIz8j
	 NyjVdE1OT0L0MLetNpQuJe/ORNvy5FQgCUGfVbZSkG6sNinEzKgFWOcJgn4uXIXLHx9ch
	 nmatPoaXhGpBWN0g2neQII7dnj0DmlkBYPnuqJlL/BG2bbBBdzBQ8Z+isizKrD6lveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937820;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:Message-Id:To:From:
	 X-Lms-Return-Path:Content-Type:In-Reply-To:X-Original-From:User-Agent:
	 Content-Transfer-Encoding:Received:Reply-To:Date:Mime-Version:
	 References;
	bh=a1dLIjLNNbrD97va3FbO4TATuCiNDR2HfyZmG907lWo=;
	b=HvHu8JFsdx8hHYW7b7eEmC1ihicIoIVngX2vueDmc+weJfj76+AKrXD37mg4XkQJ1EJ2
	 Iho/0K+dqsgrDhbEt/Gpb1f9xX26QD7p3ALEVjdHAF+vyIYbkngYJztunim94X7LeA5HA
	 YNrc2jO/EppftFahuUXoxSH1R+absR2HzZyX+9diFy57ngxZzVDHvTq1626MOy2d0vglQ
	 E8H9x9avCvPHiYr7m3bmpNGxmdnEbYfvVISiul3dl6x8WSXI7MmCzHqyhUQvXuV7EOlfJ
	 1BiVQCmoYMSTut657tad0LoHFhKrQ5taQZJq1e2HhjcRbZPmiT3CVgexgHXKUfCENFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gEVkMGVr;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA943606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA943606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gEVkMGVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795937814;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=a1dLIjLNNbrD97va3FbO4TATuCiNDR2HfyZmG907lWo=;
 b=gEVkMGVrd55r0NrzOztwvF6Dl3ryu3+ZXmHlRTUWfmD1sDd29zdgGbMPugGE8w7OHpuxA8
 Y0LAxkKXzW8t8mQrymWmj3pazSFXj2DR+/rSnBQibd8aCG1liSNsbxOONAqEWki0PufCF/
 D4N4Usc7b9d6fVcKWGefaXL4qkDj64Ej5mNZtJ4E/LvNqyCKvY3CTdXaRnWa/UhoVD718m
 02LT4iAJG3cxpT6fSsFtwnrQltL5ahPN2IRtmD+lbt+i5WTsMu9ZFoBdKzlRpl7pkf8R4L
 FXYaxCTcO+hf+T6fsGQG80/W6zwFD7RK0glgp3tTDhkGgTrmz1qBloonjYy/lg==
Cc: <dm-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<magiclinan@didiglobal.com>, <xiao@kernel.org>, <neil@brown.name>, 
	<agk@redhat.com>, <snitzer@kernel.org>, <mpatocka@redhat.com>, 
	<bmarzins@redhat.com>, 
	<syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com>
Subject: Re: [PATCH v2 2/2] md/raid10: Preserve recovery flags on reshape abort
Message-Id: <d490c53f-01f2-44e3-af60-066b076a9028@fygo.io>
To: <nenkov2004@gmail.com>, <linux-raid@vger.kernel.org>, <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b0bd616+bf38d1+vger.kernel.org+yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261120111757.4705-3-nenkov2004@gmail.com>
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 07:36:53 +0000
Reply-To: yukuai@fygo.io
Date: Sun, 29 Nov 2026 15:36:49 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com> <20261120111757.4705-3-nenkov2004@gmail.com>

=E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:

> raid10_start_reshape() can fail before it updates the recovery flags.
> Its abort path clears the entire recovery word, including the
> MD_RECOVERY_FROZEN bit that dm-raid requires until raid_resume().
>
> Keep the recovery word intact when rolling back reshape setup. The
> preceding dm-raid change clears MD_RECOVERY_WAIT on failure in the
> caller that set it.
>
> Fixes: bb63a7019df9 ("md/raid10: resize bitmap when required during resha=
pe.")
> Reported-by:syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com
> Closes:https://syzkaller.appspot.com/bug?extid=3D8b22a0459202f76b4096
> Signed-off-by: Hristos Nenkov<nenkov2004@gmail.com>
> ---
>   drivers/md/raid10.c | 1 -
>   1 file changed, 1 deletion(-)

Applied patch 2.

--=20
Thanks,
Kuai
