Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704947;
	b=lo3r3Px+9/O4/sNA2ety1z4kSigpvHMFMOkhMcl/JNI19H5xKK2Zj3CIOurKeEKqdd7o
	 zK6AmKpawgqlgvqMwPn6+98W1h39AhHDlE4PZHfj1qt4xm9Sv8b7D8DxjwgQU6zk5HUuH
	 p0oFKavGM1jQjkPLE+4FmVWwk2Y8zxIOq8gZ/QfoCgTDIAu3DHvOV2A1dw1nPdzjlrJS/
	 K+W527jjUTzbgBt2WVgMW2LpYuhcfClqVfC43IhW1CpBMwc1Vz0OWJhqZiDY3veg292hX
	 7zsoDMRUmB8vJvIwqlD1pwXUY6rYDc6PIjxvLONSuDqjWlIlWWgxl9wZBvMjq25Y4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
	b=gWfNp/p5kVDbEgBqBwuV2+zsox18Q0iHJt5yX1aIAO7SVlAIpcc849qm8GFHjO4YURSq
	 6kQRrxXNr+kHd9SrM8Y7DF7/3Q8w9Vcvhap6ke/QIGD5RUW7L4qipOUTfoK8+V2MiTCRh
	 Rgia3GbRhXUnssENQYF8x8G2uWCsF/DhAIGbQjtWTxuwJVRC66TStZXpHa2NFuJKs9aW1
	 A0DJAfTLRWh9XAmOSR9mMieqyqZPmStAVVrM8b8G9pKVZuqJGgDNWWyIRLMsVm4XKZqTn
	 eUg9/TAx5vLBBqQ/LRrqwiY0VvZbNo8imxihrz7yyiUzNMyo001JYyrZmI01wpl827g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbNJOwmV;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125F6606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbNJOwmV
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso1826264e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704945; x=1798309745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
        b=YbNJOwmVTMChWicbPwAh3/cW4S6Qqyvc9EHxwIGMxPBcNlwUEgFx/ws3QXEPMFjAVK
         UPFCxSDoiuqjoN1x9cCtOexGk9Xn/1Htre8OUUcbsAtJwed+kEdNm535ECdhsLQ0XrNI
         +VtCzxJawNdoMjHVqd8KiAsQVpBNSwOo2wDN+iuSw7mfeTRxPbpZAOinUa9GM01+CGfC
         q55XhnOsOZb6zmXXFBA5vymNqM83xDitHA5hKcBkVRvKCKULxjNGdd2UYagEWTYhCGyY
         bfJ+kQdipuH4zhYMzOp1LeC1RaJ+z5QcrP3liwWn2Eno7aWph3wRahtY1hBuLusUNBUW
         hcgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704945; x=1798309745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
        b=1mS1EKDu6BLDb6cwrp4Mlf4RaDC4cGwynCDHhVXZG3uRccMVF5rOR8KkkLY3sdvrVx
         PF9D95IODyUXkOtMW1fsc3InbsIZZNBIbKG1A46Dvqcg4gjUY36QCv/OmVuAFuuQjtX3
         kRXXJvmMdaq2CuL5ri+uqaP8H0XHV2c2yzZYxES+z482FJQFNx1NouPEnptlwqqH5BXl
         j0YuCSeZEvkPBV26VgaeMm/ZgqL3h+H3xh50m/xNIQsJredtBgmoz4EXmxgr8y2itO4W
         W3JRwClIzPK8u8x5zakJbd71ZTSTHLwEXropEmGz3ZQ6O27uyykM9DepkihfpnBpVLms
         56Ew==
X-Forwarded-Encrypted: i=1; AL+hErGP79W60bW7MdSMDTLS9ZUgOAXcm/jI0pjhIbJuw6jy49+I+Z3H4TVDx69sud8FfXKr5ol8gIOVeEuf4PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNDMBRNCanmTEBxGUBVEdKM4wz6sbzjUwWNV0qbbzkjU/la7u6
	fHB+RtpbBmD68OSfpF+Za8rd2k/7buH78BTD8oJAfjCaq/wW0dBGTiYr
X-Gm-Gg: AZFdTZfEU9QY2y2byDjg5Sm4h4JI4Ps4oAY+KmBMTPmRwuckokwPwpT1asrW5cTTp2Q
	Zr0yVMKrO3jiua4woj9klym0tHTmb6AN2c9WUSapezjMZWp2b/f21831wxKC6UFIIZQHveGZZng
	PMXdS9y4BTpFnTDnSzms5DsldJ6mScIPMDVndG8RqOLIPtITu4AdQyiUiNMPlCf3gZ71NUi9Qw0
	YMfQjjYBD+wwLMziNzdgZptzFWo8tawtGDEoTSQXZ5iFf8qU3wAvTCmts/TAqHTeqSmRRAEEPjn
	rj3atETb/cnZ5l81KiHZTbDlFMdWtf23McADIqupHtuvi5tBbj2lptBe1pXDbcLt8yAP9yHqqJ6
	zwX0afOqd7Nrc28PWJlyJ4UCSYPFAbGC4w3PMnkhD6i6c4RG8CEyaE8Fh7odb8Mrv5xxQo6WOyU
	nkNY/RD2BvmPrLGviQtHL3j0esipz/CEatxZBoZgGCHc12sAwVE5Lz3laj5IDDRq5Nk4dPGT6Gw
	suYd9CGvQi2HwMbVAHYBxNaJy9d3SRYOSSjWzA+H5vFajVkoVuDwHyvoX9Whr4VSQKsYVgogbWR
	4oHINFYyc49/wxDkVq50mx2ct3aKczoPM3uKqjuQMRTV80z2AP0aToiQpaAJdz+7ishA
X-Received: by 2002:a05:6512:1553:10b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c580a33b54mr306282e87.27.1797704944898;
        Sat, 19 Dec 2026 10:29:04 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c580b30884sm409727e87.58.2026.12.19.10.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:29:02 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	Egor Shalashnov <shalasheg@gmail.com>
Subject: Re: [PATCH v2] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Sat, 19 Dec 2026 21:28:43 +0300
Message-ID: <20261219182843.1602018-1-shalasheg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209213008.695939-1-shalasheg@gmail.com>
References: <20261209213008.695939-1-shalasheg@gmail.com>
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

Hi Andrew,

Just a gentle ping on v2. Please let me know if
there's anything else I should address.

Thanks,
Egor
