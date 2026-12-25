Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229951;
	b=WDuUX6l9wQ0zCbxbOIFidB0p75IDmOvxyJg7UVnah6U6GVHHOkOzSKuq4eFHU5JSr+CU
	 aZvy14X+qqfqxBVPPvw/62c9mQ48fZlrQ05PJNzLuDEw43lRUfd5b8yLZjK0sEFt/tANW
	 lfxUpSX+8NM8rWuSOgxAhpfKMiOHvCCbD4aekUrqcpFWvcQNU+3Obu65LOMSSsmme49OR
	 R1+KkGJwgqItovte1biTBLEH5coFoD9GYSVKyG8/ZeMoZvHqNNb9Buu+gpxzalXHUtSZh
	 LvlarHVrdI/Nk9eYYrmG2v8JHBst2+B+NVS0jRhonQ0UfyzX2rq16OEk3Pvk4uUw7vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
	b=WB/kqXvwXjyHNnrdahfzAMSLngf8UK9Ak71IeedGPDNHF2NTEqs/mL+cHffyfzuqnf22
	 myym2nlaNOpZsyEpXkbjqEBiiOwg91z8VcQK+oOoKR2NRk0LsxJk+7ceysyJfKuzd6ZKx
	 It1+PP/V+tSrfLWtrLpdZzKzw1mxLFLiR+IkdAGIZCZHbqBCqhDuRNt1q1VRm5+4X9fq6
	 X0Q8cVTRhfJJhzT+MSwTT/2gv8OKpMT3m+uOD64iDbhn+6lU/Z0u3oqa+e4n9n4tpyILP
	 ufyEb2EjPPDYkezmAvdcM9QLimWeDWbBW+qS6aUDdtOBPsCvLazLjf5nZLbo5WbFeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3E3606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d1f92f073so1132562eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798229949; x=1798834749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=tx9+UZ1Y44L+5H682gn5sbPI7f87nkxECGJhNRN5pFplzNbAs//AxP+0jAAJ4mdeDB
         cBshuwSWWhqiQqFD2XeikuqfzhfKRgQgYC9eGDhyOnKuU+3K1OT2XMtZwjToQdlR4jfF
         kPv934h24CQPcIu/h1nizR8rzPzd0irRRb/DtXLlqc9w+txsIUJDzaI3Y6Ky4FVMy0UH
         0C2Ah0TSjBPfx7r6ecGM6vLLZpNTUpRzXuY7jFHL6igfZPf2vajN7fa/OMJDO2kI2TUk
         mUnn3DjDbvv2sAesc/okVDKjVgf0fqnZkb2pl7RWyyEAG6MCPMTzkFaPZVaTF9a9FrjL
         3/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229949; x=1798834749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=xRTQkmq9jJx6R6b50qfUliseqilTcCJviCrQ+N+75uI0GSOk5YoKoxzDFOaD0IkDK0
         vL351foKyOSYKngj50kR/p98+QUT5ttF6j8hOiiZpCGwYckJ9ld9s9HUKSGst9z5Qv+h
         9k4A2QVGRcsdjeGyN7bDK0MlgjH96XN9l1sCC3vMR3L3COsHO5GG2JURehOPCYtRnoRr
         hsHQ/4+T54IkJZH2QudnhP960IVIFtYbG7Tes68pvHe8YBOSF9ImIyOJ7UW9sHhPBYPj
         w8fVZts5X0MJLuqbs7tUS/vmJAEcaLwHuJDKdWHqN0iJZ5ofdV+SchXQd+YgoqPjX8VA
         vgDg==
X-Forwarded-Encrypted: i=1; AL+hErF1qAUezsoP7Uy+YAY1bf6UbHu2hm4Jt2MzEwAHAJLdoRtLtGoaqduH8MMzof0JS1e54/2Ipo4TJLTHvCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFpJwAL1XxuxYVjkaXdE/N/q3Z27bt7uGCGXmcIxmv3uET8LaO
	a1tK4zT/BDkPxHwezY3+U0lSb4kNY/jbMZ9KsoQ7r6LpGRYcZ+8pwI/JIYB71g+g+Q8=
X-Gm-Gg: AZFdTZeApJY8NlU/oe4CfDUc8R+YcKk+T/YXo1RDFs+fYdKFWV8iJF8qUUVRbcoXTD9
	SeANOrtYLmWdypuuzeC4WAKTdD2X94NhX5TOd6w0uOEfnNu/cLjlXMUfOuUFdpeYamIqRS5Oezy
	2Bu1L35nLablucXmm68F8fhQtSn6rMb08cXvj40FumyPXv/2F0ajexrj33O4g7bKAmpNbW0YFWm
	vxX/93lprBkum5Jo9TFI41nZmN7iLVMXq6ixtH+56pVg3B3JR8yK8F4afVUdA41DyNz11X72VQD
	73IdFvWLeKidsfR8SJbiPE4sSb68bArPEmSgEIlzx0jziatYhehBc03UdJe9o/Xv0G2jvOK6xQI
	AUvHShz1wblFeZWdBkQMMmYPJ5B8VIjaGC2bIgeyB7LMVFpLLjz+m7R7h5uQS7eZWmCUiPgBbXo
	PWGhnTooBqXS/htgj8KnPEXRM8hULwZZNFLp6wcV3NVOdreVWK2CBN2mF+nCTaVAOEZKWiTNg0W
	6lEzEAo35s/+/O3SDQN0IUqb9HPzdt7/UZWXr+H5FAL9D327+M4KhY4Xurfuxwg279YGVMzLTi+
	MlGwUs23hsheukxt7u68uJuCBTa4AUjvYJqfAxN6qtnZcCqH6r+75KlqazRmtVO2yhh47pMWXfY
	z2k1et8Id5V6pFVJINI1jXNll3ryYDf08tZXtpm8YrDrxH+NeOc5268u7MMmGS+XZwcbz8JTvwL
	7QYkwrcMxIpYPOgco9Yg==
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr13595402eec.0.1798229949157;
        Fri, 25 Dec 2026 12:19:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm12166616eec.14.2026.12.25.12.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:19:08 -0800 (PST)
Message-ID: <04c2b2f2-5120-4b92-8b7d-e63b3184009e@kernel.dk>
Date: Fri, 25 Dec 2026 13:19:07 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>, Bart Van Assche <bvanassche@acm.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I keep telling people this, DO NOT respin and repost so soon. Let it
simmer for a day in case other people have commits, don't knee jerk
react to a review and repost.

-- 
Jens Axboe
