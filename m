Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF9B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF9B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nlA1c+M5
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so880095e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283806; cv=none;
        d=google.com; s=arc-20260327;
        b=EXhcgs/ehfdhcCaIy10ob61zHvStveAwDU3j0rizFBFyOx8SHHexdCENWOZQY8oAB0
         N34CG+c9+bs7MrUpBl4JncouG2BLA4yzUdBdvfXbyWlWErk85uqJ5/Vu/t5uU0Kj1QWN
         +jSWYQWyHZoUaQFM5HC4gAiFMtMVCNuY5pJLjPRu4kIiUdeAi76oYMsocS9fc9PBRUA5
         orx51C/+EnO0tPea6rLJkhEnzF3Y17e7ktnk80v0oXrTh8O2jEGhBe6IGUHQ+XmEVz4u
         hiXfLPNRROrmWH3Fwr22KCjsGahbN7KxoVsma0ntKbpQt/A4L43DNePPnnThEW9Txtno
         khxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        fh=FGsk44TyN+Sr07Ix703aHpnKKmw6syCrjTsk8E9cWS4=;
        b=PbbaBQtFgb20N8WqgOZMR7zWW793BOPmJuhTi3dRA90/H1Tg+ROy/+aDhnh9ykERrR
         DgzS3mkegLHW/dYFx6aO/8xQDzsCadfncA/eu77JevqlTvrXaEvTZGpz4YR8VLUkteq7
         wJTmBYiVb5tyWyDs3IRw4vNExAOn5JeVH0s26jbIa6ScKYmLfY23T9RF7QEzOeqXH+Nm
         Pv0+H2U6XSPOuzgxbB1OqAaAkXePO4VP2a3E2qXQmaaERVfAzXYT4dcRoa50Hv2lGCyD
         FvDyuJEv5gowpc13A4KcXuWr4bQF/fpZEru95zAdMRN64vExURJ/+KUHk3yttbcVfC6V
         MRdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797283806; x=1797888606; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        b=nlA1c+M5PA9lsuGJ5mgafbNmELwjlO208BzqTvDOt/xOq7/KofJM/7MVTK/uCbfmtr
         8iNLYjufUTU3HSfybVc4ydVt/v0N6z3v+h45B3X89SmsVpx1ZBt3Q+UJ6bAKZkUB13m0
         lZ9mUb+UXDo/YsXUlIXEktiIZLXanazbc+dfB/EIwOEqL7FgBzsjAI26x4cZ8DEP0YWw
         AcEPz+7uKmYxYXNEhvUHXoeMQRXbdaQpntCiXyvxvSzNS3hP3lJ4w4Y9fpcDzXc6t0D3
         BTlUogNqTwjr8wHosJ8h6cOPDJOPu6IIOHCYksV0p7g6MZe3yJaCBpXRZL1FceINl/yY
         +DkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283806; x=1797888606;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        b=FnEe4H/thl+tpSDmsk/xqR39xMLDxdeIlLfHMc9n13LAkx+DWHKQbRIA1Av3gGfkiQ
         6acGygeLqFsHlKUntE0+lI2EftReOeDzCXcGJeWfd1V5VICtBMJ8TP033NgKsW3EohpH
         rE5gDJC3+hdu0g6VJ4L21OrCi/ZdmuienlhTlbireYRovVwhnml2NcYPBlOagVTpQA8k
         1yJT6tUTjVA6eZCn9LPfhyoooV3AWtO+O2LUTkBvztajNSNSZfhUUmfz2F5KI1z19W11
         SPoKP+q1ZCge1JnLJw6fKaFKu9+IMjANmB/uHnI5lzTqbOhIcxo45SK2tUd6X/YUMWsQ
         7+/Q==
X-Forwarded-Encrypted: i=1; AL+hErGMTMBqYnnNAn5LjRKR0JbcToMtA3O2UUaFcrLp2zxVaUsWZJA8h+SxxHgqQDlABPtljUXR3Z9w5AQrAWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UBKrOsUUJDexu1H7eLCr+AS2l2X7Jyc+GKBMybWdSRoS1PRLW
	jQ+LaOyHZdWa13xFCrWC3t+6C6Z0OERQgnUuB7SqgyTrsP6c42p8g+xn/7xP4yI08s/n/jqSE57
	adudkFg7YpyJri5KtuTY9BJ9dqnKMnOXuEfOupjar
X-Gm-Gg: AZFdTZeMdHWgYvHJkpDtPnRiA/OBUQtlBh0YzAOaT4sBj7Kcm9cpql9sVF9VlhtyrUL
	2OYoX7cvjawB8Q16KwqFf8/laO5NOZC688Me1VUFzD+8Nb5hYFD+vy8Qi1ACvATz274cyGWtX/4
	vj1VcyGZUtSCeCartK5r3/InyaCWEKX3cMXuWlFXwxZ62Ai+3GzoGNUqelF3PSXpe1eDArAWzUo
	rmiq/vEu0QfM+d6x3jzAeRHLE90emHg4MLTNiWcRaDgen2yA0ylg/z5gamHDIUxQcwP41ZBAnCU
	r0wvvgmYHHlS6Fo97Xi4aTPUkbm7YxZ8XNenGs9Z6KlA4dU/mCjqz5cZYkkPPxQEZKdk1QUMBGQ
	r8gmEHzUnHpXl+p9FnSOPgD8A+kjJF/yl1103H6H8oz44kWptQjiP8VuO+WprqrivF2lho8SDX6
	1ARHvvH9gO322k1g==
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bc368754a5mr131187235e9.5.1797283805322; Mon, 14 Dec 2026
 13:30:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
 <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com> <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
In-Reply-To: <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Mon, 14 Dec 2026 13:29:53 -0800
X-Gm-Features: Aa3M54rdaovN4mZPd0a1PwgtRRvWfK6wKVIAMzF0DB2aghm6TfX28OKTalX5zfg
Message-ID: <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andrei,
My concern is that the store to ucsi->connector comes after the
unlock, so the unlock doesn't order it. That said, [1] puts
ucsi->connector under a spinlock. If that lands first I'll rebase on
it and drop the barriers, which resolves this.

[1] https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

- Jameson
