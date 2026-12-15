Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336474;
	b=YMmpm0N6OPGQy4p4IH3MXVVKbktqv925A2IE0XUw2qsi7ja+OlnytcBOYJJrgP4OA918
	 wyKGUH94c267Mb0GasNN8Vb9EPwCNZQc/tbaC4YuVNxXEPIRYRNw3kcrAUB5B1/TXntsu
	 4iLy5WiF8ShP5Hp+1Kz1nB3w/nwz95QqO2V+pdhaJRXxZMj6ULLEAycOYdF4vkFrJEfaZ
	 Wc7raHffIndI82DTLmZUYx+6HY9EsL1yN6S1eufAAr/ZCgTWHS5Om7knujnMuU/1w565X
	 4y/AEMNPnTDPr/rAKgdC4d7TmiOKjbjxC4oYkZzgph23XCocBWw52eYTkf9eu1A06Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
	b=kjVcv1Y4PbypUB9v/18+jUYvZIgwYgMgvNw9rfqlTNcwbU8tdgJ/9HH5ZzmzjOR+EWZl
	 b2pEXcvDzLtaDtjUhUm8MqDLjY7hl1UOj8YOBeHvP8Y06XnxkiyBVLNGeQIl0EOrYd9MX
	 NqNnxTCC61Yb+5kZTr4Cbl8UzKPdIWeHBxuJch3nb24NYl00e9y+Y21TDxkn8eITn9qzf
	 l0vFvid93sMoSgyaDMZ1+1ohKQKAmFnkk4PbXjM2ERz6oNVA9LyqIH8FT/LMNTIvCQAcB
	 dabV9LuIIk1KMRo5DxE6+Xt5j92qfutoaiIZ+IkCEsKVEOQOXcr9vZPMdo7vinP3CgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJdxbzu7;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76354606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76354606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJdxbzu7
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so723079c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336473; x=1797941273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
        b=xJdxbzu7flu6NuMM54oP2+LcNKAWBtOVo5BojuvABw5P+QW2YI/UDEb5HladCqp9ex
         bGiuHAHGreE0kJFUD4TKNoZZ7H17iT/lbwHU3aH3EBP+1RbnN2BBAZ6WfMxcJTIT9hHT
         U34bSytJNjOgrYXyynDmjfOYctoHyM5DnhRo/yQQ3yoWlAov1XVo++p+a9DQ5SkxVmNC
         ITWDf+xLYe+Akr1Mr+O1sgQr8cRpkmq1YvYoyUCmhxly4KCtI81cCcUGiJr+6nI7amS5
         uYuwsEPRPZpa8GoKtwtk8/SyTrbBPNYKsDejw/uRpnnSSTDzjEUo9CEwDAAwIQqLIOVe
         8eKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336473; x=1797941273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ms62zdx8IyKDpXH5dbG2uFNqWdylhOCMbpWdBuJQ53Q=;
        b=sFaDkraLtavE2OzDu0LjSBAZ0rFAgPRVollMBVIRP6fqqauEX5nXt3G475EklOQivQ
         8eFJboXQr7DX1eox3pTyJPok4wK4LscM3e/zTnq3ksLLmSyXZ8ryvBEbszsPVrjno2Zb
         x4pXk795hjez6/q2rZnSWs+Iz9WDXFtT9+lyf8ubLZFVVtiJVRF9yju6pKerKSKkDh3I
         zA3J+l6vhjnW0j+phurnKBzqiYV6k9BcT7vgJf1LsQNhatby325UlkHdpgCUjbgHHz2E
         2aIpZaQ7UFKtEZeTO4H8tblGOy4Vg6Z9Wi866YJYWseznxbF/WDrEhbZOQMrtm6YS9Eu
         LHTQ==
X-Forwarded-Encrypted: i=1; AL+hErEq4L22+aBXwbzfpa3qu3c20uR/IECpJd9wj/Msw49FwcjlWjiZEh/JhOi6gwUbZfRLXqdomZpFneSmYjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHtlJ7zWrRVHHvhzt0mNMVAObfZVhJ3XHLonlVp1W6WmK1MOYt
	FH5OVH1yrE0Y/guZkqILbNpZHhdUjxeMlA63eIcujdN1qS15vZsLINXe
X-Gm-Gg: AZFdTZfL1OkQ7LfFb5bOzZxSgAD/LXaVaXAuFt2slI4P1r4UMERNkR/uODluJU2bhB3
	5O78F9K5MxZwOVj4iP+teG53buy2jsipbgMFXx+LEFNe1OMsvApNJ7ruWOrqwUyTgHzK4nsDOlk
	5C3f4q7virovXcpPB2KP/Fn33B6qLeMi7lY8bcYGVzRN3jSKS2IUhYPiIfYnOjhnXD0Js/0UKw4
	9mzzldX0rwk6QLqexGNT75lz2ttbc9qLHYi9D6QYueyPp1ddUl5tlK80h5mFt2GuCFzuyuxw7PT
	0NMF70UjKMs9uirwo3AXdegyJ0rMrYlCw2XXh42uyzkmo1GoeB5FULodLf4jMEuVsAcd08+tKC4
	PG8dlkrlO5gPAFSHMmafcWrqzNgdOZgyLtlx1ygwmTcSCIooXXER+oSGyVn4/WDWPCP7xwzJvip
	4l8A1ieu+AUc5JCaj+zDkEWXtez6CjutczYx71qsvzEj8YbWt9w0rnOoyNQPWqX3GtTorbRi/5h
	JbI8BCmDJBF9/pn5P4Yum6da+cQtZXYfkTndyWT2fzV96eHEzZKL54CEYP87FDyr1CmZKJhNQ7+
	RD1tPsuk48i+ZEXxQlXUr5mcGbsFuBn+XuW4pn2vuYO3AyGyKID8Rf7QH5lv8i2KOA==
X-Received: by 2002:a05:701a:6982:10b0:1b7:750e:6036 with SMTP id a92af1059eb24-1b7750e6214mr4405428c88.12.1797336473360;
        Tue, 15 Dec 2026 04:07:53 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm3680062c88.5.2026.12.15.04.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:07:52 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hfs: keep a corrupted volume read-only on remount
Date: Tue, 15 Dec 2026 21:05:52 +0900
Message-ID: <20261215120552.80489-1-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
References: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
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

Hi Slava,

Thank you for reviewing and testing both patches.

> While testing, I found another issue in hfs_reconfigure(). It isn't
> caused by your patch (the base kernel behaves the same way), but you're
> already working in this code. Could you look at it, as a separate patch
> as a follow-up?

Yes, I will take it. I will first reproduce it with your steps, then
send a separate patch based on for-next that handles both directions
the way hfsplus_reconfigure() does with
hfsplus_commit_clean_volume_header().

Regards,
Song jeonghak
