Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893479;
	b=abXLmL/H90u81ZkUhnyQ+CciXj7CK24NBvQkItHnxZmXwEpqdQ/tjWvgn7iyCgu+nBaR
	 1rfx16GWhyeKGx8RsrmtetZTlQ7udvM+yjbcuy9afSH3GHOGdwUGbJqElazbsbETAWOcm
	 MYKkSPWzREcVSyVTQ5xMAA+XZkBkKLgWTc83wmoOIUiw6tmFZBqqPsYtSEj8JP7buHyRy
	 ZA5++XNCx+BazUImFIQOtooQwf/9bC9udAMjsJN6es/Rq2eQIsq/YJVYltbzl1s2DAUTB
	 Y/qTmaTRY5Y/AWkITljzALIEPVHRXBExc1BTaSp26nCzBslyx2HGKowvFGHa2c3a5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
	b=j89P5veKBoJrhtqzsWoyWj9RF3ahxs9bt6uD+TBY1yMaMu6vX/pmIezuOf8stF1x4fqf
	 SYpcaKBZdeXQkpnhgRCXTw2KHfWuryWahPjvvGMo7xGAzXye7C0OU5XHYN0RDywJIofxY
	 M8XL6c1k/Hp2OU04mjXRzW5raeKhEUbj0/DkobFDSu1bRIiNCSmzZ14WyUwKQsQO3rGnr
	 bVBNkkWVRtM/xmsJXfDJCEXTt81qR8vWDI4R13/T7dTPBCC1aelcqXPWxutKvAqyaCfgc
	 y1+2rPxt+VUgsVkKhohqeCabGtJha7FO12ekviCCQYgaVucNh319Dx7KjI+wdU3uPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hntfa28e;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821F8606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821F8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hntfa28e
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so61765475e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893478; x=1799498278; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=hntfa28e935QN10+WBdsNH8f1Qbvp7CgGrSddH99I0hXjJZrVGDL5HSxrYX7lSYW0u
         8gOqGtFXAIe4F+QCpLuvu71z60Ztm2X4h/ttpBQURLoB6DTdtgxVQEv5h2ink40WLGdh
         xdXD5Wfd2Ay5Nu8teiTqlRS7T07k5WmY9p+IkoTz+njQZJtYC5FbadptChGwC3ZnFMLM
         DuF6LRzPabJQs2X+Se4IFjVw2FB8ui5euDnF6jo7Dr33Iiw6CACMkGoWTZP5TYux1nFI
         DlBYRVfSSaHdbk2hnFdBOulQgv+j+s3QBdhHrgaQ/3CF9xp58DcBaT2gej1vdC6JnSHl
         OQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893478; x=1799498278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=XTefX1QNeqh6gqjp/ThCsI6wpOb8uofe1wEyP8Lg+aXW5eLkZVIpcgdwffR63WI08j
         +8I4W1cRqTC+aCo12lMukXZ8F7hILbWEi+/dwgwiRe2zvs3IZ8+pRtxi9d0DF7ox2F0r
         aO1835O2yiRjEkPR4pgVHGo54vchfygVIj/3o1+ermBKBIOIKU6+/Vom87AXC59+O+hZ
         vZdr5IU15eCW/QhufPovklIeyTXnlp+G0o1qVDVMymFP6bMCRIzVwjl6ZERhVluXFS3r
         Avhv2YnaTmtRriYXcyqL4lSDjxjKHnM8uUca7qUiRnbZtcbFOALy/QxJB47YRohep7P5
         h/Cg==
X-Forwarded-Encrypted: i=1; AL+hErEooidaAborgs5o6FWxYsRr0leOco7djuLdCA4/IPPlxgFJ9Zv3RaUjJ8cqZ2S93KDmFSezmN71HPx227A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGi2VqC0/UcEJ/5hLQbddkB86eDgIwUlOtqUXs6SCeHDBhfNhv
	EKOtpEd1C0PsE17JqmJWRQVHXgIm2yvyF4YYeJg0XBsHuJDX3BCPABEtFgfGfPITXb8=
X-Gm-Gg: AZFdTZdCQ6RmqFKLBomRZ8SK97iGE2dWEwPNmzOerSq/Q6s7n9EVul6g6Sa1RHe6ujR
	9ud/I1PdJ82RODRgsTGOroi8F+Xiyx/uMfHcWm1A0j7qrRseeIiNfwHhkIp6FtVC4oEhptryDbX
	tmqLEyIRbqarYM9GvtQrhz3dbbz56zh01SGp4e37g+wwPAEbUfOE2rvnhskLZT+AjfQy7nn9OIz
	azUYwVZ0goj7cIDhXazxMCocKeIaLzEx8FF0Po5MLy6ZgbjWPgrh9wh3gLGGJoSyKxtIQy2pDGV
	NLbtOWnescqGlqm4eQspYGQHK76RlZsDIhY8b27uhnGDJg1pm1G7h5dRoLiB1Ae+29MZzkfu9iv
	xH2m2DWI2G0O1KKpAlgKcZSmUI6M6TwLOVwukI+apZWEONmJMtccUCkNBNZSODbKpjuG3F/JS0U
	FAEUdDC4KyeqPCKrMA/iVphXRjqkUagPfIDcvi3rKwEHChm4nn9csf2yDA9sc/1iIbmj7Nif4eI
	HRHNrkkL9QvqhUJDkbjTPgJjwvYOPevaDerB8itXa/ZK2vJfiSFlzNEe8i1ufcWzfXNVh/4UBWq
	oLqKEaLxqqWZd4Ppv7rAUJaX3HUXxW0CH2ZaAu4+QvR2CIf7F7m68GtVarB7HKkrD9hMcvRwbd/
	RuvlLb3x8rXRjZN8wAGXJM5vAneaqIYtqndZDIYuO1D8YY/BUIcLXCwiLQPRoVAbP1w==
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr380114345e9.26.1798893477747;
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
Received: from [127.0.1.1] ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm174181825e9.3.2027.01.02.04.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: sashiko-reviews@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Daniel Micay <danielmicay@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Sat, 02 Jan 2027 12:37:57 -0000
Message-ID: <179889347702.3847910.17073204027531256879@gmail.com>
In-Reply-To: <sashiko-outbox-295342@kernel.org>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com> <sashiko-outbox-295342@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks. Both points are correct.

v2 will read the sysctl with READ_ONCE().

The double read is the case described under "Not addressed" in the patch.
Only root can write this sysctl. If it is raised during an exec, the stack
of that one program can start below the gap reserved for it, so it may have
less room to grow. It does not overlap another mapping.

Catalin, Will: is READ_ONCE() plus a comment enough for v2, or do you
prefer that arm64 saves the value once per exec in mm_context_t? That is a
small change inside arch/arm64.

An AI assistant (Claude) helped to write this reply.
