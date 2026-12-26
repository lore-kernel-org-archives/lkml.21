Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316405;
	b=ms2HGQHTF+CwhuhnK0UX/mBSSi1Ay7BHvu1McWp846BJY6+32VYC1u2R9+l1ksXZdW9B
	 YXMJ4rQV5Yj6VAPkdS+mCjstxk/lmafg3Qjdnz6P0rFZpez3k89pvy0K8HZfTlcqB3dJC
	 gPV4xLaXzYvvuXYbTlj8OZ9uOndIa9orUXpUwrLi/lClix1XD/kA+Tso/w/E4N1FAdmIx
	 xNKoLRgjuCHFFmhyRARobxAdT5GRw+EgB5jRtVhHs0xKDortwFEUCjQpKx/5dHP0tv21p
	 eHJXPukQfRBT6rqXIFsxW5QhPHPQKOGIHu9n0hxKwMde+F9o1KkK0Ft8LdhLF2X1v1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
	b=3irLM53pkcVciiCSISHG9eYSiNmmKN79WOKmVbaweMbXH8CrSFZQlxnrUV2/SjZMeCy1
	 XqJHJLTHis6HTJtUe6AB0y/W3iRiJe3m1xRHU5UiVBKp5611XKRBR4lOBOX86I4uM05RS
	 ZzcjkOmO+XH7x5htsxL4LThQNGSyS5GYux38jn/eSYP1f4jwXRJEG42UZT5yY40degbbD
	 OOPED8T5V9pg9tvzcAIDOs0wRPVpTf8tSdhGCQPmAXTW+c9AVpiCzl5WJJVtpYhKRqPCP
	 Z09sxnBsXT5c+M5mi8urzS4EoZLAkL/Nr3yl8GyUqeb5iD11eUeJjkEsArDahgyPQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB75606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55995a9ca3so465493966b.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316403; x=1798921203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=wyAn7e+vXQRrdW+yBPd6csyZpYrlDIK7m5Z5NJIFZCeJrUoaxSyVHcw/bDT00bTT6w
         dI75QER+yPNHdx6n2ihCaeYl9OThzLxUWb4aaz4+CsDRD69eZJge4akKLHOiuJ9FJvdo
         fGNt7xYbPDI1ldG4J/pIK+Z+vvzDqSA8iWLMyd/gcpyDJr+W2+7TPYapeu1MucSLcnc/
         0d5SFe/PYcJLlQyKdCG9Ase6fYwulOwYVjfMqOAiXNno6d3lGyLmdjrfLFHM9gpyyUwO
         IJ9K3gH+cUfVHAtWoRZU6WePPaw4+jTAB4E5P4tt+je+OY4i+bCe5DaJWUH7z/iWTXSR
         lA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316403; x=1798921203;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=t18i3PSlD6Ck4niiUIxisHPnbs7h3g94Y/+UmpjgL1+CV5AI9YdFyizYrhBtuWRft2
         3RMGQ2VLVe9vwe9pPGStSnFBSjAR3OBzqb+xTSdgFreaMavrjU49FpHbOAv7CATBIhSV
         gFtDLcBvMSk8z9RD0HqtSERMDQnn5aMAlaqA9WyaXpfYEc6Uu9EbgW2kPvdmdSWZ61Nv
         1l8ivClpzCx2eiHw07is/POic5tdE1+y+oXuKrktOcgxj5bVyxGTN4ThVEf9VZNmnikO
         r7apKoRQfVqkVAlC49I1S0cnrnIZHP5CN8dN/+Hxrsay82qUBbcSKngPKwXZDYj9/UYO
         5gCQ==
X-Forwarded-Encrypted: i=1; AL+hErEadBFny5QFyK/QTUqALcTrj7L0cqAopeWXRyncWY5XX223pgmLjBlCRitN+KVCDG1vWDe9ElMmyC3W6TU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ9/L7gh9xjo3TGscB+Z7ZCtzspq7to9N6nTCmHNYbq7u6AR4j
	ewgUEud9pgfkO1UCuC3BCusTuuzBpQzfO8ckF+FwwRv1EA5/L6bWkygD0OZBvO4lxiCASvRsLq4
	s9CcFqA==
X-Gm-Gg: AZFdTZe0HkbpHwbaizjQAbYr4JGhCK5GDblZ4/my6LuDFeyx6CRw7SYqoVO6S5d6P8b
	khDLzlxxbBjKXy02398uQwwlgSV2g5UmwcIItp2izvbtqo5ARnw0705OK3whwDF4yzu6NEr25mM
	wB9rlOwaEKgaI9XywsSPxMEIObprODPGS91EMt3ZIf5NpdchX+DmwQzuTS6pqhk5ySSYKRT5eY5
	wnJw1t2eOOzY4lUSmyL1iX76u2naIxdWWvMDi0QFVhHLwi3HSeCg8Gy4KKPoInzbAwxwDrfyidE
	czs2YXlPhPA2bleE4L0mlH37sBMkEUut+T6VjmHXMsTbb5kmv8pEccG0KzJ5gSMrVZVsJZnaM4r
	Z8ahn1aQJaoMHTcRiucA3BKA2bOzP4Z9b+ggqluq3jh0luPCEMijv8RqCcc5jyiQorja0w+b/5f
	G9s330kCQI74TpLcuS1DFGA2GuhU1oF9j6dik8VNg9ksqgJfOBCT2Xx50BFlMBslhaAWc1xeJjv
	3L/AcZxtbl2UQAN3eIEhKbDF7MS9U8hfDt+g97tib4IhqZXv7AZF0ceMdoPnCBvVYDqHU6YLTaB
	VzYWKo+DIps+JdaUHA/o0Q2cbWg9e425mCjh3FiSzGNC1tn9WGX7+BxA+pdEpaLTESAf5KUAfHo
	ioM9YAiuWFAixgKy/L1EgbmhtsattRgWguI/Aa/mladIOFWBr4PpapChpp0UVvf20Z6s8yQjoUM
	XiyA7mHjvPUatmx/CJo0jWg73NH0WxBsMqjFsekqnbQZjm9lgp9MVgnVdIQj+TeUGoqGsiXqtJ+
	0M1eddF8L8OBRav1tsyKaUSvWMsLiAG1/PwT/dSiaoZREFxDDh0wXHrTHe7YIlVVgXxihAb00By
	WGYojVHhnoVsxWqzzvH2V3BxDQ1G1+QAUGNf4kb6XGlgYvCNzmJp2/IvbtktXK0vWAvRTrwHVDE
	=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr933051466b.13.1798316403509;
        Sat, 26 Dec 2026 12:20:03 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm629176866b.74.2026.12.26.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:20:01 +0100
Message-ID: <20261224-02-1252274-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:21:08 +0100, Julius Bairaktaris wrote:
> 1/7 and 2/7: a radar hit that the firmware reports during a channel switch [...]

I withdraw this series. Too many of my patches are pending. The radar
fixes will come back first, the others as part of one bundle.

Julius
