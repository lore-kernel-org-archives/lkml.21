Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633294;
	b=XtBPbdxCTLYSs1p1zYFHh2HPXvWDF/VeeifpQP+ewxQcERFycwK/22fPqYepjTxulsGC
	 yyrOURosvFRqJxuMdTuaWQZEwSIKTqqWwuq0tzG9h4YaqL/3Kg2fyCmPgnj1SQc0n19r3
	 qR6dp4Rm6+4VwuvcXWZbbWUECmguMH6G8eXnzUvGYSOl3aHQVYni0DYl5uCgR5PTjexow
	 xBMJjuYx06zFj7AQj+Y2p1efSyJxF4m/Qh69JSMAqTHpcJfivth2MVWhni3nN5rFtCwZM
	 jPREp03n2Zy1Kgqzzg2VogEd7LqIMWMk/BK34DZ8jv9LLuuNNDTMMeY4ueTmUFsMuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	b=DYY0pB8h+dQfE3cTIKfikLitArlmTqZTaa9jCdjl+SaCLOG0w5TXND5dfi0HRoDncKLA
	 pQDsXA6ZNsdcYh2Y0+FoRgW6gLcyITHVab7/KljK07Zr/xdzboRDdOux7GLer+QvSgAlA
	 9i3+icg6MeouVWqrtTM7BVoSJ+tySYS3ynpHdkc3c8vsaoU80O/H2yf2hGMnLroaLWPyj
	 o4gRKsyGvjC4jxW8iBTLl1WgUHwSGNCpGs/OnX7bM3ompTse6cpaWuZu00Z+Zxo9oA5aF
	 /g8vO8GkrT4M2YLxRocGasZ0fet/CTW1fVckBYsCXCgY13+0iCJHnyI4DUAgn/lIcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2854F606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2854F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 4E66640228
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798633291;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=gI4zdtd36wN/nymvyYDBiOYnQ4xyhtBIj55lZu2Bro1k1+A7OZoTiVqWqEtxMnl1S
	 LdvYy2cZQnkWZ5pFB9G8ZLubB18xcfi0SGZYLWX1z3r/CpRM29928rtvlKbffDG6tK
	 5zO7VhU8IZT1bt+qPAMQJ2Opf1gPuP1brcaVP5C7omfllPowqrW0d8USy/xJI2czre
	 5fRSTfWpP4TKoIrF6AUIsmJkqZ2RvUTvfKBs60GfmVPFX50jU67ApC4PGxbH1WiWBv
	 ZGcVdTmT/QLnI80FFrrFPO6luIredUGlBQX3ezOKzKjUq3eKAqi5kDGO0ZHTnpukAh
	 I5OheiECOr7ISt4YDBOv/EyY3JftnIXQUn5EUvrZcHPG57jdVETwXsKKZB2WZ06sY+
	 fxYWhogzJZW/l3bfN4pS10yWujaPrXYrgTJm3g2NqnvcA8N3ulbGpiLY1EkVMfhp7Q
	 PnjSkTvX50VzafBDgN3bVJeZGJc0sU0Lzg41mAHkRq1W8Tbm1x8YlgqF7RHb7Nult5
	 S6pILrCQ89ADVw1FhLlLVCjEzq9FRgL1g5Sve886k4sKmbjwXMKKMlI1jO0XD6bkMo
	 1Pc0mNm6Lejvs/2IauJvvv4jp23V3kW5ifeol9IXsOF2foNETmLCYibvwtvj+PbJcq
	 1kfzCzkf3hvM5KqJ/C9sMOAo=
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7276a5572so18030775ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:21:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633289; x=1799238089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
        b=0roBvNLOBGbbhq1QpUzSYYOQxEUxMDb7SqRPXO162fJALdDsd3QTzc6GqNLzy4TjWb
         L1vGcg6aR8X8DS3836ZdeozQSggRt5ZekeYzV+0VQNbkeLGuSDs5YgSX3Da/2Ugllgi4
         Wd/YHSubsyeTTVuXOYOvyN10ejPTgY2R5TvAw1/4yTp55WbjALhB/xhkf8Xur6e+RqxD
         mQ3GLAI04nTrEmAvI7HArhAQtyHbe9vd2bb8haD3EDuvjj8gFRjrtkcEAwVugzSEcV2Q
         9VBZwkS/NErlxmAoH2teDHfabXKcfBegWugJzBN1TYKLMj04AXZuGbAYcM9/HOD1jHUD
         CUEA==
X-Forwarded-Encrypted: i=1; AL+hErE0SYdhtsehFkfUfbnsagzGLjrLpvCv0kWGG3ZvYrbZmKulTi+X/rylOcoT23OruDIyBKH1FsASp0ECUNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+gnAd2mWaDzIAeq/AG0FssclLE81tvscfstasJINsSGt1qsA
	zS+ZOeiN/S2sI2fgf3+sxh8yCZt3xN+vpR01lCvhj3IcrQYcv7g3BmbbYIjHwJSCaAw689dqBDH
	kXeagjNv56mtHvSCqXOqB8FgG7EeauCseZ0v4/1HOIs0hl2rhLmg7b9gyE65yQv+q5q4Z19Qla6
	j414Upeg==
X-Gm-Gg: AZFdTZdslFXseBgbGQhiNW37c2WsAXIsBsn5UOkYcKwIMBsWaCfatwQZtTm5ANSmbJF
	MKLGJs3DZXR3PuL4naGQO9ndvLzshbnZ1evh9gBXkxn947sCa6LbWAEsBj+0Ol5qRg26aIIFWRx
	xfWg4JVDEzZV3mwEjEIw90HhZq489yyICXzFKpror+kOI8mYDe+2OvPp1DF0oWKX6wf6rl7/VWD
	fkpPFXyixLc2FEG4v8elwLcOt1T9ILJNvrLNUHwBg8PuagtRMUEEhMOcVjfC5WtuvP08l2D85UZ
	kfxCLJrRKajUjqtFO6ZY3E6h6obdilBkkv+Mw2pRQ0yZdkuA1BXo7CcLMCFcSePLbttzgTcxi6g
	AP593OyabfO7FI/1bT/OEYfLxfq0GR6DTkf6KJ5nldpHI3GfY8qKzcT0Lh7AVqHv6oiYaUEEHuZ
	/p2Rv6QiLg44shqkfKA5tsgfNnmd7PzxUXtyufxhxqyH3Z3CEHTDP7WuksvK0j5onXd8+ijbsOv
	E5z/QGDpHJTi4gLKEOiQ5B0o0xHusOiQiYEizQecBGu1MkmyirTXgUK7DIg3KOohvzGIbqSqVWm
	QDO3QoabAw==
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092404a91.1.1798633289533;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092369a91.1.1798633289093;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
Received: from localhost (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm16973701a91.2.2026.12.30.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:21:28 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:27 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable
 K1 list
Message-ID: <azT3R2ds2TnprzOR@an-XPS-15-9520>
References: <20261230083323.2324323-1-an.wu@canonical.com>
 <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>

Hi Dima
    Thank you for your information. I will give it a try and 
get back to you ASAP.

BR
    An
