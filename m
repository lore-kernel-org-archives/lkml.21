Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273910;
	b=IC/f7sggVO6Wfpqu0PLnf/giiQexuIQ4XgsTCApHgY2doTjg+8Q99oYg13FLZoMN91C7
	 o68869V7B1GQQpvDSEpGUzYkUi2xGrk54NwWA2yX6u/pJMlfVHWqUyXd1S9KO+rbvIgg7
	 C82/k0c6t/CrHzPOUIiIBsNnyJjpfOCGw7jvJcn+Kv0d+LuzJv5AbPReAEQ1Pyc4jJs/A
	 Sr2CbptQDCZ2U1Nm+Rsmmn2aMbIV5UzGhgwlO594mMzsB8LEQVlIgU87ZwIWmATSibkPY
	 CxkTHBet9wans4wOZ5u+cZ7vjESYOtsM1ut7sLf939ITl4KZ571E9Idhabkp/rgbDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
	b=IdmQmSvFTtAkLlfykyIrZUAc2T0Ad38Ahyx2kmoXnFIibTGwsZV1hzs2o/ww1Mjs2S8s
	 iW/6ni2kX+6yg77DHofjun8s5CoHVOglMyKr1x1kbbsyficACyZY64FxUFFeao5434Myr
	 iA55IeETKuysg4fT2cSTGjcXHR7YvLMSXoKCVfxH6YmYco3wFqfO8zRgJShE915AnrezN
	 zDNHOAoQSFVYrAGG5OU5XYBxB0zoCASRgmuImXWKL0NK7uDA0D0Jy7qGNRsCu5qIqLO1N
	 d5srLe+8vFCSj76N+/gSCeKedQvaXh+CR8B5jB1vTyrjn6dY9NW726fCuXum9p70ZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0GhNIy2;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77CD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0GhNIy2
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56c8410f28so750460566b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273908; x=1798878708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
        b=g0GhNIy2FUb50TkiXBHqveFy+NGgskrnNyzjcDB6CrJGYMsmt5VFTnodpl6cW1A6MY
         36N+QVAYXHjmJ2zM1ystPLMCZ+Px8WQlQ23rGAenpmqsfGbMOFTMA3BA4ZxU9Wjqpy8R
         pUPRFQo49XMObLxclE3YudSwteTeqa6nLUpzl5Wyb9GJtBZ9EALofoVkkWxCjA3GBC8Z
         HivLlupykES2gZh7K+xsl6kqcbGXyP3PjIcelbKWX0cPHGdZs34+5TZhvrvqYcLQbN2Z
         n3L/aVVc506ajbk0jMDc0TkQ9wbQT6IiNtq37huhJkmwWTDiLiHbdqr2P9whiXGRMkmH
         OpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273908; x=1798878708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
        b=Z54d6YNLL5FOfNWSIfvQvylRcgghsDq0VTcvLnQDPrRpzFLL4zN7Mfmn5VFj0/ypPm
         CexXMgtShVpfRtXMNhkDpluBkliCHVe7IXVhyPlYk7EoCFaSDLqaMxjUvgWD5qBd9h6S
         g6wpqcN7U1myQjbLUNAwK3Q8zpLl27S5n1ILwurYxM0lnLxUrewtBKpULseti/SjWnTW
         vISfHwgn5IjTcFQN8abMsJ6v9wO7njSZpyFrPx0CDbo+pN/TKRco5CcZhnIOKtzPkuVx
         f37myxzzSZuIjsz7u/ajavE6wS2Wz6ZTC9AvwF1jNo3AwN5J6r68clq8umf8Dtbyjffi
         vP6A==
X-Forwarded-Encrypted: i=1; AL+hErG+k6XKiENtx8CCcyV97m/02G7xy881mw31wL2nbzlP5YzuqCiIWNacozKqYuq81xZ5/SrWBpck3WaMF5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvah0svF3vwgZZ46p0PXx+5YCsQrlnrP/C1Hto3yBEsKhQbQId
	1DGBqQ7hN7NHCImQvu6FZjgTlv5Ai26zUXmEqTAQg9Galx/pQpY7xHT9
X-Gm-Gg: AZFdTZfM1eVDZNdhz+1/1WPcHwntLgU8GyqqAR8i1dGtXZVjprob+RC4vs06O37jW2U
	gMRb4yU8twH7C7Jt5IRmGFsZTIOtm0G1pUdLe7DLlqVZwKEvA45CbfWOx5ZDONr3h7DA212oeQn
	BwjcXZrIe/MqoXAdlUA7jzPKzYMwRS3sY8IeYFipynODVz6HK+GOGHSBzcKAdeU5yg9mFSo/RJW
	MsPAjiJ4QvhbndY7CHtpsW4RUEjEDUf2RBw/HJ/mKn+bhSQpDNy6AwkBVHq3nJjbneLTWYx9HdX
	BHFX3gEa0NALElSWNa/4YCFOVaHmuIndWMRiDbDSl58Qybw0iNa51hzn1eDlZYGfSIXv9/iCgXY
	PytybDNa3WN1U3F+BFMrxMJzINzSt1acNOichsdjX81QQbQ5wBeuSHwxaxnq00VahOCvGZIrNXM
	q1b+2pe9emVNLtK/EiF5Z9dinkkb+Adh+myZGA1C/ULiq8Txu38rFUo61hVqkPhUz0BqEyQPefz
	ZpZuapfaT2OX5hu8FZxtfvkw+j897rMUcDhX/g9yFBGzYuYmHX5u6nmspnhBysVqjVn9Mu+humg
	3bATf2I5/W8ysTq9Yz8+zVKSF364w6tobp8WCFAMBpx6zww0EpeCeVg=
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id a640c23a62f3a-c59e12c22b5mr940340866b.16.1798273908030;
        Sat, 26 Dec 2026 00:31:48 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm564261966b.60.2026.12.26.00.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:31:47 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: xzhangjr@gmail.com
Cc: linux@roeck-us.net,
	jm5905938@gmail.com,
	ricardo.neri-calderon@linux.intel.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Ximing Zhang as a coretemp reviewer
Date: Sat, 26 Dec 2026 11:31:05 +0300
Message-ID: <20261226083105.3123229-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226073547.11679-1-xzhangjr@gmail.com>
References: <20261226073547.11679-1-xzhangjr@gmail.com>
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

Hi Ximing,

On Sat, 26 Dec 2026, Ximing Zhang wrote:
> Add me as a reviewer. I can review CPU hotplug and isolation changes
> and test sensor removal and recovery on my Core i7-10510U.

Your fix for isolated SMT siblings and your review of my
documentation patch were both helpful. Happy to have you as a
reviewer.

Acked-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
