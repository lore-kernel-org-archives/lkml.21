Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603890;
	b=gZfgCpqrKiAleLlbJGi+Ct1LkKKevcWcV5XLL6as0Ksos+KR/XN+8ms/egQF0kSwYUFZ
	 QBeutV4uDFLnE6gujaGv/obzTSay4Aws1hUO06cHuRykv08HLetNrPVX09b+lnXbQ3WvC
	 3diEF3PvJWD67kpPps8/skB9H6PivMzZaFxPFS5rmkxDqWR8PvLJwrnxV0ozUtJckjEp2
	 8hCNyJK+KQnG7HbNJFMEGjYorK4HUTH6JVsIaSIfKvTMPxV9HYikwVw604sCfnQJYX0+7
	 Dv8bTdSKT/6pIOWxUOnXsff/PevIkXN9TuusTBLchHaWtv2UN4IKX9w+lEANcPRlDLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-ZohoMailClient;
	bh=9RWPUpimF6kDs1NqEj8hqPFIFJO/Amebeu2ogyDj2JE=;
	b=lM06gTmQ70966yQeEJbCaYpAhSZxl7AkfOXkOeOYW0A0drg3XqgEsfeIv31dFNLGJ3jT
	 kRbhBEZbNQdauTqwQ1Rv1TBgg4/xSCHolA0k2EHxd4ZVEaD/lhTaRQNx1tzSjpAhGVYJk
	 usxzkTnMEdb4vidJOfyr//vvDfmta4iTt1Kq/EiILPIi4VkkyA4Z951GW3w1WWt62Tcyo
	 d43N1KQB2augnKURdK/dTkggci1Xy9QDZ3YhrGvNmYnWklUMTZ7Ut2N/U01nKQwcWkXv9
	 PKA5/q0NoDfncfuEjqln+3+hIap0DuZIdVMepc7IuuWM3jbFyZWyobcNGCIgIhfO0fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eski.dev;
	spf=pass smtp.mailfrom=eski.dev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3C2606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eski.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eski.dev
ARC-Seal: i=1; a=rsa-sha256; t=1797603882; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FPwU62/ffAZYmUyShls/Ml9VvYbTIXzsmsPymFGeO+AyA14CEwz3nJZPmIM1sPeN/aq3KbqdbydP2BsfcKuCmcKW6E+cjhNqARmfZ6vjVS0+tsUKGWQe0ffRjgvdCceXL9G4syewvAfVWccMsvKN0q5a2xWp+8t58lCnT2pPjmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797603882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9RWPUpimF6kDs1NqEj8hqPFIFJO/Amebeu2ogyDj2JE=; 
	b=OkIHblsnOrMmsrqx943WihPEh7BOKJMddwSYLZHRo5FK2Z1jzchXkXzpNOQGsIIVujKvDcjvpCP1iboaRl4b7umFTEt7fRBMcr4spTlnYRWckF9QwCJVjp1FfNtvEidF7v9UIyr8s7MdXX89um7sgsj3BqV22nU5CEOrkj/3U6g=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=eski.dev;
	spf=pass  smtp.mailfrom=kyle@eski.dev;
	dmarc=pass header.from=<kyle@eski.dev>
DKIM-Signature: a=rsa-sha256; b=ehkbm9ok5SaLNUPpbtWT+oK1bVOuG/mLJuEDunsFvY+Hvc5s3E+UBi8Zm/dgmFJWAb0ZUM75tzqavf4q+17dIX4pbc+7QycxOqO2mfR1yRjnUDO6Kf6YGjOp3N+ooSY37iIR5LJ9yDMeB515y5sY7wsc1hWrjyAusEt6qNDxVAE=; c=relaxed/relaxed; s=zmail; d=eski.dev; v=1; bh=9RWPUpimF6kDs1NqEj8hqPFIFJO/Amebeu2ogyDj2JE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797603878365331.77336156024535;
	Fri, 18 Dec 2026 06:24:38 -0800 (PST)
From: Kyle Bowers <kyle@eski.dev>
To: Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
Date: Fri, 18 Dec 2026 09:24:22 -0500
Message-ID:
 <179760386298.2495166.14549163100744155288.20261218-amdgpu-closeout@eski.dev>
In-Reply-To: <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
References: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
 <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

On Fri, Dec 18, 2026 at 09:28:57AM +0100, Christian König wrote:
> Always valid BOs intentionally doesn't move back to VRAM because that causes to much overhead on each CS when there is VRAM pressure.
>
> So that here is not a bug but completely intentional behavior.

Understood, that makes sense given the per-submission validation and
page-table cost when VRAM stays overcommitted. Thanks for explaining
the trade-off; please disregard this patch.

Best regards,
Kyle
