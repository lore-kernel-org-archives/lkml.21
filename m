Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009804;
	b=RybrmcdOfm8dFsp9AKYlP0eQ4dMfU/qs7BhTv3Sws7J2d/1IEjq148E1L263R2WoI7Y2
	 yrHAWXAQaD6CuOhsA161ubwwD36vSYZou1FEpY9RdJvA7YpM7FoFDbdg7LEfMJ0IrYdVQ
	 iq7BFRWRQ8tExtnLvmD0jjeRNyAT/6EFkQiVVUY6PansDNOXMgo8WPk6Cs5ZQxsOp3YN3
	 BtNOxAHzzAKMN0Su4IJmu5WIGdlqCOaEM6Vcnnp8SLbO+MZfiX8xQNNu6miEGSvu0H422
	 XGn3+IdwEoyN3pz6+KWdWZixtOvbCRA+CiN1VXI9zbbX7NOk+0OW1wPSK9IGXfTDCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=;
	b=L1lxAZyhmN2yUc6Nxo8QPfSmDpTlOqubfmA9uhuZGvIdHdtyM9ywUG1ph9hYre2erkaS
	 aVTip+e/Thmmc6b/lhxgsTGnhPjakRNgIBV1gWvqK54cm9Le6KBT47SMUibhvhQG6c/vf
	 2DcatF8S20/lEpFqLJ0x/XoaVVfXaI/bS/l6GYF8j06VtE9XBugsthyGEysq4cYhEcF2L
	 y8WPxqH3KiL2VcX9s1zCbhOlrP0q7iRTDVb+3Kzq0APPmtYq/QvjOm99W4t2LrlX0eZ2Z
	 sHjM/d/Jn4+aKHf4zND7lf7K+9kbQR6uFxKFRU3nSbCcc129zFbiC+xrjL/foponF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFpOSO0h;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1828B606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1828B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFpOSO0h
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so866636a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009803; x=1797614603; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=;
        b=lFpOSO0hScWIezY3+gDzfyzDDKd1SVKYzWO7ZurKtavOmkREUJJXJtiUKuQp1YTWN/
         AkhDt/BRU+v6hhPkf8q7P/Eqitzp0rzkFQJz4WCWxSjJ6y5fLnRXKoVlnzXp1g6bwrYY
         pUkgniD/QY7jwiOeHWGWt+phQMy+Dr5EZpfNrV0eMlnQ938syA55rToZ/RLQJfkkwS9p
         dSkSiRw7YhqsrcnKspiv+/sgOWUs/+GunRfZnPhiy1FuP/ZzCjHPs1KauxJyMZItwg14
         gfsBFkTjBqTe+RDRmif78YXwYxk/RSG8iUkQtKD33V8hnZlkdOfEFYsUMV7jX+lRr3mk
         jnRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009803; x=1797614603;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=;
        b=hQ1wHyWsbXDCb3sMoUeay82wMKWL2efbVfo0zp/f1HXw6UGAFIM5Uxk6/G6R4Dj7EC
         Sr5QjlhIc5dK3WB9rxePpZRBZ5ht4fiTvH6ODV1rWHo1ShIDt0bD26DDRtFJjFpLuAGN
         Nlzwct/8jDOd2s3Gm6Js6+NG5LJvcBVNbvS1uXMEiE+ljupZGtxwPkJwRLboybyWgqoi
         qR//INCuW2FY3kjaHjLAdE7dOv2BX2qV9kAKJyFHjVPoZdNeALZM4u11rNquAdit718f
         qMwEPinyJ3J5bXjP5/GAbD7hErqUM+oeG7kltKPE4fcebFydlKbhY/azN+pVIOK2TRHV
         c9cw==
X-Forwarded-Encrypted: i=1; AL+hErHheGiHJRH0TBiUeuka/qUzXwpG51aJIbVeBvnmfndNszMz7THnDybbQ0wpI7r4ktsvvqsWDYBeEo8ZuCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9ktImx43ghhj7SfU/kbQ/TydMtUwp8SMrbjkHK97KWl2ThWg9
	FufoDWqkra4J8NwgEaTK68kkqMSGi1nEl6ph0yMqna0aEasUtnhY+e3RTjkQ64vEWPqplj9ISgC
	9yiWRPiQ88rHMM659UkhVzg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pgcll8-n2.prod.google.com ([2002:a05:6a02:8e08:20b0:ce1:7808:f30c])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10f4:b0:400:36ed:370 with SMTP id adf61e73a8af0-41f3228d91cmr3727830637.24.1797009803215;
 Fri, 11 Dec 2026 09:23:23 -0800 (PST)
In-Reply-To: <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
References: <20261211155614.730489-1-ericchancf@google.com> <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
Message-ID: <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Date: Fri, 11 Dec 2026 17:23:23 +0000
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Leo Yan <leo.yan@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi James,

Thanks for the review and pointing out the right Fixes commits.

Just to double check my understanding: when a driver only needs
apb_pclk, the AMBA bus already handles it so .pm isn't needed on the
AMBA driver; once atclk was added, the AMBA bus doesn't manage it, so
those three atclk commits are where the leak started.

I'll split this into 3 patches with the updated Fixes tags and add your
Reviewed-by in v3.

Thanks,
Eric
