Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890635;
	b=yAaua7fKV3FsDRPqzCLDP/ojjlWkm9oQSQ2rEy3opiulKH99wzurraO/+U6rrUX3ref0
	 sXXvg+pd6Sti4pCRcEHoHgrEdsvFBw/T6PD2OFCzhtGRssZO2VAxnlk9yVsX6TgWkdAaK
	 HSc+dXXUr3oAy/V+PGQiruj5gKRVts57LWFN3plmS2LlXJOsIp+cz8RiKf0Q6EaWL64BW
	 6mDK1oao9ZpVJxNJOyNT7q19Z/+GVwDacq80v2hH44+6AXz6y7EidWi/PWVlL6fREEP7O
	 wBC6G1QAKhhLEe1OOX9SWkjwU90PzweMSdQpY5RoILbtxn2oNncqMNwdTkOrk7FUA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
	b=x2HOT8lfn6GiH0rPSirtpU6ktsIHOxRuFPNSjiM7IxSF+35XMBVnYhw+dbYbA0hhEUAL
	 8VZLmq7t1tdvmg53N+GhTOlzMmHp2KTV1B+nIGY5Le0ih01oJhmA6VrFzjyfgIyDvhk7M
	 EYW3FG61Jx3RoIGRXUFcU8pWzbeXKIn3WxjsgUOqrUd/btigWOwGpakmfjKkahQyFZkhK
	 gR8wMFBXfoK9dDBl3XCeEFeLzgz9C5ZjWazFhKGIKFW0V4i+jQ3wqEQaj8SK79HzWyzSu
	 nfemLxk8a4pxb0ctPuIL6nzQXeC3hpjuRE2fNGKUBFlyhYsxjo7FwfuTSaX2I3PilZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apDF3Xdy;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11037606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11037606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apDF3Xdy
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8665b03d4b5so410724a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890634; x=1798495434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
        b=apDF3XdyfaHceJE42wt593MlEyGiy9Eac1t/oDdhGZFNcQ6z7CSpGk3KjFPX1L34BM
         AjjhKIw9dzHb3DK0vaS4bYBG56t9mOPzIfYd4bRpoQXw5lPbXLJELJqzvzPnSoyS6kN8
         iydxAyLseYKsDbBcPeNjdCAVKJiI94r438y5LAoV/G2LmEk3QI+QA1TBfNZX1lodlBNz
         gq068Rpq2m5ikIrTwFpXeST2uT/rdY7hZqV/sNx8NtY6MzsVwQ5PUPzmOOWjpN6IPVu6
         aCjGwvJwBTEcfi/kTWDv096HBasT9vnEpjX37IGYCea3DRTa1ZN3QGUtrEkqIRSGlMWk
         weXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890634; x=1798495434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
        b=kKW4CpFtbVKe/GFfvxVFoJ50SVUjEK4BUxZVVFLyj3tF1Ym5Rs2p04DTuFSjzDSL11
         j0f0MlXqgevrmcXJXCWqyKFyfRm4kbrX0oKVMxDNpLPWoElyCY+LAtZc4TX2z4IFEz5S
         WPLVQIyzwSdOOqzaxZGwHL1P/v5mEvUdtLtjRaynSq/8SdLD36YxxTsloEaXf12anmCy
         S6oSNuCeuoKw+nW1rAeqi6rJGg7I16FxK7wqb+QVPYmf7gXxbCqUxYZWQYRtNzVaGWoj
         cmqgkNhkYXBHffQ2Ar/JC7L6Fjs5Pr4iBJN+3kJvFdDVHlX6jMbBIteFb1GJCklJFM3X
         XGHA==
X-Forwarded-Encrypted: i=1; AL+hErE4bwS6PIyE2Q9ZgQBy8/XCAqExiA9PzSliVhf9NxAYRG4ASNf8nJIJu6oq0bMi8BJmXb5HCfUArQehf7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLSnxF/59406OR6KfYOEKAjPOy2CM3YsjTZZgoDU5K3wenwBRv
	CjHR9cWoQkno9R2CbuwdUDG+J/wUKR/9Nvs7awU6LHWk1CIQru7/GMv8
X-Gm-Gg: AZFdTZeT9VQISTlPDdV8JH3muAiavWrxUi0H5hdkJjN3ancuz6LVJCtnWYHywhyGhvp
	+3CeAonkyzAFNbRXKvItSc2phbbVINaNIuvutbFa36DNTdn3JotQqGUGs5IdgOGuwyykWxXdZxp
	6Yc5mw7WeMXFqy/zl3MdJXHmbdcxxvtPjTmHnbPkjqTn9buDXEK5plRCfq4Vr/tFYNP6fEwow+e
	Sdp23dxTs+dfbIPHmVY3bq2WSKPB5r+ipbpU1ZSI4YzjZyMmL5N0D5HiyjugRBbfn6i02GLkzlp
	3/a/dtb6zfrQbW0klYeK3UvvnJ0Z1pqV5SSnvQ7oLZhK9C8ResQCvwff55wUvVwg9NDtFxZ9Cpp
	a2i68PTOLVARRfOj7UyaEuTubiesGHjFW3pEVteFZMw/Fx1lAvoHQaUEijIqSHf98mwkHarTlY3
	Aijhb2ocgsCfmNd11lOcn9OIxKAAg5gNQEHBuG3T06H9fE/308wx61ajRuUSqle5lOnyCpCc1gp
	Pb0g9WC0QllsivSoE1xa6qQoJj2WyQWowywZJMGnsBPokglEoAiIpQ+EiwXMQ4OMtyHPcEr3zIA
	pRGjodo5PTXcCcPaAw+KDFR/ZiPdMZJwxyJkn58cYaJSCFY7IQ6p/P3nHtQgTJm1c1Td+rfKGAl
	eHI5Ysyw3lPSBIUvJxmJmRvm4PzLuFXHs4DbfI7Uk6Bc31w/ozhF4fZlCr6w=
X-Received: by 2002:a05:6808:2385:b0:588:1ff9:c118 with SMTP id 5614622812f47-5892d191215mr994641b6e.26.1797890633939;
        Mon, 21 Dec 2026 14:03:53 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm8594156fac.3.2026.12.21.14.03.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:03:52 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Mon, 21 Dec 2026 14:03:47 -0800
Message-Id: <20261221220347.48906-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261221074355.GB15982@unreal>
References: <20261220234734.16951-1-evanfengff@gmail.com> <20261221074355.GB15982@unreal>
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

On Mon, 21 Dec 2026 09:43:55 +0200, Leon Romanovsky wrote:
> I don't see these patches in the ML.

Sorry about that. The SMTP connection was closed right after the cover
letter, so the three patches were not delivered. They are sent now, in
this thread.

Thanks,
Yifan
