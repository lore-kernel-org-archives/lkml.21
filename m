Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798051070;
	b=poONmRl6NcrTcPhF1xQObfBDA8wKT2y8CjfBl+5INrQ4aJpE21I9ZylsI8T+vS1tRIbU
	 JzCOkQXO/xx6D6JEY3tu0T6mfFW2bJJhL1tdoz+cAs9JVvWA7i5gkkrB6gPlgjNfZKBiq
	 NhtsCTtcD+0eqkbc1xTYnr1EkKtFXZJuODx8LfL7ncJyGhdXLldCzl+6EKeGAYs2zosiI
	 9TL57r+puaD9xbOo74crS6hoKz0tRXeqjS93sgBBou4RYOHVpHinCtWYmWLZkLlqMNVcV
	 sSyFLDXJVyqHCgCCicotiTeKULvg2Uh1L5BKc2ZO/e9RcBmNxvOuT1RCtL4NYoRo46g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
	b=WUMjz31WdOyU/WzSx5w2CxDVWJeZlp0WRHX4smv6F33EocHUjk2pLc5xmJBGL88JgX0w
	 p/NzNV9eFArH1QIVnnNpnj9tZ8vvQC/Yw1YORLI13oLUfVhGAJAh6a3BvRL+pQzlZf870
	 D38lj+ATdjA9/sHrIwCQHNHv1ZIG40M1cezL9DOeCD2e2e6JvVSi70ej53rLW1pVbhkGx
	 Uusz2BzTwBAMA3Un2hrcqQg7q0qOsIAm1rDIKIBSQyOOU2GJwITXaxf/zi1vwThXSDnVU
	 tK33G696ibezv/QnkppG3eprlIPfGm2xnX9aRZZbHUmhcCi9hMNQHxWmL1kr5APA0Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0939E606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0939E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c36fa0so1897055a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798051069; cv=none;
        d=google.com; s=arc-20260327;
        b=PFlXHoizEcptu1V0f0qZawA5zeK7n2I0hr0K71x8MO2WP3uyepc1blZ0ULnBF7RXqx
         +/4VyBut+toynv/kztWT0v/+H5/mGW34qCyl28mE8Q5nKdZnAYRFeEyDGnZUd3ErPmT/
         vZtz+G0FWz0XkyqKUoeaH9C3bZufKVFg8nG7neXfESvac9UPDSy7c8auDHKDzTVcxUz/
         760XAuAJieDDea2jgsDfHtgV9Hfi3MWzvzli/8Q08VUeQQdUOayIu9rzPWWE1bTH7qyl
         iQLMDF3BisXFP7BqLQHe34l6Zx+ypL92ca52zZmdtJj9xS2fpZsp+MdFk5e55V6KdGks
         kO7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        fh=lhsDOrkNX+g7o/HoERVp7LO/BGpjROX1RU0Yikk+1dg=;
        b=iDH9Dn88VwPKr/mrL71n6kWSZD7+welBGv0gho+2uDmsg7oZLc4lhuxTdK1v0k/2Yf
         xSz5FQZ3srC2STzt7/VyHm+3GiGsnqOowxKUQw6Ns6w9YP6nFLBaQAA7AWp0QAEPar61
         hMZT5zBIswgIOAI8mdq34f6D6wQcpotHEmzJaFaAh4wJs4Wj4iB/kyJkMGolcRlAJJIT
         fNx5Gjsf2aQddv4s3g5+tFy6W3V+iGqRCp/xxs0LrdExTzuPex5wS0iiZqKadczUnhvI
         KYlfUjeYGU9rZ3efS9iFDB6yXnqrwIKdSz9d53jkXbHjJ3qWzRrbRtKqGBdABhUG6ZBv
         4ooA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798051069; x=1798655869; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=AJqTI21evZXoNZ2sJs6bjhhJj368vwgKXCphVzrN9eIQJYjb96wybg6E97F4n7Ew3N
         zEEGmcyjg9NaMXILQ5gKcHexof5Yo0oHtDVStezC/yQEp9jQv6Ajfp8G3eJoo2NPHWJ/
         EeRGQHbATC+vB6a1cRouJBXA87l+r0agXxz/rTzfTOW4dAs/kqjEY3fDZmqwmN9NIrzE
         oh0Ee7wpVS+kFWsHPQvQd0hZ8meyPy5E9Qyh9GxPNhAZy6Jr+lhwooAei/o6ZuaCHwg0
         vgtvs85Axma3TsuH5w6/A9CwZE0h2VXNFaf6xi/6glo0W6xjEnKqyU4dfu0ph3rUL40V
         txYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051069; x=1798655869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=UboPrJY+b2ys5SC2xjCSxOdnAfKFBATWJvq+4FjekhKhnkSnLwE2cUAA7Xg22h/vyg
         nmbCyKDuziM6FQKR/XgAgTgZSG5sOcJIqBirIRAo4XOaCs+SmFG1uDRcRiA8NoiJhFO0
         9eDCXeMHsiGnLbxWHnpaeDAaOtGt5aNp8XMkYqML//nbVy4QPA2Yv34VWhQYuMD86WTd
         ncWA0NNkOyjSaOUru38DFY9icM+JTpb0eqeB9yIrCegfWDbt804Kp4cCG4qxDqMLn9pw
         s7VjelukL7de8Zj4yZDCYDNOVcA7LAVAaHydc3kI6njmHbkmByWVbz+jMgEBODHIdjR7
         FK3g==
X-Forwarded-Encrypted: i=1; AL+hErFC1nR4UUg5QkIDzVM7nHpCaxZ1bobqIa2RHyPMMGXiXaG9hklUsmiWjnCZHpKgT5dnVk/05zRwcfD18aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0AEr15/KpCsQRj0YqVbcjsDBh1+nsussehc1kqsX4xEURu9lj
	G6KbG83qhS5sNlVziTgRNUgnbuxVShIgEtk6dIIsVkDI9VVgu5s/W5wW/i8DDnEYta5Zs5ionIZ
	yEPd+JaGCnwIKHhhn0be9PdkLGkhMvkc=
X-Gm-Gg: AZFdTZfzUXhZFjQi2htjb6Uk/nwkLnoEB//tqxZy47gxdhp9oalpWeSFKTONIZ3v4C1
	M+oTMjj7VdXx10RZwFxCebM0vEYLOhJLQ4rEi081XcvD6zYPvK2R+3a09OnfXPY8RDJjc6CuxKx
	j0pmDRzs4OncOOXnClYZKchXQSuwwrNoTDzJT1gHJ6Qx2ewpdjSjvsb2h6Frrw1yz2Mr0uOGYbd
	8Ur8ThZe7SjjjSz694dxKnRqEOe6NqzgBCAPQE/WMT0V7znp/zndOhCXm11bZmBRad20wtSZeR+
	YyltWSAysITkBhMjUnY8SvF8HkVAh6SKE0jBVE8+j6V6ruxH6MylNihURy+5tTSvkZtzQzGWxAW
	co6BO5H1/bmtjHhJxdxKAqRHCUcLJVW5jmmpnvfLQUqnisKAY7W/KLXZIgzGa
X-Received: by 2002:a05:6830:4c08:b0:7f9:555:1df0 with SMTP id
 46e09a7af769-866840229aamr4022397a34.12.1798051068955; Wed, 23 Dec 2026
 10:37:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com> <aypRUlGOmcN63u9-@willie-the-truck>
 <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
In-Reply-To: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 15:37:12 -0300
X-Gm-Features: Aa3M54o2s8NqT777s2KvoamlM1268mGdWjP4-wvSEFjGNUu5rT28BO1E7yHZw-k
Message-ID: <CANxzQdHwqY0p5Yd1Sy1jYUfadio5xTeV21xiXiQeyqkiOBe0Sw@mail.gmail.com>
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Val Packett <val@packett.cool>, linux-arm-kernel@lists.infradead.org, 
	iommu@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 02:03:45PM +0530, Bibek Kumar Patro wrote:
> Thanks Fabricio for catching this, and apologies for the mishap.

Hi Bibek,

No worries at all, and thanks for the quick fix!

I'd have been happy to test it, but the only board I have is a Moto X4
(SDM630), and its GPU has an SMMU-v2 rather than an SMMU-500, so
unfortunately I can't exercise this one.

Fabricio
