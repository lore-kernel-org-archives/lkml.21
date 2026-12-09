Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841279;
	b=whzLKok2pGvg7wSR/JMOs0SqW4MrVtlek5rm7yjkPyngARCcG5gFYCJ4GjKdL0r1h/M7
	 8udjwmwWaQ7Kysp+e1SOT7hKT38ybYcQGceL1wTMAeHhoWmEA/ugSEnHA33yLfE8GLzMd
	 BBP+qH3yyj8bij7pPRAZyW7k060IKgid+xCJOzw0yplID3Y1yc186Rc5Ity/tQU3HA8C1
	 iFYm/cr8xpMYkXhw/FiVPiNnrRvP4FSy/d0oWtWyNj3wt757Esgh+G4p1/97ZFJ35cmAG
	 Nh2LDAlDW+Pp+Dq5jf2Pou6w1og6tSZhxtGZegrFtCKyVJUvt+v9L4NHHwZD7eRN1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
	b=e7eshHb7XoImHCj0LoeYJ72S54qTkTpDjCvp+Zcip9lAl7WKzdArOa8C4QnEVR/wzraQ
	 XLZL0lTbOgP4kxzFMoCZy5mAxImGTAAFkZmqu8CDZwjcDl+gWYMentG4ihmlMe1ZnDZSH
	 tLAUQAGa6+e52PfdxqIdgQzAt+L79u2p9VSpxhqtFUph9PegZXi+9bm2TOkq71zqO8+11
	 nK+2Uc3xZ3tCp8v4JpJlK1ArW8+Sw7jnm6gAtrjbfpwt9XJP/qvB5K7ei49PDilCKCOsy
	 KJwF75AspwMNzEjNGYu2sX+GgxYoByso8G1+3xaH8f/xsohDBmv04ajpsd5Pq0Flo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B22606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B22606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1086484f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841278; x=1797446078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=nmrOWKSfvth0O3R6Xh3yygCc4S5BMc7n0yqQz3ImOPIHohEJh0H9MOFdaq6mDslx01
         CS1gTdvhJ9zspKVLDPxmeaEQoLdHmbPJkd3tnWJRNEg29llJQpEK53LngAD2sn2HmBx/
         9rehF4ayrXwP73VGMC0HD+t2fQRHjy5V0LjMwfkhS6U6+L3Ih2l7f6Fl5GoFpK0W5hmR
         I7R+/g/31m0Rftd3GQa+0fCh5uTIlALGzkNmYsFWuYb7odf16Zsk7gibX9q62iMmgPpi
         MPTv3J4ezK1/dJF7XYnzdmEHjGjYZfGl6Eq+CsuPsp3IFRudDJbzUgQKijZJLTNo/hY5
         EnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841278; x=1797446078;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=Od1dZaN7ak3Rfa/oG1sARSUefePgtQemGXKy3Da/huyTXlHBZH/XX6Kz1H3s8QVO/v
         VF90wBVU53NilsMAm2We26WXoq6OQ05lqUp8Ta5Xtr2c8vMKbgWosVO00CcJWuRe1c1I
         /T9DbyY9+qHK9nz9dU3TXZIzXY4gYBae//m7TYnO3DKQNGkMuqf1A13+rQQwes9cZrsG
         Xc6Hw7zoLAMuCPLjbKRoCu0BLwJV9NAtX64cziST+xqUSnlAXXQNO4ammzd+qOkF3R/w
         bjo48OCOYNpdQ+xtL9AWIRgZk8ahnk9jSrwdyFSXtE6BQkhcjcOwIDwF9h5JeZnwXCOP
         hWag==
X-Forwarded-Encrypted: i=1; AL+hErHPY00+jN4rQ8Um6wqVIKMeKc1eYjE8p9RpRF8wvp63nythrC213CLNv4j/sg0Z6MEMc2drnHa/PdMDMjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9UtHLSUDevjQ8z/GYvE90X1sibivcVf4rU+fnBrWRDgusWGSE
	OMhTgrkJ2CQl8iDTcRsMDOn8LF7gkrGHezLpMSz9ih1s/b/PY9L4hLQgTIg4g8bK4QE=
X-Gm-Gg: AZFdTZcNvcfFycqd2bYPWBwxcvQddaXFNiPme4Zl6Ve8HU276o+seZVNs0GK9gGWXd3
	o+nBaVFnneF9Fgd7F3tY6uz2zyor6u3KXK2FU/L/E4nX8anNNArhHDGT0Afxt3Pf6Xwa4bNEpPm
	tSVu1WLwGkkVvtll5yQJUp1zWo5ksVUBq7veBeEs/Kp+lAIVG+72L9bCHSomB3RBKuOSrW7awNC
	yqQIyhFoKoOBRZeXrTn9WkLew+zIKOaOZFvWc++GkLMKCdbDHiWuKfbu77/JN2mEGBQO728YPEk
	RH1M5wK2P30a1SlrYg47ib61gh8gluigC9r+Jz+vVKCx3y2KLy24zEAQV2WlepIozBFy1RfujKH
	e4D4F1Cu3lO+MevJMD2CCe8SYOWJWLh7J0qEzvkwaf7x8FpR54QYCSEOIsG3+rOdCLBof/Mugs3
	76cOQzYCYyYBPlH/8VDbsxtZOVUNYEiFxF8M6fd2DojOS7phCie4mCuiOcC3HcGgg14HWxCPm+K
	XGyc4tLziGG46bt1l6KaLjZeDuIthhNBjF30rlf0qcbdHye9b7fdYSHxZrcuh+nMDWur4fmxlCx
	T2CHk2RglVjHpRJAMA4HtZmXmTTOIANnvOP6eyRoKi0TlBzv5acRwNMbXpUetguYr8AtYXH4d4A
	hFhYQ8UohKCUskNmgk8V0QFnf5XoM4T61NAXhS+dvUAS2Jd3lDy1YG8C76HNBnZyXmg==
X-Received: by 2002:a05:6000:40cb:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4e04b781fb3mr6071625f8f.28.1796841277466;
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm7757989f8f.42.2026.12.09.10.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:34:30 +0100
Message-ID: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
References: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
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

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> I don't particularly like it being named 0x1A. Do we know what exactly
> triggers this event?

Fair point, I didn't know when I sent it. I have now logged every battery
event (TC 0x02, TID 0x01) for about half an hour on the Surface Pro 11,
together with the battery state, on AC the whole time:

- 0x1a carries a single byte of payload.
- It does not show up at idle or under moderate load, where only 0x16 (BST)
  and 0x53 (DPTF) arrive. I have not yet checked plugging or unplugging
  the charger.
- It shows up when the system suddenly draws much more than the charger
  can supply. Loading all 12 cores while on a weak charger, so that the
  battery discharges although AC is present, gives 0x1a with payload 0x0f
  about 4 seconds in, then 0x1a with 0x14 about 18 seconds later. I got
  the same two events, in the same order and with the same timing, in two
  separate runs.

So it looks related to battery discharge power or current limiting, but
that is a guess: I have no documentation for it and no way to see what
the payload means beyond those two values. Do you know of any reference
for it, from the Windows side for example?

Unless we can name it properly, I'd rather not add a made-up name. For a
v2 I could either drop the patch, or keep the event handled silently next
to the protection-status TODO with a comment describing only what was
observed. Which would you prefer?

Thanks,
Ramón
