Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974414;
	b=WUg3Ig6Ua3SHaYimaA/coDWhnFpcLYXD1WN1iCWyU9LlUwUh9v5By8IFyl+XLAnppXvo
	 0lEJdD92CwLf0Wplwb6cf3I0OcMcelgMik7TGl4NNHerw/JY9tbohkPHTwDe4XD9+ViG+
	 Pi1PSrjt3CBcUNlODXaZRJI6DtgRs5F1N7g0j+xguJ6ea9yFM0cLky6s3kD7K3fGzcTWJ
	 Xtx/G3HTe3KnhiU8QLwW46sluC+Ac5MU5A2XaA9UOVl2F4XURODgFptLb250Ic+CinqAd
	 YoGCdHQsJeRn09ttGdN/rTVhWgEZZsAYPREX8k5Qm3UxULkmw+dzcLwQXETvJ2B7W5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
	b=iEZEH3SRJsxOyMzBbMBmG43HKlVG6K6YkM8A3Gy1HwFXsxXpttWU6CHF9GjycRbQjZc/
	 /GMLq53/EDiOAFKEmrlXCYb9iOjgPh9ItgGTdsg3t8JvJxcedupB59FgzzOHtjXKA3GnD
	 Ifgqhi/KEqjiIbdoF+p3n/QTRdxrEwVxof3SV1qu8DGlz7yNWfUmYEqSicunhrgngdmQR
	 1QShOQ/N8hQSDGQE+a0BVS1pVo8HIDQCArkQ1pmcwYVagJfyC/2zVKkSfGNtfrm/018rf
	 O6p8htniU2s+RChkL/JfdM1rf5zGJ7r7HsK5R5HX8UniEQEWnq4kgSvdIxfXypXvYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7F9606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzmSJvi7
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c91e29ebaso135564885a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974413; x=1798579213; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=LzmSJvi7J+F0fievIvgboZ2dfRbrCjQAIf5o034oUo7eHZDbpq5OcXXgd4hVMe+SEX
         LR8kmM13D87T5wP9fDPblHJgyUtkt03Dv+OOQWiUKW0asLbIzxm1+hYJKXpjgTOOdGPk
         smYsuxBmQaPPUch+l0fHh/sCSHpmMGFsdwGMZ6CunNjedaHK0hyxkIKOUVz3Kdwu0UKl
         XlRSOWj8/4olIuasswllaA1RUjnQ5cO7T2RDcq2NQ3JYme+6WcaPIUp8jG7Fj2XeYkYh
         5DZ2kpesKCedf3RxD+nfXLfoLz8GmAn3lW5/P0WWLMiOj/aY9bEiVDa/54Cxs6njkODF
         cIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974413; x=1798579213;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TfSHt9uI/qfy2xRX/gbJSSx4v462D2PPq3UjjsuCXM=;
        b=fbIg9i83jie71DoELIkzXjeolQ9ezRVti6k7WdzuivlRrmqjPUbbQpClCsXRkv6grc
         KQxYSmyxF4ujU+hcOxz4QAG/W3Xz7AHszF740I2YlokiM/L6rEFatYmuBT5bgQTUWYzF
         QXr4r7hpSnVH/SBvA7b/Jqcc7SFlOvO5kBsD/JEV+twl7sMsMJD55002dCxWFJw80rZm
         1w9yyjDA2Mu2rUaeE5BfFvfzQPHs7U5C8/+tiqx/zI1IPV6vvignIktxvzCPge3vS8/V
         I4PTJQ4OGW5cYATKtYq++GLrZnx+lAl/MjgdsCzg+/+IUg+i9tr1jxq7swOuE/93nI66
         dsUA==
X-Forwarded-Encrypted: i=1; AL+hErGNOds+I82e/7hgo2v/kcKZIndSVwZWyV8hBabXgNPan0UXWFQozlbe560aZ3CUfk7gIAHO9WoI55u0ps8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJQRqsUyXZ6tkdybv/XqWoR+RRxiiG88KCWTDTnY6Zv36OXiM
	Z1k46STTps+uEaU9Tt5amn/jIlyehTNQwHoOtQO9sLVbAaMbHSRP2Z+I
X-Gm-Gg: AZFdTZefoD0N+cez9LG8eDucExIkMVerICyx3aj/+IRvY3bhgWqy5+O2b1TM1A9wV9E
	1uqG1pYxA5wz71dv0LLwdRRA+Qb1i8aTZf8AtMORZnwYge3a7CuhCwac4Zpld7XqLr433dBMtHm
	OtmFThcYTOkz+gyku15qB/bELcU/uyYYoEoS79Q8pqhjVzrpQ67OkokJk8uSU0J5lW2egtDN48G
	DmnAt0sv4Dxvria/cAiKbAz4gb1JpNY4ceVUhl09tK18p4paOv9SD9ZeA2PbpVqFUHmNIaVv+/T
	M+fPEmZu3soa0PMo2R5wIeX68PSDY3BB0ri5NhXdOwa6aleYody3oMkQIWLf+wOUnSuCSG/D8F0
	zQpSyLQ48w8NQ6uVSrW9q/5h/m76KKgviuAzRBiku+hkoouc6tGsgQIOJLC8UXvb1HEEbEIJJMC
	s42GvzWBcXPJ8CBpraKiqthDyeroraqTk7lETD0iICDVDSn2NHWDYfQw8ERH0vREH1xP7P/W0nf
	EBgMW2LoWQXWPmVaJPa+mBUTvm5fO+26iYsQgzbx2IFUqE/grTAfkLXbNi5zjCRE36J3whXNOAi
	pGXeJdpcqcH/y/5XKlQlAKCvvjQL/t+MhSTH
X-Received: by 2002:a05:620a:2941:b0:949:744e:12f2 with SMTP id af79cd13be357-9562b554898mr623042685a.22.1797974413030;
        Tue, 22 Dec 2026 13:20:13 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2206bsm89795906d6.22.2026.12.22.13.20.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:20:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:20:11 -0500
Message-Id: <DNRKQHWRCCRG.3RN5I07X6QU8F@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 10/14] idpf: psp: add psp tx key state
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-11-stani@google.com>
In-Reply-To: <20261216102331.1525250-11-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> TX keys are inserted into the SADB asynchronously: the SA index of a
> key is only known when the CP replies. Add struct idpf_psp_tx_key, the
> reference counted state of a TX key, stored in the driver data of its
> PSP association in a later patch:
> - idpf_psp_tx_key_alloc(), idpf_psp_tx_key_get() and
>   idpf_psp_tx_key_put(). The TX path reads the SA index of the key
>   under RCU: the key is freed after an RCU grace period.
> - The SA index is IDPF_PSP_IDX_IN_PROG while the insertion is pending,
>   IDPF_PSP_IDX_ERROR if it failed and IDPF_PSP_IDX_DELETED once the key
>   was deleted, see idpf_psp_idx_valid().
> - idpf_psp_saidx_ok() checks the SA indexes returned by the CP against
>   the SA index width negotiated for the adapter.
>
> Signed-off-by: Stan Iliev <stani@google.com>

not hooked up to the driver API yet, and same for the rest of the
series. I will just ack as the FW IPC vs. the PSP driver API
implementation is of less interest to me.

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 51 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    | 31 +++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 30 +++++++++++
>  3 files changed, 112 insertions(+)
