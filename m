Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116786;
	b=BlaqI6btJetAjh2SX3bTlfQ4M78bQS+EL23XCelIoDuVjWubBCRA7GM1b5eBWFojBnyl
	 OKqXyfxco8svwWoMYu6BGn5rMItn8bNGZS+dbp3A/UPiQ83CQQBu/9ILEIZtTWvYZHV5g
	 OBHwfqpHkhpB7aJnLd8VlHpblBbcc55pgS5F7k58Q/feJuep+WYHcdYKQ2uoAEMcLYgoo
	 X1ebuVK449EAVIoqNqcfBYxlaj69B6FsN6GYinGTbkA3qKFE1BadsJ1eZgXtXJifOMLRi
	 o52cbTIbUZLoXMhNgn38yMoSUotaFbag2O+EL6X3LxEsdYgpe3L2NlvrHPwXYBEFx8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
	b=RdHuWyPkeautBfdJ5SU6Yq8VB9rpIkm4RIFjGdMvNgZFDo1OoU7MnkJ+Qg+4OChBBw/T
	 JqJzmiBvG9IKSCQ5kksLY1djO3Q9Ii2T06ENaUZvqfWJCMwLUrrp6my+AQAUagCALWtSa
	 rSHbqJkRbSIItBJGp7clChIgiOJ3o4rmHnYcsGMCRvgDnX7hSFy0HOlLurvOgkFlUa3oO
	 naelAOOVWdN9oFx3wV47PGeLZGTjfAfbjSNjht8zFJQYOlNu7g03nZm9X+RDH55/K9nCd
	 MkrYxcLWcQFNwxzMh8bxf5jI3QEvqCoEzu5xr8yGEI/RMUq+NIy50HBn7diN5jr8vxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVAKyIz6;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D3F606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVAKyIz6
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1721128b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116785; x=1798721585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
        b=pVAKyIz6IzlCdPXf77ZVIIMovHZW83/CxYKGdXuMXSlNmTnxvxQ9gEEPPspjlGWkZn
         4AZL43Zb7b9MpchzMUlSp6lpZaVqmoecnrFlbTUt1EEeNZ7RquiYreJ3dApCKECUO2fQ
         w7BtDz3Wd852hMQSGhKBsG3VDSEHkbYVo3HeA/FqDz5dRczKx88uBW370dn0uIQ+ocRg
         qpg+whVhAdjKQjmF7m+vuAnjjelNf0kLldady1bFfL/B+0Nt4sVjJ3wz5eL5QBNbYd3D
         CwoNntKjESE2mbjAgC8CfGOsfs7AHB14fH+oy9iWERIyXp1tv2jJBByR3IlkLfebOS8/
         buMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116785; x=1798721585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
        b=ad16YUoGXGm2ANvHgHvsu/pDtFYoItqvYbnVSTgb8GPTr5XsAuNqeqqhq0HUg4jtQ3
         eGpUCCGj2AuacdQl9thyZAgo4NjvU5N4m7WH8GF7X4p22znePTSU8PoWC/XS85godzHz
         9wOLVnkJNBQRQQBZrMkr94gIdayd3berqZKO3N9KhinlOSbdcr1TgKQkYthwXXxdX0gR
         SVgoWCLM6V58FJQhgJPmj6pOQYDJg5UlJfOiqu9kueRXNm74zs1fsa94t/CPSDde/hEj
         480IAgfI3q3Fu/1Nj2OfbC9jCjt8ohDDvAcRvx7qBFBfqd/n8knU5ouncrCf//rAa3JD
         FI5w==
X-Forwarded-Encrypted: i=1; AL+hErFhPlm5fOY5p0WiOF04SnZ+xKGVbX8ZNOu3bo/LoB0wMgHegcq1jOIAenG5kVWM0BHSx6jIu9zcNo20Ivc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcOHMB4K74uPyVPESBHHrR4Xn+WVC48FbH1ndUV1flkSmunGEM
	jSP76Du9qhebBw269UmOAU6IfaroD9KmY1IvKbTsNpuVBE3TtboKucA=
X-Gm-Gg: AZFdTZe+PEG2CI5a3R6iQc9+VeIQ84NLBzKiJXbC2nkcW6T9XM5NeXxj8WBXEHhzXco
	d1PdbMA8nYi066i6LNJ5JTWKJLZ+te15j7W+xCfEqAcJCv6SZyaQqCGceK6ElPVCcoHnZ+/Qb1w
	xHwBJrhC7BVOBMlw6DVr7PjscN37V9URf1S+vTQWXkLBFeE600qiG9OEJrF8WLjwYDqW6YDXETi
	qIjnBIF1QMe1o7yherqYqoNc+u/UybiIc5uFAWGziAR0KGptbNjgE7pxSX163ZtgyNxEHWbu4uh
	2k7PXqSX1LZdAGs7dt05P4LrHeiVbPjWQTNq/Z/J1n8xw6HiJLfD3qKqJey1cTXvtMSOQElsqUE
	UX6CKhgoebKsrNRo1QE/Fq4B5xM4wKuVgB1oETpLwo/y70NyVBqHhr842KbCA7pybs0Y3tBazZP
	7nMLXCfH5EjAKdOFy2GJUEtQtsmfTurCwxqgFO4dD4Ir8VvTYlMfriQyJbMOioBK3pFcThUQybJ
	iFx80Y9qlCBp1nl3NyE/Iva8sMAG29xDfokfx4QfcrHRqtN3Hqj4etc08srum0bGNTXevjJRnIP
	59q+3Ki6GIcQYX30jy2E1133nV4stpNsWcfkhXFYS2fW28xNG7ExlP4W5H0G6sk6izwn5fyHkbb
	E3Fs/Y+RltSrV
X-Received: by 2002:a05:6a00:1797:b0:8e0:bb65:6702 with SMTP id d2e1a72fcca58-8f274c08909mr7551739b3a.5.1798116784952;
        Thu, 24 Dec 2026 04:53:04 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm12823500b3a.11.2026.12.24.04.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:53:04 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org,
	Steffen Klassert <steffen.klassert@secunet.com>
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH] xfrm: interface: make the skb head writable before transforming
Date: Thu, 24 Dec 2026 21:53:00 +0900
Message-ID: <20261224125300.1460537-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224104519.868666-1-malhyuk97@gmail.com>
References: <20261224104519.868666-1-malhyuk97@gmail.com>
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

Please drop this patch. Julius already fixes the problem in
xfrm_skb_check_space(), and I missed that series before posting, sorry:
https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/

With only its xfrm_skb_check_space() change (from v8) applied to 6.12.123, my
xfrm interface and vrf reproducers no longer crash the kernel. Without it both
end in a general protection fault in skb_release_data(), run as uid 1000 in a
new user and network namespace with /dev/net/tun set to 0666.

My changelog and my earlier reply said that KASAN reports an out-of-bounds
write. That was wrong. The write itself is not reported, only the later crash
on the overwritten skb_shared_info.

On how this was found: an LLM-assisted code audit looking for other places
with the ipvlan problem.
