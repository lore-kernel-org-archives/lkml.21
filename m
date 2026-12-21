Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875479;
	b=NYiszrukIKFudi4/9cZIRE01Saa06TCR/WV6TKpSdu4ihIzxwEKH7x8f4SX4JsfvfAwg
	 ntix0Qj81DGVRUkyoT5w03Es/oTfXHutyTVlWVgYrx5ov3fvAXrb5uL4E8oU5vSSd69+D
	 2LU9fc9vhzL0V5A6hYEMwQVvXpWolc3DOE7mD7NirxViPHZ6Gi6oxRLtYGeFMlGg90b70
	 sg4S8g1Gk0/ZDlk4PmGVKALxKebqsrCXIxkqePiHhzjOGW7oHkDxe/ugnhGi4vnGbbZf4
	 ENgfRQYBzZ8BwuVbvWYsyPeTudPNomGqhfyq9Axp/IUqpfo+WF5tE8j4WMY2CdU+RHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875479;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=N0bVL2KWUBZCb9F2ejzQRWzCt7qeLRH/flh8APahDoE=;
	b=Rm/eu+CinIRIlsXMiCNB2oQVqBtcxPt4wadJq54XX43/6LeemTOKwSmj276pd9Z4k/s+
	 Q2Jc6HikVAIIIgy+tjLAOVv6EAgzMlrBw2Jmfc4y+oQTtlK03utN3d/q3zR2wUkweMQFM
	 WHqKyjZnJButYweDrGO6bR//G/QlNo6Lcdsuoe4+q9r4ZVARGVDBrIYuubt8d/JEQ6Yrg
	 sMZjfJ+fz2AG44WSwIfIC7Ywafd5uWXx5i6EPVE9vX429pgBbWPW3At8u8mVMnIkarOtF
	 In7RDhfpEU32lzbTyxxuFdURt4mta3ps4URYyQ2uB9B/NVS47OrHJutLdXOLTYA5tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=I2ZZ5k2e;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D2D608FD0F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D2D608FD0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=I2ZZ5k2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797875471;
	bh=ZFcsF+Gmzo5uXx/tvibO7tCPoSMn9Za5cIbtBdGNqq4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=I2ZZ5k2e1OcbbQJLXMHtGkhJB/HNoJGFZQFXg7lnCfUGwWwx8VkXRLGIkfT9GZ0R6
	 hSFB0aScFZi9zEZYHDV4a/X1lTcnMiV423HbBiOun1c0D0lLBSHCufhX2cT9sTJHCu
	 egntj5lrAwor/um3Tk52g0Xli1H37HRDQ/1qLdXU=
Date: Mon, 21 Dec 2026 18:50:56 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] selftests/nolibc/test_dirent: Close the directory on
 all error paths
Message-ID: <2686b667-b949-45bc-828d-7c02188d6834@message-id.t-8ch.de>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-6-8152e297c9ab@weissschuh.net>
 <ayexxR5DfyTwjpyG@1wt.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayexxR5DfyTwjpyG@1wt.eu>

On 2026-12-20 11:45:25+0100, Willy Tarreau wrote:
> On Sat, Dec 19, 2026 at 11:28:07PM +0100, Thomas Weißschuh wrote:
> > Avoid leaking the DIR when the test fails.
> > 
> > Fixes: 665fa8dea90d ("tools/nolibc: add support for directory access")
> > Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> > ---
> >  tools/testing/selftests/nolibc/nolibc-test.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> > 
> > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> > index 2db25a62cd20..a75d56880606 100644
> > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > @@ -832,8 +832,10 @@ static int test_dirent(void)
> >  	while (1) {
> >  		errno = 0;
> >  		ret = readdir_r(dir, &dirent, &result);
> > -		if (ret != 0)
> > +		if (ret != 0) {
> > +			closedir(dir);
> >  			return 1;
> > +		}
> >  		if (!result)
> >  			break;
> >  
> > @@ -843,8 +845,10 @@ static int test_dirent(void)
> >  			cmdline++;
> >  	}
> >  
> > -	if (errno)
> > +	if (errno) {
> > +		closedir(dir);
> >  		return 1;
> > +	}
> >  
> >  	ret = closedir(dir);
> >  	if (ret)
> 
> Similarly to the previous one, this one would benefit from a single exit
> point, something like the untested one below:

Ack.


Thomas
