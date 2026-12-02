Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230366;
	b=c71hqPtFXqqmtliHrNiACbsgVXxq7cR442IMwzAHTLnlOLAdfkJaBkiaFuvCSFxJgyr9
	 FyHF7eS1Rr5ylaEmmrghUadBvHeP5e0Yh0pXsKpqNs11zjo59JzEO676LHmbk8aofzBrM
	 3tWQdTys9QKa2SmtmBG5aPr4AM1IUJJayqhYyBb2rp2hptAxN8/3+uH0g6tXLNc4+Eo9N
	 1aSzg8vxd8joMZ02YQOPPy+wts5hTvN/73JMKm7quFZy4gOc34/MRliVBseloD19uGDr6
	 4PpPG1W/GVzYeH9NJy9dE4quAQeR3mmEHJbh1R0pXqPx3SOC2jnE+A6gRXWgCv33Gqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
	b=t65IQM/wnYL9BQnC+nQUYXqxfxI5l+DHt/BICMumBJghTjbjxJ8ZzheEnnt8ByEvd83l
	 mimr8LJrZKXzpEvJgJfFGk3Oeayl01vj4XFsm4mtHBdFVKTIrIVbEzAR9qVobRr9eCciy
	 oO0DehP3cQs2klTyI50E+3r6dSAIXY7WgjiJvXGE30B6wTsLgjc0HTKUO/0OYvPntrYIZ
	 bx8KKi+X0J7dZCz09qRBZuGY2fqbal60mIxnRnML+Cu35m6Hl8aVJ0Jr597BWVnECjyJf
	 e0wrnGZTqkd8Z2+gYPPPtoIJ3txJgx7LJg3AUZal7FUsSkIVpx0YwyzlAsY/hUFg62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r0N/86jD";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1CF606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0N/86jD
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdab938dc83so5252088a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230365; x=1796835165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=r0N/86jD17AaDYKJzRY8ptOGKOk9UKC3VOTdkScisjboTQ4HRcwTExX8xPQChQS/iZ
         ZdEOQfEkvmGPr48qTPeuWpQGSNer8QUBuij4WqkEO14vf8RkxjVwMgSEqVXKWW+2XalP
         EKDlEU+n63oLvTLM05AIcWLgWD9QPz1XL+uP9vDDPuGkfHjELOH2CkQZV9dR+bk9C4Cq
         2obJA87Hj80BDYDqtXPh/Th7abzQ5QxS4Dn5JEOeOfx67kwR/2Mo2nWFIfJmAsWqtSxx
         VZ3VuZTynRdP++oYr1EjY7ZOEQ93kHMQNX8N77lkmVHMe39PS62gNvtVM45wcmAHPtrJ
         xrAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230365; x=1796835165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=c4UuH+TATma0Mu/wx8Kk4EC8QTxpI94cs11WK3LLsXTs7TAjVPEoWuv4fQNFyMCqTC
         oXWzQzuHPlhoAAHXNVUjGRcczF685ZEEht12l8vwYIkcaJUUtNWhBp3EOXurMvu1XuI5
         RmgMh9iKKNF13XAwxyS7cn0Nk9VOHXmRsFwC/uAzlLz4ItyB8pV7HNG3+smZRjb/gdoG
         b9PptexnZFsca43OnBGqtBPjoo4q5NBt1KEu2xdp3ruU5RzI0KU1PQFZaT0Ktc2c4qA+
         luVQY5olgVuIgHIvCiB3eREbTTvdPAOFSqyTvqisw+R68JZgwaW+slh8qI7l+uu4pWHL
         Sx4Q==
X-Forwarded-Encrypted: i=1; AL+hErFVswdd68tMEN7Hwh4/0R/cXEUqUD8ykmGF3l/3E5x5D9bRo3ZlOdjs00tUP9aoPoe4ZJGNPT0uI5WMNic=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SDUsyxugRwsdAYA+HxzzKGN705PTDD5/mfinCyyuYuZZDEMqF
	VP2MbkYrZ/6JUoBtKITCQjeA8KahfVRNYDvX8uwjTZ7kDQeGSPbaJKIE
X-Gm-Gg: AZFdTZeFLoqYiE6gXNzlGwM5ax9FWo2riCy418aAWf+unfucAQJ7DZa+bbBHnAHkrom
	rDa3MCMafTMRh3UOKjGZWDbgPf3GxC6a4HICpNzSVMp+BySPEfKgKQWRGftx7iqzviG6gogYGEs
	6RHMz0XpQI20UET+MiWNtR9z4Xuk7GqblTB77ovQm7zpATKP7b0gO8toOlaaneqbu9ck3rLpt9g
	zkHGdgha/cXvlcCtFogh1qfB8Kv/DwFOZXWDJD37Wew+vgys1ZAonU+EG63Gixm9CGqur7r4qN7
	t5Is/syfRoeiv3q+z4dv4JBdSEws4XX739c23s0nVERXN2TmQi3ymayNON1geE9RCrG3VKl8eFm
	sH47yLl2Z7eFr1/C0Rw5h3GMfIzefuAWA7E3ZHNFy5+/Ba6m4S6M+ZDug6fsPQTQgo+Yzq9JNhJ
	U5DhCqAfahcmVHYb7Bmd9fTBVnZwgu6CgZRXH724Ny2APgDIcPFyBO8HV9x2jmGyo1knkj6Xh1K
	DrcxBoD1Celha3Xgd431CIqz3XMiXkS8NQqTKWCcANPeeulqtTRFSxeLrYfV5pvI++GZAiR4Cdz
	sYZlqwCX+9Zv4+Rmu4Vq/4m0iKyahZYO9oK1Bt0wbL595UAzGnsto6MnuPYT9Tej0J1GLSqG5S1
	9dxe2P6zvGs8wNA==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr37607060a91.36.1796230365388;
        Wed, 02 Dec 2026 08:52:45 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm48091051a91.5.2026.12.02.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:52:44 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:52:05 +0900
Message-Id: <20261202165205.749426-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202164342.GI3157946@ragnatech.se>
References: <20261202164342.GI3157946@ragnatech.se>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

On 2026-12-02 17:43:42 +0100, Niklas Söderlund wrote:
> d00h this should have been / 16, not / 8. Maybe add a define for that
> too, RISP_IO_PARAMS_PAIR_SIZE and use that ;-)

Sure, I will add RISP_IO_PARAMS_PAIR_SIZE, and a patch that makes
risp_core_job_prepare() use RISP_IO_PARAMS_MAX_PAIRS.

One thing I would like to double check with you, since you know the
hardware and I only have the code to go by. I may well be misreading
it, but a pair looks like 8 bytes to me: risp_conf_dma_prepare() stores
two u32 per pair, and vsp1_vspx.c transfers "pairs * 2 + 2" 32-bit
words. The check in risp_core_job_prepare() is the only place I found
that counts 16.

Either value fixes the overflow, 16 just gives 1023 pairs instead of
2047, so I am happy to go with whichever you prefer.

Thanks for the quick replies,
Hyeonjun
