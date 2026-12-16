Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428227;
	b=EjbDDW07mikiQP+1p1Ox5u/Axy7KbZH/eIMGTwS79t2+BFyF4vQKbNQMJS3imWXwgDHS
	 RcMpgtzr+J55uRhgORoU+QWknWb9kYrruptKjsxFCaxwo8y1q6muXOZv3tHuyeCaft0G/
	 XrgRiMv31RKZd+zXHMuUsQ4c2NCzeKR08j+SxNDgJiLqXzjGJp8cSBHT3mrD3901F0Tqt
	 uh5wBfbLE67cAhjufm8coPPYTRUs6DCxzRtXasb6yDfLGqmdCMo+1fgzCoSuNdxc+LujI
	 Wm0a+ufp7WUgSMjSLwWGXMzLnWZ3DFh1/Ei8t4DzGorWAIqqBR+0GuIB+dy8fl/BWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428227;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=T6m794GeqzMRPfTXHzyRYHAddEq3byD6/ajoeOzMPWo=;
	b=ShJqhKMWQ+4YTJnW3hKICrrXHMA/0OjCJyrmoiHecRXAmwSYC5zH1XJcgNRnzBvPrJD0
	 sv44E1mQuoBYElgF03GPTcFiX2EoQ2qZQMdIx/MF7iYamvOag0TKlnroQ7YqCumXoWZJY
	 EI0y0b0LviSAffAAoFL+VtJ5fUBlLPgQ8W2jAQUTHPp0r2IHL6MCCdGH4Wg2sVyHoW2/o
	 eD+ASsdAyKhuamZCjC0faYegSpyLAIaICqoLgbmqvvn5/zFcU0kwdxrPPyTgtrLro/msf
	 xcuzuUvrDj6oE4mIOXIbVcUNBI8UmlYJP2Y9RcwI2t2ek2AXAbjFSvI8M5uELH6B/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=benboeckel.net;
	spf=pass smtp.mailfrom=benboeckel.net;
	dkim=pass header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=JEx6atHQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ypBVza2z;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD8B606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=JEx6atHQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ypBVza2z
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6DB3F14001EB
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 16 Dec 2026 08:37:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=benboeckel.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1797428224;
	 x=1797514624; bh=T6m794GeqzMRPfTXHzyRYHAddEq3byD6/ajoeOzMPWo=; b=
	JEx6atHQINEJdUQqiImuUXirWYI+T6A4UZEGcON8XvN6INSligvm3mUB5J8HZzEM
	I45SnfMqqTQJQa7nyXPlv1jSKK26NVQ9vVYMhVsljU/rviC+4L+3MLd2n4X9hGqO
	foLzPL9AOEbviNa+t72y5w4tCrUhQoD2PWbEnifXOZqFpNOHLPxxq9Wn0T8IA8er
	vFm+8O+QSBzD3X3h8i0+nJh40fIt20Ix7qL2l7R4T7Vm+Icdqm+GRmifoy+Nf+lU
	0aRIMu/IcA1oIB2/2xRQrIiDf9jJbEaBfyglQtQ6FU5XcElgu7wr6X/iAjDiPrPv
	xUzNh6Y5PAy59gdFkkxqaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797428224; x=1797514624; bh=T6m794GeqzMRPfTXHzyRYHAddEq3
	byD6/ajoeOzMPWo=; b=ypBVza2z1ePNdkc0OfxsUe8fcAapIECkWrTR6LWMGD1s
	TlUELFUAwOIFPdoYVufGAIjYZP1HZySZXROaxr8J2cUBAep9beRqNdlnEMT21n/3
	wMYoRa2HbL8IB3okpr5crpBwb+3AtO31x689Er3uemQQp3wODQdyMW7L4TJ0Aw2s
	1uBpCUEBG0aNRp0Uug5eyv32TVrg0CtuWNWMlqynoObCd662SACHwqEpHLJBPQC6
	bYp02sY99J6nS+Q78jy5mdawFiceryaz83XZ2RcRGF1dfjkgayn12vImNyGVf3E8
	Nb8JmyI5p81qCIGCx+jikqCl+GYn3eDD+0YOma/Z5w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=benboeckel.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428224; d=benboeckel.net;
	mf=PG1lQGJlbmJvZWNrZWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Ao5a+jU9qfZcMBHoZHWIH4PkAuaDtYvSpfSglAxypUboODr
	XqD6GN+3/wnANiK5faC1Ld1kBzwTSRi/BpIeemf9uu8YTA0CnpFr3UAP+M9LgCzK
	EAmMT8DvOe0/Q/4QxzlWqSxxLyky776lJhhaJTa4yKQiLApT2SHEFwoXvJ/N2/OY
	05oUBndiJqP6apWOgNLKMlngB1gC7qjqYsFym/qF/q77iG3JU/zOTi3ZEtsYYMTe
	cqJssAmYblAQMb/7DRjOWeLotBmweP3v9KSkKoiK08bgOWLWWpWYCBR8b/32wtqz
	SkDOkWKT2yxwR6zetE5AOxKrUwBzuVsWGwM6OIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to,user-agent;
Message-Instance: m=1; h=sha256:Wn8E7FDCexQ4azqmn3i4Qr15ytU+p9SGYWqMZHQQugw=:CPCb9MF01VXYGICllHY7vk9ExmENf6M/W9jQg1fTKpI=;
X-ME-Sender: <xms:_5MiayvBg_fh6Jo-42krBtyidgSa5ipGF-UVgb4J3gyKmZwFO_FD1g>
    <xme:_5Mia13LvHN2OSTBgzJ1ry99psnlngaQx-7O7YeMZxJGGiF_pk5NmTAz-HEyDHm7-
    EE15DltrWYbfgNzEf1VZwy8hievinPPi_1HA_3re_bOCvnRXBtowTtgKg>
X-ME-Received: <xmr:_5Mia5zdP4HA45eXoV3XRirEvAiQOoO-O_78Oge5pbsdcifcrtnX3Ia4_w>
X-ME-Proxy-Cause: dmFkZTEvELWZDRx8sweyYU0ItI2DTDK6z/qgop1Fmt/zb1RZkVX+qt5S5hYzzYtVbGLVS6
    f405KkX9PliHnIHxbjMqrMEhWhBc+PlSlBRLsELCDgGcOUSmdM7YbKGd7fdZE47z3HKCF7
    VGbNNcvZUcKZyvnByJgz+j2+ObEKkKFXun+4FhE41JSZmYr8XB4NrfwewlPKdrQrQJNuLK
    Xb+dbJZnm/Io21rwjgFOFBAb8j09SvJ+iWjyxXP4iBwlj7wGxGVRjVv26Qm8QFBJIcle7y
    hY+qqlhsk3Mm9CJbI2aWIoAk7Oa6b22aX3sJejI4yZzxwSB93s+7nEYIWBzQiahpVX5jav
    ruAVGO61H+RRMgBeALIcahSRWUnxBGede91Zoxo1A0UD5KEdng8eY33B7BplyugEh+V5Nx
    gA2K1i/0rblGRcNN3jfXZG8reTOO3sBV26izrYbe6HurCy7RBuLb7KUsPFylt8UY3F0rtj
    HePtuADLilT6xzdmbhgDA9F2cqKAS2BWNP2+KZY3vZ3Q6ujllge1yFUMiZ+kPBgh2f8Y6C
    isFtG83EpH7CZW5fZdIcEFbKQH2vh7mKSsecyuFhiC/sRJEcMg3HHjWII9s7QwVuxToeko
    VIMYsFl9Vo0ayQneeQOoirN9zme2k3RAIF+qhxIgVgbXhAikpu9SNi0yIdIg
X-ME-Proxy: <xmx:_5MiawUad72KEJMXGw14-O2jaS9CtpDoDB1HWtNd2-kObKHNVElTTg>
    <xmx:_5Mia7CzfAlcwtRUmFD3aLqBEGZuDOzfpSGbImmdGvpHfcmzo_PJRQ>
    <xmx:_5Miax5W1yPHkGQnI2gn9Yfe6b9457dWNB8wcNdAuQ4yhm4Djy8gPA>
    <xmx:_5Mia3uscKAFNKGXO6ZRmnsmUe4NXb6d4OXBUJWLNC_3SlEEOsKJng>
    <xmx:AJQia_7fxTfxkXfqOqeMo3nt2EvbMTc7hRl8knUuTeorYI_BeNRwFfE9>
Feedback-ID: iffc1478b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 08:37:03 -0500 (EST)
Date: Wed, 16 Dec 2026 08:37:00 -0500
From: Ben Boeckel <me@benboeckel.net>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
Message-ID: <ayKT_NCVXxqha0_5@rotor.lan>
Reply-To: list.lkml.keyrings@me.benboeckel.net
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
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
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Wed, Dec 16, 2026 at 13:04:04 +0100, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  Documentation/security/keys/core.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -1306,7 +1306,7 @@ payload contents" for more information.
>  
>   *  To check the validity of a key, this function can be called::
>  
> -	int validate_key(struct key *key);
> +	int key_validate(struct key *key);
>  
>      This checks that the key in question hasn't expired or and hasn't been
>      revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will

It seems my prior review tag was dropped or missed:

Reviewed-by: Ben Boeckel <mathstuf@gmail.com>

--Ben
