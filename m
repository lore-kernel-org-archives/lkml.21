Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552725;
	b=Hpz0p21xPNBbUgbvKQGaMjDEI7su1XfMg7LPBwoMVRW2UUKxiMUWQm4rJU9vLPuW/qNK
	 cfHVXKqql0hBMUaNZ6phsmTkX6KpfKGm2prAjvarpiArbPmSmOzzslJLLEmMnjKgdxBHS
	 stJRRb0hX0N6sHMc74C31bGAemEimWiatSTPvk0HYjRO+i3nQg+TPXTn22J819RvT+Y8G
	 5GV09UjWDcXUVM6qdZ6AwA0VU56TiVe1yvwZEil8ORDHYWT8VBDV0ofi2ZdOYb4sibvmf
	 riIB4mhzcRuuPMA9ldT7Sx460oohkDg+YBlCZL9E/ThMBlPbCI/n91LJabi18T6h33g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
	b=aX1HkbGEGFBRIcz80GlUkn3DpudZphQJGEPGuxKmbD4p5V05HWkMKmI37aQrAgvkB8Hp
	 ugBuz+2tYiVzfJYjnEoCJgQuLtQSB/h+PXSzaOeO9GMvZ5o5qh4oP2PLsDOPTZPEqkMu/
	 ivRgx3CR5SxjgrWRz5ggmVuOEXk0UHmTthurtxnzIRG3FTfAZ7SYPNef/pF82pUVPtBxk
	 M5BNUBTn4qA78gjq4Pf4EMELATIMdKNsqMyyxPjMWfydWWtiJMkqouUQKMBdEZd+4oUyF
	 2wclylJtaExOqwLmoKoynpHBJIgjMBTFoun8Wm11d2rGkn/1S2v8PnzwQt/tmlUhlmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtJd7eZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B48606A690
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B48606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtJd7eZk
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f37c79b2so61344917b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:58:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798552724; cv=none;
        d=google.com; s=arc-20260327;
        b=VpZkH2i0ipn1IzkPeGfD1AzLWivLx8jphg4jSJWGoEIt/FbfVt3uZHENSSnNVJzazo
         EhOYZTVst6Ebe/YLYweqiWyypM9Sl7nWKmAPwe5ND2h7W7FM4sEk+WGTl1IRDZbeB5pF
         OFgY0S0tjHabUwgT507hr8qsgSUwrE7/aLnNq2HG6w2v0HKM39OSXzxuRL3KqGu5azgV
         4gMWrqt9AQJ10TsdP8l2E+Ssandnsk5WP9Lh3D1+vOfqgF5HEoM4ZMGfKMeJv1AICDLP
         CWNMjEdLJB+e26sXf6canGe8NDwLlVbNSfJ1mYr40fQM5r9S6WsUtfv6lRdb9Uf9LE5y
         uHpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        fh=nMd/DDxReI663PlWm2a/zCqf5mdiQVfoKU6MS8/Jr50=;
        b=TA6iSVT7v5YhAtQ8+VbEC5dX4G7P7n8f0u3d/nb5hoG0t1s+57CL1MoyfMqTwLwMqe
         FepzyXI9rt6iZJMyj22gC1UFgbGKAvTdrT7gXCrNmeS3sHp85YmpgNdv1l+U1m5gkZix
         ETQMRNUZxefdMKWZ11TK4E21iBofBvqDKdF0r5SbUtVK0j8oCvi7JA2YMhKd4WqE1FW+
         n93vBkcwusdbjhmjsu9oGxBljwiP9bBbyPGAS4Ui7z3BYHXXQB+61sG+Qw7RTG/e52AG
         XoCwZ9RxrKoDAAa/5Eue+/i9t7sCFOiDsKoyoHs2afgbBcPil1j9A6N3JuF4zjEEDt2q
         /DBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552724; x=1799157524; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        b=wtJd7eZkjmyZ6+tCk6vc5WriqbpF9BxJzN5GWQVdKIt+QM8Y6Xd07PWYEjeJpsftUy
         WC7dUBEbIWhmOh09ifW5u0kgfQWk7SIBVJ5r5rdFzOzVX/AOfJM0Mvabr9oFnvPV8l2+
         nVm2KZYg6uOg1ac7iO287G57Nacs3Jk10jr7bfT3eW9qCzdebNe/8tCP1pzecZSfY2SI
         q+vA77gvzW2I0az6wnXtGZrGYyUZ699faDMzlFad5CsLC2DAY0r4Aj5bBY4wy7eqXsb1
         6cZUj+8Q7YKwB/a/YEW4CneFxgSklNQbPhZgVcTlSVm/x4ZpUJDOvHIgHz4yO0kyIjKK
         2znA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552724; x=1799157524;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBqL4hdnCgAI223phPMLC7uqbBdjD6/RYhvLc+H8uG4=;
        b=nquBXtUhdDwzkrDXtBCaQPcrcMJnJAN4c0bJbw2FpnRF7Z+sZEEmKwgi5xyO/V9E7u
         DroxgZ4rZrris2OhySOayJW01IWZdCoAwdIoHyBCID8/5A7eJ7cYlNSHdsrZnBXc4raF
         bf+sMvdGH/MTwyXtovyvRR/ct3DmOgsA0cVAEjfpal5SJBWe8Hkua+tp/iAUK7NVvsOW
         ly3Xnkdx4y5eQ3GqyoW5/g4SPtm5mJkrROklEVQx7OWBCPunVHsR8MwHt5UhQ9jettlP
         bmTizzGB9OpuZXOk71gyKT7K5RdUd0OAbethpGpR8IzdBT+hS2eBi+y5nqLgWx9h1XgI
         VTZA==
X-Forwarded-Encrypted: i=1; AL+hErE6t5zwpJmJ+ENWJdpwYunbEPIBAn9qBf3lZPFt8XQy3o3GKfHWxPTpx7NfHLVjMuEXUdO5njCnf1wG3W0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhASdE3mDLy/qs8ezdN41hK6jA553GSv/1K3W5DuEUXaP5rmyd
	pjDlw8Ea3G7MHIQxZLO+5rJUCPbkv87aZ85LMMaCUG06AZLfqA1QtlhUIRh8aojYLZoF62gWJFf
	kh4Xutq2YK8Y2XYE44LLPFvMR5jB8VJA=
X-Gm-Gg: AZFdTZc8Pb0FZ23uCU+yjKTLvwdaKhKObYzI4GnCFUkMBXFosU59BBiLq0iNbTJM2LO
	LBc0/Yz+vzDPdKkwNq4fd8OvZLH84uLrczqcb7yBza6Ui3zFj7UKpEgg4W0Lxga9A4OxCQ0uZl7
	EcLCTUKmCZm/a5QPryKh8asweIR6MDtVzg2lUc8DH4d5Ij75A6DqctEVUk5yX3BybjYBVuXtZqw
	L3JQcwSJqt5yzXpZiZClmNMYG0tGafZjp33SUdTS1QJ6ILBiaTQ+clsCNPqX73FL/e2tKQc4KdT
	Jd91OFbfSjXD60EKdO93nvzSsnXPOONdJZENBw+P858sPIQdtzIdh129iGS8Vzf+YPZLi+HHPa7
	946cgGpycecFWn5fQpSY17bOuRmeKow5oZChdHxppI4b9Y2AgyszRc+nV
X-Received: by 2002:a05:690c:6d81:b0:8b8:ed51:b4ea with SMTP id
 00721157ae682-8b911b6ed3cmr81173537b3.30.1798552724403; Tue, 29 Dec 2026
 05:58:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com>
In-Reply-To: <20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com>
From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Date: Tue, 29 Dec 2026 21:58:32 +0800
X-Gm-Features: Aa3M54rasmcsBkhRHKCciLu1AyP1Yh6R1_iu-jqLXy4aZ8XBPXBthiXdrMVYth8
Message-ID: <CAHS7tt1y8VafLKF9LydGpyMXWe=0=ONO53Nf4Z3qp1BHQCpHUw@mail.gmail.com>
Subject: Re: [PATCH] lib/tests: convert test_memcat_p to KUnit
To: rjbalala.thefrontier@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	kunit-dev@googlegroups.com, Brendan Higgins <brendan.higgins@linux.dev>, 
	David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

Adding the KUnit and kselftest maintainers and mailing list to Cc, as
they were missed on the initial send.

Link: https://lore.kernel.org/all/20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com/

Best regards,
Ram
