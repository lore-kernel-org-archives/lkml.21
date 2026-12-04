Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383723;
	b=GxFO8LyW3KGzCxTZge1CxuXKWxnRHbW09spSi3TBW5WqidB1L2AIUESl+gZnkjPt8nKd
	 28o8fNn+W+MiAxQfNSgSocEdyycI0nuXF5OPLHPtipM6khn1t+K+xnqD8Mp1BFddAht6s
	 jteVZfAxAugjQBpmylsJNYs9n6911SH1dZGUSf8p7B63yI3jcqdvA0aLc/MzvrsEhn10C
	 zwAnXWsn2VlZ0QXhpEg4Z6P/bcDs3wRMtq5232nblbUWlbRoCcNz/SbNDIQ4DLZcD8Iv6
	 cYjEMvsvX4fq2rqrpCS08QOI3si6XS4K0U/YI/A6X2pI+uFA4LO0Lc+QYbwPIJcCtmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
	b=3e+9Mxg7lqA2O+yY7SViGEeysr5UhAB3U6I7fzhdHcYlkvYWBy5/l4FbbTCnwHa0djlH
	 ciMAkQ28WtnUoYglhpbV+GjxFD9eq3Rk91nLHz/gFvavnOT6XkX+LAps/tYr436uUNSyt
	 wGtjz1mUUXb7Ut0ctILbfZT2f99gvQst0ap2j8lBJoXhHpsA4+2wsCz/bg3bBbG9FsZNT
	 0LT+cOyCyEAOUvFaDZa/dINoZwT1ash8pit5q9ewTkRQovzQvPlTkDt9MGE6a4Es8sd9E
	 FBSTMSxQRe6xBCNtsikJ2i3Cj8+XfruoTMAXUinPjziyJn+yhWZd0vBU4ECdiWBfNYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ICg/BC56";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FB0606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICg/BC56
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-71ad760fdddso169220eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383722; cv=none;
        d=google.com; s=arc-20260327;
        b=I7M7VGJ20FYUo4o+napf3FgpwkYNoNTL6FT5VoaOEUReFJyB7BBbIE4IxIUpu0E/ix
         cubPriM+meiW3NzxkJjCGYXMIb65w3kYWOkGZDytBNSBO8shTKkUqRvnbp1TD2nF01cE
         cEIZWaHwViHC/nSPhO8KEFfd2r2AAh+xkHCGw+s/0t4hpK02Gy/wT1qyb1/nV4PiUQte
         KNr1g1LuVxpYbBtFC4he+ArF1kThWqNBlNgPyIFDTunOjtmkASm875DwaAh36mRoVjB/
         nDtEOXgjMJoXJ9/nXPmMonTBVSN4UpC8mcuZIDTwYYRHC3hU2IwVDM55gsYPVW8kERJz
         mvkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        fh=/UmJeic4207IyYbFLWLyag5gg/MrXJz2H+MwvLRb0xY=;
        b=bfmdj6CuLebQcy5Grq6y4bzjYk5dtP0uj9i7V2xJPJzB2R07EFaHQUsQ7JBRDZpgLi
         kEt4fm/4v9/wSpgoDSfWZPAAQsJtY3mnotwniRzgSEDdjACaxELFHuY8Tey691Tgapiz
         n44V0W2Zk+xRMWExYLRcwUOlPUAYgTzOXoG3HFptQ4r4mFja9yv8SkM4XZNCCNXz5sps
         5vcxlaEdul8YL6GYCrf3YewM/9uNRY+1n7D2yRabZs/mJZisBUcqCvSyrp4BS8PsCQis
         qjZiGRKzEgdBZsWFtKUpa/bNRWepTd8JhyyuVqcGNVjtCspES9oZfUtD/svnmgzmiMKe
         /+mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383722; x=1796988522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=ICg/BC56q2mJ2dNaY9kfts99YqWAQJHQDU5x5OiXQpI4WtuoD4QlZ08VyL1th0LCs6
         SqLe1OdR34wPCcsDh3FBKsw6MFskRvakd3k2QUdMI4QE4+87PQKkifsDToJZj9RyLF0f
         0VMdCeM/j6O4WIz2RO9697UkjGGQEIUTE/ljmYb3wZ4hb94UqV8xl03ufLdf8htkUdHD
         cPnqA8PLrabzF2eILwJoi1YoPEbAAkE8kid7/2Lydw1GOs7z5oeHKzNcfcuWkJyT1/ty
         +iacTt4DSoSfmfazK08RY5BGD8kjYxS/p5fy7B5DoX0pUPXNum5cCi6McuNPNaTKzgRE
         zrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383722; x=1796988522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=VgYDEQfie8jhQ8xxKtEBP4LWuXgkrX4MbyCyKGjk/bN9F0Utr5RXOXUD31q3xeORYJ
         njEO8B4lxUGH1WacTHW4ckvrXbnldl8N+WC9bAWlp8Yi+GFZnkLBT5fxe+1Efuws/b23
         oVV+Ey/T7tPDzxkzHu+5Kcm5BVfHD0D9rXwEXmtIw+GFrm6zYsubwyqAmylQxeoJpJHD
         YmCQwkGAA4DpM4ls+OdnozJX9TLCcT81TVj3zeFzxn5P1wNjshmFBeZv12JcZ9KGVy1J
         2wSTIOpsb+0Y/MmeXh5Efo1N9uxyV6MjN4c1k9Dj9odEk8OpabT8ytgqS9qzJcAJMmjn
         OdCQ==
X-Forwarded-Encrypted: i=1; AL+hErHqk+Ez/TtT7zVuLBV07oaYeQ7QQM89zTi5j7HsWFB3+OOZMI4OnssVAb1+T9axGN8VAbHQCJAwqM6QflI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PTqjDFbE/0zlpOyPrvfvdC/qBKd7wSOH6x8kDnNdMzmh32b5i
	gOTi2W61KMQyT1CCLbsTILpCY9cRBeg9X6WAsw63R0E/N4Xgwdi70KqLKivPamET2sFa7C6PbvG
	mi29ZNAmq3rFAYf1h5DSB0s42zY7nYHU=
X-Gm-Gg: AZFdTZdkInmFcudtl8Qe0sRf72gtlPRjsqJ3Riy0RpMHN0B4na2CPb8Y8teUGicw+FJ
	sevwAsTVdaQKRSbYWRp/9B4rWb23LUnYFsfCUnSqilJc/cSj5NDoVPMYZpyECWvshC5IUR9AnmV
	1r1KYy58foCf4F1F7FD6LH1ryYafAzPMz6p+35Z9mDQmh5cBRqhk2kzS6haELTnnF43qrBzTkpH
	apAlePpWj1w1a9oTUdf0eB2Q7M9W2i/2BTzwZyOtJoz6iM4NgVneAACO+B5LnQ+3CWK3PDdMZbX
	lrLXSxngI8nS3YjZnCNNFvOFOZPhgZWv45B1fRc+CfCGMG2YUrIagBXndKH9eOPvg2DQOvtAGW+
	m4RIiR+daXBPGGOV9s5tLq8Eb9D6QvNGQkEn3EI16hWv/IzVBg66sQ7Fzh+Scap4Zz1jEh9Widw
	StQktJJD/Bk2Pm0sPBGFW2Ogbxei9kgtJqA9jVEVPOLG18htesQ3to
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id
 006d021491bc7-71bf203da86mr1309812eaf.24.1796383722131; Fri, 04 Dec 2026
 03:28:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:28:31 -0800
X-Gm-Features: Aa3M54qByUkK8aVzy65aOgiTj4w54IU5tZ2Q0fSKf4emd4w-yMY7gjZIF8OJqV0
Message-ID: <CAGEkeHfzmbaS8MHt3gc-f2VLnxStYLZwvan_q5onWJCgYVGHVA@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:37 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
cleanly to dmaengine next. Could this be picked up?

Thanks,
Hungyu
