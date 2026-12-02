Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238255;
	b=BdovS1A022Ro4oIt4Bw5ECi7F5m0/dRmkxPEExyKcyYQvdfmXj8jjGL0FqaI6VcSpuRI
	 UlDYRDqDVtU/WdXCYKRF2agGVRj9+hQIyBZEiGSL+li5cDbQuDsF3tWeDfFwocuWx4rGp
	 IyodLCmBocpWwl0AU3rFXal7Oi3F8QHqC6VzmdeRhnYN7JdXLsL7gQaM8lrvArEDrrXYq
	 71tmm/4q2oDldnwqXoGjnJYKyy5l71w7sk49GRy38rV2B6lci37Kv8Cz1Z0qOQAIhgXSA
	 Lht6jGLphEan9uusPqRN6Z6Ukek12yFFMwUj2TBTpNbi3mBFflrIX92Kv+y6Sw42Frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
	b=VyIxJnHiT9odfyiN6JsKBbGHJlxCGIKcq8w3rnyDxZ3vaH34BVNmVjZV/vrLacevEa2S
	 yQOO3OYINKQjEp99gF4QZDSQXTVdCYba1BRHmwz7+lG4Mi7yRrojXxrzu5upTQHoUX9j4
	 1b/Fr6BPHFTGXmg4XsfPD/PmZpwzNlK9Z5jnYg6Kt1D8mplZkF3DYmdWDXN9NHYjZQLvs
	 GWfyndl+QXte0dKHh3gCx2oU9GbbxH4kYB4J8ybjzpbfj0m40FL1MKswgBnXwn/IAOS+c
	 u9z6b6peZlgRQNdtlwldvSNDbq2N/QxD9dwio8npd0OWHWb8/BOkVMdQ26B0ghq4/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8XtyNvu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9CC606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8XtyNvu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so69742845e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238253; x=1796843053; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
        b=h8XtyNvuV9ML6De+KlWX8577sd4gcfNvNLBDxmNr221zE2OQkebm4qscJbNvM97ume
         D6YxlpNanMtf/KT962U4knSzXjTkXcGleIs6Vak60V2F0z+ydAckmirEEdhkkDLn3idd
         W6AJlUT40ZMyXNVNf4hKEF00qzbU1MBVhqDPszg2VJOSN3MKqvE9KBVDqBuviqFNiw44
         +4V6ZQcUzDqmw7lL2HB3cnRLGq6MkiBZyyLIfaj6OmykZjUWU3F2zE7lwhHlWR+Blk4K
         409uEFj7//B1OyqxcCF3OovkTvalQ0HUUYr4nA77V+xmWbpys74+Wwv+XE4igFD71KNz
         KbUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238253; x=1796843053;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
        b=Hdwj04/s9SjtrRYzv2fqsECfpbxWEambwyPz2juyl76kzRqXg5gn4RUEjjlZR2QgKn
         GsvNtUwi7v3tAYnIGI0SqtCMhuwhYiey9WsdOmWhrCTI14sKaHJXJ6uQXkPP1w88f3jO
         qBFSWX8/Bpl00x0jdbgxtX6uQJjqX17Crl90amnGqX8d5x6nuk9U0E7VXgHWY/R+65zv
         KwbehxhRUdSXeBqAa3bxfR5Ck4DETnQ6CzoU6Ccpt9T2Yq20YpZz2KNDHS3OrfJysz1Q
         L3t/96RsK527lb34Iyq9dcoIh+p75XTAWWfn7jwLv9MA6rHqcImBD9maNGtSDrW4npF8
         ZfRw==
X-Forwarded-Encrypted: i=1; AL+hErFG4mADCI3u1HS2wqrlE5x5pf48TbBLsamD7tYEByX8YUwAUBY+Ll6lpKVbyXYW9NuRW10UhPd4DWFQvWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BNvm3QpgC5y1KErkY6oAyiRAPfwY8WO6zmZt85iLyHWvL0skA
	Ai0fSzElv10n6kRF/dXNra0PP0PDb2FEZfMDGnJB2+KWLBHnmNRx85ok
X-Gm-Gg: AZFdTZdNAOe+mJoPsnQxgjWPHF5A5gr+yUZjUZu/R2dHmUtox07cPTvpSWUepfbGP0h
	cFnjvzoxwhuh4SpiJh9zEfxoEeLuFhAiYmbqwUfOKxORyjSdj2mFLPwwOZmeVHREmvRIftsq9lf
	ZbXghc+SSkxTLxNxYUMCJXQMWMaF/3oMJDjdyDpt2m6DhoB6NDO65zthK4iH/hsi6yv3iBFtSRs
	szY9d0ye9L+qzpTxwfUO/9PyoSfCf1ZC0AUTD7asmDhAuy2G+BHpVwXLQZGMwVl1Ou4QZ8G/gjp
	YZiBVNAYt4j3jldyyA2Rnl9I3l5zClJ4RRsl/4v4VLu7sMJxppYMAPGnwoRvn3zZIQ694cMaKnR
	92eXRQ+fU+dp7eoEEVAQ5vlUaqtQ20i8JcPTi5o0PvAXUz7dStB9lYyzIzsuFNPGtXM1xLMUOC9
	J3nlHQ8JJfqElWZ/93L0de+CAROfEDFNwam80dgswp4b+Sm12qTr8GvNmLmcsfjh60gcJUG0wzo
	UMMCB2rzEGd2gO3OCDJmSfiReS6lDuVAR1H6S1IiNQDjdMmcENkXDc1O0glxaRsVIv3zu6UbUP5
	RFSlloNWKCGWhe7sNbbLxaeXFTczQyuOR1k29HY5Rb6CA0shhamtjBEu0iZNn6IfAhaYFzVXMrt
	zWwk1CWBcFUtWqU/ofug8485eOVG7awUoJJv3qYHLfhDc2j36I1JTIWmY8oz9BJiHvw==
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr818171875e9.11.1796238252562;
        Wed, 02 Dec 2026 11:04:12 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm641550325e9.3.2026.12.02.11.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:04:12 -0800 (PST)
Date: Wed, 2 Dec 2026 22:04:08 +0300
From: Dan Carpenter <error27@gmail.com>
To: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Cc: gregkh@linuxfoundation.org, vaibhav.sr@gmail.com,
	mgreer@animalcreek.com, johan@kernel.org, elder@kernel.org,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: audio: add missing newlines to
 sysfs_emit()
Message-ID: <axBrqKIPIisPtqZT@stanley.mountain>
References: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>

On Wed, Dec 02, 2026 at 09:00:48PM +0200, Andrii Hatsuk wrote:
> Sysfs show callbacks should return values terminated with a newline.
> Add missing trailing newlines to sysfs_emit() formats in
> audio_manager_module.c, as reported by checkpatch.pl.
> 
> Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
> ---

Nah, it's part of the UAPI now so it's too late.

regards,
dan carpenter

