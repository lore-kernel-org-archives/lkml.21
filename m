Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606651;
	b=wz7TU0dF/qKE8kp/vLAzzygt+sGcrfVqi7j44OlRtF3/iLwBuSLMBbHKlSdftILNaD6Q
	 9LD+vZeLRGy2FXRx8lo+turq8d4hQt3eTCrL9cfLdK1lHJekFhiVWEHzNttRz8K+QTG1F
	 H+Ipf15UnpK6J3PjG4z8k6vDkzEvMioouGuYiwpd7xUxdwFApFNaFKMFjQDu0R1Mr8N9C
	 YWPUbHH502WqjapPyP2TzlWWCsFf0JMa4Yt+Ow00mI3T4ZiXWEQlRDBCnW4MwaZA7788i
	 Am11QfcxSnDhW6VoPdjmMOj/pQ6sq2zHTHfNPz8IDD00MRYv4B53JviGpk59rR5FR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
	b=E1B2JuJZ3c+UA27QfiHSSCSnQSI4+mcUAF+93Xwk0cYF0OJEY1499qsMTfG2mqMw1jlz
	 kV6x7V+u+w6GJL+sh2JuGJEwc/GKRn7Lo5kGXqajFarWEIjPwH+f5cCHTRR5xwIIznY6J
	 xbge1Oq71PR5AjAMJCEAH9Y2LYbPibIJ4pdZlqIASPzKyLBF+KjQ1c5tANmcZ9DDGOkQe
	 Y2hS958o7L1eVFRLDjz+z3bhWcSJeyJmYgn5RKf17z6yVGSgVKBK8LMV94Lth9DAzA1av
	 NAFF6o06mA8F3QQo5BmYWhTTy97JtXcmpQTYdZes+Es9yX3+Eal2tfbTFZbqE2iWS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4lmuurQ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93285606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93285606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4lmuurQ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so158141b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796606650; x=1797211450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
        b=R4lmuurQRX/tCSb111veLLKFY9WGlLvB3tKu+L14JHJ8RaUwFKYvpifEqhVsuattfe
         4Sverx9i2hLbZp7Tf0AruygdD5M8SIPOzmw+G4aWOq6B6LFAdznF2/9cYsnpxXB1LvpO
         0kLwkCBFc+kIGlme19BTbxnfDE28dAEVRQ6B0X6l0irDXbQxFhAacXZt6vRWFINeUi6f
         BE2mBygn1dnL9fph6TeZA8NLugMBzokzfXYXHRFCF5hPnDoJxaiMK7GAMp2H+DvG35AB
         IrYrpktRxkfxLevM/6bp2FUPtwoMAjuYxSUkUdiVD4wyWqFOytqimSsU3D34IGqv6w40
         tm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606650; x=1797211450;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
        b=x9JgsmhAq2M2EgJwXBwbUmUjpgrQ+ybGnHNHnxpgEjIf2wmD9Bt14OkJAyR2lIDmQO
         1KcVomZCfiTFOcRhaosWKhERw7Y0WyJjfvllbvAkiTyHwEjXqFQCiqB+qCKM+T3UgGFO
         EamV3fnZ204XgKit+sDRJOXXnvWAMmNPJY/oRI9UcDnGkPaUM4BcYDO8TBOhD1jTkIUE
         FZ8usZzhwzHQzgbQN08kFQuQB9p+gumrdvkHt9UpVtRTW3kehUQtQH1W+YS376iBwjGr
         zEcBpjc3fiUitzMkOGRhRJxhImS7Pw+dFNzWENHe4e5n9ipVUg8BftCECNnZn44xnlhk
         sN5w==
X-Forwarded-Encrypted: i=1; AL+hErFx5JGkBHs7AxgBszpx7TyXrR6+kKKFXB43VYOcNdZfi2EZYBbbDmq9eFJiB5Z97PmaGhrm7z5ZhiNN0Wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z8WQYnW9MNf4rkOVJjcz9DTkPWWkb/yB/KItaffm77J0BSC2G
	/qJxBxtVdlrSKQX24GcsIy4ZQuPZw65cCnjwDfZshkabHUp84ogp4VrM
X-Gm-Gg: AZFdTZdX5i1jyXqB2PEC+1u1kXslxvhcNgo6W3Qh+HtZxwPj3TXZahqAil11bbSoyL4
	CuvhYiyJK3VVtLOt0gxw721RRNXBJQnD8BdhfZlEvJA7SxzXibKw8d2F451TRFOj/EekgRvYkW5
	uNE3yyl+6RVfdlulS2FvRD0HY/aZsj9i629L1nvnp9zPG11Nbb0BscXbF+EpVk3IGBody92Y6Wz
	Ppv1tZmH53iCuAh3ORsYACaWEfbevwa1NjAnvsDWZh8TJeqRnyattmcMnP5SR+s8PcNnMxvjmPz
	xqeFssOYH6RWzZM9CM9e3pDki0u/OkuNF5mUNVpwUaM5uTi03qc6Fn4kMq+/oMyeCWKuGTly4Z6
	ltbJ3zhuuvnb7Rnst5wf0ZXUtHcTL53wIYLd5WATBBwQJaXXf3Xu8UqT8Tje+dieIXYrtRHXCBU
	1KI1JYJVILxiZcAn0cx6nGghIdbbO2Ls7j3T+RzDSB0oaVHoeuK3x6uXk0l/KUt4k6xyBPbhhFS
	Vv832ilM9gEJSbf6ylBrTYCivbOw4o4kLDIpc0/s4QqAfiIhvOXEeZCYqkYOGJ1ZRyYu2LMDAzh
	CCmR75Nz3j4oYY+MKRB8fW2Vplun8Fga7eo2UX5dNetQ0SsUfTIwBKCXaYm7P4Yj
X-Received: by 2002:a05:6a00:3020:b0:8e2:4ef:7196 with SMTP id d2e1a72fcca58-8e204ef73e2mr1236456b3a.13.1796606649976;
        Sun, 06 Dec 2026 17:24:09 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm4890597b3a.31.2026.12.06.17.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:24:09 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
In-Reply-To: <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev>
 <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev>
 <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
Date: Mon, 07 Dec 2026 10:24:04 +0900
Message-ID: <179660664425.4484.6406670266454183624@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Sat, Dec 05, 2026 at 08:24:58PM +0000, John Garry wrote:
> Hi Daejun,
>
> Were you planning on progressing this? I don't remember seeing anything 
> lately.

Sorry, I should have been clearer. I replied on Nov 16 that I would
keep v2 rather than send v3:

https://lore.kernel.org/r/20261116095448epcms2p7c3d40cf340a05ad81a6c33820c3f1e61@epcms2p7

> I am still thinking that limiting atomic opt max to always be aligned 
> with the AG size would be best. After all, we do recommend to format the 
> FS for the desired atomic write size.

Agreed on the formatting advice. As far as I can see, v2 changes
nothing on such a file system: when the AG size is a multiple of the
atomic write size, the disk address is aligned exactly when the fsbno
is. v2 only makes a difference when the AGs are not aligned. There, on
a device with an atomic write boundary, a HW atomic write in AG 1 or
later can fail with -EINVAL, and v2 sends it to COW instead.

If the HW path were also limited to opt max, aligned extents on such a
file system would go to COW as well, which took about twice as long in
my test on emulated NVMe (35-39 us with HW, 69-78 us with COW). So I'm
planning to keep v2 as it is.

Best regards,
Daejun
