Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366303;
	b=BeRAd9WYw/xqBPsrThPGX2YUfACrgj/tiHVOh6hNCMyT8DjqRo7yYF67GyoNp6KVPumP
	 8H67Mhck0QUC67Po3OllOAmYjt0ITFGnYyxukZU/1XLmEASeoAELDBE7yWzQ08ScDTG9b
	 BSWQY2eX2G4U6fL9HZfPURmizecy3h3zlJQ0Bzjo340OYO+DbVzG1eCC1qFzlQeOJoqGg
	 JO/SMIYy/2A4mlyqHV28KYN0SOIM8+++ecXvFvAwpjL/NdmHMAi/80llbRl557nfGIF5w
	 RGDNnUb4nlnee1a1bLZeKvcInwhbWU52C7Oaq+esRUXuqm7dN6tKwie6AL6TrtwnLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
	b=KxvDz8V10xjuF3wL906bAJ9/QNYyLMX7RuWJXSrnCJ/WdE0w4hA2BO+OXgB4ZUbV48Vi
	 SBtIgYUF0Vy8rQN7bWLxFUs/JXaFjFVPIBuW1DW1w2+yQ/vnnJgpAmoyyUZypnqXG9sT1
	 FcBy4e6t5oCemFbI3fZ+Mi+JYRT3Kors4lzIxY4k3YCVWDH88cYUMd3ziNrHTm3Z4mpaE
	 P/xYbcve5j2ENmRWZSP+Rquh7sbNRrTph2mK8IWE3RS8vXFKLFc3cb719PXxmL9ENH2uh
	 /zQLlok5xcmnHUqMrziP0MaxnPrCvny+58nDncp6OmCCFejjYCdMr1RFV2y6MlISUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kI/l+Ftk";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8227F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8227F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kI/l+Ftk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2695805e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366302; x=1796971102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
        b=kI/l+FtkkkPJuGKRneApZ62g//Lle2oEjkSey14qnbBVVN+8i081J92ua6HlcyP9Vm
         dMHNbzkUdPWxWTeLjIumZS79CldBDZvd+h6FSo+5VejMJ/rdkQlFBxujixJIak2cQTqN
         SnAACtKCKBnyexVKdmK9ZufEC6zaX6YGPAtFRsjvIF7IzcteB0s8TwDXKe+Xv8w1R4aS
         B9kONjc9ekbG/DY74+PiDXeQXuDO5sTeQ1D9qnaA8JFO2Dz3d8WVS/sa6y1ybF6yeONk
         Dwg1VHeWOkWGlhR+HUtzSgnzir9agfW7dYXKpdWDXhP0qqZEJ+35JFKrZLkWKWnFtO+X
         2N+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366302; x=1796971102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htIqN8IeARquuGE/ZSuwPEbvuL31ZeLfWdSyn4YSaQo=;
        b=cKddR+EDsEQTf3pG/bthSpCkaBVrD6Lo5F3Ks8Ir7RDRGPgiSulZX1YiiNZvBLzXhs
         wrW7XCcExDqDzdt00c9BwSl69ij6dOrkS/zWf27eslrrs8K35DB8YPSf1SSwTG7LT3Zm
         7mUDz2jdZCFrH6Wex887P/32rj2swBMf2ybHFtoZPpJ01ng4OM4+8y3WvHWRKSB1h5FR
         5wzKjiAxOyTfJpe0dRxr0q3fdZcsmkqFaalPLjKADXN5WWHedjc1tT8nPbONctdKxjsO
         xVe7zWburC8Ur5WqbPw9zNQgnP0oUFE5RzNu09UCZpgUt8hBbATfBFfbDDKmSmO+kENC
         RJrw==
X-Forwarded-Encrypted: i=1; AL+hErH01xc0C15wqfMqEgG/DQHspygzX1kvQ6/k/JOKk67H0OzzDQr+cv5Y//8qzIArweCIEbf6g+lmleKwXIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/InLAR9x/us+1GPpZcFxj4aVIDepjWu6btNK8gXKbSkwMEcFHR
	l/YnzmP966KbP2T6l40xTTDeqjs7pUEHKtCeeU8j+ZR+ejXOW7e50khA
X-Gm-Gg: AZFdTZdHbO7KZMzlpjExKbbSOWVC4N8Il8TiMyJUbVuL+D0VmUD5xeTMtgtzG6lBICX
	x4XVaKf2CBShlb8jjKYLVBexcRZcC6VDfuqj0X9qYN71Ze2pRNaSPafTxSZTnTEao4dWxvsBZgb
	Q4Pqj3kPJROzZlCCtOxJFcgXJpaahi31u0wBZq8lc/40dMSM1V1wMEXaNlUe8OnzsLB0x9nAYde
	j0cG5wIxZKvdsm/8TOUNRNiDhQQdSX8bWiLqk4S9X3nZKVP7H5uEbOhN6dbzfBQmhIVYzcT10j7
	lBfVANKRsuhqv5+g3AkxD0Wn0U8TORnhPFYjf1MUAeAWqS8RDaUz6uHtxhXi6DZxKmbatyBRCw9
	4OuNtzovIJppRFDGXkZQd+u1FT26cypo/gOp/5S7bijUTZpsr7X2dnWe3j/lspGsmlw3Re1Td6i
	uSoZ7hAzl7+24Um61CxCDS2RevQuJsN/JwyBKrWL2mLsFM3lNwGnE/9hzHgDJZ8KHdEfwGVxToh
	uVWGFkBziuOJkLyYKXuFyHp/O18RTiJ18HJuSP/pAZ2bfbVCkEM77wV8bv+IW3E+mUKGAM8pQgG
	7u4E/f5ArqmDPHqKinIVLgklzX+Um3Qwk8Q=
X-Received: by 2002:a05:600c:500f:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bbeb8edbd7mr14740335e9.23.1796366301884;
        Thu, 03 Dec 2026 22:38:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm126296045e9.1.2026.12.03.22.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v17 2/3] wifi: rtw88: support channel switch in AP mode
Date: Fri,  4 Dec 2026 07:38:20 +0100
Message-ID: <20261204063820.3896551-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <a43675cf3d7241948fd04e9ec1259d8f@realtek.com>
References: 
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

Hi Ping-Ke,

> Prefer positive list.
>
> vif->type == NL80211_IFTYPE_AP?

Will do in v18.

> As Luka's comment, please conder shrinking your commit message.
> (you can make a decision yourself)

Will shorten it in v18.

Mehmet
