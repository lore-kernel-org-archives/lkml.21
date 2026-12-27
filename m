Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373187;
	b=ffs4Jtoa/5TBZwwM9oeeVqtvLJ0u0zus/7zCQ1BoOLyJUaTzB63D5mJsqNY1My1wcRIB
	 r6xOhauNhmNvOKENtbEbcS93+X1rv/W+8xmyM8z6IVCGg/vOIgjn12DCzdvwVBDO/Odh6
	 H3+eHSgV5WTp1s3lWxjglazfiiKyR8SQi6yOQ6cdMowJl7AQklFlUHeJjoRp37Bd72Goz
	 ITTay7rcb0xxQfrkyR+02b2sjg/xOgW+mhicD3BR9IzHx0DdHDO2xUjMzseGu5BqNkdt+
	 daRtn+1KsqVvXiyIboCgJ3419v+jaYOg7d+L1zzB0UO3kqR1XMmzgd3yqq17XE/mB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373187;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UBDEL7vSdd7HEjHyu4QXlzDfYs5AxJlCexBob/aKa4c=;
	b=yTw2hIU3XdNk28Z4lT1SDDK39HWFkOjIxlpgqjjwEz/Hyfuh1B7jbmITlFBVU6yeNl89
	 WCzgaDqtZ/BPmCWX/2vRFfzz1w3i+0+XS/jGA08hGwxMiAXueoBvT1F88E8hZiMgYVXx7
	 qA7m7VGlZiKrcWIgpD/Z6z6mUaxWcxqNbEEuey/3EJzCy41H8i6RSe7OopwYdBZbmOolx
	 /LC2abIw5nnJDairSqH9a7/bQK+EAcVfQarwILkabibta7Tqo8uoQzf7Q9DmdiC5O9/AB
	 RwX/xQxMhmo5AcFLEmnIU7Xmy1LSl9bCW4wtyv6XbYqFrPXWd1Qj/9TlhhW37WHCrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=l1HXOwvS;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C776A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C776A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=l1HXOwvS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1798373179; bh=UBDEL7vSdd7HEjHyu4QXlzDfYs5AxJlCexBob/aKa4c=;
	h=From:Message-ID:From;
	b=l1HXOwvSdy/JQWYHRdbPDRRr9P7GMiwqO/2q2pidQxBDzw+cSI+GP38y8wkJ09JCv
	 87y0OLFCXdLetnjpXRRGJLLp8VhZvVfxSJpetsnCneNbr2NPnO3pxMv4PimLPp1Rgh
	 4+hMSKVmkwp4PJYQ2qtIjYhVa7OvfhIKYzxO4wzg=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 60D20C090D;
	Sun, 27 Dec 2026 13:06:19 +0100 (CET)
Date: Sun, 27 Dec 2026 13:06:19 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tools/nolibc: rename SET_ERRNO() to
 __nolibc_set_errno()
Message-ID: <azD_O2DZevlNmUy3@1wt.eu>
References: <20261227-nolibc-set-errno-v2-1-5e3614870fd2@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261227-nolibc-set-errno-v2-1-5e3614870fd2@weissschuh.net>

On Sun, Dec 27, 2026 at 12:42:33PM +0100, Thomas Weiﬂschuh wrote:
> The previous name infringes on the application's namespace.
> 
> Rename it to a nolibc-private name.
> 
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>

Agreed, one of those poor initial choices!

Reviewed-by: Willy Tarreau <w@1wt.eu>

thanks!
willy
