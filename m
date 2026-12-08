Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745226;
	b=c/Iz7tUykbqNkLzo6PkHNGUMdc7y3TtrSxuX90mbIqdDhk6+fY4MLNX8ynQOZ9AsTOeN
	 ufppXxuV2FcZDCgoC+3RIOlAX2+H8+YttjfS3gWMnk3k5an5Dz6zdUSlqtjksYnH/R8K4
	 G8tDpXuwuYDwhOnA6yD5S+LS/sQAmziQt4wa29RjE2lKF6ZVRgZ2SmV7h5JxgE/udB15Q
	 UQOaGfJpHTe5lUSMC6+YuJJZJ/DtFdz0s5GVn08awmUeUIo68m+5oTsKFp/u3ibjOyypQ
	 hjy11irxlL3FVcrnGzgpDSMoipW3QQCRq8wMLOS4LQ7O54piC7xpoUR6tr3XOItjH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
	b=jgGcSmr/z2TgTC7X1ZgGpOPg77mrOxEQNSkboSwW5KFsPYr5mgNwQSNrzFwYoB6UoqeH
	 GYtrOuwG5xlGtGVeVPI5PScTbfnJyUNNVYBBrs4WMM3iWon7ct0n/Ulpp62F71gafWyf6
	 D5Y6Wa6egOVYjUo4EaS8O4fn0+V2uVAPvRqabMN/ZdHWsbFkhJzzIkqD5qnRMQml2zwSI
	 91r3YwaZsRZS8k37GX3EL/e9bQQ+cokrbaUOBIyESgort5dldLFhpPhKIHEWwaWPFjsM/
	 Vpz6b5QXewYfkj/h70thGTqTYgqpbaxjtO+s6q5pusWcxBHIc003dB3YVQtb1F4DW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mSZ/HSmG";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0732606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0732606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZ/HSmG
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso559129b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745225; x=1797350025; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
        b=mSZ/HSmG4A/KXmWDzsSJHtWmAME9kCDx5L0FebOWJIpuBMZPwIgfJmXKfZSpwheJmD
         mFyv/5R2A7pOmbk8RufYcXNGUsLe6O7EdbZs9rhDr4WHs/kCSi/y6jcbvo3UEuXdGO0n
         zsFfJqJE0fzuxSVz9Mtc7TVlYwrSHXlIeWoWaQ3D0KRvXHSGwN2UMqRJQ3rRyR77QzdH
         tVjgb+XKfsAIyW3BWc4hJf8fGIGDNZrY2OVXYKuBZA3zT57Hwc3UN0wp8G04x87d1uDQ
         UpY8Va8QMuEkrU9ofVY13u3ieXGy6ck2yvxXwl4UT1NBcj+LuyoGFr/H9sZpMkU6XK1x
         Dwbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745225; x=1797350025;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
        b=VxPN2EungCd9OGxARouqJhA4aq1ZwKvrVWlxa1ofk4NnHX05PKR8nxcVoAjBjPMJD/
         6x3O9tGPagzYTcsNNF5rLsb1tJTqR3UgUWUTYKUjt/OWS7Hp/8xMI8zNlQgCY1i7f1wE
         2xLZZfwV05zN66O9pp3+P8RaUQ3ZHulrkB/nqVrVkHjyfvlLtCYWkAJ3HBoYpSL6Z+It
         WDdmMCULrfnGobcPbbqlgCvl8uWwga2L+dBuLyynvrRAFEsgrTtQY0NqHyxTALzQ42hn
         MAp6exkO5qN+JKw7NdF3BSqu0B3fDy1Q0oe6dLHTghZpjS7aZjEkuYecCou4/MAXITbn
         f4jw==
X-Forwarded-Encrypted: i=1; AL+hErGaTqceTiE9jGBWXopOUYZvg+W4YydbjNKTuPn/86zP3rqjdnK2R7VAr5XcyegYTZberUl8mA9UQCfVT8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGahQZHcxjDyuN0/ymMOND2jPuOlb+4+YIH/ZVQlZD2zCPwOMEM
	ZDVGevy7SsNNFYxjy5HjzobvK0IBKR0B2f2WPOnZA7hmCBGdonSTWcvP
X-Gm-Gg: AZFdTZcoHeTGCmgEbODNunHI1Z/4QVt6fvtZEjO3QSHn0TEfcqSxP9GrFphdhQr5FEd
	qJUTk6MVYtAKAsdbZJDDG7Mi5X+O+xL6kJKYJZOQ58Ok2vRl13tjaQ0xRRbwjE+OKYf8RvYc56R
	WoTYWW1nHI4uHlDtAEG8UjSs+1W2lw3J4oIF7wnYODrXS73NpbR+Q517v3CGZVCeHQIzzqyNV7F
	8bBybsaBWaGZIILHyfqLZsNlA5WnRDXk8YvV5Ejhinid4hlbuKg389+I+7c8q+jcl79+jHvlqwu
	78YA//zZfik1aLADiM1GOpQHwyupaBM1sPxKd/ztW2/0h0+QyUXUJB5NkRrJEzmqCsxczTcZqTp
	/0H4CYOVGVw8MVE3idUpyZJl2ewrwUSCfdkMwrqF38lxvWFa+AlfjkPRzDnTRtxX9QqQ+nnfBb+
	sE7dTdUNg+1z53Tosr6AhDDcNxDgsIv/z+c8I6CfMgY6iLo38Dn6UequwcOjmKBghld9MNjuP0F
	Tl4Avil8+JOB9I9SWjHfjGQ2m3sZDOQvGlH8UP5MzmaX4scSq31HwIk0LVxnnDOmwbptipNHk/g
	QuAx7Ht/0qP+tSq9KkMY2gZfs0zVhlDxSHT17gIq8oeT8cXI
X-Received: by 2002:a17:90b:448f:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b5e06ea3a1mr14087311a91.56.1796745225275;
        Tue, 08 Dec 2026 07:53:45 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm5063117a91.11.2026.12.08.07.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:53:44 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 cem@kernel.org,
 djwong@kernel.org,
 hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] xfs: fix slab-use-after-free in xrep_newbt_free()
In-Reply-To: <axfHHBJd5TmT2HTP@infradead.org>
References: <179630412330.565.9260762935217160800@gmail.com>
 <axKAfM1uEnYL5x_n@infradead.org>
 <179644866020.268.4885883217145755379@gmail.com>
 <axfHHBJd5TmT2HTP@infradead.org>
Date: Tue, 08 Dec 2026 23:53:38 +0800
Message-ID: <179674521887.31172.14210264653519710701@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

> I think it is the correct thing, that's why I suggested it.

Hmm... then I'll send v4 with a Suggested-by tag for you.

Thanks,
Zheng
