Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523618;
	b=yZnH3KhcYTTIWhUq0axLaeuN8/s+Q/WiVgTuajSW14O624tuqDyvZX6CjngDjmD5+4Wf
	 OAXlGRcBYXlp+feRpg//ePZpNiWuNk+8BSWxpU0shFJe5LouOY5cQ8ivg+bHfY2ELy9x9
	 A6aDWuU9T5HvlEpxlRWh3HniOx6cNWI/uNStDA+GbtE0Rm/jCZxubweCPV0K9hQzTHXpS
	 Gq0czi3A+fabf0EbjyPIun1iIM0Z17Z28nAmPd9x+S0x6JOzOZ8LtAw53E10c2sWfxGvh
	 IcTMT0T5xYjllxctGmZuQ8HcvNtUKsqHzGF0xQMBnLJtPgQBx3u/wJkn70gi42pNe/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QD7FRYVE/sruf7OKFrMRbJpI9ssskBpNvr25Fmv7AWI=;
	b=2s1aSkKzbDa7v2uoigpJjUW+KaO5B8+JMSea8mf5y+Jp/26GEsse9tXfwSomAHJNyd1B
	 ncP1TQ16+1CIhBiLXvXtMdLmToh0tPfn21CzFOkunZ273q9MZq69YPaRJvoVzbINOkw6q
	 4dsdjBTsxh/Gdvp+904UdHZNHfhMDXp8P2oWL01AqHwMvFEfRrEy95VrB3rq8XGe2Uwy7
	 bwTJwdRaJeNCDPcnuXSWaAp8QwXDTj4+XQ0gt7odGV4dH+gipiOR24iVup0RTIrV+Poa3
	 uhSzxjwal2CodyycAKef1O0EQP6QiTIgTHJSl8QNtJEX2YAVyu1nt/DKPdE2kUDMpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKeKLVcB;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5960606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5960606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKeKLVcB
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so3870471a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523616; x=1799128416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QD7FRYVE/sruf7OKFrMRbJpI9ssskBpNvr25Fmv7AWI=;
        b=MKeKLVcB3vCYR5TWny4auuUdH4KOJgApVOSQ06C6JHdOdhwZ+QvB3qVlQpvXgZ5JbK
         TkfGdTVPibbGJyJKb45bzA5gokSO/vE1BmtXieIj+OjR7eCbsm8MC9AF5ypYzuWldemV
         1+TiZeF9GI7T71YoSwLyuei7hs+Kj5mK2eS5Gr+Lfn5B2XB9rn3S2K7Qnvqd1M9vwTkV
         A0Hg0B+iGJguxfR9TMTSuTiuc7lpHLgX1uldUKPlJJUtlpDxgfsflcnSb39EaX2CUtiq
         d0CXEFoAj5s4tYDTNmOX0t/OUK3uec1lb9uvdbtN9Z5gvdQKjqrtGsfDJicNIRLtxNnO
         5Zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523616; x=1799128416;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QD7FRYVE/sruf7OKFrMRbJpI9ssskBpNvr25Fmv7AWI=;
        b=10vB3PntZtNESXMuo9ViHg7ZrGXIBC2lLMqXH7FwCPJgExj3ZhyUv5AwZuVcFT/J8M
         cM2ej7+67F8QaHMYwmBMDW9/kKEHUp6gIL56Z6WKfjsHKYdsCS2zTOLabeOr7sSu4aX7
         bDTxavB2hG4q1ktho7y+27NNjgf8zT6w+lCIipCdxlmxaI8feEC1ZOFDGy7GxfP2C7V3
         9CUF/nMcE8Vj1qYBnnwEuRYk3s98eY0zHxt23Jf4d6fYv2mmbT8STd2YDb/Ty3lmvza7
         ise9QZzg323icQTkK4Odt/62m4Z2ZE/L5TFG+ZTFJBkd6OWpoPY0jbTzutHBk/lo8r7n
         QM9g==
X-Forwarded-Encrypted: i=1; AL+hErETrDNAP2iuNNm4Et0EccJAU9emTmpyenBSqRJbp9D6RGtcAtRQ+dVZrK+o4WZPBDvUSXwK0stgmb/aXOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmTlsldY9XaRCakjWNY5C5NZdh6W31MrxHg4lY9eJXHKpKPHor
	ElPvkiXcGvaG6DJoEz2it3QEg/nldOOmb23kpcbu9+k5H+3d46oEL0PyCkwBsnhY
X-Gm-Gg: AZFdTZdTPQyAYimyCQn6zrk+rzxFYWoKUsC2aERLf3LJA9mQCe1lwdRF6vvHaWDvB2z
	JERQWcFcrO8mfm7SLEnlAedXUNXzJxQ8ARsV7vZY+ofevxiWWbGFLbWYcR068zZTcalETC1j1m4
	cvmED3/Z/fgbjb1wEeKBdNmDSiTpzBI4YUoDTYVU6lRKeaxbpIxnjSlgODEoUqiFbe0UZ8kOjxS
	Xnbp7dBy4RM3HDKUQ9ugTr5f+tTHcpDKDePaT6gABpDRn0XKBLZRa4AAPZCf8/AZmt1UWhATmNL
	moQxvZZKaSRWzkewibF1x8riq+LuTozC1tTAK2hKcfo2JN0fk76dl47l5mJakcdNiY0gTjE2wku
	NUW7gd6imxA89iWzqCf57nENvTvRhkID5ceYqITCVUsBo9+3I+Rs+/ZVmZjlUk6Q5qrQ6d9BnM9
	vJrZh5twPd5zyeDfNupn5L04emajTPbUdlhFZEGz8yMM2J0Z300KBBdqmKFsfbg5hmJd2X2rpRc
	U0+UFbk/ZY+p4v40MKODnxmfNtGgjDTy2qp+lxgFuYjje60smlvti+mmlN8HxtaJQ1nMAVNtMQl
	+ngrOhIqOYhGuj/Zn+zNj2VJq1FJkJWufC5w0rZJWzwLZMZHxCIYuVsqKBmovMlUMt1QlFIsAmd
	Y+IY=
X-Received: by 2002:a05:6402:1ecc:b0:6d0:340d:3087 with SMTP id 4fb4d7f45d1cf-6d2ff9c7792mr11379681a12.28.1798523615828;
        Mon, 28 Dec 2026 21:53:35 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm8187282a12.29.2026.12.28.21.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:53:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	conor@kernel.org,
	rabenda.cn@gmail.com,
	alex@ghiti.fr,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the SF21H8898
Date: Tue, 29 Dec 2026 06:53:31 +0100
Message-ID: <20261229055331.381073-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
References: <20261229035237.69657-1-matjss3346@gmail.com> <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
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

Hi Qingfang,

On Tue, Dec 29, 2026 at 01:35:57PM +0800, Qingfang Deng wrote:
> C908 does not have the H extension required by KVM, so is this necessary?

You are right, KVM does not matter on the C908, I should not have
mentioned it. Hiding Zicbom is still needed for user space: the kernel
sets CBCFE and hwprobe reports Zicbom, and cbo.clean from user space
has the same problem. If there is a v5, I will drop KVM from the commit
message.

Thanks,
Mateusz
