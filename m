Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731208;
	b=LH45IB8tQwD3/9lDUVG4vcaoDBwDfIHWKka9LeZiCAs3aOxJ2+1UZjdNKkjB1DTfB84a
	 /MEiutKUxJpTBFzRQ1OH9PjditJsXmvnp11lZkmN54h2CCUugA3LNyIdddfWe+nbL4wy8
	 ReheOap1zXHqJ+vRXIwHjLhz9HEWiKZy8l/leaslaToy5JkRKvUlkSaWYmU0DpkhLUrKT
	 tjvaFYzLCBmDmpX1KHry4Jqlg26P+gs3CokjTIV499qTjr2CseMDfZ7VdXR0U/qbSev5n
	 Qpj5aLeq7MNJ13WN66gZaCyGbtxKl63hJAsPChcjFUC6U6WFAvaxJJWqEvkz/moDBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
	b=rkJfbF/VC9weuWNv6XouNuXbPgy5TG6fLVKj6TSKa3TUT8501NVaUXcllALElRGSNTKi
	 YO4EmZbKMVuXk674wRr36VZU+GjUPFtbg6tkPgwliRdoMNDH6QLZBJ9LbGvNWegEC4DhZ
	 xc27jnE1lFgOCMJtflebjUWXbsOYPtdYdxRYZmA6GDPyA1eGipNsHyVWbwVbYzUPRq57F
	 cw3mYnnZvDjBGiTuR36OpzQkqzxRD576/s6U3yJHWVzeXaTi+RU2AkxEAxKdHCXqbdL7F
	 A8RYRNB7hGGMwQxolpZDXsUH1JLNJYH5gUJMDMnasZavYU2OHKb4wexu30CZU5fnOXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Hcih8wX;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF822606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF822606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Hcih8wX
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f24950ad78so3262682b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731207; x=1799336007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
        b=0Hcih8wX2G+PbsI6T7TT+862Yy9yYxBVLTJp5V2BM3E3AFjQIKYAJYZOMp9bMw6vrJ
         yYsDdaqzrNOkKWeSFrKsPDztnreBiLXLoV7/PjtsSq40bDqHJ41wwdVbPiCW/39HGSky
         Jlkw6uhu90Qnt9yFpP89fHMPu+N6eZlhZy8ALbSsuA9Df6uMwCCX5ys3TZ/znIznWG9Q
         O4VeHAhRk3dS7t1q5yBGH+iPpvN5TkZeKILnBxvtG2Oe/xNlp8vRq23dK+kL0v3NhyBb
         gihSgTQUyYjYjmbBJu0tq3Hk5ksW/DPRKnXlUkmDT8rTJqUhboYW9o9hmyQ1A+CIgNYn
         tqpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731207; x=1799336007;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6/mMVpV1KgBioUoyc1+npBXyqABEudsEjL2jHjXu/E=;
        b=Jr7ibE+wev6PlfmpxiRdVauiu+L15SIGgP8hYFXhEcnhoee4D3eLjPvtCuJoMD/2+8
         yr0pC3UNS3zHvC+2XOrhbzZuW3/1wCFajnehnYSBhKBkKjbmnekKJ9YrF4UJOvT4h67B
         zcOCDmfxaI3TCTVW5gOir1aJKlqTbKJSMoo95x7UdhzeEAnpP+DjvjDvBBfxBGm4OcLE
         ZQk/+zVvaoYyhoiwbW/HHntwfSeb274v//6j+37pjz8H5dvGhkEuDJm93EbJ/UscNseP
         MkF3xc0xnUyJ+sFLsgfoTghGu5DMmrPpG5nQ5SVYFDlaOOZOUZzJMJ+a4WkPHnn9yr9d
         dM4g==
X-Forwarded-Encrypted: i=1; AL+hErGp2G6mnSOCOs99FcLP7J5oQOpzqS2MEWBJwuRbt410Bsdo07AakbIsQf3gWP3/mvh/TV/XAybn6CgAwUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpJGOcGxlTRclwN9OBAOxUFKAUe0ye2Gv88c4Wn2Mg7aTL2rwp
	YVIrgpUv0dvVLlB8mXBf14kcL7W74BI66FG/w6oqllTFUj3tR2aUcA4p
X-Gm-Gg: AZFdTZfk4kEhL5nrgcZVVLLjopElo0oPxAlgvnFgeRn/8QKDZac2HtHr2tZx0XVkjxa
	l8ewT0RT4DNHvNHY4JcTMw8nZwdCOklB/TuaZC62kiSCckwy5AIEbVlJCDf3o8Ef07+thhvTo44
	FrgGbOdax3OuOM1W3XgH4TPtGDxPJ/nv1SAKUgvmjL1tJZaaJ+Wb4BHUqY+ZntyMRuBHYHPqAbu
	0GPTTjdw6o2sZFdBT8Rx8jbl6e9ewbzfsx7wuiKafYO70elgwXybW5diAKn8uBGOLo3wmfhOEPO
	m0rtZLc2eDCBPpDgmYb5nlA2o7lc7N/18hwbz3TkpGkTuTuVZE+9hyv5WR5bi3s+chvD1xELIn0
	e2Ervgiu9HeUOFoEG9fJlQ3NFBjAYKaA2uBfM12fhZYrcUDXMfy3XGuHBlk1JeWmCZewqJAk7DD
	B3GLfQ5iIABq9hnCs7AyMWaN87k2o5Q/E3DNwDODDboCU/0oN4ZJVuJfUWmR2Z9GIdZ/TYLfipv
	DUkWZEAKyBh7w/5lEp4k80sSTO+kNvn5dGGcP4P6WmjRQK2sxPdmT2IbnefxKIlAu6jpPueLJUN
	zD4kwTRFSLo15tKzV3xLg82OoiXceT9S+PH8i6+cqBTSZrUoWuqNxMmz5x1CDJKl2e9wU8ldzsd
	jeewU4g==
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr23670926b3a.57.1798731207234;
        Thu, 31 Dec 2026 07:33:27 -0800 (PST)
Received: from oa-zhaochunyang1.mioffice.cn ([43.224.245.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm27667366b3a.21.2026.12.31.07.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:33:26 -0800 (PST)
From: zhaochunyang <z191396327@gmail.com>
X-Google-Original-From: zhaochunyang <zhaochunyang1@xiaomi.com>
To: greg@kroah.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <Liam.Howlett@oracle.com>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	zhaochunyang1@xiaomi.com
Subject: Re: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Date: Thu, 31 Dec 2026 23:33:15 +0800
Message-ID: <20261231153315.165989-1-zhaochunyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026123140-sheep-armed-cbee@gregkh>
References: <2026123140-sheep-armed-cbee@gregkh>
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

Hi Greg,

>> 
#/******?????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????? This e-mail and its attachments contain confidential information from XIAOMI, which is intended only for the person or entity whose address is listed above. Any use of the information contained herein in any way (including, but not limited to, total or partial disclosure, reproduction, or dissemination) by persons other than the intended recipient(s) is prohibited. If you receive this e-mail in error, please notify the sender by phone or email immediately and delete it!******/#
>>

> Now deleted.

Terribly sorry for the unintended block appended to my patch email. It was
automatically added because of my SMTP configuration error, and I did not
intend to include it. Please ignore that entire block — it was an accident
and is not part of the patch or any intentional statement.

I will resend the patch separately.

Thanks
zhaochunyang
