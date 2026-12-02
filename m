Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201470;
	b=pEHQMSJdV+jvPWLvCdk2PuUn04S3cNjw96KXtu4sEvXNF6PupxLu7sQtgrJbsButoHZ1
	 DjKw4zuIoobHMdfsKtkq9fix3UOWxZSwMHQO63yAiRfg585sxNAMRlQVw4+jBb8f5KDlp
	 bG8S5Su0wanLUcZ++JjgKKYfg+DMnO0KzWAGu3eHBFn0V9Xr6aPn5hNSseYAsupGRqLnv
	 aLqId5C2RLK/oe/93QfmNIlpxrWZI+U48/8U+Gd1yCcPNOZXgM00w/u0UMzyoF2p8Q/ao
	 7x/BvLFmsLzji8nM4CX11H7p+I6xA5P9i0elQqjvSbt/lsJbnG5R87D8dzeOlEAFoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201470;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=gIwmff+T/qlrjPENM2SJwa/ALwAoZRwplFncVDilQkQ=;
	b=jbCtB48AyyM5NlCf30NUUVMwwQqzgob8/kJuvxLojvUHvwULPXQfL86KeYaDvEi+lhiJ
	 Pzb17aDUA3+KczU4eZP1q80Vr+Fd2JhvJf4fpQ4YWbKP7e1vVEUroVYO1c648bVFFDfnG
	 oxrC7vGW70oILvqLg/Btbq8WR3ut+iyVBt7h1MYUrKzVxpP0aNp6Qp9L398LuFMBZYtmm
	 /zhFE9b0kHtUVjSW0olL0d6aDxmszM1b6E15/VX6SjZoI9ac0bhQYGC9ffjKQseva6Nyv
	 gUZLi9nOfXIOH6CzYcubzOX5IlM/W4ijM5+Ic8n8Nf5ek89LX7PY69+KR66ofgvy1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MazxDmS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91AF606A6A1;
	Wed,  2 Dec 2026 08:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MazxDmS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D641F00A26;
	Wed,  2 Dec 2026 08:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201470;
	bh=gIwmff+T/qlrjPENM2SJwa/ALwAoZRwplFncVDilQkQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MazxDmS0o5a15pEyAwASIK6M2daG1S+wYFCp5CsBkX2rPHdXlzrMJ5WQghp4NhNxG
	 ZJIHBdrDUmLZc2PgGJOcLIcxET53Bmi82pGV+L1wQLMNmEPHGEIsWvW08BCA8A+Izy
	 3PCn+Y9pq0aq3uwsJbKpnbJ0Mw8lzQ6LTeaUdo6k0RQ6OWVSG49skFUKs6Uha1potK
	 SofpVYpXbtyOvm7z+Zx/GSKz5pyEphLvZ568zFBCHKUJCdk7cuT0WrH5HpguwvM/P2
	 IrLNmEqNodYY1LtZr+8TdQiuzqy6gSIkSiH/KEMowU71RZykCaSK+/c2sDrWcFfZXE
	 zmaoDIa7R9OAA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
References: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
Subject: Re: (subset) [PATCH] dt-bindings: mfd: ab8500: Describe the ULP
 PLL supply
Message-Id: <179620146723.12839.1241065893790448258.b4-ty@b4>
Date: Wed, 02 Dec 2026 08:51:07 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Fri, 20 Nov 2026 09:42:53 +0100, Linus Walleij wrote:
> VintCore12 supplies the internal ULP clock PLL on the AB8500.
> Require the supply on its clock controller so the PLL can be powered
> while in use. The AB8505 does not have this dependency.

Applied, thanks!

[1/1] dt-bindings: mfd: ab8500: Describe the ULP PLL supply
      https://git.kernel.org/lee/mfd/c/eae47d029a19

--
Lee Jones [李琼斯]

