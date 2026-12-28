Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469583;
	b=ntLgZGQGEhgNmNF+pJT64ejamh7Op9C6v4WtIx08pyubFD8tNyCKuYQNruD9rZxSeRQ9
	 pDsYBS3azNcCL45d7kQuqjxwQBieho49iXG+pvo04sDaksAG6kiN37xa7BsTwqa3FRmH9
	 WqjHM9YT++2gfDcGHHKruwCnDX+eSRfqhcaxJAuLIvPINypTka/6N5ryxrbgiArYirn6j
	 4t0K/dAb1VEm8Nt0C4xxNKJLb/bO1+rAelfglK1VI2NkYAisQYBgcEhuh8jnqKyPP6FxZ
	 58SNLz9yYhNyEaZQCNXiJo5hvXeZ8saCf09hofvqlRNsO3LK0uxjLruJp/9Owx19dlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
	b=oU5BVICARt2Tj8LdRsxwEwqNNoepW6689NFgdkGEehzWyqiIDYW7x0oaZ3r3gX7rgiSW
	 ZuiUc4SDwRKZqumpGivGcg7Q2JLyLUW4wN7OMK4mk67QTbzFM6KxOtPXqJyH9HtJiqy9L
	 I+E943tiFO4wpA3Rmuw5f3ri2iXlTH+1r6rBb87h1BcDTlurkVbxEjUtUXBno1Yw/yeFv
	 ETgsfvzQOusmvOwsqN9yRHfxdgs04gwfbnyIGJ82+A4i+eI4dL8JzgV7ZeJzqsr6SFT2G
	 YXYDDT0HZY+h81b989AJ+Oix9O4ls2W7RNKYtpm/0uhjTlAnstOymldpyy82ByYOeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D928606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D928606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6ksY9M
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7255d0d41ccso2756037eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469582; x=1799074382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=vY6ksY9ME9wNCyQNjcp6URgp10s76TSPL99kivw6TPrhxfuK0YEA4SxREFRpy3Ws7a
         aAeZjIshdMO7bkVaJ4X/WeBaL1/8GALSccKn36Txi7+T2Bu6QtssvhUPVi+v/wYujwXh
         kk5s7Wk6r1K9dT3MoGldgk//6Xp6eHS1qH84/rZ4MowUfkSOWcsIN4Le26qGrqvsJpwi
         WExdYfXrnJlkaGJ6vhNmQS20tZX+C1ToE+O+vO/UOKop3wUmNnWMcIAShDx8G6EJFk36
         T8kidEC97TiZokoOLObvKuGhfcfoDQYNAUSjx3C9FP9UtsTcWClLxiLmftCP26jwFpcW
         sETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469582; x=1799074382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2qr7wtUHZAz73OzRmw9abuVZhRXkTm4KSYGh4wAxGk=;
        b=RmlvimdEnZtQsIcpVHK96yZ7Kcju9zEDBvl6xAyBH4d4rieKLyUINAtSHuoBze8pni
         q5iY7D5YHjSYQlDbxX8lT48DkgOnwk8w9nYm5Mhsr29o1C4XaYb+nV7lENV7MKv9IR/V
         gpQwgbiU4SXveknQeEWDkWSD50HdMz1g9BaXjGk4jjs82Z8pgp5DgGx3xE9e2dg4E2kJ
         leV7FBmhoZiR9zHE7sVO0Er4oyFUFaCNFSAH5jTmymJsXYKqJbW0oH7f/ZhxWTz1gTEA
         FD2eGyq1KtWZ9U/rf6txYTGr2GyDcDIABNtV3U+ogwh/ru0UhAFg9QfgM/mdMOISLi7r
         eLuQ==
X-Forwarded-Encrypted: i=1; AL+hErEoUsCjqLwFuLhaYpqpcKW+FBIO8Ht3RQ6R+vDxVfyS3XGuFue1p1Hc6/XQSICTsSxln+iyKOGuMK4bcEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQllGfbc5B86ZVA1KXfycgRkVXFGdZJHszq66WCCN1XI5kvTF3
	7yQgLSffyUwPNnVssqpFA9HlLQL0b1qRdA22wYmnaSmxwMpcb0wmTdZR
X-Gm-Gg: AZFdTZfybKhOm0ftUn64TU0fw7/LJeItNJ85nUhlxEmmlktCzGO1LlGQm/Bxih3RABb
	4HlZdfl3JbxssDLNLfGrMURRSXxPwaQcg6OsyJ0trSeDPEZX0Bx+xMQJcD5dDBMRenZyKYOARvW
	b48bimUxwzki/FQCOq+HPZX2kKPeOoMbgF9HQhi5PEZELHwjbelRo5+ew62EJQ1CgWJkEp3ll3d
	6fpN2sk1XuNCJgn8C+XpslFhy1kPuiO7opDzeBlC6HqUQberBuRZsP3Sl6DD/m+xqb/TWM1ltxv
	MJwVYhDYyuV/c+SDWAR8/xcamR1Ud6oYUDxRMaWgxAbhPgWR2I3LAwM50YiLj6z0oKD9u5te5Sc
	IRtKEUUqGHLJd5FsMj9bKtDwL5Zd28NxpmNeCMGz460KAju1vgd/m40DqOw0TANkycJvzIIl3ea
	1mN2I5LZgdlgQ9bTn3WOlHi9pIQL0P4Jg7kRnuN9oiVF+ZV5HMA+9qxOurPY0c9meKxqf44Fi7g
	J8k77Vr8iw0w4Z7L7VWgww2UAkAkUMQgbVmOsQgbkjDXPVPGoezYvxxBjsHnUYF0JX8eCbBRMYN
	WjnIh0dn7ZuyCQCmk2xPQxaB9dthbRmPNKoa5fvvaHZZRdoXzed2UBC0ZSktaRETAv/jOv+ZYZt
	/f6VFE6dVh4ALTQL3A+n02ql8t1IbXrQmYWVsOLW6VYGDHGfclixeF4KoH8ISMZ/gham98iw8XE
	A+MSc7J5mO52c9kQoBEqVcX3rPt1e48g+CGrBcFK/JS3CE3UwaD58b
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr16380544eaf.81.1798469581944;
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm17828645fac.11.2026.12.28.06.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:53:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
Date: Mon, 28 Dec 2026 09:52:29 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Stephan Gerhold <stephan@gerhold.net>, linux-remoteproc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

Thanks for building on my patch, and for the clear explanations.

I have a fix for the send side of the same driver that I have not posted
yet. On a Samsung Galaxy S5 (MSM8974Pro), the RPM sometimes stops
answering during boot, because __qcom_smd_send() moves head after the
header, before the data is written. My change writes the whole packet,
then a wmb(), then updates head once.

It touches the lines next to the fTAIL one that patch 2 removes, so it
will conflict, but it does not fix the same problem. I plan to post it in
February and will rebase it on your series.

I can also try your series on the S5. I can't test GPS there, but patch 2
changes the handshake for the RPM channel too, so I would run repeated
reboots with it. I will reply with the results.

Best regards,
Olivier
