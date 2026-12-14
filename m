Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252798;
	b=jArsEBQgd9CkIqWj66fwg42MC44FK7kx0ihRgIFWgOJJXFMtd3rQUfFcMusalZld0+db
	 Nl7KEo19/mmLylEF7rBNhKTRCk42W0IrJX39rQDw6G/7BacH8M/k+52thSxiYTnKGEVaS
	 RJBfIk1jHp7u6MHjUqGE9nUCI8OaEUFURUEndnJh4sMvA51x+n93Qw70OwiSET2XbRG8R
	 spitK6mLGZFDUKUtiThr6ER67zvHYEBn9fzHfCeJmKVSs1Jzk1BTFjNsTc6b6825unRa2
	 knCwei3CZUza3sElpompUwZZxqS28/Fi4RuKviSY0WYrs0vSJYqklWGp3rHJUrTxVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
	b=bVzz23fbxse0n//EYpZPpcP2YXFhu/BKXwwIYtw7da4QT3s9Ws68NLHG6ta9oqaE7GcB
	 nlgLDkeulXFLUB8A+tRJUe4sjLSNBnL9LRdUNt/0h+gABRMRYbhEc+7zBI+fk12ncMQ7d
	 UpGzVi1OLG55giGr6iQOxEufvOS94HefbxBFmwNMDtnvVMLFVypzp6xVWF1Kt0BnaFb+l
	 jX9Ie2ED8v2IiL2BDiJosMUULYo8eQpxUhRsIR38rbhgFLcAStzyDCjY094q7CVsR3vVd
	 Y+64+JZac+8iTtZ8QIoZ8tMCf1mVDc1m1ZMRRBNdqUCHGRM/VbB9DFkTlnpbHN/D2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtKsSOjQ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053AE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtKsSOjQ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52748f6330so458490066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252796; x=1797857596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=vtKsSOjQedodK/DLu+a9/c2bw4gxFGSYAIpr/gf3TWc4+JhQWSGW2szmE7/J4SlpQ1
         3uaT4qxkF4gar5/ubkvwjLx6fijNsARoUzaJ91zU20+S4XLiH0aaBY0Rf3LrnOTKF8Wd
         pjvCanuKCRhVvryg5DH3IROWmEK/hLzQyvNQBBlZT8tgDDGFN4lJyvKdFy6BXJqec2pr
         uM1jI4uYjCkYKhQHOrYR1De/Jsn60S5DZOH5nY3sq4Tv1/T2yVxQ+xb9J4Y/PhGCRAqk
         h+zszj4HAv+HycIA+m4cGvKdtvegZHP/vConpvkF4WZs5VjW+S/618ynvNPrFTJs0xeM
         +MPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252796; x=1797857596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=25bovkDmPKe1OBEp9Wp5aNwxBuGXrAczQ90wUlhJMZo=;
        b=uS27L12rRa+z7I9Q64dNxiXy1IP9QgZEKPC+Xdno2407W+c2rChZec6HVu6P4Nypqp
         eAUCKn895T7mHFgsRoT7d3feaWC+6+xmuyt2SZoTnamReoSaZtucFN5tdcYtd4mKe2vw
         UfwUBr6j9mDoFei2ZkzQDcKKtFRaQY6NHSRvBFn7j7Z4SeVGD1HcSZ/38ijthafFUchK
         XlQSNJblEy5FdyC8DB4EzU064YQEh57LKXk9/oIJesLmtXgVhZi/Fg5+EQINNaioOJ5l
         XQGb5kPKBxK3dQXYhMbfBQNndt/zFjn4aiftR7HKfM0TEU0E0QMdFoJR4AvHH8D77+rD
         oGsw==
X-Forwarded-Encrypted: i=1; AL+hErGzoSvbru1f3ICWe/AzGRtuiHMfJWydskhJGb+ALe682Mf/u41c7SsYRn/+j4jZAkRquqOPtbwfqR6b9u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbqdn8iTMYMwfcP9b7iZ4XBqiBH5Yp2QFlz3Yajf9MuFVw0Zk6
	xuZuENTB2Bc9bnp4BNj1gGPc0d6VAPATIKUixhHUbXlLgZk7tp0JFimf
X-Gm-Gg: AZFdTZeKrQQmNFdZf4ZoilTp8I28iJAMfQ4cC9YviJR1hNTt+aDT4DTHDFyae4O2lMY
	P08HMO5jhppoo4ZGSCF6OVGDRAtJTa1otOtky7RhFIfpoWoD7FLtk/Ff9GS7+GfDSt3QCetmwhU
	jlWDdhydUEDnucknmYNyP4vXpkZVHOJzMLOIUPt9jgM7Sx0kquq0bdFt/TzXro9HpjYc5d9OW7G
	J95uYvhsXIjbVI0tE6zd3nlkXWbrHO6ph1R5f243SH0cfcidEjDAq1rr943cvGeFcK+rE42M7FY
	yVydBoz6PniUfOzXTZGWo/lUrf38Ft0wDsuUuM0o/ZcwuE1z4e2syAgUSajVhzg7Qpw6BXXsNJe
	83dVvsvGiyqPNqckHGbCSJZz+a1ugPL36kw7LHxU6aSUouIXS9mn5pxcseF/pHlDa0f8+ymrWl5
	Tv0uUoWBe8fMj6sfWi+q57IcWnmEoh7zLqJQ4+F1RNocir5dcLhipMB6TpNHQ4zmFOiOXibhN53
	9mvmUs0VZTTSBb7VsiF0EYtfOksVzLN7MeT77KegnEdnagztUaHGO218cY43d5S1tghL54J9ZCL
	xJ1Ni+fsKwxoY6HlN5T21BsfSiyJyxaWJLNYfMUSKuz+iHYJnSDBq+LNhcc/FDuHwqC4x0Cz8A=
	=
X-Received: by 2002:a17:906:c114:b0:c55:908d:b598 with SMTP id a640c23a62f3a-c55f382641cmr515671466b.11.1797252796115;
        Mon, 14 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe364sm173404766b.76.2026.12.14.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:53:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Mon, 14 Dec 2026 13:53:08 +0100
Message-ID: <20261214125309.3215135-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-prophetic-debonair-ladybug-5f5282@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll>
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

Hi Krzysztof,

On Mon, Dec 14, 2026 at 11:37:31AM +0100, Krzysztof Kozlowski wrote:
> Sorry, but commit is obviously wrong, so care to provide some details
> why do you think otherwise?
> Since when SoC part of a board compatibles is an enum?

Yes, you're right. I took it from the v3 review and didn't notice that
it allows wrong pairs like bcm947622 + bcm6755. That's also why the
commit msg doesn't explain it.

v5 goes back to an own "BCM6755 based boards" entry with
const brcm,bcm6755, the BCM47622 entry stays as it is.

Wadim
