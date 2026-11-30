Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032205;
	b=NTdHXNM0i2Tdkg2dmlAbBIgfBVrrHSadOlSKkg4U9LC6D7UMY/2zHbG4I9vYDMD9U/b4
	 eHSJh4QL0BFWoHuN9FLSUtmjNTL5yU8kAmn3GXvDuf0t10pDX+EWEzJKdrdCuHSV7B6Fp
	 CBmAMwMTX7vKp5mdvQQWig7n5A8oLIcokl7yiGO5fcLj6GAcsfcYOXCjk7sHwEB8u+XZk
	 P3hP7oUpgkS8+ECKNqK8yvc+uWenAih41cwHYfcOsvX6CFRP+ceOrwYKdLMXa8FiqHRDj
	 wm5iJI++b+9Fmkcap2w5ubkV0UOVZu4TU+97nheDmq0eZe1aDpZKQhEc00Oa8czLBoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032205;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLAklP7+OwvtvqQL5n8so/8/B1PSnZQKSIHXcDZmujo=;
	b=Qp99ksIzU5+4XDlOVygv/8fBJCtkQ2YiUggQ6+J8a54S6DQCkNmZkRlsHJaoQTHkpxjp
	 KDA35m4PhCVgi9H0TeoJSbaElFJy8LfFL4ci1QZjcR3Ttt+7WtoE8bUE99hmMtydpDEuV
	 GVTPr8ByT1YuAMuSQlU7TE7hhKqvyOKnRpskPXRTJXNCfGZS5bZWBM9wIAw5ADWGplcb6
	 xrjwR51mZj2FlSjxfWqY3apCZOjcEcJ6mxOckNJMv/xnNecdnAmzbGvO3rNxOX4BF0kM+
	 Yx2Ex+YyxoE1HrWaQEZ+QFpNkKoV1w5ufJahsotsAaZFLmrGKDt91xY3c12NxXW2Q0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jHtic7ka;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6BB606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6BB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jHtic7ka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796032195; bh=QLAklP7+OwvtvqQL5n8so/8/B1PSnZQKSIHXcDZmujo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jHtic7ka/3/BkcVXhh4eOUxJxAge8nBKGTj6vDvyc3sxQNqK00/d2IMSJFADKsPeM
	 SriA0oS++v9fL3h46naiJ5zU16bhI07CVEBKxLSKhymqQrAqKoDSt2pEY4xWtv1qLy
	 8X8ULRynqkKM3/mmVqRdtCk47Kvt5fKuFn057qKk=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id C751680D; Mon, 30 Nov 2026 17:49:53 +0800
X-QQ-mid: xmsmtpt1796032193t573sx05k
Message-ID: <tencent_8D3D0AE3086DCD1481B9A1C1225608C50708@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06ijAKAswkvaE6Zpdqq9ix5Nyhms02cgoIyGqWKmEtH8h2V2bfZAS
	 WVvxS443AfR1FXWGesfYri8icfSMPs2ISOkk2j8NMfiI23V5RHV8KGp4qiYBBIm4igmQtGJKO8tG
	 XRLKXmI9W94tub4eu8xtlclJVAbp3VJld0yeAIQSieotjpWtGl0HRwxj0f5I9xH7NQ1YEx6fzI4o
	 WyTZ/jBAgHRmTueoZXMxM/pzLdrp/mixQFAuivYeGxgjarUmoM4R7aPIMZZOPwO24DToCkzge1ha
	 wZHULRWrrfqgQShPLzyoglDiIvD+5/02HonCfiVrFgx7jcduisHikMab5NPexjtX46Iuv6YWUf+5
	 MpTig48/o85JNi3RcHXjHF1Qx5iXHyHvThCb8zR7FJ6VxLCt+Nc+WRFc/UV/NoXoTTRsHDZSjzIK
	 PSWtW4mEyk5+LZ8bNKJXgJ4PhFNOt2DL/iUzM82Mm6tYkIkyOhROwEkOzw0f/WNW8LntAQycRejk
	 fhvIf/tNV7dfXgKWzEiOsC5ISQSwJ60SOQ/XLIL9lCOQgfkO0sizZnM2L1mCbIHYT7faF9RxoS6L
	 F1QF6DZLFcsBJ7p596lu5sVVah4Xqp6GL5gmpnbiBaGYjGLb6eMLP1hUiUgLbbTHwNEe6ixfAiL+
	 5JVosfx/qE/Av+FClnaH00y5PJYeIIgIwtpK+jTiXF5XJcpHZEMmR+3rN3zhuJEB0NNhX6TSMdO2
	 xajoE+QddssGRk3cwqMivYD6WmnLP1hPqcbFcNOM12zZceA67ifxyKkYN0l+Enj6RlP7YoGdQAyE
	 MLgu4gZG/C4Ig91N3qjJoIH1dMjf7k8S6L66MMRjGbmoM5bahVMrW9guoijAwHg9MVZW1XiXJRf8
	 Gw2ywaLs/9gsGi2ICY34z+4Xd9ODJA6ZYroLXY4rfNWvXbwfDAwngVikO9hKAP4tGudiIIMknLc1
	 OwREgttHCYfhYVbejZgUpjeI2Pf9ND5eAGBngAVpD0wfaBhKrAKpK+9vI6HNYmb9g0QAKo76nAb4
	 gfDsIiQqm9ABqhkKTvYsn8jWgF2qJsjMwHxFGGLrsQg7oPYBye
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Chao Huang <958028483@qq.com>
To: aliceryhl@google.com
Cc: 958028483@qq.com,
	arve@android.com,
	brauner@kernel.org,
	cmllamas@google.com,
	gregkh@linuxfoundation.org,
	huangchao@kylinos.cn,
	linux-kernel@vger.kernel.org,
	tkjos@android.com
Subject: Re: [PATCH v5] rust_binder: free minor on binder-control creation failure
Date: Mon, 30 Nov 2026 17:49:50 +0800
X-OQ-MSGID: <20261130094950.649273-1-958028483@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130090824.2980912-1-aliceryhl@google.com>
References: <20261130090824.2980912-1-aliceryhl@google.com>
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

From: Chao Huang <huangchao@kylinos.cn>

Alice Ryhl wrote:
> Thanks for the v5, though this fix has already been picked up...

Thanks for letting me know. I'll drop this patch and won't resend it.

Chao

