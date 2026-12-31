Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703208;
	b=lNdeRIB4D7l4CTAakD71/pFQ7iLvsYOYdLwY9Osff2u0Mxv+l/7d6ZJC2nRcwyqJh9Ty
	 hJVTPV76Ru1hQu/USMrbsljnhsPcNKaHQo+uGGB6dkWGO5XTQLcYlC+9I6hVfxOZsa7bY
	 lJcUVTnhBpj/AAqbPxWzUvh+JWasV5ol8IoYpStDdQumvDucslY7EUDdxAfB4AS3a+PZZ
	 xvAhgNaMGZhPNfirBF2rDPY0xIinJSV4ebC2KtrltvLN/cQYYNEtAIiIqYYHt9+lonGs6
	 W2fR3fc5c2NvpVRTHhhMwf/5ur0ASnRWXWnhSnNMRKMsEgKJWHRNvvMEOeng/8YMelg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
	b=O6wHSWtrX14IQGOdOgDDsZyjiYuzI4THtV6Zfd4uCSb1a+BVdl2jaQSw+N3R7A4q3E10
	 2NQq6v+jdPXXge7Ob3OnR+Cyi88c+x0RosqOvIpJrqd3L9r+kZXtgHP62awDYLzCnYt6G
	 lF5c1RG2jxq/r6IiNbN6mQ3EGmvYd4XuLL1kcPvF+zrsjzcbfkZW+2Mls8+vfTtDAAdrG
	 biE/w1Wv+xyQouWVT1H3bSJ3T7xUVGyeLISD6ey3nmH0thbWVPvwmYkTeW8OuEvLu+rWB
	 9w/LNfrV3WwTok4yFIKRNNoBt2REYaL3gv4bmImyQr3oVctM1RG0Ucg5WbJ+cu1jKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2p5eQVx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5639E606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5639E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2p5eQVx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso5043647eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703207; x=1799308007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
        b=I2p5eQVxdKhtiLSkpWeLprm4Y2hDJXomLjGiCBu+FxyuHcn3VutkCg/bsE8uSu/H6n
         YpPw+cbcvvNkMo4jl07zdHHK5v/4xDbKevrpw1lta3sobNFcwIPEdeWDtfBZncCu5LB2
         3puwCBMUivI+ilP7wbBo8cQs6CLIiV61i8V/+VsP1DdxUayyfFVCK1zsXpYpkfTF+rZP
         X7jLX4gv/suGZnVO7d4pIOalWMA4vTRVMWZKrfT6PAUMkdj+xH5MVPIypLzRjAWWOTM7
         Kn9GPucwOyyunfym8MCJPFpeqB4qKv1/9++FoQFQ6WjbCyLJJ4L79muyfaQDJFL6sQv6
         HbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703207; x=1799308007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
        b=SYEaEFe0pq8+2jtni1r4QJWh/HY0wnlJAUc5jhLCqJ21+c1PIyLeL1lwdjJUG4mdKo
         Fy4/jC4fSGCckpjARBJ9qUfR+MifBikhtI4FMqvPSVX4A47QRb+lI3Q7mpBISMHY8gHX
         7bHwmn1HvU9vBm8b+YrPw7i4VvKdrIwscuxse8QmdySJVnPdYdstEf+qBccZd4StII41
         6T6aF/5VZg/zIIfR1pPbydT5kH/QM/HM5kKE6pMB3Q15yWzVVnLmf0S9MAQxcZtsWg+i
         LCiG74k1zCoR8rKQ1VXY0ONRlG4wmT+TVUFS9Spr6gDkofIK0VzWUtWfGPgF6iuq3ARv
         AGgA==
X-Forwarded-Encrypted: i=1; AL+hErGf03rAzeg76L2Ola1/gLIZYkUiCpS7a1JCLpWlRmenFYEf24Z79/V+CHXHMfcSXDnSDLQZN+9GE4DSlMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq5mbB1/8S+g4/N4s15PllPC1LyGmrJR+F8seZ9jWAOm0cbx1P
	+wcqAuD834ZBcGlGwTvjaCRVHp0conNN0nxP5YsxO5kUy8ATRVnvF2w=
X-Gm-Gg: AZFdTZfrL/f7rhPqnw21iwQMRcUQp1td2mqJdNiO3GbyKVvCGoJDQMxeThLiWCRkbqY
	nex9ih/V7hbcN67NVMDLOgvUrjBUp2ushmauj3iNpBsqcRJKIVgGJv2+7SgARtNgaFNiEIzJjTA
	DsSY2HvrOuo0QFjB3flH4/e92ct/wIeNpcYsCgEfVUBxmg6AcPXcxQ0irxF67RXwUHBor8He7O8
	MaGxIsDoRMnQEmbDknMcDb+QUgLBF7y3tgqZujLVF+59jkZJ/ontUpwiKhJTXzbuUA+STGz4FLw
	oaR/s1u/lwjWjrfY1pR/bUtmAqbQu0NMxxSGKX8LqKYzPNYY4SdQF891q8an8N9k03+MoE4sIo7
	OxTqxnLN3dCPaLX+sU6KVqiMDtCBnPBan/P5pzuKhd2TTzZm/5UNhC7gdhlgx9pC8hBEMAWAbkE
	qetwx1x4CGkIKrmwPYGlxeswDKP5kmkNkFSVPpYjmFHM8PYwKT9i6LmJz4wb5gd36s06PTBwVwT
	8QjCMuHjIPvpDmXPqdHnd67u365SgKvzqBc0/Q12qcGVr450kMutnRE09EOX+O5ZpVBMBuNUJWJ
	EayYwkA/n2xBkJpIrEasaLJ+cVWRpWTwZE/B1tARa+CG3KevLiNvqAxPl/S/qnnvfPNkVWxUKnU
	uzpvCIOb9/8gdK5SqBRiVRuHdYRMiT+q75A==
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr46252113eec.7.1798703207228;
        Wed, 30 Dec 2026 23:46:47 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm116781709c88.8.2026.12.30.23.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:46:46 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] netlink: don't let a socket filter trim broadcasts for other listeners
Date: Thu, 31 Dec 2026 16:46:40 +0900
Message-ID: <20261231074640.2739512-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179857346304.2435140.7252194520348017692@kernel.org>
References: <179857346304.2435140.7252194520348017692@kernel.org>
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

> Does every listener need its own clone here, even when nothing can trim
> the skb?

No, the cost can be lower. In v2 tx_filter() runs before the clone, and a
clone that was not trimmed is reused for the next listener after a failed
delivery, so a row of congested listeners needs one clone as before.

The one clone for an unshared skb stays. A filter can be attached between a
check of sk->sk_filter and sk_filter(), so I don't see a safe way to hand out
the original skb. The changelog now mentions the extra clone and that it can
fail.

p->skb2 is still needed for the reuse. The two pre-existing issues are not
part of this patch.

pw-bot: cr
