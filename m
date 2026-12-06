Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517229;
	b=AZ4OW7ceaSIfRRESs1XMS7EIiJIXU+OQ43xYvpwD01cc6Uvqny2YOkOPb+8uWMBDZ87L
	 JqT+lLNYtJJYLu8kvI/vRehV7LFiPsVPQId2m/Dh4pp43vMywMfNUnoZQAGVGxnlG92lf
	 jxN1t0LZxQYI/3U4tz8n1B/PL+0X+XAOZmTvas7BPgY+gcwq6KX9PC4YMRLpfGrlyKW0K
	 Oyjo+VCFwbwlntJRuNY8Jh5f889nJAIAFvgqFcv7BzWhEFbhN4tcLtzai5k8PhnsSzywk
	 XRROITS/Q1RylGhZzrtig4ND6LFZPe1lcuv849NnDKBnsPgTYSD1qNwFiLeLcHJPzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
	b=nhJUdMyYJXB+hzgL3lOj+hYNhQNmNaArHNFXaQpRhBTSdjLSxk42jlpQ1OHZMUaAT1RH
	 /duBsrZHjsG63MUkcvdk2448z3NfaaVAiKQ0c1nLJLUWdrFzcmYnShrfA8YcKlIU7slaz
	 pK154Z1tT+z+1pCXqOLMDgngnvaV1QeKxcGzAoSRvBzl6LKLb9fRoNlhBZow5aef+ivyh
	 h0oufww21fUffBRq3WeM9Wxn7lDoKax+E3n2UooKqXTlyyYpxil1rvDGDul2s5TLbzGLS
	 N3AudG86qhVVnn+H0qRvflPtn7bHDzxiRH8qj1ayK1pGOu+FvvqSpgOjTbMZZhlah3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUEPOO9q;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354F1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUEPOO9q
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so24048365e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517228; x=1797122028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
        b=DUEPOO9qC8n0+IpPjzdjLoxaxsiDdzqpHrnXYwLdvX+cv2wH7ywKpyWr089TTOJfrJ
         0Ee5br9c0HWz3esQnCvx/QSQZj0+M7kUyausp3BFzz8aF/lWn13lLvPvwv302kcSt213
         vXG7R4er3lySiwV3wHHp2gOSf+zHivy8RMb9twaZf2BU12CYPDE+pUHzvqk9ce4mmXF6
         Q5ao8aK+pD26I+AWDdYOxXNwkizHy95sGYaejagJKa1vI8GHzeQ7anGEv/ksM7Ds7HgY
         U0dkliqkQh8qCQ/j/myqOIVof9FNWLOuZKtqumkSvqhtk6dOsxjDzzoXFyvEZL+RKZBg
         JfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517228; x=1797122028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLfQIxtw7cA9lPjImAIfXRSRNU4GJJ1ssM9eBzU04lU=;
        b=LSJMr7RCG4Yulw+5/+Il2z4I4Jv6ebHcgY2xTqoUpmZbgIp6FZRhPIojib+s0gOlWS
         Ju3EVeRiCBufboMSbfWAHNb+HGylB5OwWmn6w7KnRbARR75XQTSvvahf1tS/FsU5DZW0
         KuFimhqcTXP+CzcoVLKoxrIqbhMqQho8K6F5Pl6Ad8j43nLZMfd5WQV8I6zhlCEz8uvx
         DC63RRk5ty3StMCwbLmeEQ7fnDdt0usl9f4ifJaTe8QCMQ3JGxn/ztRmNiZXmMWE3Sxj
         RW8CLrG2hR0YTgz+siTA4r7PQQJasGlOOnXKg+1F60Vr4mB9EHQLUkXb8VsjnslUV3Fs
         bdjw==
X-Forwarded-Encrypted: i=1; AL+hErFyK5udlaLwIgGmmEKs6CDQRG8qcygybwsM7qjdwL/L1vZhxaJAkUWtkSjIZ5LiDzl4T+daJ0Zv+W6nRdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9je94nx10cELGVsS/vDZfc2WFzu8FoRIly7F6sV7Q8CTVCn/EO
	ogzxuHD9yBgjZGH7CJ9rg6MGfN5U4t6dIwJu7tHS93MBiWNZRKGVw6KLpJ2MGhPO
X-Gm-Gg: AZFdTZfweHnCcpnSHgVOt1UhUZf6Ss/vPErIBwq6LI12sDS09q+mNKGex1VQ++me4MS
	Mi5fwTePjooSeWEb2SL2v9xuvjQKJEan/nsbcOlBHRz4XdR8rVJ5+4k4tRE8jqc3YJc6vMNpD0K
	k/f6HN/fj79DezSFML9Cvtf2mcEbDeFACrUfwGTCZcEXLL9W+cSDBVCEI33ugkDJ+YsFOlqeE9a
	/LcrwUU5QuQitiEjPqpg0e/LnXuDsOlxmRA8X1wBzWQglDuwaVWIQEt8gPnuJQ/SBvlMa+4MuaJ
	rKyY22AxnDqcmvR/lvLLoYqTENjKaOfFw3vOfAQNhp2Hs2XWsB6vuU9Fk30DDk0oMLQuAVJfl5D
	4rbo2VH2NptQy60M7KHZRoEJZu6NXTxB4vBwXWYvPwn1+Sz/sAajUt1Fvxp5sVYU56xDkmO1X3R
	kcyj2G7y83SHHW2Vtmqa88IUPqAHreoG4b7VMHHyhfT9OPvGv8qc/3HbpR/ehBT0u815WRtNXiA
	cWsQFlYzu60XDQKnUBM2mRQGF7IkjxSb8vfCTMQ4uUQfVDoAJGcIZ2MaXgk84+yzcCws79FuEIA
	iAhhQuMUn7BaAWVZdLIXNfpu
X-Received: by 2002:a05:600c:a105:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bbeb8a5089mr100417815e9.12.1796517227533;
        Sat, 05 Dec 2026 16:33:47 -0800 (PST)
Received: from kali ([169.224.126.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm140702995e9.0.2026.12.05.16.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:33:47 -0800 (PST)
From: Ali Firas <alishmery18@gmail.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: SCO: avoid deadlock in sco_conn_free()
Date: Sun,  6 Dec 2026 03:33:44 +0300
Message-ID: <20261206003344.85539-1-alishmery18@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260820174633.1570398-1-alishmery18@gmail.com>
References: <20260820174633.1570398-1-alishmery18@gmail.com>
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

Superseded by v2:
https://lore.kernel.org/linux-bluetooth/20261206003203.76893-1-alishmery18@gmail.com/
