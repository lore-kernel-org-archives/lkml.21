Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592840;
	b=bLVN8rKGbJfiYWbOEyZMM2suSEfuikk/wWOou06gWBdnw32pTGrccnoAjfqYNBv1bctk
	 zhynZlhIFvOXpPSVMLzbAfwWv6Fm1Mh0RKDvGURbNXDE4OuUnT6dZZFOa2T/GeTZe96cx
	 ZY5CtOJpZydzPWUoGLGP4NUovLLK5ZNPPLbhoGnEkB3eW7bC1X4+Vqb5NerG1N3/GHFMy
	 B081GapE8EznBOdLa1bZb12cBCBq0PW5mkRKhB0rmYDcz7Y6+WfNUOrXefzxlLL6bcmaf
	 Ps0JyFQfNH8SrKGmCbhykLH4mA1JwSufCNK7IW5iZO3vAJM2HR9G513qDVTe1q56xKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
	b=Keqv9ZLDXqRD+h4Vgl6TXXUwqsl/pkurft0I7CROOukQxyiQ5IZgCbhM1mff0LO57CNL
	 xu75yxdjcXsjdx21HRom5LZdoRRqwrFkOSoIQg2LYVz+dDC+Th2T0vXPBvl3AH4/+8607
	 KLvtZS/TW7fAyUXQu5bKfpbE4zC5VhL51F/xI4GrROzuJoX4MNS42/ljcnwTS3P/KgtZD
	 UjDS4skv/0xb4L1lXorQkIVZs/o2Z+41h1Xg223yvu9uKftChRir7NNlEMYWtRGfo9nAX
	 ZGwdide9PfOdfYCh14e4Cyfeeb25krgYY0GGoZFlmDn7Cco72hG5rSmasI39lwE++8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rMBG2/WR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3EA606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMBG2/WR
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-86628f432easo767556a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:20:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592839; cv=none;
        d=google.com; s=arc-20260327;
        b=FblrnAblfFeD9SPFxGhems96QX4RO7srT8yKTDaKLBWRKd0Hocob2M8WYMEgXu3zsY
         zocf74Oz6EMwCQOMl/mvZ1MMNY6wfuPnBBzerxikXx/WMiVNN5Xcy/MiCyo0+4ocHA/b
         YHoQNl0Apls8+QgtMKgMw3yrh7Hu/+4WIyxjPTZ/dGKhaBFMINJZjI0bNtPg8ZbHkDNd
         L5QFIk/olPksI6IZdrN9PW3EzrpMXDO8IEQdkcZHykUMRNLN+KrmkkRy5hc6P5be2tBk
         pNAxFGoSATcYmDaPY2+vpmk/d9C7ZYx4yFSFIX3+UKd+e9Ob/egTsy4qB+6xOcg/gFuW
         Jf4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        fh=L1ei4bNQ0a/Ii9lqNkiKxV9/4lm8P8Sgnn2e8aiEhOE=;
        b=Q8QXXZkpbIXJzevfzNgztFLCOnf8AxY+1N0GEacaV28nGu4F6l9HzLDQmAdC65t1vj
         bm8ufZvvAfRtelu78wJ+N0b16MERMSxmVSN48Z62vwqTcd6ZZnaBqGCnL1uSuF19XQJg
         iglKQb/XcCY+wRGk5AdaDpDsCxitxqNTWhyODDxnBOQ6UT0QpJDbKubQ3fjHOwNPPFha
         iU7O5OzHUDm9O6JL58pvXfmmkGbP+9IOUj/ezhD33A3CG0ZFYomx7cLWNDIkMXFnG1mV
         kNly0HZO8WVp+tXwrvD6FCpw5Hgg+rrM3un9NUlwAuDDUUWSiysJGGx6EZmubE8XcQBS
         G3Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592839; x=1798197639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        b=rMBG2/WR2G0Xknudz0USI1fc5T4j5uGKUwuOrRnvG6jKeDbcaprRSo9eeaiomlpiJk
         r8Y2yvJSRDJLrtgsRfVSQFtFXS/GSfFlQr7mJJm3kzfmHMmg6mGE+a+ghmHCrMkacNfO
         EQ9cS8DXllgCSxC2V1fJK7Mz97ANziMi22iVfw68EpF+f/ojSisNITv6J8XieUHY5rr0
         ReSKDWHrTdhJZHxH2CdT9cRVtoScmF7InPzLgGKu4L3vvoyx8Izxa1EkIWjmg8DOX8ND
         FLjjznCXLcQyR4IUn3KW9RCV2otxVZtlyfjxCx6qyWrui75IsDWSlyo6p97f1wgcpy/r
         MjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592839; x=1798197639;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UklnuQRVw38lrfuSxY68EOUVioXquUPhQYte22rDDkY=;
        b=PIjAGlOrVwEpi5PZ9QUS/JDVV13DAfQX9sTm9vecmKuen/x718qqkbNZ21ypkPbgss
         EXXRq1ueKA00BwRR50dLbZCaqIjgj+f3IKQa6zdBorXdF/b3zNjOASn+LqJDSnS4iyNK
         anyGUab0p4hZG7V5+5wuhqBkkQH+MJbfiKaTUFyw59e6VwJRtYmhGr0xfqB5QOKj1PgP
         zTYRBJjb1GgWPlSg60eKrwbX9aNcnddDyi8nlEBOVnHxtjJWIRQco6mKTxUj3x4IXqZN
         Lvno3PDQvOfc8GoLSYa7zKeout2efCSYX8osflZRguY7Hrx/H+NNcbVeXJ0Tm3lTI39b
         rbww==
X-Forwarded-Encrypted: i=1; AL+hErHF3T/HBwzJbU5GR4fyIGzAl0ppIZHuWEY/q1k4e+Sh4414Dt+ZalztfOcFgmzJ2/l0HN6Nlny1/fENCUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv6R6ZrKnmvXyqSUG/jwuyUWEivHWNDF8++zC4befYyzDTzTAa
	/k3QAfKw6//IxxKBenW1IIBhAWFdOanCEXS8QEI3po4Ltfn1OFhjnvjiWrmfvVeeYi4p/4S/wH5
	B+Z85eBHIDwbqir+zEXpamQGppj1QnvA=
X-Gm-Gg: AZFdTZd4kcvbAAouSHjjjD4K88gpcQMA9Crx1h6wND8G6IOypFNFHrTCLW1nl0Yrq9V
	yi85fgZiOaK7zh3scqSoYiAgeWDC7Z6VnHmZLEEg7OwRn1qkmSnAo1BqDEIJJeg4A0f4IJlHSxq
	qZywpGT92O8XKmIbsEn8msrSUtRhocURLbzQSYHu1ZMZruBSEWn/73tEP3aiuycMLFXohPWB4Lu
	m/s1+F/5SwCIhHbAXbjBdKFd0ANcc4bzeDP2mzSbK689xKqr7Hdft+EjVgkunPeSfHn4rRNHmYy
	49HmuQJNtXdiFVBm9VwaUYlVUgCKEcJlT5bX+sSaducPe9pkUy63KZfcn+9wQMaq2+eXGuCiRJL
	Qa6HgCllrgmi8ZT4ezL7AgdhgxOhsXHrFbjwqjhE79H43Hu1os55C6/d028fsGadMn5pd5ubX93
	6aot1Qy1qROtIcedEGvJ8hm6EJ6EJtcqnoR3FHx7bmJrhUSendtKEFBxX3eW7QeVMUr95FN5jsq
	n0T15MrixAsljQJ3QEVtw==
X-Received: by 2002:a05:6808:50a0:b0:53c:7298:3591 with SMTP id
 5614622812f47-5826eca43fcmr3604259b6e.1.1797592839499; Fri, 18 Dec 2026
 03:20:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116185810.82581-1-dennylin0707@gmail.com>
In-Reply-To: <20261116185810.82581-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:20:28 -0800
X-Gm-Features: Aa3M54o9Sfu8CMALHIYtGVIGh0q3bonjceNcfhE9PePF1msJ4nsV3pcdszVVa38
Message-ID: <CAGEkeHdJgOTr+GiqhW0z9s0VpVhtgvaJRNRQ-G+eky8CRKw3PA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check RLIMIT_FSIZE in insert range
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 16, 2026 at 10:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ext4_insert_range() grows the file by len bytes but only checks the new
> size against s_maxbytes. FALLOC_FL_INSERT_RANGE can therefore make a
> file larger than RLIMIT_FSIZE allows, while ftruncate() and the
> fallocate() modes that extend a file fail with -EFBIG and SIGXFSZ. xfs,
> f2fs and ntfs3 already refuse to insert a range past the limit.

Ted, gentle ping. This has Jan's Reviewed-by, and it still applies to
next-20261217.

Could this be picked up?

Thanks,
Hungyu
