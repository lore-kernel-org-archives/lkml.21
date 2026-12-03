Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267054;
	b=BckmBNFJC2pk5+XzyjYHK1BVwW4ujWQHjDNC+Jangb9jjJ0sVBQIx18fSOgvUHmD+CxG
	 RUV6zdgpodlO7Kimf+JfGk3ghoJI3wMN1walswe8b6HJrJt5bJEZqVrXJoi9szZxOQNkm
	 yCRU+lz2U/RuPP5W4cATogJ6g5ckzT4owbwDeB3NoKqlh0bTNKHxxZjesMsEMGx0xSOtm
	 z3ea4tZHBbUKLUazxq6IUxHkNK7l1UFyMB34Dw8ENIuZ3RuFe7JCpaXg+v5M19M4Dl4MY
	 QEof07Dg15sHsl0PGC4LgQJFbnY7LBrxhNn7AtsiIRu11a7R0iM4JIXxdAL7yrhx7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vk8ind7C5osXofm9GU7OO/OXVDNkV6NeE+vbmYnKvag=;
	b=anwNZFp6aP+p0QVorgGRO3+/YDfbk3DfDU4Q2A4psLT7Y+zblYW07gZPm8SRX+jJGJuX
	 z3/oOn/33qjE2jZ53xnIpScOwImNnvoiPQXq+ZtQ3E+9ZvkhXeoYFRcPAywTbywH8h2s1
	 c8tFRHQVyiyK6nEPcsNF1QqcntrQOGmdTeC0PcfN1HSLnr7iCocVQQMGZNxPyGo3jh+GY
	 MqKm16OOzuenYUcgltBtgkUkCu45aZCyUV5Pw98aGFJ2AYz0ebHLAQBsNQ+KXJvoBKwOz
	 Cm07vORtcK4T5C4N2365NBVd8XuPKkkaksX9rT8jnt0TPhOqZtQOk0BuyYgvRQc7HcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGHMb22O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B343606A68A;
	Thu,  3 Dec 2026 03:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGHMb22O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D151F00896;
	Thu,  3 Dec 2026 03:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267054;
	bh=vk8ind7C5osXofm9GU7OO/OXVDNkV6NeE+vbmYnKvag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGHMb22OT5QsWaEpw5O5aU88evB1MdefwRB5jFBROmztmcdBx2aNWZWqp99zIV8Fv
	 FGEvGhkPpFu/3yvd8osPLYHRKxBKj5cyJrspkQ8ztxDc7pCQHOnTuDLPlGVo75QN8o
	 oxSawWstnYKJ+5cpqNPymoxzPLki9P3XnlUAw7DRbTbzL/BtrAJrrwfaY2oI2CJqi3
	 N2Ep53PePHGDcA6x5FzAKx+6YirILHOHW/WxQ9lMHVBvNYuqpu/KTlKDQUBOowiowp
	 aYYNzZchqKAe/bEwky/vEnyh7PQqFhL6pKcEr23YkbZEneRMlx9f27tHBkuJyaew86
	 k+n86Zz496e+A==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Asdlerto Korry <korryasdlerto@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pmic_glink_altmode: Fix printing of a fwnode with %pOFn
Date: Wed,  2 Dec 2026 21:03:42 -0600
Message-ID: <179626702983.392760.153297211998230201.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102003324.340577-1-korryasdlerto@gmail.com>
References: <20261102003324.340577-1-korryasdlerto@gmail.com>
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


On Mon, 02 Nov 2026 02:33:24 +0200, Asdlerto Korry wrote:
> pmic_glink_altmode_probe() walks the child nodes with
> device_for_each_child_node(), which yields a struct fwnode_handle, but
> prints it with %pOFn, which expects a struct device_node. vsprintf then
> treats the fwnode_handle as a device_node and passes &dn->fwnode to
> fwnode_get_name(), i.e. a pointer into the middle of the handle, and
> calls through a garbage fwnode->ops. The error path ("missing reg
> property") therefore oopses instead of printing the message:
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: pmic_glink_altmode: Fix printing of a fwnode with %pOFn
      commit: b02aa179b26fefd5fc6bbe2fa41751f3e12621af

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
