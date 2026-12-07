Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635178;
	b=Gr2NNorQwKypo2EfXbNQ+kNKQb2//UKo72Q0THQrNO5GHhBbdk3KbexpuDF/rOvGL5gF
	 HD2gQniSttMYNj4Ax1cdGtyifcJx6o9fJJebkuNoYR0yFFrAXSujiVlnt0O4h56542oJ2
	 kpXUU6rf6V4mvv5pbGr9yoRCs2zB3cQol7Dnvhe6aCK2/9duPtEXO9q2I2ybdf8jsHlyf
	 xwYrwaNA3ovYeK2o0FSth3Xoy9k0rmHsbPGy+forqYD9qT/FFVnYzB6WZXO6IeovHDykv
	 AW8EpPKivqfydf9SzP43+FL/iH7PyJsIhfRO+Vfga+RI4nV2F6t1EQzvOc6ShFUl16g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
	b=IGmDTBWMnr+lRsMwAIATVXmBoun5wtX0JALWxNwSSki9OMrDOTejPlmvYFmi8o94ERCF
	 N4XMDohXw4baPuaD7BYAQHNXpRR6VvOAysljpAJUD8WDGx3TFa4aY8x3InL0BqMHg5UTT
	 JkIlqOFaSvdEKQd1q6bDONd+VH8QrHKV5vB7BUz/qOFO1cHNzUsS0M0oXe04S9VRbuoiH
	 ZSTpsDen4PbzV4YIw/7TCfJFGdCABdiAZbKiPLWpKPWksMWbhpd9tZKwrBHuRmija/+ZV
	 DMUWlE/grYRerp+/E5x+H6AghWCdOjmh0/L2/m9x46BQD9YrOrbg3HNKpadcmPO18iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzAWn0Pw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2650A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2650A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzAWn0Pw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1700348f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796635176; cv=none;
        d=google.com; s=arc-20260327;
        b=cE1ine9w5yBoLA31z02bAmpeF3yeJmLxwdZLzAxyzU690M1mTz90zGYj9ox+XbHzRh
         gkiq2z02IgQOnXXb/3PoG+jZEGnTLUP+uDQAAfI1rhH7URCfPK3paLjyUuoySKw21l4C
         7bneZRHNYdz8j4SehyMRvQt51239s6H9t6/QdmX4s8y2bF+G2yDijUK0PI8AJAgcGGCO
         2VmVSE2IivHRaosmn8xt8UIXZstAqszBYUOpdO10XyjHQSQJ/WTjtnyhF2GFbSRV/G16
         v8iq3vh8LI+0OUmyvsTKptiT15t/JWuGaJQ2ggxN1y3zJFqaWxbr7c1+dOy2w0K2VyrQ
         nDyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        fh=ieMdHanHCW5f+E8wPjxNr9PeApfsyXkv5z8qX1suIDo=;
        b=V+iAD+4DIOv6j+LZMWSPh9ohjwzrx73zuGfB8Zr/jiuvm3r5bic28oWcZ74TVmWQhX
         OMrWLd0D4B3bSsYSTvnXuIyL8hiEdRIBgZeVCywy5xkAvrSaGFXXIfj0VGa13uNq8hDS
         1AZKIDZN/6XLC6uH1jmc0rdv2iAaIqU5R2XZfu/o20gym2z3DC1QIcTYRUO/sEWp+mQB
         yd8cJNM/TrEdt9aSm7Ir3vkEAS0T20DFK9vBjUwledPazOvs7wquDtDGVdcJI6GAFhKU
         w6pMmXXvP67gZYi+EHt/+4QD27vqcOxFvFkYo520slFt2JVqlEDZvNXwOHd3sy0ugdCt
         VTiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796635176; x=1797239976; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        b=GzAWn0PwkCMC7YFnFJ3SfcIWr0SjphZ8HovuhnZZU/bpQ9kEylyJoiPq9FRv1myY5E
         rOwi6N4uNC1f+yeZz2SULNFjCQh1bPCx9otRAb1kG4mn0eZCNuE+iCVqtY3IILzQExOz
         oNff54iYIcJ/pCIlqcqFjPVEUr54DAILM8c7S83UK3qoXrmiDuYVsEKjb6oVCLMpHIvA
         45B5DDoZ8+uORxjGDj5TlMcMX/lC+gzrW05gP4s0oXhx3xm2nEYKW7SqKMBtumOtuqRE
         ODh8XaXTtvJA0iyggQER5mf15KAv8dyz/1Qm7SD6CjJS/rDDOCnrUTe3Y/WQIZyxOPv2
         vm7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635176; x=1797239976;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMHBmCrsEEc3lDOULsRWrZKf0jkleqkmSZOIEm/jZZ8=;
        b=NdaWfEZ1a5PIls6TYnBd3He75MnCXIk4n4M5gE6i4vCnJyKz1gkliytqGaIsQ0cY6t
         6Uizl+pIa7jdK7kwYCexkFULwnSov8cdn2M/7LMMu9ugoJ6OC78ghPNzUsh5k8LISigk
         8IfUhiJZGu2v2Kg/KBuKefMMyBzwymA6vHNUuG+8Rjckctec3xQz0y6A0aXYDmunLgxV
         45xmRRCo5eKhninPvuyzzz8haOYmDphlNoOZNedDYkYHLeTmDabZNzvmEdMVmjUUVrCg
         svdOOSUmU3Nr5fkwCgFFOOX6lfDq8G6sP4EHwy2liNrX+YpsXYMOkOshAWQDRmbF3dx/
         F3AQ==
X-Forwarded-Encrypted: i=1; AL+hErHTYLbGRs2+C9I8pH73WO6/BPYjRqYGurqqOtc1Wqwkj3whjzuCmD+o58x/OweaDr0lMlagCAQa7DeYhJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXu9SB02z4oRHKieUdTCDIIogV4KjuYcnkYDKDk2p6ApCWo2tM
	I8dw0gz39BqSpspH+Ci4QauqqBKnk8OLlfm1GOYAqmvW13l/WZjV5DkfD6ynMKojDjgXpixRJG2
	P+F1bpt7ZQaWq9H0iN7LzCz4fi2+Nt+E=
X-Gm-Gg: AZFdTZdnpJctscxR57rTmFKcu6PQAU7KY/COls+DwPYZElW7yvAz/vsh99l9q8NucDs
	NohWme2/du5Kvv7p8M1CbCHZ6otYcRW1v26cshOhvvMg6I/HGj6inl4MLQkgOnb3Oo1p4mEtgQz
	rekuFHOIC5uZNAaaL0fxTtUAoJhPCpKraYKOyOhZZjSDgmn44HsoxDLnhwNy3iQE84YTyESAF5R
	I4F7LtDmTWOCE4pTt2ZGqkMtehZ6OTFY9YGUOgSSt0QJz5geOr1XyIeMOG2sFVE42haY6q4y8cH
	aRAI0NC3/x/y9cnsVZ1NPWwLRZunGt3bPVEaAZ43H9k+/GrLjBbSIdAGZv6WsZdgNsjIAsDikWY
	K/sBGVDxDgBBJAqYZIUepuxXugelp/+pfJN5R
X-Received: by 2002:a05:6000:3c8:b0:48f:bf71:2ad9 with SMTP id
 ffacd0b85a97d-4d1ea4b3ad2mr18108073f8f.41.1796635176306; Mon, 07 Dec 2026
 01:19:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 04:19:35 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 04:19:25 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 04:19:13 -0500
From: pdaejun@gmail.com
In-Reply-To: <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev> <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev> <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
 <179660664425.4484.6406670266454183624@gmail.com> <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
Date: Mon, 7 Dec 2026 04:19:35 -0500
X-Gm-Features: Aa3M54rTyOV-2kuCQBb3y2HF58yYYIU9TM1jcttnHXLzc_5kJycs7e92FckQzsY
Message-ID: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>, Pankaj Raghav <pankaj.raghav@linux.dev>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Dave Chinner <david@fromorbit.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 07:54:49AM +0000, John Garry wrote:
> So would that be for atomic writes whose length exceed the max
> power-of-2 of the the AG size and also less or equal to HW atomic write
> unit max?

Yes, only those. In my test that factor was 8 KiB (262142-block AGs)
and the HW max was 64 KiB. A 64 KiB write in AG 0 went to HW with v2
and would go to COW with the limit.

mkfs.xfs 6.16 and later align the AG size to the atomic write max, so
these writes don't exist there.

Best regards,
Daejun
