Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615251;
	b=bDq3smZlmbtKOU91G1JHhKuas1NFewW194pV9eRsGlIkaaJpqcR0UY9hu73Dyqr66OsR
	 YGWPVZFtAQyLolp4F1jjC/RXajDmiohbuqv31RSRmyCo4ZgCmVAg0RvkqqIhyuP2rn4Di
	 vPGqnAz9InW1SCjzva9aBb/WAzCYZnYY617GU/chpoZsFl14FQ49HJkZwyuT+illVarne
	 1Wz+X58shNVX8fmqojQ3uITmcDxnAKfoT0wHRmrWroZG1rssfMKoEZpcLGDqERjI1b4TY
	 cch26CubM8RGDj95P+lQ6pXraN5SuudguTMsQFenzJDUVhXmU7WGFpc37kmy9VeWtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
	b=gcgTYuVIHji+R8jdsECvZQola7s7UpJHKC8/ugQICHMI04lgBrhDPSZUfeTETnLd0ugG
	 qxeX+scrYBE+nWnVVoT8+VmtF95CMxP5AZC2k3pVwC5D91WMkM4gEr29IPnh1B54MjGg3
	 vQvIBIu7YdTnmvCH4Me1aGycHW2Y+S7EbXRhRN3KsmpljsHkIjkoej4Kuf4h3dcr2Fbp8
	 7S0Et+X/HFxzAan+WSAF/WmvgvlBGLxVnGYMxhBhn2nCggKc1A1BwBF0o2e0mQA1aOmIq
	 KZLXb1kQKsXNQ0vswQlR6C4LO1SyJUFBXMDk9jx6M0TQHjfUwTcWisfFH7QZ7yd8OqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgj8GJy;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61A4606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgj8GJy
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so16659515ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615250; x=1797220050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=RNgj8GJyajdJG+ZqbxRuALeLXC1MqdCUPRtxBfxYVECmrxeeEGsmk5o2z+/28MMDjS
         XQfgr/bmnLUSJ8Y52Si9OX2VPniGNOqHIUwSlUaD0P1OMUSHWhINUyqFCSCkZisE1UvI
         TwM5Psa1HY8cOCaYCD9xyUs6IVg7uq4BJZbEkIcVKBsM0jJEzrdD02Sdms3h5Ok1y6f7
         yBxgoU49SKEmaAAhAvgcRLSeU361P0o/ET8KuUvcLlYwFt/Lo1u6mHpmt8NGzmwXyQFp
         v+MqNqGgJP76lyTmc0NzVw73md8irWxRTva+CKffuDP6kjPPJhqaCk606TcZ6BUq8VAa
         rSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615250; x=1797220050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=P+BfxhlMxwJCde8bILDsQc57BgpaL6yysHbGmXyXG/LS2I/NoeXgu8/GTCrp2sQy4r
         4JLDWxWWsxDYywMPP7bV7kPuva2Hw6w5rkEERsv2RtNhiPK+SAw8iOzSN9Ng/9SF439o
         8erxJFLfpDLPZmPijxDUMNflRzqtdwH5ZEeDWtXwUB2LFi1CseAJ8UNBO/VXnlljsBSy
         Dheo9FMrldXc4/n3guIJJNCPhro5nsVPAXczpwviBVXRcabNjFuLlJdwRipxgMSunU+0
         MMjo80f0PBAk5uj/0eD5gDToL5np9JvNpejl2Mm66YM03/jfj0HXStRZDGcXWKbput8P
         zxcw==
X-Forwarded-Encrypted: i=1; AL+hErH90GPrSlNIVMCGiL5TK/04Z+PCUdjaIpLu4bQBRzyim90znow2O+aaz4y+hiUo65iPCDRjWTNnjOs7C3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy8zMCZooDHXOgokFQrH1Ixh7eG1vS9iRjQidylyg/TRYpeO1W
	76qKFF4EDnOpvpOD3FC9rGCj36TsXGvkCyV5y+OpiUev0mU/fnqNBB6g
X-Gm-Gg: AZFdTZf5tO6nMkK5c2yrlhczjDAjGQ1DwQ0mqJokTJuwzV/va+TmvlPdi744OJwWkV1
	sc/wUfcJkdsUCjrBWVFQWhI8TaXZt927b1UqJ9JCxLwE7lV9VPh8GzOtTV4fp5E0F2Irh/WjoFO
	trA9f6LerpFlP1bvcCKFTHLSewMfomNDz41JNqRoSndGreBApA0Dz6tlhaQMSeqz8ThvhiAJf76
	XwZBsaK7P3vO/sWDJ/UB297d6+ZHJHi10otqWcrl9UB+8BzEpN5Cs49SAn+mI2rVhMtXv1KiIlK
	lda//tI4bVI7r+iopO7AmKzdfZZ4y4h/34zfYCVARtosniJFEe6hh4y74upIYaYZ/3lLXabG0jN
	ktTNPhmgyQT/JQBhg8j7YPzb+atwthGsEm9AyFDkMMKhzAhecGQJKHbb4f+ihhMVsi6676gmvkY
	9uOlFDRLE0sV/Y3gk81EEf9JKQ37jfZk/kU0rd3drdzAIOm7x8Mem8zMAQNLhY38w4dg21zqE6W
	GRWLho/yrnSBGsPIcmbz9OSJZ591MOAEbmWCllEqXWz2N5caXl5MvkkTLO4yF21f+uWtjJZ5b7f
	lz9xVRYR0wTh8MOXsP4zTMY=
X-Received: by 2002:a17:903:2f87:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f1ba1aa4e5mr92177865ad.41.1796615250055;
        Sun, 06 Dec 2026 19:47:30 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm41950515ad.30.2026.12.06.19.47.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:47:29 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 11:47:24 +0800
Message-ID: <20261207034724.50646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207023019.29732-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com> <20261207023019.29732-1-idleassetsd@gmail.com>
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

Hi Arnd,

Following up after Ms. Zhang spoke with her management in Phytium's
Embedded Software Department today:

They confirmed that Phytium's embedded team focuses strictly on LTS
kernel releases for industrial stability, and will not be participating
in or officially endorsing mainline upstreaming for PE2204.

To keep expectations clear: this series is an independent community
effort maintained by me personally, based solely on publicly available
information, board testing, and Phytium's publicly released GPLv2
sources (with original copyright notices preserved). I will continue
driving and maintaining mainline PE2204 support independently.

Best regards,
Harry Bit
