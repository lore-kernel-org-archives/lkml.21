Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063118;
	b=VY0vlRnik4V7NXxLb7JVrWBoUxsdHYHWEIZCrkHzHSfDU37j8qylJJMJfTZjnFNMsoij
	 gqBEJMWa3vg4K2ZOIRrgxpUGSQs4w/PCNC0qvM4B6SbABE7dcPyLopQQSck2ooizswpDP
	 2miBUL7ofGKzedhpdC6OtUH2rv8ZL/mqmTgHGrwSrNbmJB6nyQTCo2b/REsX01vRaIcQ/
	 k98ul02aaGRcpa03zHIe5CW/awg6iEqeFX812qmAuG0iKHyTOcb7O4f2KurJ18cCv1ITP
	 IlyRK2hN4zp2pn/RtaTKbamGw0CjfdWxm+PAaQAx3W9M7iAN+wApt+/XTzO4mQoK7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
	b=ViiNZxBYxyEqPlpFp0bub0/DiVTb/jKxkCR2jNp2WEzxDYoCBGKQmJd8EXvF2Ib1tR6h
	 CeSnYLCkC3WRbLiiJQO0bHbaZvPwQ6BS9Czu50lrJvw8FclqI/Yf5cispASXAU0LdVet9
	 MH9btIWIDFbD/bepu9YlqQcRYzBj8BGyQHhYyjNjldlcxmBXZzcUND/4HYqGGWZbKvEKo
	 qXBDLNxqj1ZfnrXcSgE8HKpfQ27KbxN38LvFGlobj3EgFdFTU5WhnubN+0Ry9NIprldSZ
	 sxourhXm00yi8dwXMTNxlK8aJraJmquLV8ZmQ3nYiNdRY8TmKqrOCMZ3tcD0rNTVJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DDC606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DDC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4831527f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063117; x=1796667917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=U1QDNz+fSPQlfydAdJ7g6HkbFp0g6r1y3ljg3tHNeuJs2oSFlIlC86s9g1scFsenDS
         FEk3HzEaG0XXe8ec5gUP3AieeDiHtMv9IXsusmSluIbM9rD88W3YiN1VORmlKWPjxyz3
         GPbmbBTMdekCkSREqKYpd5fmcVS5wxm4S4sYT5BIvL9t0m3k2TxXatUjrWW8lnZSFRwe
         oJ/zXDQLvXTMl81Pe5Dr3ZjZaTQCcRxdOIc+Qjz90KRJkdOTMQ9y8TQy2HXDwpoIhRPE
         T+m7hlBX6JuT5hBOFQa0NzlmurhEdzbk4+yzyTG+OBbeT8/VD1DJXKeAH1LkX0ZWc0Ic
         C4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063117; x=1796667917;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=kIpCa9/ejVyaSKI0P9aJmnjx99c26Py/QF7t9J5cmsUrmwS4IvfThVYi4zGVf0fY+L
         tu4sZm434j4TQtQb3+qG6Q96tEPFL1v7NkpkQqEF3GPxJn9HQTEJc4t0GUxJaUeHDrxA
         19s9n+urK8NCQV4tapM4WBSsxDQKoGrEfD3jR8bxU0+Ek3Uf4+G5knNFEHNuxIttZcZM
         jrIlxscs4U5FoH3XLt49RqUcxVsyuMjwvjKntfHlA+fNc5bLBnGfpM9ml5CZZMvvVaDD
         4Bge3jzDPRYoL1GaIEnm5lKmemds3BqsFsEsLmp7m2CDVSE5CdxlEy7WmLA9aG6UGDrZ
         KXWQ==
X-Forwarded-Encrypted: i=1; AL+hErFGDj5TjbraC+uiPGc9ZhKrT4O8R2c+nM6uym25fnx7icfOQ44FNwcc/5pALhKqvVJFbRa40iFquHiruOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vj3PdvbxyySiqM0E/BTp2SD8pkKflTl7kHChpWosp2tC1YCit
	X2Q4LJpD/Jb/W+OOH4BhdRcCn2t5vNvKhMPQ6TAXM+jBP1YmtaJqp+97RiKX/akw
X-Gm-Gg: AZFdTZfn8hUeCTLfcl2Z8zgMYogStFX5AAJNZVF5LdOD7LVPYNR7kYOzJUWEsfK2NsK
	GF7Z3eMTsQpHWskU60ntd5li3PmVUkaF9WTu4Y+SnxDs5Wj2TcSmmLkAv4UXeAM1hzUXIOIbdXe
	Te2uO9jyvN0y8VkAQ5vZOV0TqD6ngeznNiKghaEuELccqisFeNNTlFBIPNQqdDHcWy3EaV83p5Y
	JQfZUb6JLUmiS95Fz/syiUxA6hmIKjQJK3SJxGhhGOC2EEAj5cxD4uUq4AwNLpnpRtWR+P2UDg5
	CIj8BepA0gAnGQkom4zOnQ7adFwKifacpNv9FlSaRGv5R5UjJTHjraEtGe4oHxTxNvHOj4a3OtR
	mfwyVh2DDwKri8ndsh9PLkP+iNgIrHnP9+irLZP8fIRAaUDEv/f+kPNnwf9Pj8d7u2EhXvnP7Bl
	Ehk7XndWlQ+DugXy/UK2E0PipGSt3cUwlnX3Oj6grSsBCdrln9I7mAzT2IWZ4fik+x3niCCgVaA
	86Oo3ZGwb0pBj4zzkpHzFn3i45RTrHUrMO2BfLG03YAcoKK5LsJ8cpJkrTnt+U5wvnOUVx0/NEj
	0lP9wAw4XcSPJRfNLSujkyzPRkVBYrUAOjgqXd2hgIQE4adcYQ3pGQy96fVJZf57ahVM5rqmCSn
	l/v3wsQgkHXE=
X-Received: by 2002:a05:6000:2c13:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4abab02d26emr63453627f8f.1.1796063116573;
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm82655485f8f.21.2026.11.30.10.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Date: Mon, 30 Nov 2026 18:25:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Coly Li" <colyli@fygo.io>
Cc: "Wentao Liang" <vulab@iscas.ac.cn>, "Kent Overstreet"
 <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH 4/4] bcache: Release the cache kobject when
 cache_alloc() fails
Message-ID: <20261130182515.5a196fe3@pumpkin>
In-Reply-To: <aw1tfczkIurBvyEr@studio.local>
References: <20261103094627.1289665-1-vulab@iscas.ac.cn>
	<aw1tfczkIurBvyEr@studio.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 23:08:20 +0800
"Coly Li" <colyli@fygo.io> wrote:

> >  	kfree(ca->prio_buckets);
> >  	vfree(ca->buckets);  
> 
> For the above 2 lines, also kfree() and vfree() checks NULL inside,
> normally I would suggest to check the following checks,
> 	if (ca->prio_buckets)
> 		kfree(ca->prio_buckets);
> 	if (ca->buckets)
> 		vfree(ca->buckets);
> Then the extra function jumps to kfree() and vfree() can be avoided.

I'd only do that if the common path has NULL pointers.
Otherwise you are optimising for something that doesn't happen and
stand a moderate chance of a mispredicted branch (and likely() may not
help) - that might actually cost 40 clocks.
With luck (and a following wind) the test inside kfree() will be
predicted for 'not NULL' - so you only get the penalty in a (usually)
error path that passes NULL (you might get a mispredict on the next
non-NULL call, but that is really part of the penalty for the NULL).

David
