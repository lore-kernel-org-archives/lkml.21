Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362985;
	b=XtJ0FUnp2dcmPOeS7QlU0tFfbpnDhcUZo02uEktRto47Dcj4OCZNpXf5q/XLZDqZLo6J
	 tXGdgBn/PzJMWmCg/Tk+C80PV3QzXQC0MuSzka8AbffPaCUW79TocDLZCMrKx/b0Q1TFU
	 zb3fJSsq6FmZPWe8iT6SbF88Mst3ighqU4cw7IM1VyWA46/t5vcuuhL5F1lax73OlLu0F
	 bmhYhkkiKZNz3lbzNNl6OH/ahoT1F/oTqRiQ3FnvwIbXDypud+itTzq7rG8WZE1TC1kBI
	 WKjFiWWLDOaxsxxzsJnmAUq0vj6JneL5xT+9rgSBlXSEJP06ICdF/oBS4WHPv62QxmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
	b=oiI+vUCC3MGPw9ZrY0Hl0bOtWFoJJVTOfwm2zQYbBgPFcWQDUtOEdBTgUkaWUBeaHMk2
	 WmSFtIPG6nHLnEW7YLNx7ROj0AX+PwWAKqvx2nI7xtuoTmKVT3aKiUlb+lx6MHBlv9V+y
	 96jJpUECWPRLuQS/8OvKlm4r9WjvAsOvs2gq8KxO8ZSi3g7OXMBYLVtHyOoBD2CasLo8S
	 3t2BCvSG+xnKtFAPVwB30AwSYR4t/htaLloter56IBHCo1wCOxh6qk/6f9PM5qXuWvVAs
	 6sb6qnehAMTwDjgLLhymGG5cwlMn0CRGd2q8Qi+wapQC+D61mFX+0aJR3NzhF48EaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLR8478U;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLR8478U
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so2087975ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362984; x=1796967784; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
        b=gLR8478UgsX9iuZfKkPl7lGRgeWnvG3MdO932wD0eBtjxypHrT5zJtNGBwRNJu4dbH
         5eAYdZGz/DnPIkaa3MYc4hzeYtRehf7leGURvJx+IzXFMsQcMlBvV4ylHkVOh3eNuQEx
         d7uBmv246IvbXdhXzW5QFp+D0huwRnSNwHf7ioF90S3kkEHYp99t2J/SAW4WZfABUVUC
         ItehUyhhJi4xsX8UQh0+ihNfOSLGSX2gv6taHTQt73q2nwRRSlkMFtPUp4Z2vYbXhRBB
         h6xpI9POCEW/5UfICl9qV2pYmZPh72q9ZMkuoTMfkSHbmsoulxr8e1kvBTlioqrUdJsU
         RuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362984; x=1796967784;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rt2I0fx6FzJ5dL44tpg3RS7t5PVUotH1VZQu5kNG4tQ=;
        b=QyIQxB5I3C4cRuqdLblkvXgXULHn8AW3ky/ISffHsfcvCzpQBQPs3j9wcWPKC0iIqx
         LV6y2Ai5AxaPMoBkd01GplIM1sJbB5It+rzfT2RCcP38FVqxLiQ/L+Ig5ZCoGGkTiBuM
         9NX2B/fLJMvgi5h8rVvnbj0dHVni2bc2gP+bRpMNBJ42oM7jR89hrsUL5VNw0441IWWD
         vOk4bFPtxGGFsfMDQmxNjVyZ601qVIesvNCOBizq3UotW+ASOPg/ktOXjnSEsrJjsKhq
         w9kGtoIoE/fX8AvsXHopSpohPXyAvnvf+jGILvbkmOVt5qYL72J+7yAmgipJ5i5l1PGK
         bAyA==
X-Forwarded-Encrypted: i=1; AL+hErGpc7PwRpNoxj3vqKyw+hWx7zU4iCXBB7tpFl3GvzcFShKdeih6HmLv8xSU87102VGwaFoZu6ORo/MI3aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+29xcYrbF1FbwmMr+QFJFIq5VFrwCF7mxHtpfgCLo9l6SaSiCT
	a1OFEvjnKDPuDCoPAnHqvY9PoUDlJDSPiM/tIYGGpaL2UNSrNgIUkMAb
X-Gm-Gg: AZFdTZfONZ/fNmYMQVyHN2J7Cs99SRTju0j+dfj62us2amN+Kv3s2rQZ7rz5FTU+wak
	AClqsNauH0eI7S00gPI7Ocd5xtgvnuo0ZPdvtu5GgiJI1lGtIBQeosuC1tiUw2P4Tx23wcvTMjr
	A5JgEAU/UelWrfikUfdsCZE0Y7jeOLJyuezHvkG26Lqv1STG+hgQ55CGINeTOi+IaEfA8gAwffL
	M2NQni5UlRgBVi8H6936aSd/HaGNj/R+8Y9g5jPNEpE5kiV64pT8+g3cSyWuBPd+6M86cl1i7SY
	JTlDhIwYhWNZqDXri1hyZ4ZF+wvjXp4NNRezEVXmFS2uqGEsJkmIJ+PTwn3bLQvvR8bxrsLqw1l
	Z5qS4shN5b+V0YWrozKBXzamDRvKxuSIbDpOhSfdataS/+dZBLA9Hdc2ZMtQqquh924P0qsJE9V
	IKUWUSDVQrXP6qFvs6UwhIdh6jx26Ht9RcA9qziuHrvUoSED/he8zmxz2onCeIBZpmzT3gNGKgw
	0pNbSwGZXM7nQd8mtIRTBAOV3F43An4xVuOpdZzklPtIpw1BcbkUDe5ru6yxj4D9O0iqL2trHel
	aIdZiy//LVOAV9xLkZ7RsMbPuqOB+QzlYqjcFLiUFRt+JPzOdjrTLfiJZ63Mn7lA13NzlMTF/5u
	VPKdBckXEk8E5gZND/x2EeFxMa2qbvpABPEb1CxMh5FwSbrJLgd2OtS9roRQXg5g=
X-Received: by 2002:a17:902:e541:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f1ba1abab3mr8900215ad.38.1796362984079;
        Thu, 03 Dec 2026 21:43:04 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:43:03 -0800 (PST)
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
Subject: Re: [PATCH 3/3] kunit: add tests for the test attribute API
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:32:25 +1100
Message-Id: <179636234581.129979.7584710169510763123.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com
In-Reply-To: <tencent_D9A4E7FB3D4158DF3F9D6426B095639EDA06@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_D9A4E7FB3D4158DF3F9D6426B095639EDA06@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:22 +0800 Miao Tianzhong wrote:

> +static int count_bits(int mask)

hweight32() already does this.

> +	{ ",", 0 },

kunit.filter=, used to fail with -EINVAL, and now it runs every test. Is
that intended?

> +static void module_desc(const struct module_case *param, char *desc)
> +{
> +	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->filter);
> +}

Four of these cases are named module=foo, so a failure doesn't show which
one it was. Same for some of the speed ones.

> +		kunit_print_attr(&suite, false, 0);

This prints nothing, since no attribute is set on the suite, and the test
has no expectations either. Maybe check the output, or drop it?

Thanks,
Aveline Noir
