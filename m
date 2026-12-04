Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377430;
	b=x0avgo4ex9O5DuBM/1i2EUAp+ecHCnMeb7GEuHKQptGn9PYMYYVhKSEyPa9LcNXfwgMy
	 atKZK6u2tD24iTKgUtwiDLFZ6ekZQLx9v085ENV5BELKab3xReOnzmAtY017RV0xFHQwu
	 BNgbRexEu0PhNVxdUC3EbOD6SfjijOKP1nbNFf8hf8bdfFs+A8pK3ZInTImLvgGWSM0F7
	 uqa02SoHMiIyFOMoU+xzqdDdyp7KmxvJuijUDKbon/AOeiDpjNf11HGioUjNdA+i7NuAt
	 +E8MkcfY8IaPyx841lLZlxse4RSAXdIFpdDefSYDEn5ocbevLK935M3cQcb5ctGP3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
	b=FlFBMoHoJtgOHk46Y5Pd6pCSlsVxBGsD/G9+qy6vyNh29ZXOCt/XGUcFdwy8QYpJrgqQ
	 U1vHJIj1UkqbxHReJSbotROzOgmYI00bPHgjJVstwugHhXPm+Twa4yT9LE9oa2dQKJKe5
	 1F+4B9ZAZpEvio10zu81BE1JAds6+U367UzT82gVgrOCMajTssznZYXnsvX0xRQ3wnVYw
	 q2tjdNJ00PSAhjk+lfkFVl8fc/lMYbBTV2kTWR8CUelXjauVibWvKmWYGtwLg8Z4AA7xk
	 GL+T9H7X1GDHx2ia6GzIUgIDe+pIeCwwFn77LEAN5XNw3Rtf0AN05oJYpAfhUX8WZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdCDbHG9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14104606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14104606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdCDbHG9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so425415f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377428; x=1796982228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
        b=pdCDbHG9sKYYgImbaP+1qNzJdC3fVDyW4Uai9urAYV8WFWq2xnMdtVQ8Ps1DWzUt3V
         dYs0BBvE+/ytbiPmNTz70uKGyQzAQSKuMXwLfm8FdFAhKyvIPtlp5XMS/aJpxurhxBHd
         tu35Z5sgLX+3iMutNA9FIaR3fgspzLOQshrz9GB7VOV9EOV43vgZ1IfL6/Z8qlfs2nmv
         ihjIcncv/2E9R50VgqS51yAG1buTHO8OYvejujWHBryiSL6CApDtScltXkzpbHqARiT9
         68jrqd/oLAjZtmkWXD1/gOLoUaQgVTUUeUBnWpOip9bOa/5Uxzqr39svIw//T9iPcFOY
         wtEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377428; x=1796982228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJtziDBjGAD0OE7iJdKqSyMJHm0GUkbgouim0+TzZzA=;
        b=sIHP6WyycrYcTxwO8DDvo1weNXans4qZ/dUBiYwXzzYfRF9w3WSyQPVTrsRNQMG41q
         4Q0PbJoWNb1ISEc0wNWzkN2isBnS24PjMddzh3eQ+Hzi4+lTLO8TcDtONB5U5aNtThWg
         qEppr2xEgHUMSNFIpbNv029tGJMbL8C2Bo2NYIOLg7aHCg4w4KWfmrYCProvS4F8DOxp
         iutn1jta6sT4NbzhGTEHdVKdeD5nlXXnWj13ZpNB0cTZ3ocpOzAcrNgjEzipQAqnBsrM
         po3oBHRbvj89zpv21SNgjERMFrjKMoBehszNDzErJoYdW+MIr0u0kljNpOYJ293nyFHv
         g5nA==
X-Forwarded-Encrypted: i=1; AL+hErFHH/S1w5dJB0QaQwY0MxDXzneFnnBIb6XgLh59kOqT7THuG8jrjUdYe2EKa8nVy7LBEOIu6kCOYDjLShk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qab/tSliTfrmudzd8r2thbe5TkUKXgltIvfJKCKM6ltxhdwCq
	R8l+EuAD5wH7c6xlQvdou1wyUYkszWrJl/sdLulx/xxbk3lzn/1XI1u4
X-Gm-Gg: AZFdTZd18n5WbOfskQn/a9dDjSebsyzufTz81+p7vYEYIF14fMyde9oCIllFBjQJ5oJ
	5w4XPoBJzOWuIAwG44vvzMXyPiUTpHMQgpgLbVkBLZ/VcVpL+zIswTh7SRPdrIO3fkZwV2MQTT8
	79ZDCsF/T+7dsYEjlQx2tIjvhXa0kvWs9b64Pigbx5D88LNzfSnW6lY6BBsehqmX3XaNwBkxXuU
	UFwE/7+fgeKeWvAVo08bW1S9/bROVoDi47CNo+xs1TGHO7bKB93Nx26x9LgbABsdWc2DDy1KqOp
	luo5VyWzzSElpW3nSEOp8j9yxsumMR2he3d9Kn4gkixYyUQ/9Gbb+bTa5a0ApJFAT4QJCDDQDtk
	ErkWNlN9lIccPi2DSBeh57G+jwgTWXJhsWKuzxHaBmf1iUs+3JCyp6LITCQ3gut5dSZrmzVmttY
	1Lwf+suJnjfndQFTKuaRzzPfHeQxCWbuoc1eb5lRd+gBa7hbIqOc4w4uRV8h3UDqkGW6Z46aQBF
	ii2Ev4Y7UYhyYADJd3Yv5HCXYOZBOPIWsJJDLwn8NM+w4Rq0W1jszpq9gWeCLmwRcqdGslE4s7y
	BGqotKyJtZ4oAkVw2+6yAaM14tUX7w==
X-Received: by 2002:a05:6000:3107:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4d1e8611e95mr3290461f8f.18.1796377428313;
        Fri, 04 Dec 2026 01:43:48 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm4239277f8f.58.2026.12.04.01.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:43:47 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	david@davidgow.net,
	raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Andrey Zakharov <dedemorow@gmail.com>
Subject: Re: [PATCH] x86/e820: Add KUnit tests for table sanitizing and range update
Date: Fri,  4 Dec 2026 12:43:38 +0300
Message-ID: <20261204094338.92593-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126223400.1549478-1-dedemorow@gmail.com>
References: <20261126223400.1549478-1-dedemorow@gmail.com>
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

Hi,

A gentle question about this patch, sent on 27 November: David has
given his Reviewed-by in this thread. Is there anything I should
change or add before it could be applied? I am happy to rebase on a
newer base or resend if that would help.

Thanks,
Andrey
