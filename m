Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630634;
	b=ErCwWaFkWplUqIqGrMHr0OrrQu1z/qbdFQB+IoKGMTiBsHrMvy1ON+UyOXrHj2aslUns
	 OzWH8azdWhWvgUiUPZC7PWn0IIFY5QRRq0eu0SMU3K3lhgiS5EDb5vRR5RzEaH/WO4nwi
	 7HLS31QtG3fWRdEBfrgW14cwccJn+PW+o8b9IUuCssMqL3MIaPuamaH1PvoqK/wdHemKc
	 ONq/Xj5UNexBXbkjosoC+dSzQyPayRLxshCrtBSBsHB6VhTh+EIwoQbROAto6AEkmpEfX
	 r4W0L5PaUCLwrLvx4TmBoV6cwuBNvGaAA4pYmZtDXvOO5TmOe6DyMfxaa5tpqfBMKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630634;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=T95sj5LGj9rEwrYapL4PmuBFd6eADBJjylEcWvF2w78=;
	b=1+4N+ZVb6b4lcWxEzdHxclE1bSqtKVPxW0Nsj3L8QbxO4Yt9loeGSzDAz9P52UfGmCBR
	 Rktu2Q9yxehsWAaeJR3TJs5b0bDFWlRbL+vwVQNINQABBSimcM13op6Un8LO8iYeSS5CG
	 o2i9E2/Z2EpdxgWH4VUL9IWSJEC/OhX7AIfJzXZrxm39j8z812mpOya+zsE2PJ6ZlJu2s
	 RDyulZng8b2DMOpsjqN3gPS9s5cO0zZhiiwoR9CWpSePP3q0Dp10phERpmDgLA/sfDYRg
	 TFtEaP9L2noel1NBdQGPpGbNuPdwTLSkYhZ2TpGoWAeDfChUSxOG+SGOv8KZ/hN0Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=P6AnMxJF;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=LWaCKJhg;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15807606A31D;
	Mon,  7 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15807606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=P6AnMxJF;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=LWaCKJhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796630631;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=T95sj5LGj9rEwrYapL4PmuBFd6eADBJjylEcWvF2w78=;
	b=P6AnMxJF2/GLQrGmmB70kMk2xC22j/XmQrPEWbW8UDEzmxvqx9yuUHcoMw5F+1j+
	GFm7N0oF9X1In/y/qyZMn7lBjNWhv1xaGX0MFUwCjuqZ+egK52lqvamYFabwvGPzgp6
	xOYIN3i4C8QsYaw8rVnkdL9Y9HwB5CJxxWrKm3/o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796630631;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=T95sj5LGj9rEwrYapL4PmuBFd6eADBJjylEcWvF2w78=;
	b=LWaCKJhgJ9s7q4OasZmqEovDZoQ8pSE3oDU9QkOTZiD3gYpu9FPKLGY7yE1rXe5X
	cIWV7doQw1sy7B/RquPzQOApdfyxgIXZH9+n/i3DTJFQjiWwpeqTuDCYzu9yp/gf0G7
	YT+1aolHZWXdqreQPNaPoow2xTAWlTYSyFECiaos=
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: daleyo@gmail.com, konradybcio@kernel.org
Cc: andersson@kernel.org, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
Message-ID: <010601a24f87d493-2a73b95e-b199-49b0-8f6a-d74e502459bd-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 7 Dec 2026 08:03:51 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.07-23.251.234.57

Hi Dale, Konrad,

I see the same two MPIDRs on my 13.8-inch Surface Laptop 7 (X1P64100).
The twelve-core DTB gives PSCI -EINVAL for 0x10300 and 0x20300.

I booted the EL2 DTB with your v2 topology and the Romulus13 board
changes on my downstream kernel. All ten CPUs are possible, present
and online, and the two CPU_ON errors are gone. A two-vCPU KVM guest
booted Linux and ran userspace on both vCPUs.

Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2

Best regards,
Jizhou
