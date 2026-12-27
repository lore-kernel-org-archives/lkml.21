Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377650;
	b=iIIOmIywZkbAQW6sWtmPW2dS8Q9mxbNsAtGnUwxvG69CqsT9NDP01OSBy0ylH6mausXK
	 GzCajj0zjlMaM/yDJrcoyYAm7wg0CGA40lyIIzwo2GBkQ89Ca7840+u9wG4vWZfhGpgZx
	 mQoRToE++hhAFIKtxAWHeD7NzSNMC7XHbgzq2bLtj+tBY//w2KYEtmsIQPM/GB4ovLi8q
	 mA9R2ubyMqn6QqXBs2Xq+h7z6SgmvR8PbO6epslKmz29z7+x1S9h1zK4NV/7uwOLJgN8f
	 yfIY/9aB/3qY6yKNSK7VKBGhQ0Fx+I1pr3irrPx5KAjUHc3QryiQ7JiGvmD1kPhTAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
	b=DZMt7fI8LH/44LF3E40qBmKb5T8CudwHenBZDsLIkWeajooy7lh3H7fviuxNI87neKN0
	 NLlIRINgHR7JUwmewEhwmc85+S3alKe621lP7kZvFViF/SX9q6eDqzEjhyAMguwJSTVRJ
	 is+JC3p3eFNI4SQSQWeRJxwCfmVgQ37/aTCN0imsWAo2Bz27UZqp1g+sHzrLD7CrbZBRH
	 ZHQjD9m1WrNOyKGeRj4mLByiewjA9F5QxqMv22QcDE1cuNQcpjW76J6KXo2b85cd+rBtZ
	 KgPA9KNB/0E9xj2H7yZjIDxozWIi1WFj1rEUvVuP0rdh/tnKJIH/VpR8MvQXpmBVaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwHZRBzF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80C4606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwHZRBzF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1070736eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377649; x=1798982449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
        b=UwHZRBzF1CQ3RL9+/XpgkAL+Jg2OOFviJjHCZDJIapInRWllZJiGpH6Q7iQ0ERlCBa
         PzeZctjb+DV1ySd8bTFqkJMU6DBZJiJqeoJrgKzs0k5zlw+tE9TBFJhBw5YflhL2WEgK
         wug4KzNnX5W3ZyU7x5gYcwY096Z6efftyPA21hTZvquBpbLpQiNfYdFrIw95vBgd3Q8W
         xmC9Z4u9q7QfCHddMJCrkkXpBuG2Y4UYxZyXjIj+mDIEXShwYSH+lJcDVyktSalSWheR
         lQXeKtC5/Cpl9PoXHzsI2kkni23f2BG1hypU6qU5leMRofwsHaJbgo/8sGZaSYipdeWC
         uNzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377649; x=1798982449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+B/AY6jL/zRnB5QGeNykuzUheolzAp+b83L9sGdMQss=;
        b=HlEi2GiIiFaBoL0J7eTjVZBDy3uxTtXzIVJBK8t5TgdCU+GIm0k9EEhGK6OeYYaOrn
         RoNPAnokVm7tmJlw4JYLlxG6bOlKtFn93876WMS1HDzkr2O4P+j4OkN7vzXzfz5jEV9D
         8bgwwWJpyKNu2EMk5jkU5Hkxrkuq2S/P2bfw7iT5YJjt2ZsLeVHrSyjiAZ83cEPUIOv3
         SuHMFItw4PT2T1LlpYBcY6wWy8OS++AglcouhlmFZ5vFoeL3s1cuz6swAPaA9HRUSJGM
         pmmy2RVlrYHj6tIHWTerLT5iAMufLpNNoVmtqDSwSSFRQjFOQy9wY0SuzeD51Nogt+3z
         ZTeg==
X-Forwarded-Encrypted: i=1; AL+hErHgOwtEOp+P7iNC1Z3Kg8No7bjQdwL+RUv0OnGNTInWBx/HxhRNVeEtbXMjtbV3juLwiVbTIAxbe8O95Y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyfPxBjyQWkZL3ZY7cAsI5dnj0zlMOcJFRnOXpf+Tu32hRLysI
	FeR8hKLmJzD5wtDmbJ3ac9OUsbVtlFlEDeT1xmE8Xai7TC/csKIV6JfnkSXPd+RrF0Y=
X-Gm-Gg: AZFdTZftcmC+yQTa/Lk7NJ3QpfSMy90RNUu54aLZ8USGZjRnUPYWwwOxt9a4VxZZEu5
	ZzIym81Q4dUIKHbZGBiJQ/S08ZPFH9WkXEaDE29cBZoumnExj3LuQyBhgrNc0HqLOejCTkRG3rQ
	Em28keZGzqLLl6owhBLoi5TDOTv4KP8DQv2xbLiJG/HuJWUGeMrLJlyxDbFmuWS/braUX9JMJ3F
	OqLjEdxeoNyCLRowFcHfoskkyg5ab0PSg3WF752iU6s6nFxO3KgsnYKfyI5Zo2yr3wndR9wTz8t
	yIKhlL88t7Ebx2i9hLg9xqx3UmG1JWvw38Iat7gc00hLaD6pdVd8GmbnLYlbvNLo3gxz6n8T9ph
	dLGK1Ep20GZHtLdMLeRIBvR6HGCzyTfynImRZ/1VHxfbErBJbHWQGRXMrXgFPrtIxUdjUPRL6us
	RROOekFdel+1t5jrx2l1jVhBDZKdCCG19Kbm19kXLmBgvkFy5uzdQr8+XZT4/+NqScYBjMp3/lI
	rsjEWOHy3IQ4upUU5fR/zt64hZvDQOUd0zaTBHcJn1k8iuLqUm8O9S0TEHXV2KLp4UbEwerFGM6
	XNdVih4v8Okk+6G7Blb4EM3dGyCoeb30cSYptoKhhsiACoJPlxpp8me+RFBQOTHCoD226YitRGk
	T2gTG4GwJV5PqppSZvxKqYb1oSd9WFJObwg==
X-Received: by 2002:a05:701a:8155:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1c8aec7b1a9mr18751179c88.1.1798377648914;
        Sun, 27 Dec 2026 05:20:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm72556362c88.15.2026.12.27.05.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:20:48 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: fix endless readdir loop on a directory without a $BITMAP
Date: Sun, 27 Dec 2026 18:50:44 +0530
Message-ID: <20261227132044.1635076-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106061004.2338569-1-wahidzk0091@gmail.com>
References: <20261106061004.2338569-1-wahidzk0091@gmail.com>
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

Hi Konstantin,

Gentle ping on this one. It still applies to your master (3399c233482),
mainline and linux-next, and I see no other change that fixes the loop.

I am happy to resend if that is easier for you.

Thanks,
Wahid
