Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776333;
	b=upmCcFNrRvBqaeYFWB/QVpdJJIjOBn2LEUjs+ubxoNPiniP/Lz3Ht/Q3L8kdQXQwc+ke
	 GpbdSuGuV+HbVY/4QqfCx0TJI72ajN1ENG9Dk25bEKy3WVuxNvF8FR1yEDTWJQgvzWunZ
	 OoHBOQ6rfiXFTmQ1Hm257e3vmaVGD/1zedA2DHhPHTR/nbEfIbQJtMfL4rSa5983ieFnF
	 TM58iORnt0BpYta5FyIr/X2ZANrurOtYgtldd+eCc/Z/5xCPexdRY2IGWR+ZdPMQfMrl1
	 19uvBAPWlcmaumGK0NteVAV3xQy0sqG2mCwdZteBz8KhskJ1yO6czHlX412MCNqnlCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
	b=u69viD0YEwBnIbQRJUdeWPsHL7w07pbp1dRixFLLx5Y9qDkN+itjDvUDZgPp09uCDspQ
	 sx4fnu/lg61xNmHd8UeIQelw53v/F5KmF6ZF5K/3MTCOqCZ62XlPE6o5cJMEClmNMwhQ0
	 2gy8YVRgDre3Op+hNXMKfVzmHjBSgFceXqysTXO8eRvMLifYimZaY2H+jvGVEpBuH5ULN
	 gtxd/EpLRq4tnDfqsiSOrLOIpkhvW6onJAyxMalfy9GJdug/nISoWfiRbalWkOOUUoSfs
	 IfCN7nR6aEZZhjYwbWm9Zx0tGo6wXSKsnuYKQpUGppL8217Jre91dU/TZaHgHuX3VQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC728606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC728606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=jCCoL0Ey
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso30167866b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776331; cv=none;
        d=google.com; s=arc-20260327;
        b=h14okJUbNQ7pf6z6kWSFa5Z6m/sKTak84HHGI/fPEVlQDI8zb9q9Hf++huUSjWU/A3
         qZx/C8GzH4FSdG3WMFxYBgovNR/WTPfWyCcLbdUzTCc6BjZWajRixYJv8FQCGhDhb5VM
         iZr/CwoOAFdg40JPLppxShkVfoAHMxmFxhxJybkBn7EP99cIRoc6MNDENpie94YONiCA
         BT3m7KRrDHH/x2jzr9wjVNDSA9wDtpZZijOpP8nJBCp6KL6sokxxZeo2O6EtrWo+k8tz
         iSvYDqfDxq7oLl4HBtQ02+AciMpQyLzpxlg/aJ14znIPNm+xgT3P91NKu/+5fC9HkyYw
         8z7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        fh=8+24mdKNc1783YvRiWZ73/AUZc3YrJ18l9C/KcLSFsk=;
        b=c7YV6RoBROdP3LSeVN6Uw2y1Z14EtuihmyWEqEScEy0jv5yg/aKpcAG5O1Hj30/LjS
         hdOaAYkIXPVJfZ/ZxOfmcNkz7Shyee4YS3IB51JEQ8dOZ9kDCArv1/BGlmJSrpaGYmCn
         aDKCzwycvMz+Z4ppdp7E7A4ZQU+FPsDT6Q8FF5TNcqhfVGFD6rXF88X7fwyR8j3G1dah
         EnwLlhrZ9OxxKrgIJpFwZMerl8PT3pjy8j0DcnBndrfI+oEYeMGzfnknPxEBvKwCRUVk
         RG5EDIE16jr3aCxE76SnxeDabLbq2fRZI/5K2FcmuOfBYRxhbgUqK1jqrSkrLkr+VzbW
         rrvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776331; x=1797381131; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=jCCoL0EyuFVCJRED2nPAt0/n/kqRj/tK+LHSKsvEeb/06S/m9zfEF5KRllt26JJ+99
         2ndBw2VGnkLz7zyN2UaJ9OiYNCIKubb2yMRwLOZHuTBEnjfqz9vzHGowGlNfu8eXp0bP
         SfI5L16Guvs86uOHT/WZ09YPJBJh1Myb0rYTXEYaMdn4OHO45NyjNqie80OASUIV1Gdy
         9ehE0hZe8Y1K0CoSGabm8lPid9ur9cf6HC3uuPTwPIOBOL3OwgLy9wyA28Wlfi2VLm6a
         OZN0aJK20qzgWXwVyTHhWsIL9p3XZu+xGPkImJM925CwFSvyWLgu4Do9hwkRwHTu+OOq
         lTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776331; x=1797381131;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IIlNDPBgtJbm2eMHSdEDa5ar8pjBJd0HMCz7EAZ0Jdc=;
        b=zCaBwiWdH01i2Jb1zm+vaimbEvKaXO8cPKrp8aywtgbFdRn2VCAGvdSZwvO7XL6V9N
         CIR3MuxbQ1yi8CfhlUkrkvJwSbZucmEiu/ed/tPB23T4iIUPp+dIQnKcNCHq1L1WIn2k
         bm9Wijr4Xs2TciZVCoM9Ha7KUakTc8XCAfcLqgnQCyvDyEnUgNRSxyfDxfTtHfzXueC7
         zwkA2D4DS3yxZnJnMY4WgLZIu6GNZi/pce5xgDT0boJjS4IJdQzGID57RbGUDEgvbYgw
         GOOtZmQm29MxnCzMzxXxQANg+RjT2d4O1qCLQZQVMMM1CCeMl8PMTDkr41+NYY1TJR0O
         1xlQ==
X-Forwarded-Encrypted: i=1; AL+hErFrM+v76NG1V1GkXm/4O05ilPqXvhV6fI44X7GzLKGIGlAeMvPP9BrqfYMJY4dwicAwXyCsAvq5lKkJBqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GtRdKfUY2z+JsEtzWW7vCZdufQbwnP+qYgTcqwHfBynAda/3O
	l4JFP11tSPQ2sslXh/RQgQRliTm5jl1iqV2ymsGOMBM6ajQdrlasT4mAcBzOht6M0YRZS1L9zP5
	v6SlxE9Brs/A7KDQ2pqB4oIvY/xnAPePKmobXaSL9fw==
X-Gm-Gg: AZFdTZe/5yGksePCMokGW8tGEJLhK2r9fXgs5VU/YbB8e8UjYRKIkClqyYS3bikZln4
	28OyZBF9YlkT75/1lGapCtnT7jT7RXzcapyRtFPx6e714UMPMxVnMIVQbzI05tAHBgen91oFHCm
	PM36Q9vM1Qz9+TU23TeQ0tEPplLv7HePhfzuOgrlaIDNEMVS2L8iuns1KobxCxCDkjURe66Mfm8
	SMjG5f5GGokR8bJ/bRPHcnU0W3SASZ6PZyDtGkGuzwdnqfSmyKkbZSy296jpDQkjPhmQ9hMV/fS
	XOUVItlLAKSrwL/C6h7IdZDIaEVkw8qIReRpfYHoWGKysYFNJf52DTcp/QsbraIdhlo6dYqdyl/
	OCQ7jiHDEQ8WJjbAbled/l22Pe15pNOR165Nb7Eity9Dwtul1SfaL03+4cRVvQuNt6D4RjewCia
	bhZIcwhHB6QP4iUuyQw4UdnSuDjnQ=
X-Received: by 2002:a17:907:3f0e:b0:c55:9a54:403e with SMTP id
 a640c23a62f3a-c559a544275mr28463366b.15.1796776331232; Tue, 08 Dec 2026
 16:32:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-6-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:31:58 +0100
X-Gm-Features: Aa3M54rcLk7755Pk2cgqTUjAUcP0IFF1CrC1xPBIhMY3m0GHPCD5i7TmkEh1aYE
Message-ID: <CAOJNxR+p1t5eVKLtM_dCrh6-DGjFmvJnNq5918soMLgkQ0UDAw@mail.gmail.com>
Subject: Re: [PATCH 6/8] libceph: reset the sparse read state when a reply starts
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> It is reset from finish_request(), for whichever request finished on that OSD
> and from whatever context: a request that is cancelled, aborted or
> completed from the osdmap or timeout work while the worker is in the
> middle of another request's reply has kfree(sr_extent) run under the
> extent array being read into it, or has the state zeroed so that the
> other request completes with an empty extent map or with its data in
> the wrong place.

Reproduced.  Kill trigger, plain 4 MiB files, sparseread: the base
returned 40 of 599 (crc) and 944 of 14604 (legacy) reads as 4 MiB of
zeros with no error.  With secure, with slow replies and with
512-extent files it hit KASAN in osd_sparse_read(),
prep_next_sparse_read(), ceph_msg_data_next() and
ceph_direct_read_write(), and a double free in
ceph_osdc_release_request(), then wedged.

With the series: no wrong data in 16067 (crc) and 16041 (legacy) reads,
nor in 26018 reads of the 512-extent files, and no KASAN.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
