Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098786;
	b=aADOgFnlZ7GjoYCUkLoOnKh/DILeXhSs4HwDW3ET7MfQgrs7nD0z0+bVqvgosalvyY0T
	 k+++OFbqvnerQFSd5PYrerWaid99TF7tM+kzJezfWfntzGo7xxtwcyo39iahb+Zen6siV
	 pbbKygpvYvAERrARuhUJnGGEj7mBmWo1CMuuT910BJEyTaJ8XO9BcnW9a108Ty4p8ufDu
	 glISVG4akOXAkenrAcyveuLqZrgFbG9LRsMO5mLBonbZtI+bXtpi7dw82iyLvZhQH+Njf
	 PE1lZyDei3dSVaGgCgvZ29B8j9UrRJxBNfb1y7NH6dAcs3jeV5eWol4B29a2xfU0dfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098786;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1RkAWQdKwBSOXnqGJcI+NFthZTOKAOnbW6RZoB8NGzs=;
	b=5LKbFl8fEJFC4W5UJToQ/mYyWN18hyFqNWJOyAo/xaY/8N/KEp2HQDqYYRdztQReH/iY
	 ay6Pt5DzwWHBd+kTBSQrI099kmct0K85ajeKbndZFiqIPZUe9csIrfAFZ3cPpPEseaYi8
	 i4IvL5xDraBxBMYY+BdU4hoB1/0qT4/Q4QtfSnxr4c+rnjqKT/cykhqSX0hzTR7hIxBh3
	 FbWC/vPgxxzWfbgC0R3p55+IpnnwKs4vFWhnoc/hDuXYLY6R+YNPJzKQAHF59Mcb2OlsR
	 SSA+zKzFxY4EWKdzZFE6qlpCzJaSHhyNQJIft9DVZRsozkU1UZkMqKgNklyJsrvFegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3oYWl5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADCE606A31A;
	Tue,  1 Dec 2026 04:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3oYWl5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF421F00893;
	Tue,  1 Dec 2026 04:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796098786;
	bh=1RkAWQdKwBSOXnqGJcI+NFthZTOKAOnbW6RZoB8NGzs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Y3oYWl5OO5xjPX2y77gU/BOTnxIxB9BXiHDDE6lJouM7onTa2MX0S8Kvh6GhJ4t0x
	 EqCb6y0gP8Ow4msYT8iMqFHulTyLPPd+il8FWbBbKcyufFICBN+zylimO5S7kCHpiA
	 UvgaHjYefia7GOzqMRFZAN0bWgWwGbYicQ3OKo0bV32h9VNqYWY0pH3FytdeA7sxSQ
	 oqMM6KyaCCngwf3TpLdQE/cp89btf1PLdgfwA5SGO2htGASdGCmMQ3OvuBUYONZYzA
	 ausKz4KSa8r8/6u2GWAtXu1zsQRJDa71gLCW8k62F9RnOgJ5uN1i3sPhG06Mn26GXT
	 2QDd7QBheDCqQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261103224322.858881-1-robh@kernel.org>
References: <20261103224322.858881-1-robh@kernel.org>
Subject: Re: [PATCH] arm64: dts: sprd: Add SC2731 FGU calibration
 resistance
Message-Id: <179609878303.26727.16818070078353804944.b4-ty@b4>
Date: Tue, 01 Dec 2026 05:19:43 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev


On Tue, 03 Nov 2026 16:43:21 -0600, Rob Herring (Arm) wrote:
> The SC27XX fuel-gauge schema driver both require
> 'sprd,calib-resistance-micro-ohms' property. The SC2731 PMIC binding
> example documents the coulomb-counter resistance as 21500 micro-ohms, so
> use that.

Applied, thanks!

[1/1] arm64: dts: sprd: Add SC2731 FGU calibration resistance
      https://git.kernel.org/soc/soc/c/5ac9ff8b3cc58ad68229e374fd0ebdda5b81b4c0

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

