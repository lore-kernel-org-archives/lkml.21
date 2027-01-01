Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790788;
	b=GSCp4KY7F5wSdnt+UOPNjfYB/Oy4+vOm0H8hvf5XDqO0L/hxMGC3977SbQ3DWjbOZcn+
	 mRJgfortf5zKXX8X3KGRlWOAqnmLMioDzuZE/unazthJ0ASBCudm70PRRlQz0O3OnrYXA
	 NatOqCBEWXhLEqiPOTzFNa/1RUcbNWWouHkvnNQZSO1WCmOIB1ELH0PFfDCsQeS/+utlR
	 eAxaEXoZfM3UTcJarI+sUsaDUTSRU2wF7X2OzRACERw7LfaZsg6p9NbjO/JkDT/oTzybw
	 TAfgcRNZMeawCSHuJJJJVU/4NLFe2r3GM/uOnw6USSFM2Iz12PDV1vlhiHeY+z0V8xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790788;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gHeIBxrGfsE6hEnBgs3KKPmQbedRnhOwdREL9sbqbIE=;
	b=U1jOr+mbnq5MI9TyZ6kqy5Ewo+ji+7g2TOjPrwIQBsa3I8uD502xH0Osy1qf1OPscaSk
	 ErAsijdVVPs3QQ9LUuZipAvdj+jAGxmEOAZuNlhycFmQgYui71LOhaeZcPGu0NUicaejl
	 mYXaNKF1EYloEaG4s0RZoDmKIzTdsfmzfZ7Aj2oonZGVVbNTS+QLVMjEKrcRJ9fEc9/EO
	 T9HLn/doA4s+jMgn0t70PAeR4OELbXbt1LkDsLNzA817in9fReyaQa1ZgeP4PhQyz9/AS
	 kB+OaQRiAHift5v0SiGrk6C7aiNbOcZ4cNTUnawpXDiWboFfvn3CHdLg0JB0o1e0zFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OecvwKAd;
	arc=none smtp.remote-ip=91.218.175.22
Received: from out-22.mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69FB606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OecvwKAd
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gHeIBxrGfsE6hEnBgs3KKPmQbedRnhOwdREL9sbqbIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798790784; v=1; x=1799395584;
 b=OecvwKAdfvnMGnep0NRtztWNKN7dClNEud8j60oeYlaCvqrPwTTkRMxsTUPXiuq5UFAT9sdq
 qqp/XBGaWF2pLTJVgQmGn4n8MA1VqAWetkTbwSinrGO+uWJQlBpBby/Q6LYMUtYrVu4f/ZRRpbr
 9GHQvJsr2oTjtwdczH058s6U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a110cb01f314f32e;
	Fri, 01 Jan 2027 08:06:24 +0000
X-Mizu-Trace-ID: a110cb01f314f32e
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet: Clear changed namespace list only after successful transfer
Date: Fri,  1 Jan 2027 08:06:10 +0000
Message-ID: <20270101080610.2691-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
References: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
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

Hi,

As suggested by Sahiko, I have sent v2 of the patch with the "Fixes:" trailer added.

Reference: https://lore.kernel.org/lkml/20270101073834.2616-1-sreeraj.kurup@linux.dev/

Best regards,
Sreeraj
