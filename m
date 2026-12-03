Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302476;
	b=4KjekNwsWC4bsQLycil0sU3gukj5rW7YtqIiC+1mNfUm0yDUmVZ9JI6V8lGG28O3s3XK
	 ofT+1eD8GgfBEu9X6k11txXk5jOcriMtnj91KxdrBNNY2FYb9GMBiwNAImG/zxwlC5mNt
	 F7q+pe35e130kHg90Xk7f98U5ZXm+DvEVN9+6BBFDhAtcYC6MfIQrB8LKGD0saS2ZA3xd
	 2kGbns7aphIY6XCgLgrgVAQtNIuNozbLgyjL8UYR1YKpVGc+UL+rxLvH3tc0Sm9YrJXVl
	 pb9WTX6KLbciBLYL0FyztBIeUwlQ2Z7Dy/jGg/WHiiM0dcLE8m4x97Kt3qKYSRGqBPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
	b=4btmkJkq5zEJFJVGG/xTYELMN89gLp03C0CkX0lFw8MGzIZyUSLzSZ66ErMXx+vvomuq
	 N6l4mH9cIXnNYb0JegOYX99iW4wrBpy6R8M3omRDfNPhFj6DjYIkEhIa/3R9ZWCCR7UBE
	 nFJ9AjQ509We41NKTFFrpqvovqKLqA9ew0BqTI6VVuFQGBNWpzKnhNO9BZDWGG7bDuOrJ
	 OtMqtW6ziQX8gr4OkSW72W15fCDVpHQKUKo0S6ofOOhdVawnGat59VRITZvCiTNnPbB7W
	 EzaKBMeQlMzY/n7eD8jWQErpr3jVDIQ9A5dekkqw948y8W582wUxv3+XlkPF91HkYFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meNDBECb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCD0606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCD0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meNDBECb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so21942805a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302475; cv=none;
        d=google.com; s=arc-20260327;
        b=XG4MDd1TqZJ3Y2aSVpPrDBcTsIi3jKLm66sDGJnxCS8TEt83LYza35Rn090AKBJzEA
         tQDHCYaYf+ZoIgBhfFI6KnnH9F1v8/R7c2ENejYQbEat+H6tBZx4MacOAdspSbmvETsW
         UwcrsZNPPLupve3fwd6LVhalg1a9yZxSqIvdgJ4/Y9MMT7snh6Mf/DBooXOKGicmotah
         n1Eld18RWYRzOvL8D7F3aprPEXCPjlgb3zmKp5s1SqWt/8B+Eod/qbUmviY8FiBmkJPp
         YKaxIsQmoNQuDXosabO8ny84Lam6cN4GeCWiE3v2ENNZPfg3dOnaULNfMKOzYrq1av+G
         bSXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        fh=pbAjkKBOvsj0YFHi1njh0Tc2BGVITNE79L0xAwHsWo4=;
        b=b9DIGj6VKgBHj4LDN64TcY/x4bERDEtP3fTXCMT7hFkTuB2QBs5VIGOq6GGGxRDxgm
         lRS2R6DOgegGkWO+sd2BNNjmr0pN8b1zotD0uS0vSwiK5mtvRfIpnc8LZOzDNg0PQ/Mn
         SQX2pA1HsBfu5kZqJNWp53cuLoOGjLSC3erAv8FR3x28AlP+IBwsfBcieL24TV/XRyM2
         xbzODMDOBLjtKJ1Loaieoq11UE1DaG3Q7wD5x9VY6SGd7MxdE3RWb9fqeM9NYVUhnhDk
         IgswbNparKZN9L/vbgjQ4fnQgKyMy1xZXz1xKKhY+n8LIlr3ydMF3ueaU+Efi0vA4iAt
         x2bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302475; x=1796907275; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        b=meNDBECbGDbaUQbI4e5ytFkM83Zi4ogIgX2MtmVG7Lua1zLyYbsXYhq/JlvIX3Gjc+
         mYivqsd4+d3mItEKXoNzNLFYwqmerx98FS/id6sErEe2yCLr4QBvGDBbv+exDxWNGBdX
         TZhG6msCoK3ljW/hsvkrsiKkAWcnWZ594Okl84mVvUHjXtI7ydY/5jkwGaEoAC9BsWoP
         U0nO8oDjoHtpsDhIUAhRPIWtPNmeRtoyZVi8tBVgSt08DtsWDxGCQ+y06X8lHNhshV10
         YWl0Bn/sfXcVEl9kDU9pYSXABbpB83IjpzLeXMrUNy/N/Yqk4YlQ7hY8IjBuuniqy+K7
         6KfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302475; x=1796907275;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
        b=hzMLfzFa7AAFKz9EGAAxy8PWEM0M7r9+Dm4FJkyqrZmSoY/Qgw6VyIkh0wAYHbi6Y5
         sP6cXWr3jo2BE9Vev1birPi6CLVbZXKx4Yp0wVhXfvt2zRm3WQbOMyLUzPUhPA4ZsExp
         nmwLu3QhxvkVvL9cxMDoH6RR2XSJt9QCRCBWTugdklnWJBP8ohe3dVPuu9DdRCdCQmp6
         1O/cZiTTYIvtL9SxfScQlYueg9G9l6s8lZfaS3Ir2owPj2lT6NsqsTskT7gDhibu90sP
         7lmwDpzTUaAx04OX6EN8HLlsYijtQdPMN+yh7aZMhroI5ZfamCiDQu8oeIb0gZ4AyAGc
         OAWw==
X-Forwarded-Encrypted: i=1; AL+hErFCodGw9VUPOJBXNEwX3cyuuIETwExTuU/JADUclfGIsHQ4uJ73cdADK4Ms1VzAWxm952KTxfaMA+13ets=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H7sy//7iLAoyBV38KnoK5DvbzzlGTNQRrgZi1MuLXm2JYJFt0
	SJVs1XAyGcJA70sXUhXtDhtQeHRbHvGseyp2jhAhlLhfLYBAVEDONjpHMoUqyq/d46/4j9AAcAl
	TArozlkQkirhT2eju4wPM9+gg5iycXA==
X-Gm-Gg: AZFdTZfhUD9GyahorjavJTeedCenQ2+YVl6Pr2vExcR0LyuTmCmHJhdkaTJLJkVv4aW
	3VOE+jN7WkpKQjlwCH8wPxsMfO59l6k5dssR7H8hYrSeDDrU+5SHILz5qcxc7Iw4cRgPN1zl2Qn
	flEt8N5OlFzEauNZtxf+FapbEwq9tSzoRRxKp4T89PtBFJDSI61Exxbso7iQZSArfdMeaNtcYuD
	d1a2WOfn9E8ovLcALa+IpgoJBHkYL6l+NCuR79xN68ufn08OWDxUtIyNU9Pwhhe/IjJBg3YU964
	dRqvvMFjlyrKWRCPauUrvGLeoIVST4+6qaLySOOyjRx6JDp9KkPnJrJUo8tHDJGq86LYxqgOnjc
	ViINMmStZ3F+nRLl1rVyQetPrscz+72mnujZQiK2zFMUwba/oYznuQu6vC39A184CvOLOH/TYn1
	XyFArnu9yKn7e4ICNOLFCEQ8Y5Hd6DqYgnjYwuE+Ie3/f5FnSfwBVbNTXGX8cNQ32mAw==
X-Received: by 2002:a05:6402:c513:20b0:6bc:9242:fa87 with SMTP id
 4fb4d7f45d1cf-6bc92430017mr1068031a12.16.1796302474650; Thu, 03 Dec 2026
 04:54:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130072837.4191677-1-diangangli@gmail.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Thu, 3 Dec 2026 18:23:56 +0530
X-Gm-Features: Aa3M54pEv6XcoEOoU2GbTp6XxjQuPyB5F9M-RiwlpiGex_QTlN8XCnJa5y4-iTc
Message-ID: <CACzX3AtgUP4AyvPSjMcyJzAQ5k2C7YCVMM2OXVicR2DK9==KGA@mail.gmail.com>
Subject: Re: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the
 target file
To: Diangang Li <diangangli@gmail.com>
Cc: axboe@kernel.dk, asml.silence@gmail.com, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
