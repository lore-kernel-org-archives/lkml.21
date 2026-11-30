Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050861;
	b=DQcf6hT+7jXYDcM6Z/4Kst6FhCbgRB6OG6zb4+KiiN5dFew/mSd1yLgVqOIPFw0sTPLA
	 zgByq+EqwHRlK3YymNSJUbkifnibpO1UVXTpOxHvk6F3TCuRpziY6tnLqKVpoeIbJGo05
	 yWzBxaOu+WaYTNDeQ1XDtWfgy0YvR+3q69CtzaRS7i+EgqINf+RGS4mOCMdVVnl6Ixecl
	 mMgMwADQOE4mtGeGPOlDT3C3vJKYmWHy0H9xcVPtmynlO9WNVQV7IVpsqcru+On41mjGA
	 aUUYQ6VmHDoeszgrYg4W1mEab1/ow/wVhZbi30OmUZpue2PrQfPWyRmDYhcJdNXISEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
	b=UxAaAQsuHUhawoeiQ12yCaelPuxi84XgpoVswnz8FeXkA99IoOot6TzxgYqIOb7bPyEu
	 OUvNDsXIJpV3MmY6i53UUF0M8JeUnm9yNHiIRBd5pY8l+0BG3gN2m6MyHBI1DKo3YxiFn
	 Eco5g5t3/hZYQ86+1f6at/zKLgtZZOS+EsVKNOiIiZM/jkEEqCHrrz173TflbnkVXnyD7
	 ib6IIP8PFmDrrXL/ayGBPVmdqhP2r0ezU+YXzrfYI9wgX2moKukDCaiiEfb+ZmZ2sJGPI
	 NryDaOBQuIAbu2JEUZK7/d6q8d8VqlL+kdU6e8sUqA9q9o+jrzYHBYIbsc6L1I7OJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsVmjIPS;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4984606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4984606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsVmjIPS
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5786e099cso10253783c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050860; x=1796655660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
        b=KsVmjIPSWaykEenk2xkUzaQ60nZJQ7tomPT0Vq15+lzTRyS9kBy/D3TXrC95JDlEPI
         CRL32iXgu8TjfrMXL7IqAcZGBuCjkRvWTT4MdZy81hlBxIj9kdZrswQFedtAukUtGkJt
         fOm3iM6vIPnfF6gY95BkloQyUlfg/aZ/XjPmGZ9yuvSzIrcHOH1vP/LMpzg6e95gLiws
         YHWo08P87jXWGqQrHKQvJBdUm6fx+oWpD/yRGwK5rc5xOhTgNo1gvBPvoCAAeTDfjQV/
         CXP2HQaPwXFcvHEoTG9mZlWVjrKFUitAZ/6r8qTc+qdv6X0AVQ06M4GDFOkBIGrefQyC
         /SkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050860; x=1796655660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0SYrjra16YSSmcn2guaYdtbk6/yWbUZa/pCPpeG97M=;
        b=qlhC7BstIe61YRTarYSc0o5rMZhr6t8Fr+3C66Bu4jTXKgm9lRjWS+O5X1Sx4SlLVK
         uCZUvSrP1AwEL/huFHxnOzMw6APbYX3yTefQpIq1WMbvz0yAuXWMubICZCJ0H30Boh7H
         D6LWprkj+Jqdy37Fd2spfKJeCM//V5eYuF6hJlJztrBE6Dfy9XwIAmslpvMjk3gtGP+y
         ZkbMHv/X35UONSPyWcUyfB9ONM5fPHVou7CZuDUSdhAfaWJjZzoznTTTNXD1mItbeO5S
         eu1WD2ucD2uwNUOHyP2ZyW5QB9WaCzBJjsq0rUR2V4PJEGI1zAZrljpgZmaghuOi1r5C
         YGAg==
X-Forwarded-Encrypted: i=1; AL+hErGCrWJgJbW3Aq42GVUVH/rcNvtY6QHqh7qq5wAesGTVL2ax8ie4qjwYpfg63ioJ4tL42ZlioQ1QDhrYrss=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TF6snF+zIq1XjA6kWFi7b+iB7QSLhE96mNRnIvq40DDHyxtIl
	tEYhn2/rmtxBJAgmt5dCNDx2yovC9IiYWDqCmPjyVRli46JqMj8670pE
X-Gm-Gg: AZFdTZdkPdguKix14CrrbbgMViEoklsAhJGGQGhSrdr2cnX5tjZTRRaixJaDMtKQ0Ns
	aDg6bQpHUSTmbKRfcQCxkiaru2fHC37To9JekftXBbs5bvZ7F3BKmA+wm2Vd+xEGAsjMkobna5k
	UmHOSK3GGZqoVpVXosSuKO1j6fSHlzqIbbRwgkPMICdcZej1qPSZnp2NPFS9uk1DElv5X78oGgX
	aBgVXFpg0MfQLIPyN2MJNl6JwFZrI28AnlUAlh4Je5F65WeeOAORLj9VuR9tFMhr72pc8HQ4MXI
	/tMg0/3ryhjTy6VVZ1B0e7lkNI/NyRkUgklTh/QzIaXsKW2araUtW4GQE1a3VLTgllsiaIbgJhm
	XoiTxkYAaVRSGPDNoPRjJbgLb7zUxqTinCexF0CA/Qs89tyoBGiqcoYgXld1oQ3RVsMpICoV+c5
	WnZKCEtjp/M9KxV4Dj+rswNLYRCMgquwrBBHWdiPg7x468Yv1tdMngYcw3GbMkX/c6ybVr0gsWj
	1ngUqjEMk1DmIA6q1880C+27QHGtMedDGAj4bIOEnyw4td75gEJXhsFdpSkouWD0Qgt8Z6ZG7lD
	/UDFg44q6hC0jLHFEsF/Pj/j9rIZcRdiA6eeU1zOEEHnHgMyGRw0P+2i1GY1rptoDX9QG9i1vEw
	bV7TCh3soXfJIDqMgEX2Sn1AQNZxoBXsY9ggXZphH56Cptc5dpMKN5Y+Vt5Qlkw10Myqa9cOcBJ
	Q3cygQg5NTGXCFBhiAeL05jYpLMvv30Lg97k3xOXIzRQ==
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr34294096c88.28.1796050859441;
        Mon, 30 Nov 2026 07:00:59 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm96329171c88.5.2026.11.30.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:00:58 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org,
	git@amd.com,
	amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 1/3] iio: adc: versal-sysmon: fix race in interrupt teardown
Date: Mon, 30 Nov 2026 20:30:51 +0530
Message-ID: <20261130150051.168757-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130101937.1022383-2-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com> <20261130101937.1022383-2-amit.kumar-mahapatra@amd.com>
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

On Mon, Nov 30, 2026 at 03:49:35PM +0530, Amit Kumar Mahapatra wrote:
> Mask all interrupts and clear masked_temp in the same irq_lock section,
> and only then cancel the worker.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
