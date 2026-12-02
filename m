Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182505;
	b=bXjCfDODKOQ+eOSr/7v3NDEk9xSwQvZYki8i5n6aYrX0BgFBc94XOKhs4YJkFvMygAhL
	 Gsi8dASRHLhL/NUSumVhUB5Br+s9V+ShnQiqk0TwW80cMLpdRVCG8LStxGJGXWKIDrlX4
	 16cdDq7Ila6AX/OcBAP2xFJ3juY+YQfzcxr+gjouWUn31+noLucxbRNA7+CYDLsYfe5FE
	 Nvh7EecCSTwfh/EiLpNRtIiAZ/Lqi5CJxLOo27mFkaoJbtnPEGw9spoFhpZW9x4iqg5s0
	 VbUze+UJZdQLl0qRbvuDyLgIhK94Jdx+WEKraCWTsznOnZgxEEAj1AlyRAXYqva7SJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:Mime-Version:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
	b=fv9ttNWbo+Ysq2O/WTGACU2QHaAF29Wisk6qjWI4/icNbzYoCvlAGWmzBXucEQJVOLFj
	 R86OTl4QmX3do0Ca+4G7oWgkINqJ7w1nLiNUManqE3CGSe3nzvVQ67v93Y6EFAlLf3VnF
	 leiu4FoHeYSHiPSLtDfNpwRNhGgzMnO1NqWkD5vW5dWgQb6BlUYnjkmrwyi7j+WKxdg7R
	 hdq53fGzAUuUMASzigaRxJxFk7wYzMWXYL62uTMu4dag/sRO1tkCovE+nvDj5Rgzu+7tL
	 xIyGcir/plgGUtip0cIvyU1EuO0w1WTyTJuEL7QOiYH6VeABTTAHAK2QDUzN8dsI2JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/avgfeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499EB606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/avgfeV
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c58f18765so10020740d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182504; cv=none;
        d=google.com; s=arc-20260327;
        b=REQai2MMVb5MYQE5RE1gfXOsSKFASeHsqSddzDLClBto4h2NwZufLd4jRo8+WObYp9
         xCXIUN5DX5nVvK1EESicJ3PUsviCjJdubfQ3BBf5PL+h7gifc2FlljA83Io2AA/ECLiE
         mCLL11eKy7Y8fFGbcxGG0OVr/Ye2Pw/GuCuBp2Ispd4Qh+Szm1W+TDoYZQh6PPJh4JmG
         6mqPyushJ8lz4Osi/rJIjaMcknaMoxCUhAOQZupNG9BYuFqsJpGMOjp3i206VDu5fDH7
         M82yONwZaAHZzcPq1dHoCR5GPiqnsElcClslEUKUWBzyi57wClxvXU/wLw7G/1k4lXR4
         E8tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:in-reply-to:from:dkim-signature;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        fh=5PsTAXbHkNE49d2kYia1qapDVZ8mSE5c/aoRmpv0djg=;
        b=c0uFnsYap/3OUUVfiissBWhRMZ/ZwIQ9SyN1aKtsafb7KAHg+m+Xr0tF0ZDOynsbaR
         HvVo/k6AlMvAp2V6IXprHwhMACdCAk0ii8RsUHWjBkfY+wMx6k76sIUzwbGlsilclzPn
         Wkqe5erRipG9rNA8mejvZJSs2lP0B7M5InqAvzaczhnfdHh2tYahktX5VisxMpSlkU+S
         UIQistLT3Irlioat80AWkpHd3sa9C93HStvPaMcnukweFkfVH+leWaTm0osrlhi0nISy
         bhBKUUFI4XEGs1cYNllMfovq9AgAT5ljSS3To9TJV3HdrhkosLkKby45IT8zU4LzwqCj
         92fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182504; x=1796787304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=b/avgfeVSnsOLIN78Jrk1jpc3Jcw3YpjIJVaR8GgiMIQcoiW4E0jBO3WK8aYn8BKNv
         Dnt5/H0OPgoMIOBmcllZ8UK32yzwTl0vpiUp1JnF7JppnWiRM+HKlH3K4AHPQjnOb6uI
         UB2Hc/RUl1kja0Wjqu9VBQWYOo9U7kAcitM8J1Tdi7gTJtBCNa/t/5xZgz0js4sAV5UV
         C0gTSInO+Mggd8hhaKRXoG9kdiNJ9RxTH56ZyJudm21y3SBbSteJ+5Nsia9cKiwJdZMt
         AZlU8FeuNHVnlk4rrEXp1dEgUSS/hxfnMaI0m1dIs2fBx/FkyVd3FexVeY2X5M2eIHfI
         XHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182504; x=1796787304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=uRalQnFBnd8vjCjQdjWTAMHSlesPdA+k93obWPYNGOOn9Fg5aP+60dr3luIkRHTWjC
         yqgUJuwbx87CAv+21uhtw9yAKUlbrlQXYfCDqeLfQtt32SY9ZDbsq6L1f2q9yLsO88KP
         H4caeJVygAhN8+dSmgdHlv5iO2D9IQHXhs78MSeW/kljlKoNrojoJD+gUN/xQjUPcfXz
         EalyPbMtdLz4mnLE/wwvzuvUVWHks2QN2cx8aabpHEHmaVV0emBCEqu5Y+0HNLrM/3Fa
         B3CdR+dUMCNSC+Cf7UTJg9wWaoEymuUgwSeW8U8D9jXTDcCfLNo3lN3BlE1Pfpf39YxI
         hn5g==
X-Forwarded-Encrypted: i=1; AL+hErFKhnr8jb7nDaqrGh+SBLwFh3Cq62BjkFvQOrFr3Nrjv1syoMYIkZWCXX4Bcb22js6hpRbcgbGiidQ4v30=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pg2l7hf9XuH36urQdgRQb7AOJPK6Gi4+sCFVjBiCW43AXqUsm
	u+HzJT08uLY+sv5pajKlFY86A7CoOjv+Oka27/OwYFOBFWWIOdHO1yg4jAZactRuVC5JMRWn4OJ
	waCvAietyH6SG7kx5I5R77Oceq3YvQu+UNrWKp52+JA==
X-Gm-Gg: AZFdTZdOre0fHgxSf95JRjpmqXsPtYQCbhTGgb/5nj7ykuzTVcm6w848GnA8soF2+EP
	wWjJo525/5umzHPVWHOHMPib6nrwAMtuoeHTzLY2+CKj96EfGpQbjEimP/Ow6hlErMEhLmAqD3a
	CeWwnFHnw6qWPBlsaKEiSNkN4ybfvaaX8j83ibdnv1lYEPsDk9gvmK1l6/7xMy6ebkvMaA5d6zt
	RaXGQp19Qx9D/nPNsZs3yqqIzQQgu6TwDGooeSy2ZIPWXSxtwx1yiWvQDiapw7CR/Jwe90BGdGX
	eSS/xhFZjJO4FO4xeOtHFL7nq/fjgJgXb7QmvNXD7UgZE/HylARLGtrcm17Fj7XCc6U2fBpHT40
	inB0CZOs4pi2Moy01Y/tXa4vqnn2bmYqQ6oo=
X-Received: by 2002:a05:690c:e3f3:b0:8b5:633a:d5ac with SMTP id
 00721157ae682-8b5633ad6b9mr96961567b3.94.1796182504195; Tue, 01 Dec 2026
 19:35:04 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:35:03 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-19-zhangzhanpeng.jasper@bytedance.com> <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
Date: Tue, 1 Dec 2026 21:35:03 -0600
X-Gm-Features: Aa3M54pQLKVOwp4EmEnJcuz13pWfpfTDtqJBCvIyW2mYBcDRiuqmFzhBgJjKt6M
Message-ID: <CACnXVnfdFzyqsMCkrAMvuQmMPMFP6LuAwoRBREg6SKpnyBhBOA@mail.gmail.com>
Subject: Re: [PATCH v13 06/11] riscv: enable NMI-safe lockdep irqflags tracking
To: Clement Leger <clement.leger@linux.dev>
Cc: pjw <pjw@kernel.org>, palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, 
	alex <alex@ghiti.fr>, "himanshu.chauhan" <himanshu.chauhan@oss.qualcomm.com>, 
	conor <conor@kernel.org>, "anup.patel" <anup.patel@oss.qualcomm.com>, cuiyunhui@bytedance.com, 
	"atish.patra" <atish.patra@linux.dev>, peterz <peterz@infradead.org>, mingo <mingo@redhat.com>, 
	acme <acme@kernel.org>, namhyung <namhyung@kernel.org>, 
	"mark.rutland" <mark.rutland@arm.com>, 
	"alexander.shishkin" <alexander.shishkin@linux.intel.com>, jolsa <jolsa@kernel.org>, 
	irogers <irogers@google.com>, "adrian.hunter" <adrian.hunter@intel.com>, 
	"james.clark" <james.clark@linaro.org>, will <will@kernel.org>, tglx <tglx@kernel.org>, 
	corbet <corbet@lwn.net>, rdunlap <rdunlap@infradead.org>, shuah <shuah@kernel.org>, 
	yuanzhu@bytedance.com, "yang.susheng" <yang.susheng@zte.com.cn>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-perf-users <linux-perf-users@vger.kernel.org>, linux-doc <linux-doc@vger.kernel.org>, 
	linux-kselftest <linux-kselftest@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

> Not sure if it was already suggested but I would fold that in the commit
> adding SSE itself.

Agreed. I've folded this into patch 2 for v14, so the SSE entry uses
NMI-safe irqflags tracking from the start.

Thanks,
Zhanpeng
