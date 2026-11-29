Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916278;
	b=LbZZbm1K6ipUY/4Xl2oYau12KgdgN38uW37oFX5rZwaUnkacUQ4EiQLBo1bti5+kOL/m
	 jrGMICjaC1WSlYNfyGZw3olp2vpt0XUYZEFb9Nz6HusTixaAcvnD8L6sWbmjkW0WcDwOB
	 wt/vibMg41bzw/4RCPR7cxzMhh7yJGPHI1V02SHHE89aea56fDL6p+geKpzlGgHFtLg/K
	 LZVbdvXHUCBgfuEkNbaVkwdzsAgQO4bwJKhlnP3anIDvBC4tR7ZoEgaMq/SBMmyZ4iwP5
	 I31nRbEvwj+U8+mi9p7Rza66Jaa2EA49p45/+CkqaDY6FMob9pBpu1PoyTU14RB4njg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916278;
	h=DMARC-Filter:DKIM-Signature:Subject:Mime-Version:References:
	 User-Agent:X-Lms-Return-Path:In-Reply-To:Content-Type:Reply-To:To:Cc:
	 Message-Id:Received:From:Date:X-Original-From:
	 Content-Transfer-Encoding;
	bh=yV0C8x4a7Mo0ISk5BzX37qhitiDl9Rz2UWYEVBho5xM=;
	b=3nRKZS/NpUJX5SXJnvVFhgfG/lBqqYuNeVA28q+jtBftTekw+cxXj4BhmwMqgJPGYmyQ
	 llBn6Q5s30koMfG3VD6oYdyHFnLTSkbA884sQcfgiiXWabwJkMgxcJyT7ZvcIgIsEy65n
	 /lcLlWYau+hreiAMTXoxEKxeNK2oit+K/fk2qhI3BOZ9gQrGuS1xoh+9mn2ojS7/zNtTu
	 8f0VpH86EbCBESPBiAnGpQ5MZtBqH2KtTSZaP7kId4TtJCjnA98aZYw2jZLlsNY6+0iLr
	 IdIqBj1/rXbADqq75giEX32dwzoCi+kiMz8nDYHfx1oAc29OTiCv1vKKu1UnR9xpPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=DOXkO0JD;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E51606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E51606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=DOXkO0JD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795916272;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=yV0C8x4a7Mo0ISk5BzX37qhitiDl9Rz2UWYEVBho5xM=;
 b=DOXkO0JD3PNDv3263H/uQBXGVidyjZqtE5JuEn2j/IH1l1SiiNPD827D8gdcugqO4XID7V
 fS8M9u2DiTMSnJQD+MJ3esleOj6sw//Pn5YX+vq2lEfVR0Uw82h1z7D6hPC7104pwAWmnL
 hAJAFdZGA4frb+7Uuvvy4DfxFPqvcRGkm+yDdVeokh8evhmc72yrlIyd40wgTkBhmgUv8O
 v55xI116aZSabj/JB6yRMPwCi/cdXUrIMXkZtjg+l19CMxIvkpsSktp084yeNB2giF0MaG
 O7tFmJd6NgiEQu7JGZ0uWdTWprZRrkDK4ydu70Qsr06X0tlwD6IRGS1LgE9ZFA==
Subject: Re: [PATCH 0/2] md: superblock page cleanups
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-md-sb-page-cleanup-v1-0-117d8d686737@columbia.edu>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b0b81f0+5c2385+vger.kernel.org+yukuai@fygo.io>
In-Reply-To: <20261120-md-sb-page-cleanup-v1-0-117d8d686737@columbia.edu>
Content-Type: text/plain; charset=UTF-8
Reply-To: yukuai@fygo.io
To: "Tal Zussman" <tz2294@columbia.edu>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: <linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Message-Id: <8ade233e-c6c7-406f-9cb9-7fc72b8d8386@fygo.io>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 01:37:51 +0000
From: "yu kuai" <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 09:37:47 +0800
X-Original-From: yu kuai <yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable

=E5=9C=A8 2026/11/21 2:42, Tal Zussman =E5=86=99=E9=81=93:

> read_rdev() clears PG_uptodate on a superblock page it has just
> allocated, which does nothing. Patch 1 removes the call, which is one of
> the last users of ClearPageUptodate(). Patch 2 frees the rdev superblock
> and bad block pages with __free_page() instead of put_page(), as md
> holds the only reference to them.
>
> These buffers don't need to be pages at all and could be plain kmalloc()
> allocations, but that is a larger change, so I left it out for now.
>
> No functional change intended.
>
> ---
> Tal Zussman (2):
>        md: remove ClearPageUptodate() from read_rdev()
>        md: free the superblock and bad block pages with __free_page()
>
>   drivers/md/md.c | 9 ++++-----
>   1 file changed, 4 insertions(+), 5 deletions(-)
Applied
> ---
> base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
> change-id: 20261119-md-sb-page-cleanup-e9dbb79b2cf9
>
> Best regards,
> --
> Tal Zussman <tz2294@columbia.edu>

--=20
Thanks,
Kuai
