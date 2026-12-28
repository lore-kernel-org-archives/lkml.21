Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482260;
	b=h7XHieOvP/oYUG0qD1AIT5CZOI+ipHnwGO8w0u99Idti7sIV+LvElzXV6F5AOABtpkll
	 FqVA/j8ayJiigKH1jTcijUw27ZUGhbBz7lqXfF82EZlG4w9u1YXNVqoTXOvM8qsHuokuI
	 rGb8KrN1afINI7Je0esUetSjSBfIVu1xgQX+TUUHsu3lFYfUFQCXSt7UESdMAADaJNhcJ
	 26HcMGvI2uU4t+OUJz9Uh2f3dKZF6lCWuyII1IzaQMGBjs5DGATQXAva5ehpxPZkeV9Jf
	 oqec6CcAG2KSB46e+u1wObYKGDUX8hbT90JMZwRc1/2D2cdEwoimsVHELbELA9sJjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
	b=fvde0JymmiwEN09nw/+WuSF3ZDufrbKcz7bUF/ZUxs+9fGhr1djDVsa5oxAwPpRaYGuQ
	 DiC3IwoXHs80zQwrSqlxC4Hv3r0emUJWvnxEFaheEDAPblziHT8cLk+Z8uWcw4Q+2h+0z
	 4ZSgn3TZBmodadERvKRs2ufYQbXZawlNMIQxi9iXjXrooiyv5dJfIVAh0FaYZerKk/loB
	 /7H4NgNuxqreIqwonpRP5tAg1ujriPDe/xBpMap6fHtoS8BAn2s1itaKQ81k8sU/i10I0
	 74V5IBNQqvSi6yX59yZs3d5gxqSKCk67ToGbedkIe5y9k4vxMYZ0igBo9+p2ZKxx4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwR7SueP;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603C0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwR7SueP
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso722651a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798482259; x=1799087059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=rwR7SuePQZDhQuzdB5bAdvtaDFV8XxSd2255uySVGkeYrSaMXFJe1MTu1zUvyTYjun
         mReOnY3Xc0lymrpBFPcLv0xco8jYPKn5kM8i/tIhLOuOJDAvUdKetXE9gZl5g7X+s42h
         zk35yRKU3DJ6NvD7ld/NuDmB7MpTti4Oy4KKoAmm3vxCxA5zG4oqkd3Tgj4vmoE0fmGH
         IB7uTG6D7K9pSqFWj5e+gi27S+mWdRS07xHa+mluRI4o6H3JJRnbAhk9wBzuPUBGCs4v
         bBUk4BUE533c9j7fbUcf+yosbSOuUvQvHbU96oLBXPToEfalT6Odp3huR2eAzwfNzN73
         ruCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482259; x=1799087059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=Uo1hHBWlRDAVUabAkdnCgEIzvhaMdM/NQxhsAAmQdywJZ86i8/CuQ5U1Hh3HvLgXlk
         Y1KvjUYmquijS7FSGiUCoAwfexnE/9sc7A+BTtSNzEotUbLLVKvKsLDiXkG4usvf6i+A
         OW7K4r8IG6c4phneGi+6t4cS4Fjq0Cr5kiAgzmGIi1gsHtZr0AfQwxZJluvy8RnA5vW7
         Dd2lHHBNcefYhbcbAvTXnUsBJ2enaIYcUoUh6ls9bh09luPdvXtH8bTVQJ7ssHtuDoPf
         Rb6O77iY1endo/DYfHBa5v7OxNFaY5OEYvx5m8K12AEAurIvsszrlxoLvjqfSxd8MKqM
         lByQ==
X-Forwarded-Encrypted: i=1; AL+hErH7tyN/vzSTq4RdKF2uqHsPbXvEQ7YRGjlkOphKtsi1lk9QbjrF0pbaaco8MUsUcZHJ+ggAdQZHO6vCB2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8rgnNyj3GYpEdwQOkDOlXlJA4VEkJD4J26qPqEKDx0EWckbfC
	RUmel9VuHEhnhXXYB/BVdhszloRtdoTEeMm/fODn00VrAQNa/wfR9T48QNBKBtj+lw==
X-Gm-Gg: AZFdTZd3SQ/ZD0Jb2iZlMaK6iTW1htIm7oneJUvfv+kizWxa3l3Rt9RG58HIuI2ly7M
	gw3f5YF7WFUr2ecSyCWeIxI+cZy8+cLqBIGRD8cecwEW1SlEXk302JziIdAMIh4qwFWZCaF6Ujs
	z/iQK2Ly/6svAo9/ZVOUoWOJRGq/DAspCz2lCfmPP8ymRpR+GCuMNMyhE3izJLq/mfk5HFljveE
	Gjk3gTmJKQCOIf7Q5xIbblmZm12eCFD8JA+C1N0/AnXvDqqH/WbdZ9aCHuV8dQNlsjwKNeq7gJt
	VrljfLRuG+CWyPFdhn9m4QubBIAr6w76urX6AVbQXATZsZPmQQB7xhKhnSdaxLnJQz8D9Wqzog8
	Ib7mxTKWmE21m9v6vFKTIQ0oWBLTVFnv47Paco/wSmSvaqQpI47iOq32hprdXDYeTiQwppk+mb0
	HeM61X1qAsAAjW/j/9Xn6G5PgH4cXMJhOTrLtqRiEZY7VKPvj2meaRzTJOcxGam9pS+XTULefd4
	Wca3BHm/7Wocf8srC1O8GoQ+O2xp9iS9Yjxvi8pbqfYR3vEwGi4y0ALlj5aNjwCBz/FlcxTnQW+
	+yefbo/t54u4D2ZWIYxP31V835wkOfTamk8b1seq/cLZCn/+c56DVeP2P5LsSpLoF+NEXX0cLkL
	+gKRPpsmU/gog2AmmuUDtJTF5Ys2pyxcefFarTwZsDm/EZQQ+JxtfCSAaa0l++CzrkQxSRZFT/E
	Ey39idtJ2gMRLZUANBWeIcMEkVOCuaCw3BQh9B7dFHqBHEcoN6k2bR5L814iF6QFIt9TWd4irdl
	VWHR3PB0jGZ4xp84+zzYbvcIqJ4IO3uCex8YBntjNwIkQkMGk2HAa5Y7k8mjuOdv+0RMeMwD78Q
	o2vF/vwkvqNPax2Vt05jnn8gY2LiNWb0eI1AYsQvCpnyd7dNhBoaJkRz2DdVFg==
X-Received: by 2002:a05:6402:2423:b0:6d2:8b03:9c60 with SMTP id 4fb4d7f45d1cf-6d2ff9c76c7mr10436197a12.17.1798482258605;
        Mon, 28 Dec 2026 10:24:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm5433344a12.3.2026.12.28.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:24:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	aaradhana.sahu@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	kvalo@kernel.org,
	john@phrozen.org,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_vnaralas@quicinc.com,
	quic_msinada@quicinc.com,
	quic_ssreeela@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_jouni@quicinc.com,
	quic_rgnanase@quicinc.com,
	quic_cjhuang@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_murugana@quicinc.com,
	vitor.soares@toradex.com,
	aishwarya.r@oss.qualcomm.com,
	reshma.rajkumar@oss.qualcomm.com,
	ooonea@gmail.com
Subject: Re: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Mon, 28 Dec 2026 19:24:16 +0100
Message-ID: <20261228182416.247483-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

Julius Bairaktaris wrote:
>   wifi: ath11k: send the queued management frames of a removed interface
>   wifi: ath12k: send the queued management frames of a removed interface

Please do not apply 13/14 and 14/14. The others do not depend on them.

In 14/14, wiphy_work_flush() first runs the works queued earlier. If one
of them is ath12k_scan_vdev_clean_work() for the link that is being
removed, it frees the link, and ath12k_mac_remove_link_interface() goes
on with it.

In 13/14, flush_work() can wait behind reset_work on workqueue_aux with
the RTNL held. reset_work waits for a restart that needs the RTNL, so the
removal hangs until that wait times out after 20 seconds.

Julius
