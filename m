Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123460;
	b=DX5hMov5AjHT918yyhVSsBEKCKDnlAx2kyeKdeu2WD9lbFSIWYd+qUV/tZC84CWR5vnv
	 y5xNY/aSOaa2zerCg6tlInu9tJKe+q/E0iV9aUsAQZ0nMgHpG/5GDskbLYMBLV0cnEZ0i
	 vtnKxkqha2aeI1B4aGj6KdDqrJzcoIomPDhtQQ4sPySjBi1fr1VBRGPjCBxGPpHdt/cv/
	 9LciGScYSEgkjV/fTIt5muQNNiu9AQHrg5k76UunaZ1vFEa7Dcjyoeq014LeYpDOpL8hI
	 yvORMX2Buetx1KH+JubrDi1zB7X6VmkMuI4mcH60gU0xR3rpfo1ht9/bk/XoUHha4eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
	b=KEA5UBX1HI3Ky0vW5yTGKcRDIu3RzZW+5gNkuxIL9p1C8x0FiYdZ88gEVtlktQpGWHBc
	 9Y0+EC7Y7YtcjKsIlq/lpsBlCrLXB8h3ujTlms7dH44SWDOS9EUW2R/xXrJbzlBlbrdqC
	 SwP2mr7t1obwglX6b2fMfJHTGRzDMagEM3xwvjjrG/eyLbGlq38ZkCdT4zeuOGHJ8fB0m
	 y+HwgHSqMxz9jDNO+ACPpzQYfJvJNt5sk11kbbCBt/drkfyuxMRFN6ua2DRFX4cHzaD63
	 ct1iTjGhm97qAjCSisFLw6Mok4FSA9Rfy5U1X+Ss4p7s0y3+qMCKzXrdj/oumigDnSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHjod3+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A1B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHjod3+2
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2efb7c0225bso5770395ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797123460; cv=none;
        d=google.com; s=arc-20260327;
        b=gG1CWPbII2daBGH4ImPJuWaphVJExrOSVwtLW0Ktz61ZQ6OxniZwWuRi2Y6Vi414bW
         VxxE07bLdpMibqTaPBq4balAMhSpktof/EJ/ax4AQ8C+7SxobbrDuyrb+0dHUO0pq2xI
         gs1aW+JWkUCVX1/dHG6NOLXOIwCxOn2uj0pcQ5mZiY4VZoRJgfG56w6ArMO/rtfQuphx
         dwHd5k8GG4r/QNwagQhwW/La7kPidoRLC0utiaLPoXeZlprtDZFH3JUQloR0+Nyo5j6C
         28LwU2J9DImPTcZl8rBPMWErpknBOmGLrdYZX2eBF2OkfTqD+eXBbY7Kw22Cpl9N33DA
         aseg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        fh=CUKQBinHPFv7Zf/ImNAcVVJSXkgTI3p9hJ9ghjYvpkA=;
        b=sav48J8RcfHAW3BYmsbAtRUaBWyW6g7fvqH/iGWdlnil30+YlWtphX5A4D//fn0t8i
         2SmS/cVE/ZOv5DgfXYHXkk01gEUy9YnjoIvo2VEDK2JtMM/Pc3mPlqPUoWh0wsl3Oyuk
         wOTfKo4xi8kK+1ue3Wn1JmKft0Sf5LoK4vFRziAOVwS3hwPJ38bzOAio4Qk4yMfe3KPB
         UXB3eQ/bHc4TLphGcOScRlXTePxDFaeswYq+XEpdo6A2y76sdJNKbAoVREpR3YVqYW4a
         aQ9MYYqVm8RA8bz3HEY/a9241KUSIB8N9BHxdmnahzNK7jgkaapogUJtwviOvNtoZb6u
         m8ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123460; x=1797728260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        b=bHjod3+2Czg+C7RYjtaZCXmixmcSW8vOwu/4UCVJhwgcEiPQR63JiDT8U7z3hhgjNh
         mBN0yUCRL8YsYkVsKWNIKupLKNPg8luU4coH1dhQz2PpCH1krbIUgT+DdkN7w5rKgNJG
         B5I64bROnWOb+tN//6Vxg4PQVCg1S2vQ8dOi7OLLYGArfBpIf7tesSAnUCUkUP2P7tvj
         Le1rKbSFRnfCIjyhunq5tIoVSb+jHZaRlp+jfn+x/Y994ihDvr3HgfWUB07epqm6QYps
         xdw3YVu91pTEEO81NmxxWBl6F6f0PujxkZFQugqUuHPKZGtZM0vSgGpZAoUzmOQhvDW1
         GDKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123460; x=1797728260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vTetItOCxcpKnPRmA7RLB5BUcLQ0WCdHERQo9oVdX8A=;
        b=dqW8idC4GGYnXesNHaq/4n4sBOTXfy47f0uPBAuyQcoyv4tv2IjUyaqlwTPmmcPmwa
         kyggnhRm5xZJTzbAoTvJ/5H9Z9EBJo3EUaDayzWgNMcaP/9iZiVKDntCr/wGfR/4Z2uY
         m6ods4tw1GMY2k3si9Yau+Aw9wuvlZh2DT9AbtaTkVVMKZMr/l9EHLeoJx21MkfPkG8e
         E20nTP1XEIyWd4ubYs6KZTEVoJw8TV5iPb2KPp/P8tTIUhICowRIa3TwHe5CXRb3LhCi
         qXpzj4q0B2hikUMwJFjRnvZmz1ZWjhWtfXHBUqj5P0ZHJUcEJDTLcLgXvGnVD/CbwcdY
         NHqw==
X-Forwarded-Encrypted: i=1; AL+hErFMOqc4EUrQNsNxxWAMkW6cfkrkg6I+EK6DXA/Zs+Ao+i0gnsBX6oAUCrorI7fkI+eT2UZmju5ZOwj4Sq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw+uG2ESAEy6gtwOwyvFSuOQv/8IQkwP3sE9WDS6MBqaNTj3Mr
	qC4TW7HjXDluChQdPbZ3LPL4dvqlhbvv7/I7QLcnGo4O6dl36Z1I5APM/qMop8BL5bSaI2l8rqU
	dEZfjhY1R6/WkmMj7PAx0MKDnYyoMHoc=
X-Gm-Gg: AZFdTZdooGL5iRMa01Vl15frwz9bSmaVphh/JNyOuVoWfKKN/AqxvJM7IMw7IizFZnI
	5SjKiAoXO+BgOi7Hs9NsD0f7L67gy4ZN2tPJkmRCWgcg1bUWurNWmuT1MRQIia8B5vQHCtrmKs1
	+WSAvVkCZgTPSGhYT4OEdihLeRr/euQJB0ix437wogjK8GjiHbSLbl8UFVQaT+koKM0PzfSsu6j
	mMvxRSnidfr4NrPxjm2k5ptzvUnQxvvYYqNpvhK/jDa9c5xsO47bqX1DefcQqqnyuT1uxVE+u4M
	9Rv8Km84OcansAibMPViG6rwmVUEvlwzaxmUVcbhbSa7jz3XktaNa9vkxSZsZPWQQcivdBmJbjF
	gdbb83KhpuoVQW8G1MbVnqkN8o9StzUJWLw9RY9HpFWK+i8oBa4BgLDIG5Q0eZAtPMjIqqJs=
X-Received: by 2002:a17:903:1a85:b0:2f1:6721:18a2 with SMTP id
 d9443c01a7336-2f49aca4088mr22057405ad.22.1797123459653; Sat, 12 Dec 2026
 16:57:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
 <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
In-Reply-To: <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Sun, 13 Dec 2026 08:57:27 +0800
X-Gm-Features: Aa3M54rFWpVzWKVvQbjIBo4Am2oUnQfloSOgE36M8aVfEiDgzjWcKpaj9vGZiPs
Message-ID: <CA+razEOOZQ32c=715zAobozT2zK-wm-bP-p_hVssX-7DDb4KCQ@mail.gmail.com>
Subject: Re: [PATCH] mm/slab: always queue irq_work in defer_free() and defer_kfree_rcu()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Understood, thank you for the review. Double-checking the tree confirms
that defer_free() only handles immortal kmalloc caches and
e_rcu_nolock() currently has no non-test callers, so this is not
reachable in-tree.

I will drop this patch.

Best regards,
Pavee
