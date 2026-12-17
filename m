Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470325;
	b=XMSCf2IxDe0NWZi1CcFNlsLcOFyUhrSuBS26p/f+RVHO+CPxfo+L2uWKXaFwx7mGg2Mi
	 30Cy6BnQlTMVWbDnFx8oheaLqLg8ISsoft4lTgxsHf+Vz5KGHf3WIJNi/YpbfEAeAAMPY
	 y5RLfQqWb6rLFgy/yQZJbBoxGchEra5gPbicL1W2GUdtGOrlmXfkTtls4SWfOsv5jrSbo
	 cAKPzcSgtEhs66eqiw4wpAYyNpQsBfFI3kUbU8gNlYc5hbZAowYh2ArsWdondKdzABKJm
	 GWUzBi+LCb2+lIltxkvSTulG15ZFUPdXFdPsCRkf4Jld9QQcZe15lIYEznh8QMw9JEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470325;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
	b=KAVEGFhzMR41vN8cXhdee0pG8i/SZjGU61vVfh7rTwxqBSCTPpHPTb4tFtOOaGhbpWmV
	 uePNJSOLeQK/ylDzJG0mwCYTveEuO+uj4IxTPw0m+tmSIPYFIM3GHmh1QZ+8cxK3Pl2RJ
	 SGLulbY44cwyharAB56c0GFutAd4vl6s23DvvaYYyJaitzzom8cnksVh7vPir7uXkolka
	 9Dgd3aLIw4OQxRtDTsklIFmS7BXRS+PajmgXwvWCXgcHBaDBBf05bg1MwDQYF1jHef7vQ
	 oPXvfR0C9DYdDxV/OJZ07BtjUF8lnPTwIrjcY+8UsApeV96LGXYCfkt0ZLt1a8WNC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D173606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D173606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so88082a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470324; x=1798075124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=SmwDE/NIDjSuIdetp2Zha5lJ2jQ2hEHQmI/Mitu/ufsCBD5Ka/gjgWPpquvug3EK3P
         0+WoAHYCXl+a3gGFwHUulVCVUm5keECJ1rxN7rc+kO4jYGqTWInpT61BHv114odq04le
         5EigWGJKVe40qZxCsxijZuBWMEWi4DPyOjzdKg7M9ggKtvmmvAoYdqTbyEnokEf8uwYW
         i5mRBrGjYZavHOuRv993pRSqqrXpkhldESD0i2Em8lakGalNVygflFveN98Ax6NtrC0g
         OZZ3nbGsf/IW2eRWi5G2yOdsMC6YjzBccWxrk5vxfY0Wo9hyiCC9upK7TejNA02fa1D/
         xQvg==
X-Forwarded-Encrypted: i=1; AL+hErG20mYfKJBIyzcMYykspmpki4Nt3DCGbFSy3t89bDwuXAkL4dfieJ8YvWbODFrFgtRxge6kGgGB4Jgai1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtBRvhX17UxzlMY/E6wyvKmRlZmxKx9up9zTDUplELN82byvxq
	BvbYvGw4iFSNeuufyCe4Y/wiDUE08dWW4FWnhsFmcDymAAYbaE6a5nzkOtzIEDRcNGfh/UJ3o6M
	Ku97QbEoiAcXkL5ObqMDku2BVK4ELUu4J3C4tgKPVOpVQ3u+u5muLi3szyC0KhthamnIPdugcVp
	yxgstERoeVvJwdPuNBYh/B2wP2hMkaRJteNx8Y+y9fttNrda8su6c/I7b24Ley6JpGVO4YPNohH
	6bJWBuvX29vAYVk6JAr0vQJ
X-Gm-Gg: AZFdTZdBdG1mmGPq8eqMGI2UkMiYDY6WfeWVsckts6dzgDSuWBeHawZEt4jSArPqzzg
	5Z6+JJlI+rU+8hQ8f5fvVRepeSaEjP1iNuLlHQu3UIb6SQS82iPV3ZvnD1IUGfuxmcd0xUdFXmE
	bleroJnwLwpDF26uZz6bzkugad3jpu9xLDxBxxo7qoLTrrZC9qEkpcDVmvEPywFY3Kcu2QTNNFt
	wkkzMi+n0yNhMA/Fw5OG7cNIDEW5Jv5mkmKCpmee7+R07Rmda1B3ELoTP4+Kanbovn9BxD7a6yX
	xQzuW0f/VI7T5bTT9cQt9ooMtMqa/1FM2MKTW62dsAsfyrzf0gc1Ji+uWUrLi9/Xq9JJQ6F2lxi
	jXqRK9NqBe18mi525AAb8hcGupAUGR1opWLYBMEMNVMWQVTW/iNgk3M7HvTgyXr6faLfJzZd/Wm
	B22M4+Q4cWTc/6uAD+hPybfr4L/l50ZBr0AxTgLKk5kDyQsVT5
X-Received: by 2002:a17:90a:b90:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b97017a1acmr34035a91.30.1797470323701;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9511a653asm528704a91.1.2026.12.16.17.18.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c9f66cb38so95849585a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470321; x=1798075121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=WFkBzi8gyIpK00fa/9EakrumpFIOmDPpv8iqkMkvMF5rVH7CCptjy38BfImVm957UI
         ft7QsxSB1eUYgImwjEAvDeOWunskzlqMFBhMnhYd2lG6NH0xpVhVk/FHlTTZPmkyRl9T
         wCrCECqByQRaZVL7JRjrGorek7r4zUdJlbzYA=
X-Forwarded-Encrypted: i=1; AL+hErGuQlMw4Hi1rUks+MyQSBWAWd/Z1VntnZFbOoyhPtCDmGmVvnb0lFv55KSa+Y1wQZFfsRpGdXw6ZlJoEAA=@vger.kernel.org
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369921085a.4.1797470321370;
        Wed, 16 Dec 2026 17:18:41 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369918485a.4.1797470320942;
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.18 0/2] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:33 -0800
Message-ID: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Please apply these two backports to 6.18.y.

Commit a8261bce6559 ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.18.67. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

Patch 1 moves reqsk_fastopen_remove() into the TCP stack so both
functions build under CONFIG_INET. Since 3e88b9edddf9 already moved
reqsk_queue_alloc(), patch 2 removes the now empty request_sock.c.

On 6.18.69-rc1, the patched UML kernel linked with CONFIG_INET
both disabled and enabled. With CONFIG_INET=n, KUnit reported
636 passes, 60 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 103 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 +++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 104 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: bf93d52fcb62fc70dc6f5d1944057b487aed7ee8
-- 
2.56.1

