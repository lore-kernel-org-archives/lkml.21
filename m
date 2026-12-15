Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351041;
	b=c414l6mmH7w1prkR2yeiXZOgD1Xm7yprpZCBFkbvf7QHc1lfBO2R4yjlcvl8CHOhN80r
	 NENbrEA4aQt95O2fdhbalKfwZX9uTlsWamL+j7MiHxNZb8ETr25n9zwN8Zymnw3mWd1h4
	 52u1zrefudctFW/ntGaPFJS161XRC8UOU5Fz034ITu3vCEafiKsxz/KkPJwo39bDBaV9A
	 yg6MMKCi8wF/admcJSz3bj098Q1XoLmJghnoRwKqhzfocNp9CWnFeLrR1aRssTod8uqyz
	 EtrZaH4YRgkCK4FoDaHdE8+lwwrRNS/0qJWNJfsA3RvL8KXdLemNg/GlYXR96LIEPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
	b=BNgLW2eXUGtitmJJ8BOea5zme4nHYCPy4g24MZdqEhw0WRPkQWjn/YgU3WriZFQN3Up6
	 t6mjV1Gosz5FrzwKgklWVAH0efOb0RW6xDCBVzK0fHZuJtMdfZ4G9f/cGLiKt6V06Bnwt
	 0Jb7ss/BNdNUfKQId36KV5LYrFgwmg7vdNaYzTkpD6DeL7mXZFCuFQAIe/33l/e6dm+Sz
	 iRnprdaKyguXD7Ha5tlE3twn+O59pD1AaU3RiV3ouEHbzM9QoqHPhRPHEVzAdm0PuHCrn
	 jlqtf/lWITuBiTxts6eeRfQmw5JEbsCcfZ9nfLz2DMeqUiW3WZNKeMKWDUdc3DRXIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98FA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCjmDYKQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2098561eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351040; x=1797955840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=DCjmDYKQmKSm/4VFY1fu0VOnAF8vEIWVNS7eER1v148dH0R1ueKgo4+G49ZT0OehHw
         i55mQIr4gmX+l50vKuhKxJyxOKPJOAUn4Q32v7zWDvzJ5xxr9BzCKSwH6GdDyFIZxQLb
         Fn8GUQWfqaXW7ESFhLw4oyDmf615BxSXSyToaKqAaq3YqF+tJXJq6E4iojCADmx5Zkp4
         5z3lUw+k/IXoch/8TKyzla1L3CMx8bk6b29EQ9RDRKZq2Hiq6JhayKYoMTix9Vhva5vW
         Ee5tychuTDSyVtGPjWVQ/I5I0C8Zar5xDuSPPG8Jm2wCQnZ0770FLGVbF0WMQNpXpMGt
         DBMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351040; x=1797955840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fgkk2/CLraKX0mWKjvZEQ1rsiNQlOt4L4clMidTIyXw=;
        b=iswWg1uhmLszLU7RqJp4EpLfYEVXWuGO7jtN0Xn2TDmZEdvpRo+orJOUQknTqupx0K
         0rx8IZ//pVEuiTBpHkqs+ZKBlhHN0aMshOmMU/cjxJI/pTS80or9WmVl7TK7DkGNc6Ut
         rqBF8XVKULXwtcaaBN6MXGw5CeqnZohsDaZ+bb2hWJavElJSn7/ZzwEEHsOtne8jD/5K
         z3mAx0impp914BNzMtklNt3JpDbVgOw1bkgfUeFSKgGxG4J2n3mrcBn0nTY8ApEZcCv/
         pBaXclxe+SZv9tu/evSA3kF05EVU4WzGGJ3wBE0OZvDAvcxL54AbEUxdx18g1ljnfvfX
         PxNg==
X-Forwarded-Encrypted: i=1; AL+hErEuJH+A1Q/jZd58NyUnF4fyM03GyNrwDuzac6COmhoM2QQLGFMOpK68WYmTngo8thqul0u7XfyF4hc7nRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyZgR0VNQxnmljqtsLnaOAEMiaCDeTXegq7neu7uIsAQ4qQM0d
	tDBv5bRvlDAxD1g1uwIm7OyKJaNnff2v0idHbcCLw9kEeMalBryYp8vG
X-Gm-Gg: AZFdTZfGrOc+z40FYMy29sib7/+R+5pg/HJAkDycoWns7fzl3lPXK2VJjJTvyAwVrPQ
	Dt+lGzhB9q5LWPTZlgqGkJinoa2VMB29qLDVhuTVFJHcNx4NZ8hf9gU1dhzoF/9tyOu0DopITSF
	Yn9t5zFKIQdmYsR2t2y8awYa0hroFnL0JScZPKK2pD/4T4Ky9U48f9gOgVRni0W0X686Hwn1sYK
	zueCEWCF81Rxjw8q1WMtrtQKJ55ogI31dTIs2e0GI681pigz3ORXokgnNc77UqTfwzIbztPtsWX
	sCvaZVGkxp4fh9ivZYn5TX6dqm9DQO9V0FehOE0nTqkhv06Bp1orz9wmO8mKStmsD1OyAq42QlF
	Qy2BzRFVBFVNnFWlYzV6E/aVNBdslzdrm/28OR0af3KNHdfhfgjv/8dYylh1LRAj1IKFBfOmTNT
	ucaj3mHhpcGIscqqeqRBtkAQajKUMXAEBmNHpu8w2BahUjV3vw+u/NXrsltB2RcHXhknDElD9Eb
	2o6HF/MpOAGp0jcU/bsFvVBcFc1Nc8IFHnAxtOIbN/A86UJQomkW+Ci1+LdJlAI9ZXGYXfNFgnb
	ZUPysoJG12Cj6zwQC/0QKSrEb7wBA09qNzKmNScYlzUvqokJrcTmO36/cWF4utEVUYmlhiiudNY
	=
X-Received: by 2002:a05:7301:9c95:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389fc90a02amr12085202eec.8.1797351038264;
        Tue, 15 Dec 2026 08:10:38 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:37 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 16:10:15 +0000
Message-ID: <20261215161023.2055073-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-4-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-4-jerrysteve1101@gmail.com>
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

Hi Jun,

On the SC8886 here the manufacturer ID also reads 0x01 (0x2e = 0x6601),
so the comment holds. The SC8886S values were not exercised. Test
details on 6/8 (RK3588 laptop, 7.4-rc6).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
