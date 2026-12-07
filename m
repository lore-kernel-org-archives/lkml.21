Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646719;
	b=JefNeuMrHtlJH9a9ru3BG/S9fc5SNpvVeTi3sVLKMZcMLSH+n7yM+1e+Qku0tdETOF0j
	 hC+Wc/DDGzK8qHGDiXuFqUUI3Mlei0MsvxmfCRuUFPWxKD1AMTnp0a1n4hkvRKgNXGDvg
	 lkWnf4zCTMookohwcpy+12OwWl6Brh0r8BMfqNMWvbUXTL5smYdwGXt2JsuXJ3Qce93k6
	 ejGy/Xoki0YgZSKL81Twq++CM8wcjf6nU+7PwSNDQsRWgNsByrOOl/66x/XsKdSxDyfLa
	 4QcLjsqLqDBaDU/f4zNj+z3qbEENhwL8KVh7nJc9OGpBgO29PzoF1WqUwhMI1np1k5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
	b=5RrzU6KX/xbRsL6m0kNw8CcaV8vN2/sh5gjvC8CVaqfuYAM7qLJyJGoKLIRuqMpNASmb
	 iQ7w2VKL/3KDHdVMiN2V7AxQYPLV06+6CTfFbLKud2D4VNul5aW9HyBEcc7b4GuxzQRRa
	 JNarrCBA0yz/iC2I2IQ13RYTqYzIHa7KnVXf074bEEqAKYtib4zPR2DG26Zxh2Wd6HsxM
	 cURUJ8kAk68+0X6jpbq5FitxCzVFYx54kiZoery4cpWgEzkbU9lPCBa5NR7Utq6XjsiZB
	 8aSyH31WMyq61g8EIfqaxxs2HRzJ0/fpg+u3fryOHPrcOPkVlYrK7FqmTqZUtqREMng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZaoPLZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9EE606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZaoPLZZ
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03333f826so1805871fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646718; cv=none;
        d=google.com; s=arc-20260327;
        b=MHfhD94mfwFxVQGRkalIbQYmSvQToBWhhorPKIdZkeuV/9vKkCcghEZs5laC2M6VCl
         Agh34TOV345xruiYfK9yi8nKcuuA1DIwpt3tz3XqDWj8tpCBXT3lmVeH28UdXXU5g0OZ
         GA0HDpFjS4YP1ICr3nvX/nZPk3cXaXBX8ZVtix2GwClgur87jgvHccqihs2Zhcf9q9eJ
         w/n7ru84RGWdp5YtisHFteeK3Sa57Eoepkcc2Byba0dRXBsvGd3U+IRYE2bVNOZnufCR
         v+wQbwxumalMcJCNWHTJg6brs63EqPT92iYW/m8hP8LMgO2tJ0o+9tyEdgd4udRYiSz6
         mDKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        fh=17iG83/r+Grw5rZws/J/nbQ/p2e906wTcVMFZTUh5oA=;
        b=k7W7F0WZc6/M53dfd3D7m1gvU7sSTkHVQR+9nyTZ53i0mqD5R/zUdiy8UHl9/esV+w
         ay6/IdsScD+bFLm0oVbYpVTvb2MYKKxSgVZYnvlvYecw27OBWEn36hTwqA4ZwdNuhnsO
         CJLTqZ6OAUWSxCTqhkU+lT5dyirEtNaReeNQgS2My6N70RckN/AeXxUEtIpSVUdJTili
         YmzZlLGKnD7Bpzn4+b+XPlupS4K9plEGmHkWfKbxKExNlJ6sAu3HZPTiujrHhZaU6Yy7
         nJw15i7yiFklrRtGJ+5B5/bM+Md0RsTKZL9PlnpFyRnfa+7AGyyO3ZemGYFPkIRvzbig
         VavQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646718; x=1797251518; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        b=uZaoPLZZr14R7tjQfDzN9mWWBDkA5GTLZGy6q9RM6uL7tevcLhmt1FMTfbA6g0Brhl
         YoI0+3ANv7rJDDUNorYhTT/aHce9gzNW6eWn5pJH5Gdt8OcCoSbcFuL6pJZMLItkV0KB
         +dPZRcKydaPrDIFnUi1Uybabu9EuIlksfRih49D+We8upk2abrQ2nZ6lBSsvqTKD2aDL
         Pgr03YV5huxLx1q7aSOPYvwuf0+4zwTCahwiC1h75uPINwHDTfJkwwk8vN7YtNec3VM7
         sh800chRZ9B+JAKqtTN8sobNisLGDWo7OrGoL9obcSSOhxNpx/5mB5b9bstm9ttvacnf
         PV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646718; x=1797251518;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        b=aHdBM9MNpQtNTZpomQYSEHvjAKrrk4M1nm6svsink9N+PzFGeZzQmMsfSZqvygdlNu
         PP3DDKoTrOD1sDB2tQrZeynkM9NAN6ppOBVQiSgic4xp3fp2JtWXeLPtIKXi9Yr8H/Sy
         39XPASlVounM4t8HJKFomdRpOaA6R3KkWEYeAwdPhyiHrjmVeg1BBdKOSZu1zE5bnBGc
         VxlyZfogDIGlT7UnbiLbHyubOdF8JqjY9EOJAr/RIqPElmvFP92/5Jax8IIpRQXNctfb
         TnBtT51guUQtJUpv11ZVFLD8dA77Iv+n7R3BIp6Eyk/6vV6Ib1upVw4NB+Ao8+K+M5NP
         hhxw==
X-Forwarded-Encrypted: i=1; AL+hErHyrR5bV9dVc7u+LynyUlOWe1zp0J6c+l0Assw0E150QL8SLizL0i3obAwYEfC3Qkq51rSQrs0Uoj8uFiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhApsZbBILFpLZZ7j0OfSHshxlNJqzN2ODAtrTsMdSxM19qbFn
	51TDdIoS1JYRSQAsbkirf0ytKBzvRBTWTqU33a2U8ecR1HaNIdvrLCtBKzl+AXw+RrsAGl/dfS9
	wB52HWnAzAs8rqcBHO9jxJt7Bxmastw8=
X-Gm-Gg: AZFdTZdZ0S6RMT4QFwmMBrXrdeFkjhoUqPAndf7/Dazs5g8z9H3s2To1K6Qhxc42zt5
	ghfXp8Y3PVz9CKXqo1Y6T2k9inLDErlqM5GYOYQalZVKRorLv2VPlIgjxOgoMCa6wvVcoz4jdlY
	o1IptWEbSJ9ctnHNlqVXzRfKB8adIC0+3zQhZ5c0KjhKYNbLU09yOgKzo4SvrS1ClPpJb45UHTN
	to6esiv6Vw8suIS0pN1XiZQqzalBQMohet6p/Uxhf8BtxRi6cXZ6WO+SkvxECzKgsz3KKeV5XvK
	NndMBfnzGvgDV0jYQE21P5XKQ+vjImdkYRzSL98s49Ur/9FVafeoVvZJ96PrXFftMXdPrRWnFvf
	9ILjRnREIxqnKOO6ubTYNQ1YkzX8FHc2sl14zJJZ0ZgVKrBIn21ey5CLWrXcCkhZlHfkc5hZPMF
	71PMYc68+ZSlXYLq0q
X-Received: by 2002:a2e:b88a:0:b0:3b0:277b:562f with SMTP id
 38308e7fff4ca-3b0277b5f96mr7071351fa.24.1796646717467; Mon, 07 Dec 2026
 04:31:57 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 07:31:56 -0500
In-Reply-To: <20261207081338.25332-1-lsa.uz@pm.me>
References: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com> <20261207081338.25332-1-lsa.uz@pm.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 07:31:56 -0500
X-Gm-Features: Aa3M54qcYb0T1ZE0INlh5Qjs3l4u0I7kjPynqARqCmuhH1uD8H9K4Tr8KnRsPZE
Message-ID: <CAPcTEm9On1c29v_XtnJdDx_m84g9GFz-NO30tXTZm7etnHXj6w@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: ov13858: clamp minimum analogue and digital
 gain to 1x
To: Sergey Lebedev <lsa.uz@pm.me>, Robert Ijtsma <robertijtsma@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 08:13:45AM +0000, Sergey Lebedev wrote:
> The 15.5x cap is no longer in flight: it is in media.git next as
> 0b19af378cd ("media: i2c: ov13858: cap analogue gain at 15.5x"), so
> OV13858_ANA_GAIN_MAX there is 0x07c0 and the first hunk does not apply.
> A rebase on media.git next should be all it needs.

Thanks for the heads-up! I've rebased onto media-committers/next and sent
v2.

Best regards,
Robert
