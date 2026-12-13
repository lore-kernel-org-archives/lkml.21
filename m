Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122767;
	b=mCVW275anUKG5EznHlGxMpAyyOTVLjwhy/764jrv/jxSnz4gx7BpmhMcWlDbj5YO4DVO
	 cc1aEF9+WxsTAX+LiJerdLWi7MFNDTxQ3RPYTzuT6CEFNGJXEbCZnaQuZDJVijrw8Q6Wl
	 Rpcd0Tjzok5wiz6USbA8jbm58pNSq/aqSKiS9hCpVWk1ieqzcGQhamb2sOzB9c7icwf4q
	 6T9vvnMt+vyuGtIhfZQdM0rtf9z67M3+15a0VAsNNW+U7qcuBE0iHqVOVDzy573E6Dtzf
	 MZoTSWjWBJJlIksGAGtoxpaD7DPpmQWDGvNocn2qFMMUQ5J4syGzssSPQyncp/C77WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122767;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wiFNJ/zY6QFV9CJ3DQQiowtlpk5IA6ZfliiQyhbea10=;
	b=zuc6pY+0IgybOIvrmGwFeT5cKqG6IQhcywal3NqjllTU8lnRglaQb+6Qh8wNb/H2ckBb
	 yK+qQ9Z6f7S7gomYXGB1CIErNeNfBcp1bPAeGJDgPvsqiEPKHO5ZeeCjC4qnMnjd9scoe
	 3UZHp+Z8lqlgKusOwmgxf++lA7wlZgKig/ni7EdgBh18I1+mZ+utMXO3SCr4m+EHYklRx
	 sgAVA37++quhdRZUlAFoqUcac75vP0/tT8j3BMyHudRKwomMxoKfl4Y0d/7ShUsGrOSWM
	 f/B6AmYLbA6A/odsrZGZ+s5AAg4SaGCzM44ySEgHKHJEfTF9tua9C9gcegmCippbJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkpSxVyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213EB606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkpSxVyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123281F00936;
	Sun, 13 Dec 2026 00:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122766;
	bh=wiFNJ/zY6QFV9CJ3DQQiowtlpk5IA6ZfliiQyhbea10=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=RkpSxVyQYNiTgdBYfc7nny/UyR3U1+61fN+kX1gfxhUctfIZbD+4IDSslAFwTel7u
	 payOE/b7KckgjFXCzifRT5YzXeR2WdKA3et1D54ojRLB9XukGE0Iy9fqIOyZkvcgHN
	 G662U9YZ0zHfopimd7Oebw1RLvRcZip48BbHZ4Vl2DPJLURuECZs/3BGAD7qiK5qHv
	 sUuFY4H4PRcO+6qwS7nyxNyapuw8XNvbiT6omzwMHXQU+HOLVu/JvOY6pdeVvfnnlW
	 3P8LGaeLw99oPimflFDaEsYlcguVVATcvzO6VVR1oSTDz2PO0nBlpOBQSrMQOMVsbX
	 qRwaQoKCalUVw==
Message-ID: <1bdb2600-7c2d-46ef-a565-2075886c1cf5@kernel.org>
Date: Sun, 13 Dec 2026 08:46:04 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] erofs: remove dead device tag fallback
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org
References: <20261209195715.23969-1-xiang.gao@docker.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261209195715.23969-1-xiang.gao@docker.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 03:57, Gao Xiang wrote:
> Since the fscache backend was removed, mounts without `device=` always
> use flat-device mode.  Mounts with device= already have a path for each
> extra device.  Neither case can reach the on-disk tag fallback.
> 
> Remove this misleading logic, which still suggests that EROFS can use
> on-disk tags as device paths.  Device tags should be interpreted
> exclusively in userspace.
> 
> Fixes: c37460cd9b2f ("erofs: remove fscache backend entirely")
> Signed-off-by: Gao Xiang <xiang.gao@docker.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
