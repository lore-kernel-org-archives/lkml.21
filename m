Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894135;
	b=hygqG7sCbys09mTzkwvTYUQmwsYtm9QPQXT/3vuw8sEJdtjC1243NfmvZRkuvu9r9dVY
	 lLFj/j0Mmf7fdnGAKMghADfCGLQ8HblZlGLEbNN5Kq18L1GPoLz5oQzrAZaEPdnCNfpII
	 f1/3W+/Z4xOrnTn+1s1k/IDitSCqIeyUUpl+yaYTOmeBzsZTkXGhomEO22LdMnO000t4c
	 JBCniQs6/G+b3nQ0DyOy7QljRnUORP9VJGIhlo73tJnsfzU4qOIgho8m7ttp0Yn6Fu9+a
	 xDLl/iEpVdaMcY1DGWJjYi9cUyBZjU61lKb9czGIncvG3o3AF4h2NtYhS2Hv5lGLbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
	b=tNKpi9MUN7ojwG0r6V2fjOKLF7mPcmRMW7twwB0ekmeFQ1Iz0q1JjU3q44VEYrYBdEW+
	 JU5SKmW+gQK0AvRdFT2EqtHzD+D2IrJv/xg2l73ed97RSmY2REYTsgQ7TZHXPhh0zquE1
	 JfdddXoSGdc+SfjlQwrYWNwSG6J3AS9tja8xzobMiQCewaZnYpe2grChCtJhO1HhiEkdr
	 //5wNq7wx25NI6W5Xw7xo5rPJn429hGdsug2fkJpvZLEfWRS/YixDQTu4LoHYl0V95g1A
	 4w13TS/cNxVx8JqxR2rlHZDc4vYfyxponm4OnOMIKFxu/GThp1mKTgqqILO5TYQhzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Sryt0GQf;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADFC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Sryt0GQf
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-18818daa3e7so412900c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894134; x=1797498934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
        b=Sryt0GQfjLAB2ioI+wVp03Z3bqnT3x4uiNdRyPiX/YhUEuXe2aZ33Cfg0o6Jl3T5vZ
         +YohsFW84R2SogwWYH7HyL173KkX5wWtqAsgiZSgA2VV7tcAbY4qSQ8cVOyapXF+KvoD
         eR7b7xT4BlJ1ckQX0ACR0zY1vspDaUAnU8wJ06hPebauH7ruSALPzuAhzSFkWCiTUAVI
         xk+EeBV0oNIgLXVKLRaJ+glYiJ8ZNtLDSSjC4qIJ/DoesXFb/rHXrJ3vBjv8idd4yS0k
         Idlg+6jnA8LgWccyARhTV7z1nOvWq0a1+7Saz4+IySeJiuGAUQzbssCSc2y86NODN38t
         r8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894134; x=1797498934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
        b=CsQidMsEGEHg2ZscDZl2ZkTkuvICpEvJWJJgcN/ZDoUKEkIma3QhtkQgAxqouxYME3
         Mc2lSBVAg+m/xnPQyt2SRGJXG+VBwCbg2RJb5/F6tddfPsj5fYlvPAukou8Emx+ZnTFF
         AMxAllPdH/9zfDMhtewE3JqHvoSOktHb0PW4TMkFv3yyEkGB5bCCDfZ894FUz/4JgSy3
         OSAmRKp9+u/xwVfVhxrg9V6B4rr7BDNIzdHBGJePEnbe7SHrVOTkv83fas+NWNz+41nr
         lyPMu19KU9xNz+xAiToedEsf5Ce7++UzTobw/4rxEmFWDZx9kFvfvw3XOwre7kRkLYXh
         2U8A==
X-Forwarded-Encrypted: i=1; AL+hErGLVCdkz2YvQ55ld7Tmo55NVYXn878d7u2DOs0QS9cb5Gyk9dvoB0VI095/tE6BVMDIQGkc22CpIoWNFfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVJhM3eC2T2RQjTugwrAENuqozCi0LiMlYXBqXePMch95A/D3C
	EXQBQ3BFTCBGHuPWD4zcCHbeSarm5IWisuXt3oW6Xi5j1amhxmHrjwq2GnGvd1Uu8UM=
X-Gm-Gg: AZFdTZcNtlgbtHE4GiKeZVGlCXYH6p45K7yFoPnyBXtbVT3YRlYiUSn9zffpSYdWOn4
	98FVvZGbvzVkGIYWlORIFLoZwqV8v1/99A3PsSVgK4NeVJEEB4vS0NhUHq6kEX6ZzdsgFdKOGwJ
	XsRb3nHkOkKjiFfgipMpelMb2YTWs1rYFRv4nv+jZRAZjCv/dcQHAv0hGTw9QZHTyQycz1QM6DV
	jORFDNfbL4sbEmY6xM9hbIqwTC6bwMW4RVc3Ik7n6Zrp+cG0TG2/944yylZWe612mZki0kmvZga
	dMD4QUB5IZpjrBSu90ice9dytHUfQ4dh493blzF6+x3jB0bYKGzULR0zICAKADdbbVS7yDniuSb
	bsibFX9fvTjez5GlWdwStyW/CHHDP42O6TZ9U0bpoAbeEp96kk1i/0Lqs3QgB8wq95O1Hl+VflC
	mg8tBGCsZS2W07gFP0kmm/IeMLsLzvF/dMNWdoi6Og/9f23YxhrDUOBLzji5na2qCZ/4wVFTSuo
	xru16LY175CmMCJOdM50/n0z3Sr7YzkR+naG+QuwUP73oCYgA5K3AbbrGLyY/9D+AGRAhXD7pKf
	RozUaTfICiNbtRL8JFe0da+hZRMWfOTOOP5DTbaoAN+RUQKrRNZoRhfI3GxL4ECD/lg5rGBDd6C
	NL5+xSDK/IBkshc3tLTzSMaqJahg=
X-Received: by 2002:a05:693c:4154:10b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389ccb89f9emr2205849eec.6.1796894133592;
        Thu, 10 Dec 2026 01:15:33 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm14614290c88.13.2026.12.10.01.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:15:32 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: pabeni@redhat.com
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v5 2/3] amt: bound the source-state work of one Membership Update
Date: Thu, 10 Dec 2026 09:15:29 +0000
Message-ID: <20261210091531.4033687-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
References: <20261130095059.1301582-1-omar@blockcast.net> <20261130095059.1301582-3-omar@blockcast.net> <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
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

On Wed, 9 Dec 2026 11:48:33 +0100, Paolo Abeni wrote:

Agreed, will fix in v6.

pw-bot: cr
