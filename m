Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168189;
	b=vnAJD+KGopaSppzrMyQhr5IFL1A2f74uGhcGYVGhJQsKXi1qaaRZ7YauwrYvUe1NEM8d
	 9hNg+pEjUePEdy254qhF5v/4TDBZucdh/XGRXS3+bwhVZVpEakS7AEN7j5sTrPBVgLKkU
	 jk4JXRHPFsITtF8IVXnDZXDssgUZ5G6Ilu20mH5Z+E2G2ymMZEedHUw2yGX/DgD8+pZ5c
	 pqU1Maf6lmJ6H4OGvBAHibkhR6nLw2X2z3tdoJ340erTKjs0Os5oV78ZRV4trOlSaN2R+
	 RK4yiak99EOp1GI7TpL639RCSBgHn/8cWo+7cdjbv0Zla2Rrb+/HmkLXP9apKxmoRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9+g2Z+7lGUlLB8wCgXilAZ6roXC/GuR53B/TlYZAkuc=;
	b=xc2OSRW1EWvKkRcbk9qV4hiT+CnEswUKNSfzBe8XH8oFcmzgLZ+Yq+sdIZcGoHhl8iHw
	 fgJtDugSI0bvkK3gkYXOLM2MdhuBM9glSgOlLgeDzr6hgLVqoMFtXOmqCuYwmgcGzzV2S
	 DJcfArWFROy89giYp2yDNgVGfcDa6qFUNXohOcSKGV8bxH4X87xkg88vV3vfXMIxowCsv
	 RTd6xUXQ+Iz3EjFybEOGi1lIYK9bfMpvKCnyU2HN8W4ULRnAtz4PdnVPRmOpyxIsC9iyw
	 q4lDQDCWOEKAsTPWIv5KRHS7MgLUuk8igJiDjLWwc3E7WEJePYu3SkR8Rb0bJHAeq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViK6afL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732E2606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViK6afL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB9A1F00936;
	Sun, 13 Dec 2026 13:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168189;
	bh=9+g2Z+7lGUlLB8wCgXilAZ6roXC/GuR53B/TlYZAkuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViK6afL9cC9DMlRfc1uegzE/QimP+/dTaSQf6PR8ntoWhqEXBhYe1MgrxnA737GWu
	 8Hvt0pZs84l7UB7kK/uLQHqE7f2tWVbqCEfBYzuZXPDdQnrLIfKMgLFRQjtdG/P2OE
	 Oztbt0z44wEbXqach75vRa2+JF+FpBFmlr/Q12kB+2XRwoSVXCtRtt18CI8hXIv2L9
	 kWl3ZxXG8ENc+TyLQ4wglru7T9sUpUvpvsblVJo6CBxjPBE7vuASYTmDOamPmYLrDJ
	 myBFolXa/IykV0l/VS2XqVisqtd2rC7vZyxlip3x42Ues6peLlUpDF76xXi7kP3ILm
	 IIo5U8Ftg/nwQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	shechenglong <shechenglong@xfusion.com>,
	Jonathan Marek <jonathan@marek.ca>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Jinqian Yang <yangjinqian1@huawei.com>,
	Thorsten Blum <blum@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: proton-pack: Remove redundant fallthrough statements
Date: Sun, 13 Dec 2026 13:22:34 +0000
Message-ID: <179710141548.2798471.12305244637060104822.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106005952.1369-3-blum@kernel.org>
References: <20261106005952.1369-3-blum@kernel.org>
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

On Fri, 06 Nov 2026 01:59:52 +0100, Thorsten Blum wrote:
> Consecutive switch labels do not need fallthrough statements. Remove the
> redundant statements.
> 
> 

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: proton-pack: Remove redundant fallthrough statements
      https://git.kernel.org/arm64/c/296a279b0867

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
