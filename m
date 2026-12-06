Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596577;
	b=ElPX3S1XFPCuTqCK+ZV5lsgnaP5pqs8aZQFgc8etZKCy0KX3o9X9dL0pobjH48PtcfHB
	 BFj0uYdLdYLEc6v2r93Pptx7rXqE4o4oEtuNTAiALngbhwnwlMOlU+7r5lQOwk1b+xwwK
	 0irhbEv8KNEEETIm524VDF987KEjDZgrEyQkWGsnQlP1gTMj2Y47vItWa+1mh+xZoOhtg
	 z5B71gJIQIRu96Jwb65yy84/IJe8bSO6JxCX3asZxl3bCBG2T8orh23zueWdUiI6o+8wx
	 rUcqGj719+Q0zgdXIOh8xCUP01Hj3lkNOPiA7gNxHss8GgTojv1eL67shPDoht60v5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
	b=YZ343/PhQHrwvQfXo0FSJLiy/827DdTnHd5ROmNlOvcGIzr+oy4gVSgnNRLn2eR5j26A
	 S+TyoL0AfR32pS09oq80ccdkfDQuhy09Qw7WMINwV9tkoJDNZjAMoKQBAs/s3dzRjLaPO
	 j7dn+zgm40l35cO+D+emvMiTfmb0pQd6buis09vEEA2GDxkURaD9fr6PRb7ccCrNNC2aq
	 2stRzc1Spe3TFHJBszLhA8a4UPBMl1hlCJlhsDEn8StJUCBCJ5mkeeMVBYLJDCW7KMmvr
	 iF2eIibfpPasGWVVPtFClR6B9pw4eLy81HqASNo6770tBkPJTXZqQJzTjaf7T8iUv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kaERhE+W;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B13606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kaERhE+W
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4fb5d96b3so35371617b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596576; x=1797201376; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=kaERhE+W8AIkA+VmSBOcA9oJzfXcVkzZYw3vtnBsHwT2aNUQZ4xufwANa2Em5lHM0h
         hPDvm0fAn/cumMoFvLSsLZzal7Rsi2N3g+9zPvlZNMbxmKZ87BvsrrsGH6CW4Dlfm8tv
         WvIxBmaYS3/Cj5dqNefmSS3QYmFLmIPhl/SJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596576; x=1797201376;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=E7609XvzbNfHJBByEFXFW859aikFRnsTwVOa9vOiYI/za/Q1aINlqN2LvXMhtXAMcZ
         TxYv4mFRvbf7SRPz3Telp23na1vwdEQCs7jw3M65sVJfl3nhIQq87pw9aMcYIzEvXgAa
         GNB0NXRn2XlZMj+DJio6Cb27QWJrSQNFcee59ZOK4zmKBbEc6jH78R3yQOUvXYjmajCx
         NWVOqAUwI0m8znHiovd3GR7gFLuUEcmpIgjxTzw3zQYNYIl5BzE7WwLG5omkcbG8oy2H
         dYCsj+3J9RPotKN5ACEqZq5NYpx5xLh92IvyvO0O4cGdv3DiF1gc/Gswxl+9unMuezec
         C7eA==
X-Forwarded-Encrypted: i=1; AL+hErHsdKD3syTR8AwpMD7huppfYmBSNGyPFly9uh/CqoeWrPQKOQy/A4Yc2C14jS6iaiCQda2zLQWf3GUuCPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+LQol4j4bX+1eO+ljyOwwI6GJ3w7ftLFr0qKM1epJpZk/H9+z
	4osoL49hwVsJqPKIVM7sxQ1hkITBY9Fg9y6XNoQDyl7J0UCmjJEOiJQTK0ewCWiLZ7M=
X-Gm-Gg: AZFdTZfZ9lFdL9D6BfGCjPTVzVbodr0kLbkO3hkn/DJ+4WIC2KZgCcUAfVtZd0pDo7b
	YRUOC/e/KRB7nfIcZrimBBXKb1n+Chg6wTJDfRfDSelNuG5BNlifWbWYr3PQHT65V3WJcx5ccMU
	ZnOWnACBcCACAZgHcmnJX1S0eU0q/KLLSrhRI4sS38T+8Z8ph5iBfZ+7l+cihrkSbf0nSj6tCS1
	vPjsT/xUkR5Bvt84auBER1yIoDF59WZfdznpvP/awaHvDjPMXiRWFJHswx10/LtrEUGbTEOZtzD
	35EejJmyuIPZl8ta3Uar9EsH5nD1KqQThAGuWeD71eCu+RIT5weYeeN2WF7NXk0n5JIfFF3Nvlk
	zD0sx7tZcDLEAJL+1acU1HDDLx6588sRqCJfj7VlKrOanYPa/YROoylXL5nl5dnw59Eo0T+4MR2
	TY+Dwp43Le6WQLnDCmQwCiAB3SiVLtvmzbA6WlD7MS2pKWiifZts9wTwt/LfzQvwthXI3j76MA8
	qW1s9UYBAMgy9LmqR2E8kFNOKVFTAGLfeZ1ua3ReynOROHpqst/NxPOD3SGuUIQtayj7CErfhv3
	jfR+St6560WL3F6Vg9wS6qDk/FHhkYSsjvRRqQtAGg8HfROSJAo/JcDEj/eK4JIsZdwnA1CM+QU
	DKMj87qxPvOmq1dLNRa/y4KaoCi9j//vreVoKXPWKNAavXgIs0kJIEDs4F8tsRoC9kmcu+yqAr4
	e1vbT/rYciW1s0EIQpObK4X4JMszC9hG105Mn8v5EtO3Dlu58q/8ctaUZtq4P9kxD5TieNVrd1k
	n2aGquF313qm94/vCa+9NtF
X-Received: by 2002:a05:690c:6187:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b660630945mr32931117b3.9.1796596576250;
        Sun, 06 Dec 2026 14:36:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm38002947b3.25.2026.12.06.14.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:36:14 -0800 (PST)
Date: Sun, 06 Dec 2026 14:36:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH v2 0/2] mm: memcg: fix memory.high allocator throttling
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
Message-ID: <axXjXH3LHF_gpCIW@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Hui,

Thanks for reworking this, v2 looks good to me.

Reviewed-by: Chris Down <chris@chrisdown.name>
