Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137354;
	b=hddXkZekVh6MujqoP2n/Wq/jx2KOZ116wQlPTd+qmUkd5/xaSIlg/eH4w9G3UnFVsvVL
	 TJfubkFcw/MG+Rh3Hfjx/38aCfdyhxoZVI9dsLMKdhw6cCY2iX7rPmwSG6c0g78PJnXvb
	 /cW51zdPwpdH5pO1pEDGp4yNlIXGyRiNhFmxsBWDDMVSX6bJjE2+n6RBsf+Dt8q+rwWe9
	 vkygdGVcLtLQAqCrqgRyDvXBc6ZQQqEhWfqYtBVBn7U9ImJ30AZGCrGA052dj6695/Jrk
	 r1oEMTqvkfZESzE7oDnRSHaWw38RcbkzliR6qaVbec5zXr/GlwJyFr1uBWfvPcjMS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137354;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cEbkUq3u5dINq75+nl9lemBZuc+avZVGGNBHVztKkck=;
	b=LfTVUueijIXbdD0oZyhEQDYikoFTfE8zxfIo51tBYVjqNinUWItDSs7gDZgx4h6g4y7L
	 Bwo7VAjwKPOtEAhDWtX1io9P7XUP5lvGzqijdF/6Tn+d2eIS/LFaXMAIcVyc8EW9Mw7Bm
	 g4v7SYqKdiISRM/R51L3KKiK0Z/0UCmS8t35Wr4Zrvi2pQk2rvmtnZyvXZGttDJTt2eGU
	 JC4HBaHUilWpALdGC9hHXHExC4azdlPUtp58ukGJeMIrXxCmoqlAXB0HsjBLJSJTqsWFG
	 cHWIEXrSAkw4aPhUF4GuaLh5twHK4rUQcy0d4qoKSSsB5wt65BjNDHc4D57zfg4yASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=NbWgDIUA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FlBaZGxV;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2C5606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2C5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=NbWgDIUA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FlBaZGxV
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 9D496EC0C66
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:02:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 01 Dec 2026 10:02:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796137352; x=
	1796223752; bh=cEbkUq3u5dINq75+nl9lemBZuc+avZVGGNBHVztKkck=; b=N
	bWgDIUAeimlpmXLPPqpwRYXuWk/zPRhIprUtL1YZpbH8tsjHzdPebIHx3N3gdEkn
	E1fpD6Yh85cyGReD+9CIG3TSHcpAtBUcL2OaAGT9ss1bQwy9L4SZgHz4RoJxXCQC
	XLbaDDph1EZz8UYfneqHRszf+nDIqS2jslrB1LySeljf3F3DHEdFtW3bLks5FDnm
	9rJWq2dgVsfLMFipzEhIAzsdMBefI/4JNzv/IJQapdm/sNA6G42+OFn5ZAVcbr+l
	BPG44dM+r5fQvweTWkVk/b5pFb3+6ywrIY7pb8qZ3JQZgTeSP5cx0Qm8I1p5zWmS
	BKBoQ0BKINQ+Cv2Z3cGFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796137352; x=1796223752; bh=c
	EbkUq3u5dINq75+nl9lemBZuc+avZVGGNBHVztKkck=; b=FlBaZGxV27abhH0iM
	Rqn1mo0p/drKJensbR3Ofp8RnMEc5rm4rb2Z+fVVMb7Ijb9gEIYX9Z3eWOvu7KXS
	q1SGrzi/HFpEwdZv5mbVkyEPv9Sw3QoCQLb0RUgt8VSmBrEu2dLbbat+dqTQ3FFg
	WBkwWkUku8eOXfT7RsGCYQIuM9HRmJ1EC8x1SVNpkV4oAZ8WhV3PuaCpevvZnHYz
	6rCjTnQkBrQTwBcI3SM/t2oG+HRNdVwtKNCp3ip8e94sElUzk8STwvebmbCfT5wp
	uRIDa70jz2C6Oio6ns9xEQ2OKFgeC20ypUDROrAQv28oVIN6nbMDZWAGMLr2z3oR
	Cieng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796137352; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fj3tIc4f+XAbNUPXOFJAKkI/LRTGq+e5UQTlsle/D5RFo2J
	33FmY7ERyWBQTsNO3s+an3LGDoMImc2pvM+Cwi95kKzCAxUNtoj+Lw8rLrj9Zc8U
	47tXxQhRYId+YumVoQutm9c3ymyhoQ0wMZ6289dARR4h1JV8F2UwXK1xr2feDNl8
	THrpMKMZ2QKbIwfpowg1aQhbVt6T8z++CGmtPlNqEmahQsiP0riSi/U6fPgcKSGE
	GJrdzjKdrqF78JuwLFxacEu1yjIYUed1ihEV/czWvSCOzAG7lPmZU/R58Re2aHtw
	FrjVjY4euHSzbiouJCQi6aj6hmpaKyS3JExlb6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ubYiRmFVWoDjMtnA+6tOuFrXqvbZH56Hs4QnWOIwaZI=:cEbkUq3u5dINq75+nl9lemBZuc+avZVGGNBHVztKkck=;
X-ME-Sender: <xms:h-EOa6dPn372poSv4LLUBmS5TZhfOVzeKljuocfJjNYn9SvBubrR5A>
    <xme:h-EOayd60a2rewzi31dfz4H0aACeac4OJBs2ud2uMlnYlBI9nAHq5-AxeGHZ0LUC7
    viGpDzpmsCvRaCZLsJwbsLfR_FnTsTbEoQLlN6cjmAj4cm3__7MksBp>
X-ME-Received: <xmr:h-EOa01QMptdjO0nAtnX-RMhkdlUyB7Y-BxrLex2fQh1AELn_iLBg0TmQajbI_Be>
X-ME-Proxy-Cause: dmFkZTFGcYYafCUWmV8iZGs1vTdq+To3yrvuNf5BT2b5uzVsN4U/ei2W5UHhUTYSPOHvRj
    8yMMFWXStudgzj7mf0lE4EGyGbfUaltAEHSziVVZfBreCA98uRegSYsVZIA5qS/fpnGHFl
    s+f2P7979fRH9xWS93A0PawLP2+OQK0+zXLsR3DGVlsUE37EMTjNGvzt38B6sG1LCPKiK3
    dDPsG/ZtFsIQVELTjRiJPNo2JSjqJ0WDRq2VHV5YhhgPKW+cNPUz7wOZzjpp2QT8oiIOu4
    KkS+mhUMumKp+aM9Se0lNOitKsIguCcaGcKUhbXHtHz8xPrvJQLCR+ELm7yTSiYpwCRHoo
    TFUwGwm1Fb4syyKZ2DE6X+H4IPdE+GCBv+9GvQZZFwfvdu8nADMB6Z3uCwzQbaxxj0s59H
    C5SysQ2FikyOEn+VjlMjMtjCEIqhPx1bpNT+25niwzKqbVCf/FH+8xgHtIhg/IWaYfqOCf
    iX9qKPS4msutDDUYtaDjtzooXChFR9NAET48aDvRtlXsP6bekIUcdOX2QyH8SMMgrrgJPj
    VhfF0IrEGR3ZR9QRLgPjv58zF2L8d+Mrq+y50mB/b/HRzq7vGkvsEfYm8tFJvmyarB3Qyt
    axzQMXWtGE+SHRXEozlj/Wx8Zaz74o+oR+3VWC9IZIjBmkbVNfDQw5E3drqQ
X-ME-Proxy: <xmx:h-EOa68xcgxUNxOHelWV_H_cLIOORDfJZD4LNBD9LZH20ORKnY28Ew>
    <xmx:h-EOa558YUS6DdsfPWd1zEM_ynn4H7bGMDnCk3eG0D-s5Jn2p2dCMg>
    <xmx:h-EOaytuUVZyQepv7Z-Z8wKgDjALe1MQDP_my3BZ-rRM0mxfh-hz9w>
    <xmx:h-EOa73Dm4tQAUhtmbogAGohw5-nrPYPITPDB0qo9ZhKr5u0HyMGjQ>
    <xmx:iOEOa4yjUI-P5EIg8_uWJeRv8AC_XhVOPTPzr5w_zituYXrWmlQX65Iw>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 10:02:30 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: huiwen.he@linux.dev
Cc: linkinjeon@kernel.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	tj@kernel.org,
	jiangshanlai@gmail.com,
	stefan.chulski@broadcom.com,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH 0/4] ksmbd: allow request dispatch on an unbound workqueue
Date: Tue,  1 Dec 2026 09:02:22 -0600
Message-ID: <20261201150222.2224133-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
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

I tested the series on ksmbd-for-next 87ff512becd4 with the v2
ksmbd-tools patch, on x86_64 with KASAN. Most tests ran on a kernel
built with the series, so ksmbd used the new workqueue exports.

Each server start used the queue that ksmbd.conf selected. The
selection worked for "percpu", for "unbound", and for an older
ksmbd.mountd that does not send the mode. The unbound queue showed
the CPU affinity scope in sysfs. Unloading ksmbd removed the sysfs
entry, and loading ksmbd again added the entry back. Writes to the
sysfs attributes worked while the server handled requests. When the
setup of the unbound queue was made to fail, the server reset and did
not listen. The next start of ksmbd.mountd brought the server up.
smbtorture gives the same results as on the base in both modes, and
KASAN reported nothing.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
