Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364954;
	b=RFRXaHKHhdTLRdp4yRbZTZeoFpPeXUkkG+NZLX45ZwcbY54btdQaWvgPAcbHanKTirTX
	 ptwnD9PQQlTi6weOSsnhi2BXy+VrSzrGKZD/FnRF5xvw0KPlKCQoX53eEzR/5uqyTRs6F
	 nFv88HVI64MgritByp6Zbnw43TDnZz2rcbmRNrrZXNCqOSMwwQbO/dowjgy0MIzc5exd3
	 yarpfyXABUVxZ0Xh1eFlxopwMe6n3tcF0+8G2kUF01ExT6P0dvnqqBqbS7B1STvp8CCkf
	 7HDhMAY5iP9BlbC3ieWTBZo+SHp1nsDru183LMsD+MDyrVRfD14wf13BKwapmx8itIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
	b=tbXhwIiLnpIXBpE332GR5uW085HCe3NgT/8AeJ2SQ037u6qPSvuuakU3A+9dgPmSavrN
	 VR3A6YKPrL32iOpHCZ0jtahP6JZDTqU6gK+EjXiN0D2BEMUOkRwTlK4MQdLFsGYE1BeQI
	 glGMRawXw20+0gnTJKbehiCktecz/euKh1j3qIhbjYJjRZALMzYUomdFaEvXRyh2TyyL5
	 oqz9b67tXvUc8r7Yax63uXd88mXPTNiEnByZo8Y3Fi+Z2S3WF4CrmKEzBbXCRlFvKVM+u
	 1lvwFneUpAv5tvdVJqeYInGR0OLw7mWsi+g4J1KSTmcnIfVj8ex3Lgk4KeyGP85mKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyzkt4FK;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AC2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyzkt4FK
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0361b7cfso452519285a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364953; x=1798969753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
        b=gyzkt4FKLm+OYOCTFVCYihGp8SXgT+Ow/4NEKq8+5JrYZSeNum54pXGWzD+fcV8YN3
         IJnwa2KnxjzOjNOMoKgHeNOxlJnkc9PG/2fnkLeHBpiNx7FFonatX+nC0DN/lGSnERpV
         kgN3fWywqgW1jFzfzXUKtgRXxl63anLVEJscrlP6tMlmML9v9b/72IeV8hZYyTlkkqYX
         AnZToWefcdfUb6hOeYb5KV6Oe74LRJOTaQb7a7nezRIR8bb6rYsWGBcKjHRzGkCqVDFK
         qnnzGo6V7r/JqSUIJopJ/A/o210TOxCYiMKOB6TSubnjgrJBD0zkNAax2X3eknxksv2k
         UOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364953; x=1798969753;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
        b=rM30U5ToLnbMMOVlBDiRyuHVD3fOIUMS1akqHl3poNRweT73w4DdnUSuTa02lk+XdW
         e5c7PHXpHkP6NKo7nuEpSbhda7dtmaBAvpRLlxldYKe/lJQUupP1IBssOpEJKL94GLiy
         jt5KvrC0Rh+HxI+TmBtCWxbuePxERU1Fu/2Cuk2svEsxdaDFuKPaAkqOGwXWk2qdDsKS
         TgXE6UhOuSzHqmQvouyrQzJ971tzhSkXJy8TnVlR/U5ljMMPlZAwQAvsI1u+1H5Vt91K
         c8mD8GKEEhYdX+OSXHPzs/SC8W2ubS9YnwD0kq8L+Lv9KmlwKUYuuYgL71EeLzd/3jWq
         ezZw==
X-Forwarded-Encrypted: i=1; AL+hErHhrYFpP0ZXHcd39IoXXn4xllntVtOQylrvN2EutW3NAHHyNNcX/H0U7PafXuVVhiTnLTdqQ3qjrWKXqxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDm4UgD4oLRM01EXIf1lLO5nrfevDj38CePkK6yqRa4qn9D+X1
	d7MB1wdon5z9Kn/9NOJ6KmLMtCYGm4GmpoezT6hG7ZO+XC/BwFZ4NWYf
X-Gm-Gg: AZFdTZdNnGHMiwx1KCwoIU5d7ko+HnJ+M3eR+NNFNt+SI/Khfeu99ZkXRELRbZz6HVx
	8ohkSvWSOBiG7fiVlZbe90jFCpD7hcX/SOi5QsPydtOB0LwY+CN/652rLY/D038/LNW7TpGJg3K
	NEALMp5DXzEAIdwVZaA+qBkfJ/Bf7mn3vPTzPRO+Zz0j++kLccuzeG70ltTP3fteGhvVLTtn353
	4I2fB9qd9S8XGOqC5Wox92SBCc64J5Orm1VCakeSZB8/Xbi7+hgiP0JjxmILuSK2Q73st5akvWz
	/Un+udGORfESFA1FrFL1sU5cifMBrfF40rGrhtZrSoFzsqvE5LBPnbIEIoYMvFpz801kqSsItd2
	0oCKsidfuwptdFGMU/6sMsaeBrgFIVjEBFwK7N5GFJPIenIZRzPxiucBNy87aHB096l54T7jI8y
	dx/p+BS1s9zfwDW7IZvye0Z1nM53VMQw+BhlZnQsQKm8RZdgsY3fUUWrqrSPvK/Kcpf917ldNQ4
	tGqPyGxD4+pdnbxnPkqSKVBYdw6yoI4vAFfmwwMF3+FQHq4f8BpuWWs8H/NucLCAVcum1+fku77
	4LAnTxJYE0pikY2ewRNuvx7oY8sUOWoN8dbZ+Ke8wGaSkSAqq6spA4C8Y18tXuavfNah43aF+QK
	rLOPQIkejk//eDXoCbfrP0unTbTrlJ36K681Sb3P5nUhcQ0zFUSAxC/EQebi37qeiH8qThGX3y/
	QZDmki+mDR8w3ZUFu0bzsbAdX4t03GdMiTs/BD/totwRM+AkAim8LmUA==
X-Received: by 2002:a05:620a:1714:b0:953:83dd:d0aa with SMTP id af79cd13be357-9562a6c5ae4mr3211633985a.24.1798364952817;
        Sun, 27 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1926812185a.8.2026.12.27.01.49.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 01:49:12 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <0c3186ca-6e2d-4c7c-bfa4-6b0e60e8b530@gmail.com>
Date: Sun, 27 Dec 2026 04:48:40 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a shared
 GPU VM on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Vladimir Bely <vlwwwwww@gmail.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
 <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
 <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Language: en-US
In-Reply-To: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Please drop this patch. I missed that Vladimir Bely already has a fix for
the same bug, at v4 and with review comments from Rob addressed:

https://lore.kernel.org/linux-arm-msm/20261204231058.699120-2-vlwwwwww@gmail.com/

Dmitry had posted one in August as well. Sorry for the noise.
