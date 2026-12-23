Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015909;
	b=2eRC9i7NQB97Df/naVNNBMnXnp+PLaAkyzWoPrOvRAUhXp7fG8nd2DD0Xf7bPtB64bM0
	 7c38I53D8BZWYUEgEUagFhxoiiJ9xnLkg85b9No9aAfv5ppXiyPHHKbnXHBCQNUTm5Krv
	 grPHZ8xmLDuDPd83uxrLmfd2T3nuIhiaLNWGsnRAfjNYK1guW0nrOBPjAMvUf+q6Wp0kA
	 r48Z1NRmzpSWlZjOnbYZY1BoUtjIX/4hiCafQMvqN54BF6EPLBPHuX/niT4lTbnsZPVYF
	 x1h4u3eiB22xsM7bQqcrKbaEXq5eQwqPbk1qWoyeuIgjaM3pRPZK5uOW++BzA21cZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
	b=Zw6vmmdYvauZjHO3p+K9HcvvSur43n3LfrjFihiUTdfyMmwvtRdJM4nxiPSVilFu703H
	 PRcb6fUFZue7+sFXH48dEVYIWbzRD/44J89+cU7WUsXDM01gOKKyv0gXOTZXQLo21beaS
	 P0uRd7VoR4C1aB+JzI+d/z5yffsyTsWYXKwRkhmny2B4OIDBSYW/4nOf9Sw6HS+VYmNiY
	 C7M3t7lB4iaXQ9dC1nptfL9sYQiGdQNrIOgaALc7d8SOB2kJERVq020+CXjWKnpVdeM3I
	 CUAcqT9tmSnG0g7DYjruFsGBrXgrrz8VJwUCNfI7K+r/YuEJrAdI3qhCRc2au4BaNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15DA606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15DA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1097043f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015907; x=1798620707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=EZS7gnSNzRpvrOqUjYh5kXFWXsPn93g9fTQt8IW0lZZ8Ixh0/l4ldGt/CPaiV6huiT
         GGa2Oocpov32PcZR2VcZMI8iHKNuKcQd1WM463BdSWC+dBN7hDLaXBnsp1/+QotLKBSt
         YZIwG7dAbIED4ljOVRC4Mh2GtI/jvJDWGVJffqRwUnDAEnhA7SS4c4mlNLeiJPTzsw8d
         Ntbd2OqEw6dt+3+ntDapf9q4GpuQEJjdvAHXWueYWK7lMgUq85VjS0VhQ6b2nwhOFuGG
         IoVQeKYSqGvAmKuVr+eknCl7IR0dqeWxoPMPvS0RmQuYvyLFOEAgByIISRCpUiBiv5rV
         hpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015907; x=1798620707;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=U1Kle56AAPemqPMUiIdRQnJZesTPdiyWuVLUXBI4oK2fPt64qCfCMEHZCuIJQ6lP7k
         +DHLI8uh3THV0i2N0rY3TfRaeznZRpOuAaXP/cK8GcczMQeFzmWmWL3Uc6sGixMJmm9n
         Y4NrHnSZs0MLVF6JwWbA5cUp5UC2woPztz7R/KJOP3iwotDQknnxLUhweRBwlid+cD03
         qBu/3ydKFdpf6oaO+hXZAm7kxWviRmgg81FLG2+6hS0FGiPlMdZIr8yMbiMBBDMhhPRK
         o+T13xZiomgAKeDtYMZ/uLI2UOwJs0d40O0PKH2sMpIHqZujUwWp98lc6ik7FxDqCbSg
         eEMA==
X-Forwarded-Encrypted: i=1; AL+hErGFicpjfEwMPDZDYIf18ITi/iGjJ2QSYqaIMZzu4i9fiEU08nQrOtN7QaLiwwpdqqVISAHXXeGMdUe9aus=@vger.kernel.org
X-Gm-Message-State: AB4q+uENIe/bzRz0Q7NF0U5mQ7RomrRI5K6Hq7ChK6dR4twJlVybwZSr
	fyy4a2etkeiWftwZ1fKZSSukMq/XEuUgtoxRzHepDoszPIsu1f659tZg
X-Gm-Gg: AZFdTZd9N6d7yvQhi9KoIAf+7tG+eOWHv5DF0XHy6vlAw0LIq24joTxseLb8LVhh8if
	QwQeKwOcJdfkdC0JPafhANtIhjGCsfNDaqPAJIFtzmCccOzV/FBQ7heQCHn456K/MO4j1XPcN3d
	w2K36CD7UzXmf9VmUip517WmwaZUxzLE89+pN2KyiKL7aJO8Duof3QUXItCLmVvFxEnR0bF1JCv
	BNugHjlLU9lJD1KTYcx3XvOhSGyu192oxeIFd1rORsC9SIdN4oLPhRSFTaAGSe2LbwKg9JnIRcp
	BBkhLC2ZPs+hymNXxx4MfM/P+cyxin5gpV1jMh8kdTRoAiq9GD4F+1omd3jbAZmESds/XuJHLqq
	7LqC0/AlSoAIc4/LB7oXt/A1pTuKWZ5AFJ8eppJIvASlfZ8Eu3QLj1TBG561nS3JcUfx7D0vnGh
	p5xa7MS8DWWG39aoBioKFNC8hdnBGq0GEid01D9hzHF65UPWK6Rv5d5j1KHaCf67J9qZHOgThRl
	2hSRQLH+8sqySL1Y2nvrtstyQeh1pKPy47d4gQ4z0pXm1aV6CXA8OgRaF2LsOAIL9/l3OIjYaZR
	Xu6D9F35KJoSZBjEHCjOkCeTI7M4RZP6gPRNQx6hQuE=
X-Received: by 2002:a05:6000:2510:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4f00dc0adc8mr9708236f8f.17.1798015907263;
        Wed, 23 Dec 2026 00:51:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm4467887f8f.0.2026.12.23.00.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Wed, 23 Dec 2026 09:51:41 +0100
Message-ID: <20261223085141.22655-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173820.31f6c0cb@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <20261222173820.31f6c0cb@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 17:38:20 +0000, Jonathan Cameron wrote:
> Also sashiko failed to apply this. Probably a base issue or missing
> dependencies.

It's the base. The series is on top of fixes-togreg, because this patch
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on". I'll use --base in v2 so that the tools can see it.

> I think can just do
>
> 	return min(msecs, S32_MAX); as positive constant and a u64 as inputs.
>
> Generally we try to avoid forcing types for these as they often end up
> wrong.

Yes, I'll change it in v2.

Regards,
Ignacio
