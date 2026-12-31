Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728134;
	b=h+ZQS6j7rDvgUFdGategK4p15JoZ4Rc+nyQSl1HN6woZXgI5un4gosn4tpynZl9q3kNz
	 Oenfq6VwGVmlYRYL5Wx2AtefcrypJhww8vt82wSPmbGLS4//Gv09JdxmPeIIj+g4Mnfr3
	 lY7qOipB/6DTroLpL25a19nyWet8ivUVN9TJOzI+v99guZxNLl8igWViDgqdVJxp2W6y7
	 Ta8vKNWkVfNE9dghNnLGSAYAE8AXBD3eFs155cTEu90YsHGIZaGY7ClfZGPq9+dKqt6aX
	 gTppxMEJUgN0H9AGgC1eW3YbLC76qvI4kYL/cpwaf6zrn642FR8IzjhB9zTj/yYTApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
	b=wKeTgqeKAUIbz1M49zYmKsx1DgKkMqUkpt4BhAd0E4pGQyvHsJRLIfm7K/aeONSvClTc
	 R+Des6sNbYVVzL4X74ZZG+OSmye+dl7cAkv+v0XLZlUrB1wQWPqAhidfdnyqfhMc222AG
	 30Gal5+MzHJeo9mwlPAwUcbcu8lNc/vpMwRnTQMBOGjABOBgYpMbLnjsLldrqkFN1u3Ht
	 4JK62eXkD3rfwHFRjauNvD8QJLIz3hop5p1/EMSJphXAsiNqigFm5peDu5Ho/bBVTrGKb
	 aFdXMyP+7FAz2UZS5DSMXY6sniTLtgVRw+gijkHg7LouBzIMe+BHmuLu0r7aRCXxDxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D0F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso50078875e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728132; x=1799332932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=Voq4SLzWw4u6N/jAhIGArotFB7ptPcePrLcd/mjULTPOiwMUBkVNGzfMHjLApBw2iC
         Z+dHeMEyNeq3PR8LghzlWRaeL3sIyxR9f/gBtgT65QmJWpqCK3gEnFXrnZuTJLR4iBox
         uoaH/iqWesWXIWmUWsC26JTpfyk9xtP46tcX21obKArub5UGra2CSUJwJ+m3FVGD/91I
         17+soqm32eJJP8q8stpqjHVIvMwViKCkStrryMORQIb8mSV8+QDlwIvYdJdwO9HYTaWJ
         zTNNN6InHgvR1NVDNMPgsXPwWj+xea5pMPHac9Q481w2EqA4L9ZTIJIleQPixowCTVFA
         X+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728132; x=1799332932;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=Fw8dwUQ6c+isbrZxlXaW0M1CgBDyOL16s5G0B2yISL6MH6wpK9qgnoee0vqWJg9Vdm
         /LKWYfT7tsGF/LiZrY+XbJ5kTJB9ezB9BbLxlLMDCFRdEJ0crNGxatQPsAkdyrFNikVs
         fh2h8TvPbtdLv72VrB2/q0VlnW6UBOugkNY6EytDv4WS8oXjVC8+ronvXZqOw8O1S01g
         B9cSu4lsSRmcx+TAyajkBbMJ0qsYQmc81ZJ1Ou1Ep3cMIbeIDKu+fJryHLP39KDkjZ2U
         ByvUDxooSEg/GMXdi9UOHWgCo9Eaez6OYF4dyt0Mx0OfNIj/tHNE/XlZGbmfQC8VYNtT
         PmJw==
X-Forwarded-Encrypted: i=1; AL+hErHq4kxB6utb82VS2sz0wgx4Bfv1L+SK5jbSG4XFqP4XFtYDNUNeCUya7r146E7aPfC8l8HAbWSdBV8FL40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSlgOtGmTXkwhezGLW41Mc3wE/+lUUbxQrknrooemZ/iFaCaCI
	OFfdtowYb4iyAlSBmVyPBZaGebSQsUBsWNuirdtaPtjUTaWYTozL9wrAaQnoF+7IOZs=
X-Gm-Gg: AZFdTZegmyTJVAKbxGMDyX1sTYxbY4jfiQjzAP+RNAkTt6MicnC1cDci4JhT591CPca
	yK6FoCjtWa2kiH3bBFUe6ciYW/suBTDB83e/BQcODeEFdfdXuft/t6+rDLxtzTtMqURP2lRLEHQ
	EVFdrkvNTm/VnPyO7ETyLSgHiGkgTehHW4It/ImgJgai7hiBYYc9ixa+LfUgIHJD2wyrLKQh+FA
	4YNL8ytr6b+ELPA2k0mBTYyLoyY/G455hDSMy92dqxCTRLPo6gMsg7Jm2msbIi8qYy3h4ErYm92
	z5jo2ra1PXs5PlMgewPEcfmgzOusG2V0+5LjfZN3KQwNHyQwIZOao1N3WyA3m+V+m6MEv9Fzqqz
	Q/rW5+GAZmv88UTZnQa29DTqAHm537/hH3cd7DJ9c8X7VhioupSo2o+tqrzc+6nmFSRWewvPC4O
	DeW9lS/Idi1xeYPn6ipeEIqz0NpSI0Uoo/QoBlr6TCneq0dEXtBEwA3M6Eg6QVA3VooLKJK8wi4
	qirWusctc9suJ5D2J1Wns80AJ3no5i+oLURcq2ul1T5Xuh+qK7UeopwvQwNBUyQTHD9rYVclPCY
	IIxJAfQddr1/2v/g33XJfaOx/QrAE8XdXh/TsEgUYPS9ddn0nSYiRxMzz9+gY3jTu4Pp57OlMUO
	wTMDTmmkJ4yMbcZpDF2S3C7qNyA9YvMALOrHjFP4qVVjQwPvRRRmF+g==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr468289495e9.7.1798728132168;
        Thu, 31 Dec 2026 06:42:12 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm606882935e9.2.2026.12.31.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:42:11 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 7/9] tee: optee: execute yielding RPMI calls
Date: Thu, 31 Dec 2026 14:42:02 +0000
Message-ID: <T8-RPMI-review-p7-b778e68696d3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Amirreza,

> +		if (rc)
> +			goto done;

rpmi_tee_op_call() in transport v2 allocates its buffers for every
exchange, resumes too. If that fails on a resume, the loop ends here and
the token is lost. What should happen to the suspended call then?

I only read the code, I haven't built or run anything.

Thanks,
João
