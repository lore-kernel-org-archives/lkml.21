Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328209;
	b=1oVuUrp0Tgz3LASDIB5A7jScNG7MCRfpqrTj1CX2D4KkmLYtI9gU6SR4cQSkKFRmb+fX
	 e0oPkZzpMqs/62PqznI6LtIBOgdJx0OY23dzbbzGq1E6ONJIu36csSdrzh6aK+Ws104Fk
	 aahUe3NaXMKtBZ9u2RlvAM6EHX6B1a+V6xQ3GT+CuM0dbhmQiLusiK5JIk7elV3vZXbiA
	 Nwo/Vynk92yQ1hz6odvgkx7EhqQPsJFA9aOjXJB9xucr3SCIgDXwbi81DIpXKCuU0MedN
	 3rNjzItpSqfoYJL68BJ3NYqr7Y7YU6wptitq1Va6UlOuxEVZVQC7rYEsA7trpuRAg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
	b=C82VsWw8wb0wN5jJbPwMZol9ynFo8WrZ4GvcKzo6l8IDK+tlg2m6nxEhnMow1+Y8n54c
	 b0xAO+jOJCd3RxP1P61drVrrp5PqaAxiA+H+zLmp9dFzN7Mk00ahGMR7f/NiviXmTBDsz
	 gW1fVW7YU2Bqozkr971dCAns9O0H8EVQRMzXHiqDmcvcw9I1bGETbp2+W4B4fM8u76r2v
	 ded+imls5p6RiTaPkbVQNOeLYywBLaXT6UC9mvgNfe2r5xrqYr6dixYkmAT5R9TpVXs5q
	 /WrmldKtoA3pcCTZooIPCGDp0jztNbVXE3cJZH9sKYfDtEiA/TI67y8N0crvDye2BJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rH6q29/n";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2570C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2570C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rH6q29/n
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso682045e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328207; x=1797933007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
        b=rH6q29/nTSLcQlsH+SNLzxm0/VlLR+QGo4qqH9LX7grw1YE2g2FdSeiplwgGQRKC7m
         dQXBN12VkkKpbno4AYW0c9hH7sp1EVKLh0lQVQ8jk4NK+f+c29nH9lxWFlmm11TitU0h
         d0gN1QQ/2P/gU0AZ4JJ6dwSC5l3tWrA0Mf0ZnHA/FMW6pWFhkl7/bPIMQpOPHt8zVhPM
         WAdyYxjKvuWxvsbiSRwzHLE/MhljO1Tij/cDWUVkRAdmq6NDJAzj22KwN1GVmpNQyYeh
         xnLkU4t7zh5GJjQ6PO/Nx9QxNCivHdtunFH6wk9616YTac/LxtcBqGemYUfwntRVqsFh
         uedg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328207; x=1797933007;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
        b=vQ1lMoG6taDZ/8xP5X+V3NBVENFJBLadvrJDDoigtF299nJ2Hqds+ZUu5QSKN3VA1O
         403uJSqIEwt6dwYobpmhc/UKlQsqri2mnh/MclSDOB8QvuGQKvIiGUYyffbXu1C9aJtB
         UvPFJTHB6CmOce3h/+cJENUAzkCap505vlH3IA7XN1vRIE40n1VddAEB9I6A9Aaatf4A
         EsMsiBc+IGQwuf2xFHLsxoPMdsnY/Tery9tXIYkfufmEHwq2u6g7v5m/oIYAYficopqY
         5uZj2FVPd7moIfa8dYWpeZQJt2+nueMY8l4YsAI5Jb4OZM00Jkgkce+t866WF3Hisq/u
         cJyA==
X-Forwarded-Encrypted: i=1; AL+hErFVz/eg/O/CqAFMG3rl15DzFq4GpFaxfL0O8tEkWdWvOvlsJPhC6ov7ESOYR4Z82LgfXfNEvBdmfhkKL4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qeEpWGn1Mjmm0RJBo2yRjDLaG7w5GnptyBwMYZl6m8OaLzAdw
	br/mKQGLv0DUVcjDwxZ8Qkwp54UI/xbvJCnWfaOfTpFCue+NSaq2GDck
X-Gm-Gg: AZFdTZfaMs8vVpnVrEbhLAbw2iBmuimii7uDvBEXUO7ywjNq/8Kg6WhR+ru4MOAK7UV
	d+8nlT2OMqj94zSUOi8FK5ZRV8TrNkmUKQVTXas2D+IJOvE7Lnjn1Q/HKrz7xTOdluoWQfDRJ0c
	wHvkk88q3gWJazjxKdpIzz24zgqH7jYeYesjV4OBEX98xX7qfE6KmBnuxiu4xA/uBpMYaThFxNz
	Ke8DXIIhUOfRrk99vnzMqe8wRgvfv1isPBX7jwPHzDi5ZCSjtpfSkpQQZJ9U27rILOGXVpt/fgO
	1JCDdFXAROrKGyHXu6nqCcMKa51jwrqBeGBL+DT7WHs11gF2OPTevv2hzHms8I2Sgemn+7GhuCE
	3GDQKx3iHsweIqXxPz3i5tSV4NbTigzdnNIKkd9KbQ6WUxQLmoGzgj1LeoOsLrohEfVKWBQjnRY
	Ug9i9OECAqRE6qeB8KhwLv4heXzI6KIKxuSvp5xvRrtUkM3G5V3xp8KleJWReZx1TcI/xlzExDk
	yMHGIESKnCOB3kgysSkmSs5x7iz5a90/OC+fGMeo/WhajFCv5Ft5o+woLom+tS67CMw41QVFiFw
	NNWofXbe3y1kg1x4oILvd18bXCtJkPgMzmJLp1dMBb/PoIeEN+WzbdoRqguhM9oLjrk2ApNWEWc
	oLHwYrToSbw9EpGWQa3iC4JsQeomg9N4ywq95QYmZmnmqq8YFpEbPxSopIReswEKyS6se
X-Received: by 2002:a05:600c:524e:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bd8c192008mr24052655e9.2.1797328207398;
        Tue, 15 Dec 2026 01:50:07 -0800 (PST)
Received: from [172.16.40.116] (host-212-114-211-252.customer.m-online.net. [212.114.211.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm44301545e9.14.2026.12.15.01.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:50:06 -0800 (PST)
Message-ID: <c57e08aa-5b14-4ea4-8de3-076bad6f0310@gmail.com>
Date: Tue, 15 Dec 2026 10:50:05 +0100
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
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
To: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com,
 qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev,
 bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com,
 liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com,
 lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-4-xiexinet@gmail.com>
 <179693874679.3148.16785131524602559735@kernel.org>
 <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
 <willemb.34976ac9d67fe@google.com>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <willemb.34976ac9d67fe@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 03:21, Willem de Bruijn wrote:
> These are deterministic test synchronization bugs.
> 
> Please make both deterministic in v12 and add
Thanks, I will fix both and add CONFIG_NET_SCHED=y in v12.

-- 
Xin
