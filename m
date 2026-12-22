Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959318;
	b=BP+SQ3ygb0Ud7y1QU6hoidgwrAGEghpYg8iDws67Z0Z/j3bmude8l9/lU8BlO2p6mw3B
	 ZJNAHqypLE5/tIMFp9hOQ1ipeR1a3K9pUd/XvUoK7Oa+yf4A1Edz3GvD2/9FhfyD1Mdhr
	 Py74p0S6B7zUfvZqFLyLC/VyaYP8FKz1USBJK00PJDfkS5zF5zVKRNrHDiroh0SQvch7O
	 f3wdHNYhztNvILoZyHNK0QtwNtoLX87jkrWgrMu49DkBcttN92//XsBSK4P09P/Ai8OhA
	 X5G0HGgO3b2JWoABqNYItQkfSxpHkuNRCIBPIDLhJ/77RSrMuiuK2wF43sdMcrDpTOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
	b=OYoqmeVeL6BcNOTaPW0ez4jVJYb5DevA33DuuQQKXL3fWfRwqzTv7kcIWUN2n3hv1PMW
	 riY4FP1gHTfEhwFb0pm/4f+sgEfx1GDbEqI+culzoNbAXmzdeOV0WiAps4aa0HhN0dNUY
	 rtG7tSAB5iPSDyg4n6IGfbft1CEvGRquHL1hrSTurNDNMa9mJ4bFNf+LpqzOtbkh9BatH
	 C3PiBjQmM/zFwJN2vdF93aJwJS8oI5iqAJt/8Gni3Nwe6zP3PUEmrhPfMZFOBW19JP6hz
	 3LOrtXuKiVPLMYq/cUr224rBBnOVvsMC7LtS9iHX7kAVehil2Wd1PqoNp/xfrBMxDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31AD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7992815e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959316; x=1798564116; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=GXov8sxHUImM3n8TZFVagFQCudUr82bEH3v9R8siGHTPzcFeFx9AJ9CuQrkctIgiTJ
         qIfAEFwHZClSDQohTwiLdIeQxc4uHHrq0omYjWH894/2nvaXg5VFOeKJ8g9EUw4jK4Vk
         0aBTDSd7+lifD4NEBIgizLEgav3qnBDn3xvo3AIe03DJ34cdOVzkA72BPkZJL4dVUOHt
         1BceIQSyIY+dokWSPnwxE5uA9NY2/nErv6drnk/REGBZnEKiPMgnECU1Klt7/iO7WVDw
         HoqgRyxlcz5ASrsaVvPdvmSb5wfahA3iXwE4tRN84jxIpRyCYtyovkECtH75n6WmwTm/
         CGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959316; x=1798564116;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=KNyxtJlqvDWwsilwz7ZgGsrKmqtJST19KvRL9C5meRaNa5mDvPWOMU5HTqsOpadyGW
         l4lU8Z2BO6+BUl4Cb0DxnLCZjFzcafWo3QyPS5tOpCUr7vygp9YaSOGIkUeQQK/+N+Wr
         04XXMV+d0pXemLWKvOMgOIscI2V8/Q9V8itVY85SohNz3jL2t7xoESINm6vKijRf5Ceq
         HpfR2s4DEd2Rr+xu1W37wf/q/HANIboiu2c7M+n3ik/qUVQtnIvia4PFiNDmKAIZe/pk
         Cino5dfKYgMikm+BVVmIWy8WFrwSAsaEmWLz5ILY74w4EzljPKU2od0hyUnlO4xRlh7K
         5obQ==
X-Forwarded-Encrypted: i=1; AL+hErGM9yKZ/U28ZvpBa63zWaYUhGGeZmw10NpCQGp9iFkoQy3lVj9tv86P8Bhf3RutZXB2bq3hXUTG/exYtOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKrTH8zEPr/MTdVaI6g2QMIYnSYusx7jtGpbD07oZVPIr7dzJj
	kcUACwf/mvCf8gDzA64eHzo2o3aD9Yn/SkzSlF8xcjU94jWjTyl+XvThwWpkBKJD
X-Gm-Gg: AZFdTZcX71DPp64r62rdklm2D6JAcHgH8xe+0PqRXydUrGTjdVve4sOA628nrRrxZoZ
	84WzdD+TTJGvG/qjvcDdFz93RZhGeQ6Ax48OS8vrtTeE8RotRyLyq5FIgmcZyxS0h55GzAhHCMS
	IOplEOMZu/AoTirTNF5R9a670V4lsZI56JSS3HXYK7kHQ0QTJq6+lxPegS2jOuHrFQTzLjQASmd
	z1QLjQTDgAmqJK4pHBtjAgr5qDaBb9Cgte/KAafPidKTEk+GmAzqCL0jhnZ77opnqhh0nqm8Wac
	HYopYbGwQ/d7xFFSPh5xcElcfU6VrwW79am3XMCJxXyAVDvIckxpR8pHgNWUFgGmLLHvBzox9Ak
	qOnAJoHgPFZFsGhFA3He7JXItqgcoveZ5H6GWPtLkBH+TRT7qRH7uC+40BFfnRrJiEH/hbK1Z5K
	Tus90w0pT47H/W21FBeENZZtQOsM9hRlc8d840mFAfvPAWi5linTm4k+6lhfxRSisx9Xb5BobJM
	11Ke2gWezASDe85fdhgyx19oPirvzo6FiVKq8Bcf8e8UuiVXXhbHIdkBrifTq3huBIXH41vodxd
	+FpOEEM7+rzn02KG9X+6DMfPx/yltgFGwB+fUZlOqtyaDA+EWkovz5wYQGqHI+zbK2w4XmtuqXA
	=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr54170025e9.24.1797959315783;
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21385087f8f.19.2026.12.22.09.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:08:30 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Message-ID: <20261222.00f1859034a1@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
 <20261204.do2Xi4yee5ah@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.do2Xi4yee5ah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:04PM +0100, Mickaël Salaün wrote:
> Could you also check that waitpid() returned the child PID before
> looking at status? In cred_transfer and several FS and network tests,
> the wait check is still an EXPECT. If the wait fails, WIFEXITED() can
> read an uninitialized or stale status. Retry the wait on EINTR where
> needed.

Done, added ASSERT check.

I left the EINTR retry out for now, that seems like it would convolute
the code?  EINTR can technically happen on a lot of other syscalls as
well here, and we don't usually have signals sent to the parent that
would cause it I think?  (I've never seen failures due to it in the
tests?)

–Günther
