Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311398;
	b=VUg9jAoWttDJ643RuRxtxgDyRcYEKv4FaqyeI4s5ZrBxX4G5FzfhW7JNq8QxlUPfm7LC
	 RW+wiePvy1a79ppthVYSHzvFFXo4oETniyU2AipBSseNiZGBYoH6wyR5bgr0riZTLRKEW
	 3Sm/QXeO0KxellxFeHsGNJORAO/LZ2c2EQOBRHVHbtxQxQ/T89MCJwiWDxZsAl8mkQpUL
	 3KSZ0aOdCATliFhTlgE5xxnA0xNCJUk9jecsSbN1x/n+kdVFJsnszRLJVeDa2JCWZ857t
	 eevyrl2kxYqm7FkFpnN3ik8R5GRQ2BJ1gs2cSEuGq/D4UZqsVvs1byIrWVP4uT2Pqug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
	b=cpKvI+ZBpRAZna4LPspL9XCv7ITZdsUF+6mbnF4ATy089eyrc6OdUGou0+NEVwQdiVIg
	 mOPI5C4doLbte2YeBpIiZRPb39UxmkenSbCWTUZUZlfgrPwLt2FbhfyH80iY+m4N3odrk
	 gsKNG5kyiyD36RnSss88+RUFWwIde0ExNOMZikLuY+Rky1oFEezbiQIgrekrenHO6PC3N
	 WFtvCZPXM05GBhSxwprIJDRtGqvznlyjcjP+YOYAK+7g0ouv+S9GVlp7iMe832P+/q+ZC
	 cPXsL+6dbUn8b/vo/PyAZbHMfDy+saU60m9h/fiPXN0iIYSEdPhgKZObNIIJUa8GVnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E770606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E770606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so218764e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797311395; cv=none;
        d=google.com; s=arc-20260327;
        b=Dn/G2QixdVW2+f9g3ojYGCkdMG4t+C7sVrYgLf5/Bj1hLJhs4EinYSQUKdyfV4qoWT
         6pnkF3XXcTZw6RQvVKYlzHaE3xRC4Va3fUGNZ7GnMmMeuapdT01mpAawgAnzjnZADDB0
         Qwmjl2OycUig6OQLmD++xqsLYLxBnTm/g6e1K3i9F8fp7bC+/lId7NVpJQsNLBA9gS6t
         vz2RrYoFj3jLrlEliDTqZL6iW+LFn3r0NximdtL8ji4vegWgtqwfFO8F/VSEDflhqBYN
         /WZaH+g7KPKghyK4bTUMwt45iQqSQkFT2VSwlo8srQbCOmo4E1gHdjXoefuju0QSL/3r
         Dm0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        fh=FgYijVJm84cddy+rpmxUdGw9XQy3QyqgVipYmmsw+dc=;
        b=LgKr0GLdVhsRA6vTCnD2FCL1FkMLX2mgKxuBZaw5xrAHUFcp3xLh9XBGLU1Yie20+e
         WOxLsObNrk7lfOBiLAhAjkwacX/iYsn1TQ2kuC+WDL8RzeceBxXmURAqHaixR9HBPmTH
         LqQdB6xcoxFQraLK9jfE5AaIYNRclsePH0hq7FWzbJoqAyFzyYJwxqQ0/x3tGpapxRmJ
         sgLT1PQkx74A2POLiGZXmmXGblqf4D6Is8pwUAmGI3CTrICK2m0tUMDNOsQcZKZy7JKO
         kI2vujjmbMkvHBA8qeLCxKBjcIieThnel5cnxrHtA14mfGAe5SAyp+JLibwCR5a2y3jG
         Cj8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797311395; x=1797916195; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=ex3GgLt7rGhsxpfKGKdS5oTAcH03alGlj1Rs+nNwp+y6nBkB/RxN/23EQJDQFAUVm9
         0etEI7fziP1UlCW7SO08ltK+DEdsJVCceYDc9xt4uzhlyHIzVrfNLrFjb5fmZoZoxhYY
         FEdLR1ZJcVD7fbfHF/KJHBJqoOqqoDK54rq4/PCj7ANTX2jTnefPLrpe1Gv9OGQxQ0q6
         q8l+6JNZ+k22n8SdpTlsnrVGN0NWVHmJFNKiCR2KKvYWEHssX2sfvOnlZpQRHqOKQhs3
         2JWLgF0yCa5T8RuXvKP8eQPVCUZrDNV5EBDhqGgn8MsZ8SgYBHA7RfD/ZTwPHRz5GuEU
         C4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311395; x=1797916195;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=ap7renkFOtBZlJTyvk/AvXRS4dMk/Lfp3BjH27Xtwpxdzx5IurhdqV0lfKS0YwRubZ
         ZTtVeXJOgUl/qMrNtCwdRg7BvpU82b/YNZvikxXR22Kbo+zjJWZQ5AtYdPp429FUhd36
         y4rU2b6hYTf7HpCJJ27rlFdzdGIuktanti6o4IRaVyIpoOvgXt+shUMykCmJJSDYipZa
         pYvZzdGl8sFSWZmMUZp3PQ9eA/9JMmOYhptRHsF64ujLznAGozscG1DKuB8lHo3BUsts
         zhQP0njzuSq95cRU8IxBxW1JJ6wh2DS0gFSrmpPdMeM9G8x2EG4q6ZkVJ/IgxZ2v3JbN
         XuYw==
X-Forwarded-Encrypted: i=1; AL+hErH0c5nsAKY11egOhPF78IW9Xwtiu7blVaVvGaoHluAl2GQlja8f0UY0UqhyafGHw6KYe78zVW+kjMmsyt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeASV4Y4ahfKX7hdUJZTTLNwMb/LxOKIrhniu4WqqX/sg4qgLz
	xbGAexbpUPxVFpXRQpeY/w9ZoA18HltANUElMHB0v97DxUqdmhFnyxHDr7V+1o/gvzwW2cfKgfd
	eQH926UgE0I4hd7xdgyJoZIyROPaJCdt8jDQMIsnQSQ==
X-Gm-Gg: AZFdTZfRVPFo4+4M6D/hlU0kzs3LR6OlnFOHcmwbseD7/dqK6QUwBuzetjwe8qz2Whx
	J6zBDH0jOElXPp0aiqmoAQf2NXDpLgPq5Ye6mm+UGfJ0qGSAhm7u+Yy3xqg4zJRlgqupYAmQRw9
	J/KHR2ROBokmeUh7uHsLtbzSJdk4sgg8X9XuFpneqHIy971LSgspXooq8isV47PgnEjSzXuVI4q
	KgZ7cPgeTzMsaiN2PQgi1D/uHUAmVhi7yEgsBKAxZ/7J1fZxkAW3f5g4eMJFmDICthUlPMjjQVH
	cp8T6D94JYV9WcYQ7IkwdpFrSjFMU82kFDje6n85WKEHwFArrxJohpNtD/HBekroAG8h41ltqSL
	QyMngVshJKPtzxOEnW9AvHuH1KV2QdSNtk/To
X-Received: by 2002:a05:6512:33d2:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c518921ed8mr2341488e87.28.1797311394888; Mon, 14 Dec 2026
 21:09:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922050251.403857-1-oss.patchbox@gmail.com>
 <20260922011619-mutt-send-email-mst@kernel.org> <arWHzKEfy6HKMZr1@zenone.zhora.eu>
In-Reply-To: <arWHzKEfy6HKMZr1@zenone.zhora.eu>
From: Viresh Kumar <viresh.kumar@linaro.org>
Date: Tue, 15 Dec 2026 10:39:42 +0530
X-Gm-Features: Aa3M54phaWMKXnWs8LUH32S_vQ6hl5sr_TWVZkpSAa73slLDb24LAq-RIDj9PGM
Message-ID: <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>
Subject: Re: [PATCH v1] Revert "i2c: virtio: Avoid hang by using interruptible
 completion wait"
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Yuho Choi <oss.patchbox@gmail.com>, 
	"Chen, Jian Jun" <jian.jun.chen@intel.com>, Vincent Whitchurch <vincent.whitchurch@axis.com>, 
	linux-i2c@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Sept 2026 at 01:58, Andi Shyti <andi.shyti@kernel.org> wrote:
>
> Viresh, can I have a comment from you here, please?

Lets merge this first. I was hoping to get a better solution but
that's fine for now.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
