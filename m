Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406385;
	b=ESJY/bF1ITxQylPbcdAvBCFjyuzgxB904oDkduM/bqkpHZd//le/O835N0wLJxN3H8mo
	 HJSmitPoI+iCAQ5Fqe5lEOHBxk/UJRKlVXAYXezwdh42C4GGi38Y5iYI954EwihI9oHzn
	 X5l2IS37s0ft7EFdENE39dS0yXaSECcBrtOpsCX86tgO0KXazx1wl9y7ynto0ytH6JMHU
	 M61I5nF7g2hO9lBK+fwW2UD1JxjVD4jOqS+/jySxrrA6wQLDLBY2JhUJRkxc1BrZo0aEt
	 yk6dC4GXb/99oERVb5NwlFaCVGR6WozuTGhOlJ696Je4+93c8vW6enAViJtDkVo0R5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
	b=1EGLmK7UJffN2wkZ6wOxxEka4Gk52uo+8eD/FaEgwMLFKN1wdB+5rlHVe0DM0VCifv1t
	 K1Olk6s43FSXVoPDYTWo0vtGH0Fl5R6XIV0lqGzs6b4hS6Asp/HEtlTBEqxZIKS1QJWjw
	 RGqgcpwmXtcw6/yLAxBLJYCOyVvfO5t5/1hoYy2KZk+HI8z1Ozt/+VG+RCjKBA7burQFX
	 QiQ2xOg6N5Y2yfogLM0KSTmHga0SwPOpQL82iwhVXfVgg2+i/NJGOdN4ItLMTc8dIyrgc
	 9R0Ctb9rayDguwt7dLTYNvU5y6XNk2bE6wxlFCSpexSV6WP2iYHQQt5X3sD01Rbkeew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGj2QVpq;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29F0606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGj2QVpq
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so858448a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406384; x=1798011184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=EGj2QVpq2hBJKfLgwVVdgrZxmZpWaZ9Xzkc1+0K6+xStCP6tyvukzeuTyihJnbnG9c
         xY4OGgldN/TWbbwGmB2hMiWiKtuEB8CBn4qbNE4yi9CjbZ+Oh8o6DIWBmxZmT2WGN6su
         wOsWV003FfX1EQNMlUUkLJ4iECzaBOfXsKKQrRKymjr8vKQqnv5ANZW2HxYIg8BW6cep
         n8WBY/ee/x+prqiLBGhBq2QKErnrWWVG4eInI/6dpa5yRtU+VPakqd55Jc2Y6RjMrdcJ
         PUWQpMfm7D80BrsE3n/flMFek3Df0Yynzk9fAyW1iizryIqXmW1IMy8fItLCj4wTM8fy
         kxMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406384; x=1798011184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=hKWAMlkuPiqLA+f90dlwWlfN2W+DJ5vjFrC2B8o1UasxplrKX8gE2GxgqUL7bDYSRK
         AVSm4N8oPq1MBHA1zXS1puvcbod0O5ZeKvld5JknP3/xQ1e8m3g/m6I+pCj7G+4h0US5
         58OqVtkpvAaE/ic8bjXbKxAVtd7l69BL4MsfrjMSHgQlpp2OG3+S1OV4csQWzDNJs+y5
         uLEBIETJ578yMd/dQpjc5453sxgmwxidD1aq222YsJ+fBsf3Wyp+kHRZKLo6M31MywM+
         JboCUVBrPVl7YzBHbbb+Sdz9LpxWdk7mAPkHz/KX4sqwl/ggfaMfD9xb2OJTwUmIeIJM
         Yqkg==
X-Forwarded-Encrypted: i=1; AL+hErFxH4ioD8B1hvGP/9EULgxmtpKsRAYLIsamsf+rmh+I3pze2rsqCHxLIoIAgjMMh9vWEXP3qrwhmivOJGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3tR+4Hqz8P+vuBifrNsv1o31J5AhE4THn2skVuSbHhPRWafy/
	lCj06EAlMe0iZvIZh5sJoaDpXPnh0srpxGgOLssr9Km5+Rxzrb//haj5
X-Gm-Gg: AZFdTZcC3/6+gods+KHQLrki3ve2d8Y72tltYHqMHuo8MergYl7To9i1NWty2UhEi2l
	mPFSzEc/vDiTIATD9ddotjNxehYCMsUuE43uepRbZpGjsoldroWA9RnUQ5bvXV4JdxWdOUzw8ba
	lEtCMV6AXDI+30l0VAyvvJllwuZ6KZQmVbAn7we8xH3s2J6/CoNZrxz9kvccRY4znXjAYTnUwRk
	spQLhFvYbuTahQeOFROX5eslMnP8vi2+Ik9teDJ80FNbkbLuCa03O6Ae0ALRApXijWJhHlHwYfR
	UcRf/trVkIX+X7SVAu5eCOdm6BmE5/om3NliiIZdakBKFqZY3ox3rcu09SIjL7eK2I9/wbzbFiv
	kKDXASxIeoGeR2y1UJBKc8EpMritpytqDzg3fY5Tsl6otQT4XpxF03V+bbN3WBGj/Bks9NG3cJQ
	if07yMxRbZh+xp5kLdFvOtIOIWKV/A8loHK2zWrMPO90f2V9g2GQBLvRTNvIiXThFthyNO3EyP+
	ZAlAQ2Z6OvFgJCCe7GvvesIpDYIyjPh6sN8LmQywQJWTohq83mmQS7MbWof4TeP210Y34aR6WcW
	+3F9ls1HtmckxfVntPVNe3+KuF/Wx0allPawSyZoB2hy5aOjQsfluWI=
X-Received: by 2002:a17:90b:2681:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b945ee5361mr1511931a91.22.1797406384205;
        Tue, 15 Dec 2026 23:33:04 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm7703958a91.0.2026.12.15.23.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:33:03 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Brian Cain <bcain@kernel.org>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
	linux-hexagon@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hexagon: constant-extend head.S calls to out-of-file symbols
Date: Wed, 16 Dec 2026 15:32:55 +0800
Message-Id: <20261216073255.2802636-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261121043636.1296130-1-shingekinocore@gmail.com>
References: <20261121043636.1296130-1-shingekinocore@gmail.com>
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

Hi Brian,

Gentle ping. This is your head.S patch, rebased onto hexagon-fixes as
agreed. It still applies there. Without it, allmodconfig does not link
with LLVM 17 and 18. Could you take a look?

Thanks,
Tzu-Ching
