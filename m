Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659564;
	b=KH8Vq1aStsb0Nfeo86lfo0qOkEYYtr0QFdornzN7hnQEA2vgelgsWYUzYo2w4I8zRAaq
	 tuiO1dr7/aUT+pkUxNrH4JHzMS1R7UpAw7zfKveMEKsRR+kRhndVlE1NybyP46Co92te9
	 hwElAvIS91iars0jatZxKPc8bmGtsXpqh0rFhf9lbQerj36exp65bwJOClS0k4u9RH1sk
	 EQVNpCnuU6r9iKNpg6LfUhcd5+od6TAil8+1IRCqYvdxy7UgkSO+I7yKZKBK9oNvEf0bV
	 EJdpY9hEHzjx97zw2ZLsHw8voqJaonbrS+zU+3yCQMUzQhpDcRA7UQ0PBozo1KbRm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
	b=fz/4iId5rkS4Kl1wuL9+pxiCOI9CKwliCdAvAAekLyh3pE30WZUI2YwYEfzAoVnvG2/v
	 3F2SNYZpyV6IpihbJsEKkaI0H3TYkzr0GmwrLeOV37Ldux+X5VMYhp9c3krVZPICS4qHC
	 5RjTNjnXYH2t0cpQyWG/gX9DTjRMOi0UCuB6QCpswuuY95jd4MWhbElGVmbFbQOxQ+toD
	 8eZ6wLWDl8V+sHFXhf7BChsGH0aLL+hGjqrVDymb4xwv/V+xzftY4K9fpSjXtqcHx/FdR
	 sLn8odU/hZira3EU569bwmp10gTqAp41FuaURD0IyEYL+H6uehhmuFdKNe3JKT5WT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btp2xIB7;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1265C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1265C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btp2xIB7
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51389f58cso35808707b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659563; x=1797264363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
        b=btp2xIB7rrLYE04IYZm9SubLvQSEK8OzQ7IMgV6IdlxRbAVcixP5P6YRtqYRF4R21n
         K93U4BAx3ZQ0sQ76jWvl4ysln5aCZ/EOe0Jjkg/Dk1GGF5jbbeeD4hA1D9s0zzJdUeSX
         Fv4G2ICBSSrKcR75mrG+8s01fCGulI7DlOIrG5soe8qHe1hZK/9OaObC1mAzw133JGHM
         Z3wmPHfM58H5jDSp/cPdHUCnH2XgbA4VG6MbvP0owauC/ZgkSPG2FWuNmIES8P+Ts0IA
         o2XNhTSIPjXysZ04Ui3rGVWYyUSahcXhIIPSNcGl48N4hR75ecJSUTjid+hdNBHVjmYV
         Tm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659563; x=1797264363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
        b=leGRAR4O/9TwHv0FIlSGWkNXHy70y10it3Ry1umUZRif4kpSVD17wvDAr6iKW9HQxz
         gz7pYsa6a5fADb5XOXrmxwOfhS2les0O3o2xb/SbHhGYwJFkUlmqEe6Sfg02oMh44maP
         nx6cn8OiQ3b547rzX06sFmbNXJxDgJzqNrhfQH/Dl+EzLnRyMtTk4Nc2PxBOD9o/zUPv
         RJLE1mrQB0jWmz7WWjaTSCg8Hg14U+BXx6uyL4iWo3KhT+Gny+UDmF4lSe7wwBxxgtxp
         HfGzMcWAciohFj2Ivgp5zMg3CLRHczSs3EPnGe6jsaoxqMTkh/diTTrV73uoz+hPPskD
         HhVg==
X-Forwarded-Encrypted: i=1; AL+hErECgHQ0N3JPFU5k7YtnrawEChG/XCgJMTqrLqmgwOuF0Wiiv7DHYXeJ30Y6mfvRSCpbxQoDxUuFw9p70K0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGit4MP/+thmc1ZhablmqNjQoRLI7DwznXhWTj/71XSFJl+A9PA
	MBn2Uk6CqyPxXH26ypSkE6XYQcDnfRXgFL50+NIE7bfNjgTF0ziH6O2l
X-Gm-Gg: AZFdTZfL1Ly2ixvMltk+ET/0q9tlxOL3ycCgHkN2z+8fXjRCLrN8oxDxVc/pAwBLlSO
	InwAcrL0CIPt57j7xLn7lVV2FbllOrO3TWr7FP6hW7RPrySiorY0/hS8Og4RtrPBGYChCqidOwh
	eWBNW1wLKZ3ZIPjLHLDXyecz3a7iRIBX2FOhJLOcl5n8XQyU37ALMeRhkA/35+SI3qlmQJOeRVt
	cn1PGxqu0t2qqR/OqSUPHeN4Z+b1noDjb5pcW+Q11uPYxUL+AsKO4cP3/oKbXJvbt1jCmpl/WHq
	88lXY8SfI8DPsaSfdtZn5osvJT1cUA5ZLoJVqIzvjMgS7kBZ9oIaN9QYZoN9GgsC4vVKBi8Irrn
	O9g1iTk8pAku/0uruQGI2BGF6vTEKqCVpPvJkkwVGsqjx5TSJ0stjwiYHkPMHky3gWBEGDDUpki
	HkJhHZHuM4Ep34vOI2hlwRtBmk8FllKUFB4e5kcJS/cLyb/bWnzH0QAlyf+u5IqK7ufbsZTXa39
	PQcs2GsD56ycrUeZtVvT3vwFmG8UQx9cU0F7LuDtTSQmcFSuYXq4SWeJnmRC8Uh6fWz1O8tpEMA
	aGNXmEgdWl91ICMcj4860ZcuFKBFsL3ywsnCZgxVF7E7MI+fKftzA9aKI4tNlU+NZpkNlhjXUQK
	dJkIDBV5J9jSZ8lOeqZYI7I/CJX8ylVrPY6Q9V9A4IP36XBi09IyYYz+WGzk/x26u
X-Received: by 2002:a05:690c:9c01:b0:8b4:da1a:8f6f with SMTP id 00721157ae682-8b660d36a0fmr39385117b3.39.1796659562905;
        Mon, 07 Dec 2026 08:06:02 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df72e0sm47078407b3.38.2026.12.07.08.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:02 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: arnaldo.melo@gmail.com
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com,
	wusamuel@google.com,
	james.clark@linaro.org,
	adrian.hunter@intel.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf python: Accept events larger than union perf_event
Date: Mon,  7 Dec 2026 16:06:00 +0000
Message-ID: <20261207160600.1481471-1-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com> <CAG2KctqPvou3A_EGiov9yZJrCWMmoEX-k4-Or-RGj_Cxdtc7Fg@mail.gmail.com> <CAP-5=fX6aqHuaV5c+Kfk5iY7SWgXKu+kWX+ReQ4agqkHg89tUA@mail.gmail.com> <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 9, 2026 at 8:02 PM Arnaldo Melo <arnaldo.melo@gmail.com> wrote:
> I'll pick it for v7.4,

Hi Arnaldo,

Gentle ping on this one: I don't see it in perf-tools or perf-tools-next
yet.

Thanks,
Lalit
