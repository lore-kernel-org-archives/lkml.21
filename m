Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522988;
	b=Ertg5sxZp1knSx5ukT7Hms9FWJN9uSzQL4u3zw80v8IsiatzkByKtDeoHzKDe0N1pHcV
	 RcCS7JdD9/2ZxNXEfitQlKoh7mW67+X/xiqjubka6H68srJEZnIxZqLSld84fOqrfeXla
	 aWUhtacpBBYPKZ8eYcoda2ZIfUF0j2E5Tnp3KeuUySOkLPUl2Q9duMwNhCiNMhnoix93X
	 ACWJnw9uAQkR8NpSxxtD54b6booGtDuiyPpJhFs3Jb9Ix9O2ovPUuLbTrPwBGVby0OHp4
	 qmSdTC4rreynoAbqFgbRaUPhVHcsDv20vHlSvsQ26XWHboayy2DyzbxlPneqdHCPXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
	b=elwPKj/oCKCEaRPw2PMGE6rF9iJdl9zldKJiK3hvLwphCSdd+BcEFhfZriOSPzihHqUm
	 VT8yN9P1T6Xbuj8nb+A3amBuDyRESihBfvVYaHeWLBnayHWLMkJvsesf/ZBn0aU1p1Osm
	 b5jWc5pKXy2kgQrkmCY4HdjYDxONPs8/zyePjGP8REtM9HxF+guOXKM4Fcs1KIrjvgwUT
	 PqWurdJqxvxKW/wRjwWIw76qYVXfD9IWkah+TtZQR6YM8KJ3yZX6eug/AM49ZmfcMbyTf
	 ximG9Wy0WuIakmsXuG1LM6uaB76aEQ9zZOgEQ9MCApTEJ04sTmUFg3ZHmr1p2WV6Y1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pv96/8IN";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08028606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08028606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pv96/8IN
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f75a56b914so336565ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798522987; x=1799127787; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
        b=pv96/8INxzQFqXHcTRX6tvnhqKtiEX4objH+A/SKUXgmi++4h6rxRwY+PKLvwExbHQ
         KvrFnn7zIoooTAOrslrCC2v735rsAqZCGwEicM2ZYVXgwEquk6VdOvRbttU9Z3ufvQ8q
         WpZil02jvC1s2/H9/xq87ijDmWmv8QIqOVZBaJEvcz5/I9vJcaVHro7NkLC2N2PBiSXw
         npVj01uAXpFNA1itVoV8YGduYDgLYsxWYtoDIs52RsIO2N9CZa0oxsHN4VyGdUoiEaJ+
         QRTwlDCAd+zJziMSHV20Z6ULr//yVkHkp5l4tjkQELLTePYIOQSRyB6OauuI8u4uXaGB
         z3dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522987; x=1799127787;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
        b=p/re5mfsfVFk2jht4eoH7weFMbd3dQyhitG1s/kg3KA+9as33wp/01fJ926KBsFTZj
         eWI3fM3zKiy1AwURy6l6lqQSi9lB2fDdVf7JQMFDNF9dQDWl1EKxY6mARBDEGztOKgNm
         f6BA7Wden64K6T6l7FDsR11mZjH4hcNYXT2iCp1l3WlDVVSXckwy6lSj5Vaiv2DckBlM
         ia63D6ElxNMQVBIjSeXQHlilSG2wztHFDVGFTw/8LujQ6fSXKJmStjyNUAWKrVFxQUUV
         UWaA6qfracSU4nxlieg5dLlzmwpGBZY3pDTQsbWMsdzPHpGXmV2mrROHA71zKMhGwyus
         xJLA==
X-Forwarded-Encrypted: i=1; AL+hErFB/MujcQPbcwzJ+Wf3WHnCt3AZZqk5Fhm6Tkg79pl2CHyUZZkpRa18SKBBVgKQb0xyJng3S79GdlVWy1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu0dqnTnrCd5Ba/zMy1+p8zt47KAjrGMPh9HhaMjV7Q5xGuV01
	7GAlU/IvDUVHQ8VFqQQoDa47aqR02n/WDBdB8xxWFflIkUelkKOk+AjmyXZc0rXYcrFBcpHfL92
	3s3I8E1VE
X-Gm-Gg: AZFdTZco0hA5owUBS4F5jVbtKHl2DPNK6S7DPg8dhxR5mG88HJbKzEHS6SCb+xq1oS5
	0bqgszvIimfKnXKfF6AYB+D2J8KzhpN96utTmcQ3k1bVFYwJhYR5IYpTr2Zfqyp9k0wWrGVKnas
	XocIZyrDD4HVNzu/aWjEjUDaPpxQH2226G0x7g24DGIUPUE0bbwB1S1rFfFRNWWg5T043cMx+kV
	C9g8lMYQR5wEPdKp3QrMHqxnilMxGHDPpmNTNdzt6RIeZZ4V1Gin2t3UtsKzTTdrmzBPIcnye5Y
	NQfte9xUd8GuKU3zjAXGEXLQu64tOPz9p1MOIS/FOVLqptF50zs0UqI/ND1WifAmGdLwSOBoenv
	yW9sroJvA3pyKkxaa9lquQJ/FjKibvv7LTYtq5f9hdPxxyvH8qR0O8rtxn5q7bfpqNsQDLivf+P
	1csq47LQZqmLuLWLx8nLxMTjDRGbZZJjNzMgX8Fzp8JwpDbo3TnZx/d0Txyiaq0Naxn/ts4RYUO
	UbCkK6YeVzUcjl4h0GvXXQnAS1ph7YzXW/Dq4RvMIe6AIPEd2oSWJXch7bc0B5fD8j8Cc6OWWG+
	W6hBH+ZWPUIiH6RAS195ew1ykAKob4RGWlo6PxXMB795RkdCtk7z5Istkz7sf9nAllYItsFniBF
	lTCvVZ8HvQyYlX684uKWvXKivEyrQxEgN1+KRZmQVZGp6dJURl1SP4SYx3yhqV/frIfHu0k3X9g
	3nuJKIS+LZ8KWOQrexhRTGd9aR2UzXGroDWWAMy8kW6ese+CrwbkmwSV0St8AlBJfhi5o=
X-Received: by 2002:a17:903:22c2:b0:2f7:2f5f:a04b with SMTP id d9443c01a7336-2f767efa327mr16717675ad.12.1798522986606;
        Mon, 28 Dec 2026 21:43:06 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:90c9:6773:5257:fd9d] ([2a00:79e0:2eb4:9:90c9:6773:5257:fd9d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm21587768b3a.12.2026.12.28.21.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:43:06 -0800 (PST)
Date: Mon, 28 Dec 2026 21:43:05 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
    Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
In-Reply-To: <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
Message-ID: <a72fe4ad-8a7d-4b90-9d49-1dec838d29cb@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <20261129212551.1812084-3-rientjes@google.com> <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org> <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
 <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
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

On Mon, 28 Dec 2026, Mathieu Desnoyers wrote:

> On 2026-12-05 21:06, David Rientjes wrote:
> > On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:
> > 
> >>> Signed-off-by: Christoph Lameter <cl@gentwo.org>
> >>> Signed-off-by: David Rientjes <rientjes@google.com>
> >>
> >> In this case the co-developed-by should include Mathieu as well? And then
> >> also S-o-b to be according to the rules?
> >>
> > 
> > Good question.  Will include the co-developed-by.
> > 
> > Mathieu, can I add your Signed-off-by?
> 
> Sorry, I have no recollection of this code. Maybe it started
> from some very old benchmark I did in the 2005-2010 era, and
> evolved into this.
> 
> Either way, I don't feel any strong attachment to authorship of
> that code. Feel free to add my signed-off-by if needed, or just
> remove my module author line if it makes things easier.
> 

Ack, thanks Mathieu.  Yeah, we picked this up from a 2009 posting from 
Christoph and have maintained it internally since then.  I believe your 
name was picked up from one of Christoph's final postings of the series.

Given you don't have any recollection of it, I'll just remove your name 
from it.  Thanks for checking it out!
