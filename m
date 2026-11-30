Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059927;
	b=0v4HofShKcynLuJOLdy8P8LjIc/rmEuEWSlNOxj7xylVXcTGr5tRZrXx5/t/BUzJrm1p
	 rmfE8Mblqg05D4qHcX6lZ1bB3YZovVQZJR7mZ0VAm+YOr63ZCWKtNsQEb2XjRhGkKj11K
	 5GjbJWlTRruPLsH0IgQfwQacnjUpB5h+1zkojOK4034EzwsETIG+32sIJbVmohMMOYxBy
	 9ZFGojzRMk2e2zWfK+U4iWF+UIUO89/9GP7dNKQK02jHMEWI9kYyE5HVx2OoY2Z0jXxba
	 Stfl+6T67Jzi99kTH4/b0Thp90jcbZ320+anblF7Rlm5MyH6SRJKrKhUG7QzkNnyXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
	b=g1D38nKshU+TbqrL2+uY1gJyzrQFEi6WapKLv3wPSgdQbYNH/HsGhyGP5j0x37ShSONx
	 no8O1woC9c4/FcEqQB9saMMOW8pXx7/zo9rYC6mTYWwMV7tyFwyeimv1CJ2EdnVu3enmH
	 mTTPrPaR7DWClgd34JtPOdhs/RjJZa3/oZD0BYnEH4oI138YVrlpfR9N2fWo8EgsmmkqV
	 FZMb659HpQrfmiCG43kMKyeiDX03ejUfusOoy2pTzssyRCgJF5dVf19BgnZ0qhf+biuPV
	 1DXYSDO/58zAUtUunjKZu2UHTpJP9lL9l6QlxCpXkSlMmA3HL+FDauKBzYBxJ0qJuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37A7606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37A7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b9c2e78aso5830159a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059925; x=1796664725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=KVdE7hjmH/SWisRd1tcfGCTbmg82YeUfWAI1siYwmTrgno79OryjCwl6BIuTRg4K7s
         woHa/FmLkUNwGCB0kPE9x7tL4eETMm9MxqOxmDePG9ZYcO7WCQ4JztuT/F6cisylyKQt
         CrfZYmPp1iSqFI53PsUER22EW0ZMfKmjJsbVnPW0I/d/7MEs8UjyZMIipvhucdE11gLx
         Hs6tz6lMoOGogU9VwEOT26nVIDS4JSITzPl2Kbuysv3KPjkDA5gLqFXefgIWGely3ckf
         w4CHpJUx7b2nxX28Mv68cl/aULgCb3PqqcVLElwqZP07mnDwZnDZUSGJZrLn1fUPA/cL
         49Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059925; x=1796664725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=vORWCuEhz06W3viGp2fD4rNT+mPDy1G0pD3NelPdM0AePVv3lbeLNv51uOfYMsXd5P
         Y5I++dvk48Tp/w2FAMHbHnxNvalj0fzgxQsr8y+XVFNQcspT5YVVmK1kp9YQGisSTIPq
         i5EuVHmxEWEtSBTY+qfEb81h6kN3W9oJrqAbcGFd6SU5ewGljTfYABSbHCnlwU5otRkc
         Nd2XHcbukMRKkh2JHrvbeoQl/XEry5T+f/b52lH7cdzOpE7yh+x1XBk07NyrgAZ6TALz
         VJorJPqs5MvDBpAAGKLYZS+F18xLNUwguC8Ojc5q7OiPJhyyx6f3mKDG7Uk3HPwY8ivx
         O40g==
X-Forwarded-Encrypted: i=1; AL+hErHlo8+WmCAb+vReU3GqvbWaotU+Irz1jvfJnSl/IZj6fwdUfeQy5jKg/Fj5BVK/WkeC+hx1F9za8NIsjcM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iehFx9zYPaz0hrwLl40FGC6/vP9ZFyjZMgFaP4IRZR8S8P5I/
	Q4Lt+4hJmlx3rcielRjh/IrWt8CwH46uuzGDD0s2G/S2gJEoZxJaP1Bb
X-Gm-Gg: AZFdTZcnnXNuFkN8nzYhlYCJ1ve/e94rD2lIUCDPciXMYWRVtuOyFeIfNFR+3HbAsu/
	P6vD/+d4dY83zuDiEEta5fR53X987QQxCYlXEHv7Jbf9efTjyjpLGd+C59K+GOFiMJKQPvjBdTb
	P82sm99fIoHVgiu15hmN+KliF1wWzdf5q6lg9ziXwXtlPfG4bUQiha0qEbt+CLcVbk8uZxfSsEz
	sK9qrjxdHTVBa6EKu0KmOWf7iQs77CiqVIKRtjLa8tjGT8QPmupwWg16fyyJUshEkWWWISyiX/c
	2wZueEU7BhFmwNyUVWbfCVB56E8cv25SEe3BVMLbkgSkhu9KhE7UO87F+EmxZ4nCYjcyLudtUUp
	VMyXUErxfmLSrNk1O3TBo6phLOJ9SJ9a7FjHn3aduvZAXkRtuNbyDFmFi4kUF99+JZoPis9gksv
	S4iK54QL0NpKWQ4VJ+TH6yqrKSS7N5YgUblqPi9X30cI342gFu9eSG1L9mz1iXkA0r3wpnhh29S
	LrngT+Z9lXmAlhBTZql8H8KRNMpHE3cd2RrVxWEywU99UnApUxMcM5Wpq0BperpjE/qA0nwmK8P
	SjVBzSuHoOgdmVNB5dJ+rfyQDmExKAu2Zhgk2qEbFW95ueDC33f8YAkhvtrrgSNtAvPJrREQngV
	zKAaeGu3QWHHGJyUwB0xweoTl4AdGlNoOpZT7E7VyvqD93k2GjNGxCwtcRn40bY7yFOtqsdJY9c
	ouW/EkE+lZmkWm8UjmW1fzLUhVsnrqwXK2hTjIynncUugVm4urviwKBzSmZld6MfqxtsXpzYr0I
	oSuHE7/H18J00YhaFNAa35AMB9pCY4hV3LDzlw8EL45
X-Received: by 2002:a05:6808:23c2:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-57a0b34690bmr36084939b6e.36.1796059924721;
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm303355526d6.10.2026.11.30.09.32.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Eneas U de Queiroz <cotequeiroz@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	brgl@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13] crypto: qce - split the crypto driver into core and crypto parts
Date: Mon, 30 Nov 2026 12:32:03 -0500
Message-ID: <20261130173203.84058-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
References: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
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

Tested on an ASUS Zenbook A16 (Glymur), backported to 7.3.6, with
CRYPTO_DEV_QCE off: qce-core binds, the interconnect sync_state
completes, and s2idle still reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
