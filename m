Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898689;
	b=zKZx2YqprrAYbGrC0AZXRwGV53OBmP9t/oj8P76BqKGFQLNghND6tjYvy/ZQ1MtNkbWr
	 P0kYmRqpv0O9R9YG76Ij5G6Uj//CRzyJ1XwhL9NXlanm0XOM5nUDUKyQtqWZcDy2+FveB
	 e4vzJDUfdDjfpezpNvwYRjKa5lcfEXcBZsTBOTncI253T0mlbQSG8SHGFT7RybVzWCHUR
	 +l6w8mSScNVatR4ppVCUNT03zv3VgpA/6DDcfthaZKSXZOy7TeRpzbPb0j329tiGGOH3P
	 JVDEJYaHpujFEAeZ1/NtDgQFPms0DchW86avqcbdhVwvfLXQbCEcJUefZV9U3k3zqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
	b=oOCwjJ10gpWUA+8UbNu/xZ7dbUIJc9J8fJSCrgsTgSqb3uDdN+hj6Jvh8wFqoLwmvryA
	 XpW88+j3D05tLF9L/hfHvesFPRGOkCZTK/KJ5cfbDRF1jC6gGu+RzOcaTStaKp6R13O0/
	 8ntlYc/2Lg+51O6eGyIOHdKENQbxBzFnpaFIyPOrW34xrFv2EUbiv7u3k4Xe7NWGX+xen
	 fGyi8B4XPPd2KFdbJuJ8k7+mv+1Ltdqr5x9VlRg96YwWG481WkqSjruRSiaP08J/FtAki
	 2AP+w6KtDJTCtS2iHJAYGksArwuuSINz173lgQhpVyUQ0Ard5fo4G1Ccrfg8Wa0lIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+Sne0Qs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF49606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF49606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+Sne0Qs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so7073155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898687; x=1797503487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
        b=K+Sne0Qsrbw3la6Ly3A5LYiES5qjiT9LQW8sMA3oZyfU8avW9DJoMfdc0vbzluKlik
         Cot5WPTamzaRqbs+Iui3LEtcXSE+ANi1Ih3Y0Cxz7LqXM4I0CO0G1GKOK/eQ4aQFtbDf
         rNz/2Qd3Gv+ih7GIxN+RHf86FokkGvv6K5J5kSJnt92whvID6hWdo/5kVv9djPWyGZZm
         /Ot3QCdqsKbg1M2TaL8ks6kVhuUO+tNRROzji32IWN6no4VhCABehzjSnLMlev7HA7jQ
         ECv2211etg4EWxvF4mFtmKbjWYoLYdU7dINZnT8nEfLA/w/x/cjgK+Mp/bUjXXeHC4aT
         DKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898687; x=1797503487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDjLFkt5l4hDMbNwxLaedU3WO4Y+WKfYwDZnwk45xYY=;
        b=Wct3aS3zUoGsVyVBhHmz9uaPWQ4EfpPK6VgLTFL/ijXtO0mkgbkeDwF0Ocv8zSgBta
         FTNstA7tCHzvMfdC9ZytRli6kIx6gNi6bJHyCqe+nHOZVEuZoENAaBbNyMYbffvlc9tZ
         TMJ0s6KmFx4uM+uAht8paid6mqPiCthHt0npIVFHRTwR/PG+CDXfoPuIP+fEslQ8cDd8
         sCpmL8XjrvvY2PWqcNq0f0Xc8WV16hUXMymxJSyhQzTX/xiOqHBWifFp5nsRsCL1NnfM
         u6Me2Zb5SmLXLNN14/OcZ9+r8dwLUZNohQNrROwHmXx7jd6wCI6BryCa18UgYVuEnw/5
         sTRQ==
X-Gm-Message-State: APuU4Z8o+rh4Q/tW/yQK25Jf18vzyMWiFUEsPl5ggTsvACAwPjOMp4Lz
	K46GJHio61yzJS+lAF7RN6Sc+nh0I1M7fSz57q13yU8Zokfa89BtzLtrfab1wlwa
X-Gm-Gg: AZFdTZdAmuODkgQ4CcbEc8Pd2IclI2mqB8jg1SF06mrH6Rz03hQlmuIr/EdJ+3YI8Jc
	tAdzvC71OG88e6TxAa+63tBUocug94AycncQxn/l9oo4kY79I8YwrGo0ZquUBsUyyI4+aFTWXA2
	9xYgNAIqPYvIhZYIIC+GDOLWtYXwZzdS/SHG0WVciSU/6e0Dc5rFwWcABRwjtNJnvvbfq0wbeTW
	QWWAcqHCOfjbF3arXjIJVVyxsPd18muJNvkDpI3dAQxWIx4BFyEVJcUmgbFHnnpDQXdNXk7TzhD
	8bvZSyuGA6FtLs+rprQNiM9gR3oQxgkzqHuZ6M65J/UMFAwtBOJy9ilkfrz4TtSiquLpF+bMkBY
	KAYho2prImjCXd04OrLFDhjSCSmhbfYoQuUcDGjgbSuECQdssfvdtKwCfCHJGnHs7HYVgE6u9sW
	XHxG+kA7nmxj5KIprepUPsD+/hgO21rHSv8MFChAMb9qPpVhduJZnZ3HubKifoQbD1+SrE6oifA
	XujnIk5cb+KfqdFunVMRsXuuBrxESME2YqsDs+8oG7JCr83X9kwW9Y1y1Ym2KUhWReOel/DUpVb
	0ymj3AIFaYa7qUvsO32yqc9MKZdCddZnN4e/Jxa7RoSFye8U7A9hoKCuMdr5fHsScEXaxGiUY+4
	G224O1J79fwwxz0prSdvO5yfGfV4wWuBAxV2bcTSpiTUQea9de4rFaEQB+y0d9BnrOAsTLwSEBT
	SLh1ZuSfWsJHpGWNL9XXvm1uh0miY197VVzctKH8iwfiTbdiyvSgrlApt5ZfQ=
X-Received: by 2002:a05:600c:37ca:b0:4bb:68cc:7b94 with SMTP id 5b1f17b1804b1-4bc19dbb217mr45779725e9.18.1796898687198;
        Thu, 10 Dec 2026 02:31:27 -0800 (PST)
Received: from Ziliani-arch.liftingitalia.local (mail.liftingitalia.com. [151.10.27.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167be0598sm6302811f8f.3.2026.12.10.02.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:26 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] media: i2c: ov5693: Use autosuspend when stopping the stream
Date: Thu, 10 Dec 2026 11:31:26 +0100
Message-ID: <20261210103126.807522-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
References: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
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

Hi Hans,

On Mon, 7 Dec 2026 at 21:05, Hans de Goede wrote:
> I'm not sure this last paragraph of the commit message has much
> added value, IMHO this can be dropped.

I'll drop it in v4. With 2/4 reworked as you suggested, the sentence
about format changes being written to a powered sensor doesn't apply
any more either, so I'll reword it to say that the mode is programmed
at every stream start.

Thanks for the review.

Regards,
Marco
