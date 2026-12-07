Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664184;
	b=mfR31X9Ob/Vplb+OTdJmDoyDy3OMfPdm531J/DD8IxKKfPEF6Cy37hBpuumF3Gm4v+h+
	 EAEt8jmsbHGtS2bVMENcj5/Vo4hYCGp6LUsAQkD4BELbTUEMR3e2sZdVDpISQ4ZY7RRS2
	 HfpoXFsUxK/vIjewIGd9BxAeOa0fNw4zcn+Wy7EedpYCqorWecXsuOeHgkWdeBY1EGWoJ
	 7Yfyc7cuWO3tqxWyreGyt/Y7KkPztBV5ie9hFh+bmhU5WmPt7CQS5o1LpgVrpgiuIt588
	 l++FjdRcvR07T7lIX6MEwWs42qZPhABXHOb3C4sPGpnj/9M/jOLySvleKY1chvvlhuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=jIOe0GUuFC55SZ6VL6HeEOxwpo4vpxMeMfl2Rx4BhcNk8bEKFLeeesXZdI4JVGvs3EVV
	 xa7Y5Vy02eoaE8RyXMbVHZZxelrw9YafuMJ54+VCad8F6dlOOHNwpCmb+nFupI6hEmWnB
	 PfOTK3E2RgPGOKiZFqd615c70ufewuGlmWrxpAlXjd9+k50P7eCUQuTV1ftm4iFs+p3ax
	 840aNM3EjH7Ybm/qDJfUyvoWeaLMW2KnvX8ml9kmczG0fNAAbRbtIocyqK7VpCH6DHr2x
	 svEDjLlT0/rc1YEVTV97imyeOHS5KySXqBHoZyTfFftN4ce2raFgUg5Pns6q9Xdhu7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416D0606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cfYE8X+M
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-716c0217635so76512eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796664183; cv=none;
        d=google.com; s=arc-20260327;
        b=is9Xru1OMjEFDW83j16sr748aID273dAWe9q18e3a7Omyyrdg+YQh9wh/wdZSC1OtV
         dOcGjB57oB2EEvST6dLrWy08hVS9db+fUA70FLFpBxXVxclfukN3fXSx0airP5sODpdM
         wHORVas2HgfI0naVgOgk2c/pMUHhN9T/VAzUfvayWGMdDhimZSLdKYIT8GsPFKeZMVvL
         DnEjK3tOonRhJcP6qu7PTlGWB4sbiV3ymmG/Q2FNVcqASB5CcviqFGZv4y7oTAgYLoyi
         8oxbjfDsD/8bJuc3LRIYuEcwYc07G/fh43zDlq2EGUINzAvXrcf8cP2EmvmPsqqeiu18
         roVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=5JQfWNxCT+pTqeTtZ0P01ckcy3jnQc9H1NVa77LZ/jw=;
        b=aOW3BEvlZvOfI/dBfJycl80ZpesJg3sqMZFbB/vqdjhnB4zfqMBcnzx1N6lGuiEcWk
         Aqu4lHm9tq89/rlRkl6EL1gBQySzhg9Syvjm8UAl+NjJ2QHE3+lqBsc1xuZRapLONLSE
         YUy8ShR0TZnuyG+Vja3mmTKc4Wa/P2xvMY85ABLq9yPowUqUmO1ijeUwhWNr1zd3UDgx
         2+9QiDNGy2TxX/XK53OJzMteInu03Kki2e0vUy75ciwq2GpwTQgkcLOFazPsfdsxVByU
         haz0bo8ps4oMKUJGBHZbfyCEiEpk1Tx+Bc5PWkqtvizBxmxHwZhp0hBuWUZx7LS49Qnm
         aTiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796664183; x=1797268983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=cfYE8X+MfD6mxMi1MqC9XrWxct6GVfQW15Ht6FDmnmUYpAJP8knD55Sp4vNz86JImx
         edrbpwUN4I9ItYhnepjSh4SKEeHLW7vojL0Hxe4MHqxdQPUUTNnWQD3HwVAKPbfQqfyZ
         Q+GYrsF1zcur2fDCEDkgaKRjAm9h0n2mpH5p6AI1Z+8PNmsqgd4VLZEKveiyESWAKtQC
         I37OfyHhtZBHBI4gfI4JYAtEG2tt/QExU1emPVLIqalaEFQVzRAksji8BobfXkUKvvQ0
         bbadByNuVFv6BDPXrI/HNOkM24Wmmo8tj0zlJYWtKu6D7AfQdaayfC2JhjpEMeOtrbA3
         L9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664183; x=1797268983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=jzC8Grwc3XscK2xKzWyby9iAiUc+/IkknOuPweGTA4GPh/ZhqFyRB7VldZDTEsQOdk
         go/59lAArjBl6FW0dP5VUydW3eQAcs5znNA/7gtYmGLulvJ2kFDH2HhBxZY9my9Fpyc2
         tldahbEU06qxlSvaRAWwRiChxmQYxxigvA6lsbRCOpZgDpdBQe5akiaAIOQkaDwym414
         8EsR0tPJL6eNr+f8eqEcL3R3RuiY9CtFrb5jt8TsvrJ/mFwqU22/V+xdNrWssKttsx3T
         nxwSKb+t/9TVYAlG2UKMkvy3wydvTPtXkbe6A8kKduIbU/+Ybv0EJDOrITCSK4ZFGXvz
         QV9A==
X-Forwarded-Encrypted: i=1; AL+hErE2MgvWgQkvjOrU2IWqBbYNknTE2uLAlZkMQFzAtqaj0PLevXvpitVDDW0Q7u9SUUBWpXcO4hgwenMjd8k=@vger.kernel.org
X-Gm-Message-State: APuU4Z86S+z1fEu+Yl+yDRP3YsHTa5wJfVlu7QJr9MePVjYNQAtK2L0X
	xudzUkv1ASu6DXrKj8kp35hyMokKF7PmiVybdODhlcpBju7sRd2bS0SVukJdft/O4I8JE3MLubT
	0/pYGyw+6pOA3+3pdCY9M8PP1M547hdMcoUu9Tjab
X-Gm-Gg: AZFdTZeIIDglJUoF7Whh8SxB0B4fjcVmwT/3M/RrX7tbfCfB8ri3CKCK7k858ApePnK
	yOMDaxQNsXuU1Yup+ZlGVifgPZJkMRDMIDmBnMgVajbN8w/jp8vDMwuh3EiVC5js9DXo/yXSAv7
	zZ5jARwK36jOoQVeLNNTNP07zwgBrJtWpF/3F33ku1Xl+VjsH2E2boAs4dXSeVN9ln4MR7M0tZg
	4H+B0Q/6bnIQpMEs7HrkShqjJxzMxtNMfrq7lr+woC7ph9bFIMU17VPrFlSi4OK49ysiZ9aZqVZ
	DCXhXb6dk34btAos4rhAFirtHM1VTIN+Mf+W/4SORFGl/gjcJlJNRMUPHOMhV+j7T3C31eoCW3c
	D3pz/vlGv0yb+3iam/OLTFU4Y3Es+okTWNcJOtNi+hnRQoctZxOO9E/qrY6/+QScZOxo2jobUaL
	AojX49wQ==
X-Received: by 2002:a05:6820:4b04:b0:71a:ef00:9bca with SMTP id
 006d021491bc7-71c1afa2154mr104053eaf.14.1796664182552; Mon, 07 Dec 2026
 09:23:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-11-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-11-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:22:51 -0500
X-Gm-Features: Aa3M54pmkU4TqeFWlRRQVR7udJRWmC7IlwVenG-rWi31KZuli1LN7BTWMJvVa0o
Message-ID: <CAHYDg1RCv6zVs6QsDOUT3+vCZaf_ZV7vr-ntufyVi_b3=FKt-A@mail.gmail.com>
Subject: Re: [PATCH 10/10] RDMA/irdma: Do not set affinity hint when
 request_irq() fails
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
