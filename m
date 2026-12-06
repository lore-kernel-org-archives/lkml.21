Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542937;
	b=sYXhKYB0jodt5rarFoCG9pejBc6qiH22qLE4pypnK2EVcX72tg1HGne5iHvhpNSlpCF+
	 jgHUED/R7QASGprySiVp9ZpIbBqQgd1ojF/xzUqehWsZgjQDPTUBpshc6YZvfedTUALmd
	 uv7TdcmUudiR2BFyGTLJ2t/CBZDJtCtGn95Q3ye0moD6Oy6nRSK6v32/e5xWrRo8HUKFB
	 7dnaUwth8Plk08hc2LFKVbhVo/E34j3U+kwBkAoloW/fou+LvOPrlFIBFGQHmbFhVCES+
	 CoAYv68K+j/by24xNFgNvKagemqiqGl8twCIfkCPpw1rOwizpzkxS0Ir5kbRbHDZR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
	b=IXYCTG8HnGN1+gM7boMH1Bx7M52iItBYZxnPmuIFnWtri6j5Siuh1OiCa1kowokFKGR8
	 xD2yXCu/EaO6fdpMeflcv1Hx9F7gufjgr9yzDTv4Wyr3GQ/Kg7cTT8cyDgtoPkqBXMms+
	 foBZSkSjqtsqW9EUwGfwjjryfsnT4mPS7Ym25IpqXJxkQ1MkmQXclq1V7plTAK5mcGiMQ
	 JmYA6ieci5I02z676ICrSnNTF0Y5o+4jKlKEefJXp+sJP2Vlu8hCOpJ5zE8N/BWI8mIV/
	 HH268bFWeI+hheg0O9dQ7zc9410ySbyoDDGTTpqA83zUQaQkqUf8jyG/noTTQ5LemVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztNwz1kh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB147606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB147606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztNwz1kh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0426a65e0so13385695ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542936; x=1797147736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=ztNwz1khO9b5wgDa6EBJNo1aklaBDl/wA95ittwcrPM71pxf/Vp1SYue9YiuLpre9u
         N/A/6yfYrmFfQ4R/JCNyM3lWLgBVxib+H0a8d071a7nCw7XIHuHSL6lgMULPwhKhDo+U
         gqK7YPXf4ak7qhx7Tu9pSuXPSmfNltXvnEwSG0Q/dpHoCZA4qi0H3Si9v74RkO27UK5Q
         WmodzM3jf4iBzGihGrIElxiq3hdvLMguMor9AVSb/jR6ozaM/HCTjGAW/O8/ctZU88oC
         /itW3/+P0InQDpggNQQYvTrYSMwctVn4oA/PHwrHNrpz8vpW+ZYcC8OdlEPy0mhOpHv0
         yD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542936; x=1797147736;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=MHk7vJK2dC9iEbt30Ve5iGKKKfoTeV4TGmRddcqWuzLv83AaiTLZsuiDYXfYoLQQ4I
         zQ/sLcR9bygwTdkje0cV3qwJPqgAHCpdaOilcNppVDRcyuiTijUlgbFqAioanAL6PMsl
         AXtEZxcok3P0akgED3Gq3lJxm5+/lIjh5nqENjG6fHXIU8HvkaHEImk0ZvSiRncP/AJr
         drfVTltC77hY3cjVCrZR/e2OKvdjYdIvTXW76PKX6cBLWBwrNMJRYKTSRimFnApcnTIV
         xrF9dSENZ8lx77bdViyOPZRS86J1m/My53i1oe8DN19eez7HQ202KsDUbOG12p23FZVC
         vYww==
X-Forwarded-Encrypted: i=1; AL+hErFjU3xXf6guQ9E2ttUrO3H60UNJuEqVP41bz76P4q4so6yVtSiuIMo9i9GneaJST4WxQrv59zJ9J9ZsDM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH89rJL6UJnR1dpMfwklrGQNnb1rtnILV90+KL0uRG159H9OZmA
	yjx8T5N2xBswiUGnibxfEufbUUSqKW/snvwADynwFzMDb9RY4c/w7p1E
X-Gm-Gg: AZFdTZf7ZwU5Z+QUyisaSn2jmW4Uf9eT4DUbjq2G/+1FyvVfDsc0hLSPymyEcBSsY79
	9sisxVPSfCsgHSu2mwB9qNZLWmThmGdP7rMWAnwk6EVJnHN7x3ww7XwBHEGfJajttIbUy3otZWn
	wEYV2SDsLzFcNwPj+iWUzCAkEpawRK/yb5YB73oIcjNC1cf9XSxsTz9Qj07WUddth6duGQNTesI
	GHX9Ff6NwUwFVymTw8x2k28ZR+OersYVEHz4Pag6Xu4loaGRH9TEgKkzLwkVzZ+KlWDCoVUpU37
	M6ROTtfrrdbBToO8bL8TYEfxj4Zg9PGLK5sVXVOp39lEzwNtqlxyYSzWlMwfqZXHgK6UKpsMgz0
	CRXA9NR32CfDGeY1aRnZS2FoQfTm33UMN39wDC3kzExleCnDp4Ijv++tRdYUSP7MbGwWw1QDofL
	oE1lpxDXO7XdzXJ7NeND/TwE9CLXZmI1wdai0XosPapJqXWXbsxfV57LYSBphJ0UtMsjfhsUsNu
	Gdz/XfOf6H7VnMcxnhawcus/VxZY4TRttboB6QaKOnfQ8VXc01t8CrpjZTSKmhCsLesFvIDIaUa
	ABXSaAe7SDwz9Owf+34BCGdvhFT4vvGhWa5YaMX0uB3Xz7iduELLvA1BW4fYU4s3zICrFkv4rM2
	K8VpIYqBXrOIlO2pJDeU9ZpTBVN5YBgDYheGG1whMwJilTxwpKn5LB/0kav6DP4KGOZZdrgV11n
	cvJKiDGdtC41ZVntz1FNzAX/la0DW9zgoAh9mTlr2uaeInTmQXF+ETLQKFVvdalIvDx20zTyspA
	hpzEZaiicHdQ0+lNAqe1Z1xx1N0Dt5/hJgDpC9ZJOhXM+FfFotKxtnUbsRkT6aIHY6gXB0++0uF
X-Received: by 2002:a17:903:3887:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f1ba19672emr60076205ad.61.1796542935829;
        Sat, 05 Dec 2026 23:42:15 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fd581sm33286275ad.22.2026.12.05.23.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:42:14 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/iwpm: keep the port-mapper request data inside the request
Date: Sun,  6 Dec 2026 18:11:55 +1030
Message-Id: <20261206074155.740-1-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <sashiko-outbox-252235@kernel.org>
References: <20261206065723.147-1-danjwade95@gmail.com> <20261206065723.147-4-danjwade95@gmail.com> <sashiko-outbox-252235@kernel.org>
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

On Sun, Dec 06, 2026 at 07:10:45AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] RDMA/iwpm: data race on nlmsg_request->data.sa during
>   post-wait copy-out
> - [Medium] RDMA/iwpm: nlmsg_request published before nlmsg_request->data
>   is initialized
> - [Low] RDMA/iwpm: whole-struct copy reads uninitialized stack fields
>   from pm_msg

The clanker strikes again. All three look valid, will fix in v3 once
others have had a chance to review.
