Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680837;
	b=2OEIgmLpbDHsQnEyNi+fMhg+A4pwkeRskJ46QBBT3HSPjCLwg2oIhT9UKWnO/C+bF8dN
	 qdbwJc6+RKWcCdxPhYh0e75XBW3nwcIkz29tp0EtGGCHTW+oY7BY8KWaAYZDM2LtD/Xt/
	 COmRaZVGBMpqFUoS2UqSRNAytEYIHi2p4BhS0ry7aWt10yXYeA0RIxZg12sA44Ixy+JTq
	 vqn/b9n3IxYSctVxIHp68ne99Vv1hXMqj14a/mlqzwaLf8HB3M0SS62Pu6E9kqAhNgPww
	 z08JcdhmHTxsuxD4Qtn5W9uy4mw0RGD4XJ/38qeMN2KManDkj04LQH6UCywsb/Ucwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
	b=NDHSwc39Njz0yQZOcWJJHuv+i5wyOLiKNM18nwrmnie7cEZYXOCsLSVV+7JnGyT0pZQ3
	 94E0CT5y2mFpPXf/UfUU6XDAhmIdj1vFprW3nggFu5WqV5H/fXkY0FpI1zN0E500WUjFQ
	 gDVb9f1KM2YMFA6l0D9bRrKULa/gVRqArawo0o1Iwruae+VZHS7khGepsT9d3/wcSsWpw
	 twBahao3gL/QCipPXbToh65DMpW4BhNierfKZmAlv3LNE2l+ba8I1reKefVmW/f5w9N63
	 LNLakdn7xLwbqxvaCGAzlTUmIVmb0lPSoE6VL89kPJbf3IkfO1kS0f+PvjQ0BSfMlHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H6yN/1qO";
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E830606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E830606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yN/1qO
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1933369e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680836; x=1798285636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
        b=H6yN/1qOk3FfCKC04svl7L03g/S1usa6ggcZoqSo0KtTwxUCssn6g7UosWXptQXAiW
         yoezrstbN3WW0KBnEChZbhq3KNo/9ylBRwalYameOb84IADKnf5MLUKyzC9CsTkzvRA6
         5D/exP4soR9pydP4U2acXW6w2pSuJLJulzQn1Lf19wFms7+fIq6uCcwajfsyOjAYtNX6
         4U2j6XhIIyWh8YLoHRzs9OrjecXmwh74+O95VzsNA1zGGUlz5vb0OE5/yzafZTXzgACE
         YWMYg0wr+Ngep/dOLxJQ9xuJdqB/46yyZ6qnDIldqFFp2LSwEJWTnWEdn2mtS5kLVJjT
         Q05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680836; x=1798285636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
        b=VYK8PRTiyGLdBaMviixBBZh8ffSFZ4kmwAuISTnFSywitj8yJIOPKGVzUOB2nIH38p
         OzidOh7rohwbDFk/UsHnEg9QqYhkbFyemHTzqgUwBLo70IS0ln9bzdo9igds+3Ai5aWb
         rBicSRi6mNS0JDU21t/eo4q6hs7YBxRX/zuTCgKNlvmIbGMGC+zZx/cK/h6eA0hq7IIC
         1hNaTXTnsYz3SAPVyIU8h6fLcXBa5D+TmLvF58GRg+TyMEaZshI/kguWCkYrEedgyp8w
         HPS4Eao1QSbCcTCI5oTChUmYwe/Hw8g7mOch2A8OcJwXuin5Owy1k3+7lzVmxwDSXjv1
         FiQA==
X-Forwarded-Encrypted: i=1; AL+hErFQNbBVH5A328wc2fRrorraS26xZSzP7mQHly4iC+2ypht4OOqSR1BiZB/oCrZvR0SBF5rjw8xGc4oSkT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlSnVRhE7kBx7/y3PJ6CC3LCqn6Y8hofwSSksINxI1VGCgyw6x
	q/09CEfGuBrQUvDAUSsXLPqrLcZwhzdXd6Rd1iLwsm01h/oKOVdz1baM
X-Gm-Gg: AZFdTZerpuBWX7vdk5JoKLakyf3lRIopdOV9NWgOwxStOeiNwA5t5rVqfhCNfXQA5qN
	Tx9uWIJB+1AMpi9QCAvV/8NRstggdzd2kXrWf/macpAve6NYf/0emPzRjpH+za7J3/XLtHTXNLJ
	7oQEPItY69PJ4JybFGG1yt/tD9sjWPv9zgRcmQ4DhYsL6itPdMiyex5H9Bz6BLAEBYW3mX5mINz
	tSuDg8iCnwOvdqLPF8NxzgQ0IDNDmwthd+TWpaoaD3a2U4MF/h+u0WfdBaChblFc8H/VCAFbuhv
	BFl6Uh2hzxm1+41BnQeWGV+4+QQ9vMxzmMaRF1esnOWn3+vwVZ2kq8XfQ+7GIP0FxxJQma8UXhD
	K1TMzhYuw7kmV8t7ySfQr9SFrSUjco9+xgkFMdDrWOl+bpV5K8H7cpSQJHmND2yi1L3DyVEwdxh
	aeN2P1EyXFrtfrZrB3wjEPvktihadsFHfodVbO173Kiu5eLcqAhHhKM+qwnMnj9q+Fweg5Cf00k
	xAVXgXrMwBpUrcqkhVyofReuGKwI7J4jeICLmBprg791ZitJvr4x605BC6xHQvZ+Lse9j2SE1eu
	loIldaT8LEC73ddHahJX4SMSpFKnUsSSNzlpLEyJ2+ML
X-Received: by 2002:a05:6512:10d6:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c580a3c1d2mr282967e87.28.1797680835367;
        Sat, 19 Dec 2026 03:47:15 -0800 (PST)
Received: from thinkpad ([92.36.75.173])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5f5fsm323191e87.41.2026.12.19.03.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:47:14 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] exfat: add KUnit tests for checksum and entry count helpers
Date: Sat, 19 Dec 2026 14:46:59 +0300
Message-ID: <20261219114659.83985-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130014448.2114125-1-dedemorow@gmail.com>
References: <20261130014448.2114125-1-dedemorow@gmail.com>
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

Hi Namjae, Sungjong,

> Add a small KUnit suite covering exfat_calc_chksum16(),
> exfat_calc_chksum32() and exfat_calc_num_entries(), which have no
> tests so far. The tests check that the skipped byte offsets depend on
> the checksum type, that a checksum carried over between two calls
> matches a single call, and the boundary values of the entry count.
>
> The three helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so the
> test can be built as a separate module, as done for hfs and hfsplus.

A gentle ping on this one, in case it got lost in the traffic.

Is there anything you would like me to change or check? I'm happy to
respin it, split it up, or run it on another configuration if that
helps.

Thanks,
Andrey
