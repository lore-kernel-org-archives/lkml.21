Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075201;
	b=LaBXcsUjlyutvkIlCHniSwVwgDrRLS+mo2n7AXLsvPJr3sGIrF6cT/Xw9uTv+k8YE3dQ
	 Ff2l0++8si14PckUuLpvn9ZSXP3pPMF3jef3cqcZkERDOyf+xhdQLUi2UBy5ZH4suPHRu
	 Sl81uHO2U94DpwmCYKzcpn9KIFqRJDHXblIvSlSHTAOoMcSEGc3YnLSI76m1ijTSbk1mX
	 J56uPOAAJ2Jz5t6/LCa7ElJX9l47YdGKbJ/7ypbKjsZIAUNjlzOV/lxoqXshRMTK0i9+5
	 Nx9YIB/a85p5oGNXHCfcFmwxl7mC0dQt0Mfn8b5NVSqC1D3yfPqxNpaDFKBnYiwM5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
	b=HDT/88ONaDsQIrMUGbdk/HIH2kUBf0oEpzvJWjVBk5sHyEYSRTJfSpr7UQzfUKMSjLJY
	 nEYINCfe8iBGD8XxKxooW2WBh4mc5Kwwcml7SfuhYxK5XWC2bhGH19faXAEu6O8UBFe8d
	 6SnK1OAyOmfZ1FkLiGQC0pnWObLl/h+6goP9588bwMqlgEFI5+YpBS8g5c1jDGy4LbgRQ
	 FX+XQ14kp850qPh/+yk768RVUmgh8ZbWs3chJacyQdfnqiDdBEAuMQD5ouVmZ3yE8GwvQ
	 diCzut+8HutgBO54zYgbn3H4k6TWqB2yENPLnSfTt5B3Q+ULRDrnthDXEojVir+wfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KA+xtfTd;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60BA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KA+xtfTd
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so4991906a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796075195; x=1796679995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=KA+xtfTdPj0x0qD7nFb754Z4PjpOOKy972yRgIjByZDPHZjSfMn2QyHNm3IvW9WcyU
         TJUpwVZOYw7vyIBxDvFRu6pQiBoR94N7WsaZqwTyEOqLY7MRJHDzeu8VqQAUpWRTc1hf
         7Ohd+WRK5SYSHNm9S4bWmDmEPJX10OJUlohwgL7WpOH+4cP3A959mi5z9h4p7vkKCBNt
         ktABNmSJZS66zzTUd/QBZWFJ3UesGCeonsAIBtDm0fpTmCS0JDWwI8YiWVnuQE6eMhbn
         jImAGJi9riHOipJb68thjsAQHaUlF+M25GqO+mjoonCMG0v6Yx46ZmIHTunJuut84zkC
         e1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075195; x=1796679995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=OHdJ5qLGBG+mFmbxH2jnbQNVZgVM4FtghjjnykCPcCX3JTGByjb27i+dDmAgXin3z+
         IGC8t1DUYGY2deN7LhzhFx6MVMjWklJiTV1CWKpdty0HtaV4wDnVX/ykNNKWMxm2XAiU
         sZiIQ4fGujaYEP2uerlf7QS7A0RjUkR0N1J+2vWTob1gRfhaukbf2iEbUGFx/Vt4F7Ma
         QQU08Nnb53wVFBjO4Jc+OxunFf2BTvl+n2n9uwFVgNJEjvkuT7qxikghegZ9PL6jfgiX
         cYoVsfT4Sm1INI8g3YHHoeBHDXYSV1nXcu8QEIONZNXAts0jCNi8UuOfc9g7axoDUZoP
         pkHQ==
X-Forwarded-Encrypted: i=1; AL+hErGUYtgDtBRhouz8+1XYvmSyfmPRNrWMh7/aaU7o/t6kJdwhV1xC2diExmBVeHfDQw90WOYRzxdFv3sE2A8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jPxI6UmubTmOA0b08u50mAnIjROHZIsN+/FcKVhONVmU6+lZb
	Qlftcv2aVQoe8KIN4ip9cvfWMn1hmJfSqtOeIKHgYzAkHxkFIjB/OY58bc83pAyIx90=
X-Gm-Gg: AZFdTZcnKOhL+vRak7Rt0ZAg9i3MS6ms6u99c6CFuyElW1oujGagw7bPcpBMi49ygU3
	gUmrXv1r+UFeHrUjDi+XyR0Cbr7p7Df5etQBUbEuL2jjkKGPlsQV8cnW4cMCZQDf8ugk3zXfktm
	FdwKhm6D4sIJS03KJBydQdD/qjnT/RC44nT0ADkh5x7cM++fLEOSCUAfRX71s5C1kRd2Z68aUYI
	WzAxgpph2slV4Q5+mQTb8azek8sGY3vfSjIfqkeTVSz1J2/CfjSJu9gGJVrOzcEwncTRxT6MFz0
	YxeHYTAat4LmBi0vlRpmj1T3w7xR0/og9qZSL+JfbgITHheT2wZve+inphHHtntvu0XRwB9ysCA
	fvGYoPz2Pikfaxe9Z5M6xmUBPIiMcefSj7ZzfrYrHBuPftDZN/WwCP+Lnnj2944Pnmd+Nt/TIuO
	qaPqNKLkBigdlAq+JXqH+Irasn9V+VVatufiFqH0yrlHFns18Y/ySOeUsZpyTumxIKchnsizQ3C
	T76dkGwv9BOK4vB0nvhSlnaz/3zATtL/rK84VG53iTVRckVYB3aEHyC1LoU1VehvwOa8JMV6ViS
	MwlF8xeihx2PGL5vL8FCXkxQCynUzzXOZNNc2oMm88XgfbbqmDkP1Fy9OUZU7r/oTbVvhaIPlAG
	Aa1fnq/YoK08Njg==
X-Received: by 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id 98e67ed59e1d1-3b41cb0d0e2mr38097356a91.49.1796075195289;
        Mon, 30 Nov 2026 13:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm56994403a91.15.2026.11.30.13.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:46:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 21:46:33 +0000
Message-ID: <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <179603344431.3767986.8615044740354238245.b4-reply@b4>
References: <20261130090802.714600-1-william@wkennington.com> <179603344431.3767986.8615044740354238245.b4-reply@b4>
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

On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> You are explaining what you are doing, not really why you are doing it.
> You've got a boot firmware that gives an initial state. This is fairly
> usual and we don't lock all the clock controllers down based ont that.
>
> Why should the kernel be unable to to touch these clocks now ?

My bad, we have been carrying this a while and when I first glanced at it
I thought it would be a good idea to just send as-is. You are right, I
don't see a good reason to keep it.

Unless Tomer knows of a hardware constraint I missed, let's drop this
patch. Thanks for the review.

William
