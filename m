Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056364;
	b=4uh4kbp3gcszCWyNf547eZHV6B4zeA5k0dZKTdqs3QJgaoNyZR4+5IFWGvvqUGHlalZO
	 aWm5OLwmWrapwMUdOpBd4G8C200rbo2rffd/lSZ+DmNL9+8BhDR9e+7RooIy8n8YqPzAL
	 /xGe6SLzGZuzVvsWk8Rp1dLZBb6QT08T643bbyWX3B1kAyjk4kUY1n0/jzckHzeyYz7ET
	 3lQ7Su3dsUuf8TVMjX55JAWPuf4oK4cuNXvJRXykNtmC8hwPCQHmMWgPFYPDeCJ8+hsrR
	 1fzv5THojtwxGwuoVjaFSrCM52l8K8ZRL/EuKjobY79Q7s9ZmS1Mshf7yRqffPZyY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
	b=R40kvGh2zO/OVbsvOlUrZcFmIZ8BWdcKXBwDp/amTd9cwLBX2ll8+vh7H6BiwxyWCEiX
	 jpDABnjy2ecPzQoSoNZs3FEWZiBP3NNXYozA8OhScArc1dzkP5ObbGte69/0nmKX4Wr7L
	 DZlEW42Wk2YCRX2RqyvqevGE5U+dX/B22hPRIaW/mrSzKmgflqe+QeMopBT5EEqib29xa
	 b1GnBChS2iNUBka1MdXs1jrUspqJiNNJPWyQo+rxAsxg8q5PnrkvvcCMK/XfbjfKDnnqZ
	 3X/EprkzeXk85bz2x69O9s6wXkigD58qc+64FIMZongUEm+qJdOUR1rp9v9mqqBt6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elnyoZ2A;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24E1606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elnyoZ2A
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso785486a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056363; x=1797661163; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=elnyoZ2AM0t6GzquHRFj/qMZogJvn1+sexcb6+q5IhwrPSCNPbShnf6Q+8YN0xGdMC
         2GS2/JkmkdziiAsCUpjex1EbVpY4EosEHQFj3plSwAX4PQqsyNobzrMA8iBz4WXPRxjs
         43tvGLCQA5/LENJkEUVkEmlEgu188K3SfnXdRWjXmlG1il4IFyrg11exMwu5fCyniJ65
         RoDes4IZAkgBX9zU/Z5FLTOsA3VuMNzTrE2GPg6C/uMqgHZiD/ZKAL6O9j48YAiwZh86
         rEk7bnYLxot+EGtbyCyIDq3DeFPTtGfaU6XF/QUaXqgQsRGeHYzCqTFQUhPmRQteFlPx
         O9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056363; x=1797661163;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=TcqepDx0LMBFvrStD6DSmPcTdAL4AymiLABouHdfs4Pvuo8BDCD8Uo02hZXwZaV9Or
         QV52daqv4lFHO9/q7hR1m4i+gvUTuUfLpzGXSh7iySVWYTTTylYjMBamsKzErvdum8+j
         AS3ybehKR4s6A27kSPvdJocbPKKW8Yqwl/DLm55dv0VWfUMmphkCgLgacz/XHvgNwO6W
         aC5X2DuMQ7i9b8/4Uw7bJTuwCSkBS8YjOSFOgtj4+/5gS/zNGJEowpjPueLpNG+6e5XI
         +SA2KpqcFP24uVEWtwCCjE0eKNPYUuM7d2N/I/RIaDdttKpc9CTx09SX53MFjIYoaShu
         LWWg==
X-Forwarded-Encrypted: i=1; AL+hErFkxDEs3UFSanNJHBl26ySddS0yKHH5j/1TqhUr2RA4FqQCVPRCFPanq7lKAALF+pu9S178NBV+GaCes3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEucKRjkbFAXctqmit1tOHZyUNd/tO4191ATdqs7Ji9cPqPncBB
	2SrCUCgcROw8sKfA50BiUwkMCfQzDfW4JgCE8uqzk1OjuDIomFKkH7m8
X-Gm-Gg: AZFdTZeDW89U/T35UMqd4kFUc13bws9i/yfdJX9ix4woCtOEDX+D2DY2Nn3Sp8QDymo
	5urcUmI4XtuBobsu+nt90elsO0KlG7wET1IBppOD65u1cML30CKBzJ78GeyjmBzc55b+wI3Iao0
	9V6mg1R8WYrlVLAByPpZER2vyM9y+Sr3yqsnv6w2hSfAjcdsNulsxpGEF4AzW8Me5lLTu51lMov
	olAvCJJUIaNUo2RSX/KLLnMd0wG/FhVsu7M/ufFwtXiIhDW+ejafpN2zg4rF1owpeuE6cLL/nUS
	Pl9JgZ/kmAOUeqE47uJcph2xP86e4lcoWfl4EZHstub9L+5u8oJjnGzNun1tPokPKg28ZjswwS4
	CrmpjUgWqkZ+xmBIYVsMFbGYzRuXKOZU6Klj4vnejEx1YDPM0kOFAwGwB/it80D05CXZq//YkY1
	V58WxDeenHoOSvBVDuuBgr4H29D+ugAq9ap4hVttSCRnpRZm1jOyA59xZ698u9XSTNs2/JgmDpC
	Ha3aIJ8GH2QC+gbcdBgodPtrd+IqbXKaH6tI1yrMbjUIFBfakzov+Do6abTfdv6ak3DgJJbIu/R
	TIQ6HFmCXqdtMKNXCO/yyuZDEg8hUqGCxkZGN/+f40jKro5JyQzw8ahkvgtq+41lwKz98LgBXdA
	sPzNupRCQ2SCFFF/3PkCGu2L3
X-Received: by 2002:a17:90b:398b:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b8ba6b834dmr4291084a91.24.1797056362963;
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635065.412186.6167219179164990146@gmail.com>
In-Reply-To: <179690356036.3148.13891591782729937713@kernel.org>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com> <20261207114906.2893788-3-shunsheng1218@gmail.com> <179690356036.3148.13891591782729937713@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.

The stable dependency concern is valid: in v3, the prerequisite patch 1/3
still lacks Cc: stable and the dependency note in patch 2/3 is below the
"---" separator.  I will add Cc: stable to patch 1/3 and move the
dependency note into the commit message above "---" in patch 2/3 in v4.

The other v2 code points were addressed in v3
(https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/),
and a subsequent Sashiko review on v3 (<sashiko-outbox-262634@kernel.org>)
identified additional remove, WoL suspend, and FEC_TCSR polling issues.
I will address the stable tags together with those v3 fixes in v4 rather
than reposting solely for metadata.

The broader PTP-core enable/disable serialization remains outside the
scope of this series.

Thanks,
Yaohan
