Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336578;
	b=IueMqT5EaQM8UjZc1gsLcKtMz2r++52qb7h5RH03KQXzS3un8bTZ6KufvA4fvs5ESdzr
	 cl5xPlaZaw8akNmrSrk5mSswFTXhOi3CNpAVkvuJc2CLf5CparqyQuqBx92/lk3qgIohz
	 MXyDmn1KoBzmYXO/7bXzYDhZ4k0p5zI3iO3F4HIKoqtyyjN+A6WuibpfBTIQp5SJTWvv9
	 AGLKDFklS628SppBTK0IuyZbnsS6EGSAvVQEyqvQe1vX5sPzfsiSkvZ3uQiWoW5L4H/pn
	 tU1pWXjpDe1NsJQYMxFENFSEwfEBue6NYM/DYlN+oqVb2XX/UWiKAPbeYNw5avHXiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
	b=nwveygfneM3aabe7ufQwOWF874ydPD2mtQKuRCPyoLF4QXJ/4iSMUNrRUWl5j8yKNnZR
	 CAVM9O4hQWbXa1XWEvrSfHMTTOo5Yat4AA29TaNhEl1MowPOp1MD0Aa9VTgvnpOCdPmch
	 1+YsgVqzjg61zDNk+/sNMLmIsSHYVr8X9G/L4l4hVHtFaFPX2o8YISA5WkOZLZcEZONZZ
	 3F0Nn3H9lduYtSUiZh8+CLgAbZ1o2sUzg/Ra160a0YYzpAyb5dUuabZtlAbaJmsDkP74O
	 irV8kwl55dqgUFIotF5gSZ8Z76vv/jj7CrOzPopetOuRBb9CQTD02ySVLmzJGh4s+XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D4606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9524f0aecfdso551077285a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336577; x=1798941377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=0GQdEF74EdixwVEt4+zqPckqIe9iR10gahn94wD7YASeb38JnnzrTuqjbgLJgu0mZ/
         vNRK46heWEpWOoXTCHMZuUN+0hKB18u2PNVtfr1XDOFd2MwQC0Ti8kox1aq2AlE63o7w
         8YB0NI/qNwzZVivKU3T1lWWXpMyU8mCGNo6XeOvDwQrckCgRAzP3CzBGHD76wxmwIgHt
         tnIFb5UTI5JBWYOkOEmdaytB3jBfSYUTvuRrIhZrnWWKw4n+QrctUb192m2/klaWeq+0
         C8PK2l3Qfi1siGvAnsKvOX0O4boByUdv9koGydy4hFNe1nxB6ft2aK7jewiPjN+clj3e
         y9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336577; x=1798941377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=N5qFvkFPTGOEbbowOymvBAZ6YXtt/kEbw4DV4HZw39RRqfDkFx2/BLVvLq70Y4HhNa
         KaYzkmUNYMFOuRlY1KNvGoYpS/DA4eZXCDcKFtY5+Av/03VaoA5Xy9CBr4IF+SHillHO
         fNuO4YzyA6y15qekPqzeUFOQSAiCt7yqrJ9epk8iXd43ojvxdg37Nty7ZMAHLZxd+/OD
         Cxf/x13ho3WpsbHyowOH8If7xMaQiJMnyhMr5+/GNJ/k1rHqQiKSoYpYdjDMTPoVTPsg
         Yb7TIFhVV0HDqzBM6Y2+7zEHStBCwjElWmew9Avmp3zyavTJQE2KOEOWydGd76PFxEhU
         AINg==
X-Forwarded-Encrypted: i=1; AL+hErG+VR1+oJaPe8VacA6xlvazpESXmqgFA8CMOrgsoQc/cOsFNiyAuBeK68P42UveDF8deA+yS1BcziSOyO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsdKOIQ4lDfTMmVtDwy2tu29YZUNsGrPp94YDXMZ+uvqcQh4nW
	3PKzKmF6qiZSVzftPoo+diVYYzhJ98nFuFYysNvKTh4YGgzWyl/hVlP74pzBBhmrUcw=
X-Gm-Gg: AZFdTZdMmh3F138e9bjiLDq0w4hUsEomjlbm2O02lCkW12+sZeZPgI+3SuAe2uwlbEj
	LggtmJfhcp43HoH8XCZhA+UYQEBUSG6ljI9ZjqCvxxVTmkwyLIMeGm886zm3h6jj5/DY7y8vhw7
	wP8fBUeibeZnYo0fwVLcz9vQEMWCSA0MU9Gv+yIabe+hy95/HRvnFnNawgt5qjxh0U8M+Qktepx
	KTxKBr0KrkmBDCZI6Z5Ck2M5oUX6NNIYzSMEDCRExbUK0Xpptx/t8wKscpyNFBqtWInnbuCBpAj
	odQn1XZYir+gA/VrnwDy+cepzh34ZmR6rk694elwYvFqsvf5pCRP9/KQAVyTjfOip/kWAc6zubT
	wgFuvmXokeDrbZ2Vc44zPq9h1523vfjPRwnUALcF239TtOug0loUBUwqGbW3Sw+Hnp3IJ4HoQAW
	RxXptJVeOAoMspBFsFUH4o6Rqo7NpXN4z4tQN8Ig4vx76ta3BxW4iwLssJQjZVMfyeWOXnq9Qsw
	uV7TpgZlraSnDTkGmc63ijfgGa+20JU0VKG4yFlPidSeOlMKohHajT1/nBM5us5BmU4VXvErWgI
	/qHYwkEm4h7vq7snge+Z83XhQpkOAyKPLTp6twKhMV5ZnMPPyxBEVOzrYzFdozYaAx1jqbjHaiV
	I59ALXnqn5WKGWud8Uzuc8Oz+
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr3168197185a.53.1798336576833;
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd18asm1863296385a.41.2026.12.26.17.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Date: Sat, 26 Dec 2026 20:56:14 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Brendan Higgins <brendan.higgins@linux.dev>, 
	David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Message-ID: <azBvzn3c8qHeF8is@fe-arch-pc.localdomain>
References: <179829001994.15208.2866272516152050934@gmail.com>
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
In-Reply-To: <179829001994.15208.2866272516152050934@gmail.com>

Ran the string_helpers KUnit suite locally, all tests pass.

Tested-by: Felix Huang <akafelixab@gmail.com>

