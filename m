Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736883;
	b=462kPeC6XWOxVQZa9OUFP9CWa61LA4haY0MWx2QStZwVYJwO+IglwE2Y8nXKBretY/1y
	 ueDX3yOUkO+r8GELozDmSyQZWqO2uX/bji3HSv6mJ8QWG6siCZbxy/iF3yJhBCzYWk96d
	 13VGFFMbm/2cbvUWlzATPitmLHlAZV9/X4AFZXzmDXTA3iaUilMZdULrHodAfZmWbNh36
	 czsXyFJvtE3kvXxtCwiV4e3Hb72ZZ6sY6eC94QptJ0Mp6XMvlo3YqhVKy0QyQ5fDhaY9X
	 /0xUaURQZP8IafRuSC+/0Cb3gpW3qWTnJFli7G5RtqQPEZEnknbxqjNG0reOcoz8vUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HNRsGhcAKtKWYBMclfM+IDAx6uDHLt6H9kzk/HdZYJ8=;
	b=ckdKCX7u5tMyA0RMDsxkUp2zTeXqTsJIHFDJVZN/D9txh42z0/7nu4Iaei0s7/oVrJyw
	 KxfOHNMmeNmTqe/CbeXyBFLreHmK7ZqTRXOHDUTsTTuOI8iPCHFxG/rcqbQ0mqCtyTuWa
	 c/UwHYhOj22yseR4lq2B3Fdn8jonn7+Pwm26gJwiALmfIpSgi/WgZ0Xk8bQStubIULpUF
	 FsD9DBQ2ur1AhQVEwA00WDurVf0V9Ue7lpufXTegdYDEOWhniFs8HfZZTCKjGoe7BgUni
	 shzfa/AogM3PIBfosi6zA2y6gdmW0noO+VoQSoCZ+NG8w8kY/qP0u8FrB+UOkZEkpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKzYjs3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AE0606A31F;
	Thu, 31 Dec 2026 17:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKzYjs3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F701F000C4;
	Thu, 31 Dec 2026 17:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736883;
	bh=HNRsGhcAKtKWYBMclfM+IDAx6uDHLt6H9kzk/HdZYJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKzYjs3LmLJVEdtFDPHvrS2yJPt8AwHo2Q81wcHdhBLMdYblaRnVaM722DCq1/Zu/
	 Svjw9WvbXXYHgFNwDmznzvjgAsZUKWLoqSfQgH0lBPqhhWhMnHOwLJEE53K2hXyvmn
	 xBbrTCD7WAkRYn/CHzfS3qq61pYkdR3bXAxHBObIAcv+XUYr7Mh34EWoQkf/dhQJst
	 fpeYBpkdZlAxD11F5VKsZ+4xk8Nn9noVQn3YUX3vtjDjYbB23Rh9KLtV4OsfZPlDcm
	 alwceovYWFzyz7uOOdghzBC2Or1M4ol8C7l28T5OcNzhKlhGJ47JtPEEi05pHrltYl
	 ArcSf3URIofSg==
From: Imre Kaloz <kaloz@kernel.org>
To: Junzhe Yu <junzheyu1@gmail.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] mac80211: ieee80211_chsw_switch_ctxs() looks at the wrong channel context; already-swapped pairs are driver-removed and re-added
Date: Thu, 31 Dec 2026 18:07:56 +0100
Message-ID: <20261231170758.5067-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227140507.36801188-1-junzheyu1@gmail.com>
References: <20261227140507.36801188-1-junzheyu1@gmail.com>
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

On Sun, 27 Dec 2026 06:05:46 +0000, Junzhe Yu wrote:
> With the fix below, the same sequence switches both interfaces
> silently: the pair with an already-swapped old context is skipped,
> exactly as before the regression.

Hello Junzhe,

I ran into the same bug, and your fix is right. I tested it on wireless
main (82d24687e952) with mac80211_hwsim, with KASAN and lockdep: in your
sequence the warning and the second add_chanctx() are gone.

If the second AP is ready first, it is still stopped. That is a
separate, older bug. I have a fix for it that goes on top of yours, so
I'll wait for your patch before I send it.

Could you send yours as a patch, with your Signed-off-by? You can add my

Tested-by: Imre Kaloz <kaloz@kernel.org>


Thanks,
Imre
