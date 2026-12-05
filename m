Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491045;
	b=e90LLSXlbDUD2SjBdUqEfCDuXyB1k5cfGfyNah5loGvGJBsbNyqaDx3fFC+PKP6kfOea
	 yGRpsQWHXJBu4dEF8dssfu04/Skbo/D5pJhVVJbYpWgEj20ba0ZCJ3ErBEeI3TRn3DCiw
	 k+Y0EaB9IaoLzgVi/96tr3KaEZvKM7SU1ePvJgNuZiCujLsTS7VHwGmOgzpysMImYo/Cs
	 6c4hrOsbuQWc0L+HElRBAu3UOxC4qxHudGnKgsNeGIEQAMvbjzqxEFKrTdOP/TCV0reEO
	 aom2JKf72/hiu+m9iLCOf1IcDU1zSSZOVbTnFvKUe6rBdpS5FmG20SDyYadhhVbb8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
	b=tvPtRkdti/UopCSYfzd8dhCvfWq9XTWfi1mT/3J+7+wf+apL/gjiTX8X1mn5LySfkncb
	 Dz3dUyIRa/C3JawpQsUc4QNug9upc3CbqCitf9gy0zlzBiCmjWqgx8xTJgKbt68LSZaK8
	 NwUnxcn1xS7mP092xGooYQRcTAqYZhoiVlZJQEPqxgJbbfgYEP3/octMo7wjTMEyM5VkI
	 3VMGYTnUZYjqtxEsgZBhY0ql9EC3iNI+iojSzM6yyQzKyHIfovsxtvddpIcG4YD8jteYi
	 usx8+S+ObqjF8MKrUC1mCVf2gCRtwHZRy3svMKtHODWz/9OFyrP87+pLhMidHI5iBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tmUo1O/s";
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0335606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0335606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmUo1O/s
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-cd66d7e32baso411966a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491044; x=1797095844; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=tmUo1O/s8YUOGgPTbEvz4rBBxH2ybxHB5eXafVyii9YlcCXVAvL3PbddzmslihdRWV
         8Dhgkq+wYwmi3S6fUF808VRbpKHRbGeOxSRAK9hVcREtyFO9LdMXuQeof1xHMJvWKiJg
         JA/5bJWEdsm7ARcGxJnIqhUhj1lq7jtbGk66FMWD+pHdI66N/q1J7y4jL/qrau/eMObG
         Tnk4Ns+EAPWYSCDXM5hStB9iAKf/7YZ3YIH9e69ayJ8lyLGRgsZuNCnDCV8Z+v16kgfW
         yjjEfqN1VRuQ3G2h2LuLMTFvLSF+9y2rAg2pTMpFbQNYxze2oYoVx/dfS5SeGSH7H0xc
         9dqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491044; x=1797095844;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=dZVhga4Nank1bsrguKfHQV1bRAcL7zFjC8S0OSgta6U0444XFETpNPwDtT0Gd9wsDR
         am15aIe7xhiA3IYimmiwJoZImvgz7VRlD7XwYBkhzI4vx9kvDkIA+KPuBLCxrpwqnior
         CtvuDq4b2iZVvdie3uKGSncI4vxJ0si6xzsQAz0hgiDac9MQ319XeKIj1S3LthtGEfXY
         of3THX83NNUlze09/dQcdQROIMJYkZ/ktdH935++lH3zRJ9JPnp4nUoriRboiBAHBxzV
         BDKTslscqxfv1NEoqwez4NIuLbso1qufY8yHr4cUIYYRRCIl+p/eyR4a5f3KHTVFjpPL
         NH0Q==
X-Forwarded-Encrypted: i=1; AL+hErHJeLHNj8xh/P3s5MufRBtrWLaZInfQ5xHkDji3F952bKXcJ7ZxOu/YmnYv9H3z9cuY4jftkMpgLMtOq3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9YGNEB+TOp2+4TvI0mV7Nu3uVzQbIZUwNU4XSJbTu6kWQJUuk
	+KXo89ubX2bdVjyyNPCH3OG3DwBs2giko56rXmwN2qtrU4bbjxviRmyI
X-Gm-Gg: AZFdTZfQKKbIMnRZSNS8jtIobqcoQ1naYEes+5c/SgWaMIaMwahrkFiJ+28GeupgEBo
	YA2O5hpOyA0AC1sm6vxlZlKPhEhsgICmViBUBe3lXCp3ayKF/B9G++VfPpuE0pXfIpAZ26ZdR71
	paB0tcvXR26lbYIUYdsJGJCUl5wdE/OQTOMnfSMPQxvQVzTX2IbcjRKbfZwNB4mdAssmY/vC9+6
	+je2X1Jg9lbpsnwrBWLpQe4mr1fC9UAv40hoX6KhcCd1D4/ZezjgP3Ej3VD4Sgrst1H1jl0Sr9h
	i4k/TjXl5o5mxRlLbHG6ylK4K15OqbQ8UlMGib0ndLzrxlvxUtiyftJeC6xeH/lCAXo+MroaWjN
	DvKyxAoioNgC+fE7bu8f6EL85d/9oMruk+3ywgVbcOFeo5pcgX2svSW5eHSBb50JCRCkyiq7stW
	hOwr6YzxcmMn4yrtX3aYfl88eua1ALmtxH0leS153lPZx/PLpQ+UqS/CEt5soQOW284yj7itNxI
	Isq4/ay5Lt/bmUHN0xOfmSHhl5bab9EKqYVw1S2NLVK6V0EX/+Qwe8UNG0dKjCm4pT4wmpyodqK
	U56Nloe8r3YUViPCutrbea/gliartCwPsoasMJxQSJX41x9ToJBztETufKrRyBZydYuT5vepzh7
	zUOYb1f86pRcotwZmvZJCCncpeW6BTkCh2XvZBQX3t8kmvUUM+Vh9iyZ3QMMIwQ==
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr4981781a91.40.1796491044132;
        Sat, 05 Dec 2026 09:17:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm9309464a91.16.2026.12.05.09.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087800.104713.8569677960283294637.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-2-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:07 -0800 SJ Park wrote:

> It has no additional arguments and therefore no additional change in
> the core layer is needed.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
