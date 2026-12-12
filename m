Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069886;
	b=fXAo1Jl/48Fer4z0KutAxpl1u1UMGXxgOaQUc15KJvi2Vc29WTCZX4/E0/4DvplaaEo1
	 UAEmlEtyBpUYlj8gWxypBFlrsbDkN39kNs3UPjIfa+7nJ6g6IoEiU0xolwbws02p9+9A4
	 u7meVK6gp60oUMxm2R7WB7u+wvNnqQ7YE2VmivD5qLCWH3BzIxtFnR3PDgobiC7YaMoXH
	 E/3VkBznyRO+5QfEFYI4/GlXVTJwEeM7Y3L9aDpCCouyoDOUAUVm5uQCWrAONztmxZQwp
	 CX36K11S4HISDkYMeppeEbiKnq+gsA4zPZcsmTP4S8g7g720F1oVCN0rETCQRrD9jXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=;
	b=bAOvlcBGR0nPtvBBZJNmHnRyGa7wZ+t8j2vuaRKyxQ05hkx3AsFyhvPvFFA3qgmbah+s
	 S7XGTs0LvYJpoznCWuioT9mmqL/7FbWwx+mt6HzuR8NY3i3N3r3N3tKBY+2cK8R3TKw9b
	 5egaRE/d+flkW6Sd8hG8zSyjS4b2K81J/snk6aw0kn5fRdSH3xkSfDwr/BoOxWOrRkz81
	 OEsTayXCNPoQJ34JVHLvLRgAqzu92sKyuEXlD2RvI+cnocIkDSh8yPkIVIg6mSoWEhopO
	 1JBrNInIoapKNdVNsml3jdPjonmTafJdrcpEnuekPsqd1WEo9Dw9hJmDE9teEjiyEsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BE3606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEYMP763
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81DDB1F00936;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069886;
	bh=5fe4ReiXEHIgHJLu7CItCgq3ZkpFxzyagSgMdX1Q4PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kEYMP763tE+k49F0K+FClTspDWHT43ZlQkZMC3NohCxVGOt+7iieatm+Kag1eiRSn
	 lquH+TzNAJDX+dm7ym27aX7JIBK0EwubMjEcJD/CCk69r3e6bJ1ZsiITO4vEVwJsh0
	 wiFN3QV1wFvZYZomYmfLmkWfCy1pdokn2U/DqKg2+8VCCa54IKmJzbfURDaeWt/I3P
	 DBWgkhl0gd8L7AQD40u16mw6tKS+D8wCE6u5XqOEx4netrvNHP3eufsMaTC+6fvDbY
	 CY92wZdldVFuJb1P6/rTpp0p0PKRoZIGQD4O+WD8hvnddKGEuCAOHkj69Ur0mvkG2P
	 sJS+cRCu7hftQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: Release the private memory node reference
Date: Sat, 12 Dec 2026 11:04:11 +0100
Message-ID: <179706983798.3104288.14927082219085622741.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
References: <20261112023119.118215-1-zhujun2@cmss.chinamobile.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=656; i=chleroy@kernel.org; h=from:subject:message-id; bh=7+Iyj+K3yeAMHskoaumj6wQh74BTeP6e2ZKL7soo7u0=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLymjYZJ3pf/OQmVX6jPrh+3dOl8/ykuGZZ/5DzUWnY lvIsh3mHaUsDGJcDLJiiizH/3PvmtH1JTV/6i59mDmsTCBDGLg4BWAica8Y/krKdS7a8kG3hG/e h6k68rNNnif6byvdFSh/dPHaG3svOsox/LM/brnbrsvkkqDUDlX3YxLPLn3cf5Nr/Zypv6TXK9d uimcEAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit


On Thu, 12 Nov 2026 10:31:19 +0800, Zhu Jun wrote:
> qbman_init_private_mem() obtains a node reference through
> of_parse_phandle() or of_find_compatible_node(), but never releases it.
> The reference leaks on successful initialization and on errors after the
> lookup.
> 
> Use automatic cleanup to release the reference on every return path once
> the reserved memory lookup and any reg property update are complete.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qbman: Release the private memory node reference
      commit: a8404977c6f938435e88f6d3e17a21c1b4c05413

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>
