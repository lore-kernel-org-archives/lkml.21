Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305097;
	b=WDkbZoEfxu6GECirHZR6XqY5dUNG1eP5VeZ2WoCcwMJ2hGkyu6MKT/WIxk3cGs1cKMbR
	 FlPBXF6Ryf7TlDz5OqxUlc2OK/Obpwr/gWbpM1Y4rcJYEgHljpQeNHL/R5kP9cHNkOgjf
	 TGUdw0KTX1Te1zC2gtGILyvd/vdajh2SUGzVhgLQ8u2TCGCFaOdBqBmS6CZS0E5QC/5P1
	 1lNGEpbwbGWEzCAWMHxwVkFmPWlRF7Z3ccBCDawesG8PoviGqBFhF05PkhDc/ZXqdfivW
	 k00o0RMjNtBfMVUxZfhKGPaIsT7NRsZDxABnkmC6W5wPhz4z9HTVQ1Jm4Ns70zxCHfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
	b=VahLj9uT/qZQfAYFdoqanv4e20EShnlBKZQxL/CS6WFkZu68qe9Z0BY2u4XKB1/l9q9k
	 EXlySLwln9EMhDUXGidJ6UWaKdYEE2HQ5paDcIfHW250KdL9V+Wm8FyfsyBi5TJcVNLg7
	 3c1wZ/N9vqcwhg6icqt/+8VeLb80y4x4jyiVjWndg6h/dSPBWGtMFIOaZ6DohERbGrTNs
	 8FFNql/umnfdCPbR8pPpDqfpoVbjoKxz2D9GlOowYdlmCu2/dxkEXA+mlkp2wNfQObHhe
	 JSlOAJesxsaEtt/tpZF6NTRo9Peq9Lf8x2XlfkXD1fdfJOhDvRl+MounIG7lWBRMgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1276B606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1276B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24280775e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=zlv0N4OGQE5qeRAFJOq3M1aV3f4y1H1JfPIbijUVHiBiuWluPDHd9pHqNGwK2Jn+Z+
         GeWmYcyoGXy9kErwxKA6KqVOx8neyx8vyhw+nniA3TmGUreyWvHzn5wQlS1LSF8S3q8h
         ssm88LU2EchDnIMPZaoPe7WJouPsqwaTSlwAYy020W/nrf18JaKu9I07XjmF0cBjOW1d
         l//AqLvaj4Dbmq5QtJ73TJI0+XA4cLTkv6WfYU+c2XHfEAssJlb4kNE9Kn8+iy0KhCcb
         4wDYV03Z2QMILch1Pga97zxi436zhwYTZAfyFaypMSS9Hn9+9x+4FbVOO5re/4QyQOj8
         U2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305095; x=1796909895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=AoFsAcExL2CgT6ox054uu0tA/3gr+i7XDKd89ff/M9aoHvqPEgurG3nq6yVmq7vx8f
         Qr9mwNtFb+62YRVnRiOZ6B4cw/NFRNEDup1+/470v6o+5F6ATMnemIfKA69D+nz1mbQQ
         35f6sGLif1iUEmWbwakqCiyOFmAuRx0MoUl0Ecfd/B2BOcLrV/EzvKXKhpIbyDYQ95zU
         fdJEyUi82xWLdLS7xGlyFup1+UJKN4EuWihFkSiUZdF5Y0V0R37Cgs25lSLPDLyOy/uH
         ljnX812DRJa3QhFnCIpireLXdKzhG35fE5yj+wOs+ItOp19ot5oG9Z0k8WPPIOIfDRE9
         R9Pg==
X-Forwarded-Encrypted: i=1; AL+hErH5jLr4drjc6YrSvf4Kc1EQpx/dd7kdue+sX/TCu+DYvhbxJyiU7YKZkv1csh43yYTti3ufhnGsWLAvJ/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DZZQ73lFxUenxZCcacoAEoXFooLsN8H8hlcY15WH/d/dBGfGg
	ePFe9JsQ8UZO6axukISO6hIywZDAjmDjAbBGJC7tBeg+XgAHn38sY5D1
X-Gm-Gg: AZFdTZfuNlJfYNtiC8aLwIdW2zAAVRy14AXTBUrWGo61FsaV6ctqrWVzkEv0Kl+a1SL
	g4hct8hsgL4W8D9WYeALXiru00IXB03SlL5AGwg/HzTqeXdYs/aSIEnGrwaZBVuOpzXc4jdrFJW
	3MGcPPV7YH27PXM9Gdjk3Jt5dKWBYeJcdCKXDYCSSNDvlMIebzdz/G8sUUImKV+6gvtZl520CdR
	n2fgq2vu5jnK33nuCJ8qhuSC+Zoc1j1csglNbyrZpynMRpVXBLTUjpEdR2IzoHT4FSo4WhaUT09
	FNBI3vk5XmeNmDnBPW4/Gf9gBXmx5IQ10TZvOTaz5Y8/zPHYtV+uxcW/EmFSmZ4Kq1+nhsQ+soQ
	oHCMMTWIIyNSpW4Tg9bTNC+hJ+L83BA+slUhTGYV2TBaVajmhs+U6qhBR3YrjzOwrwp9pbZIiMj
	DRWH9uGk4pn6ebZYnwRus5HDq4j4LxiSUKIG6x1FCHmgi13dRD0stVKavzvH0S8gqfP+3e7ynqN
	CyG4vP/LYmmUTRiPiJ3Xhbzty9LK9onQvArA8YULOrmx8ZaLe03fJgwlbP3xxgOf90fSAbVgiB6
	vIV14nDs2p5zHIvmSJiGUgS6Vm1oUQXW00hT3d08Jv9yGCRoU02E08HHGrhVi63Z0tZh1CKmGGU
	bbXKNKnIvOJ2IhmZrqoPUeFo=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318;
        Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu. [89.148.88.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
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

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
