Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105245;
	b=H1xEHDDhRfvPJOM4hZ7Q1zzjUGQ1xbU+/3KSalCx6h8QyDy02lg6o63z4dQjjNU+qfcF
	 jeaf+q20yU4OvaOs64jWInD0V10MEsyi65sEtGNmjNh8C6ytUvcu4kXT/H+S40SYmIr4+
	 d2sySh2zCeL+iH2eE/81UIJFurBWS1OOplPlTbIwc703x6FEsuwRQsTkH6edHyqHEJ1yW
	 nUb6HzZCZ7aL6IOHkH8xxrdRCVox2U6o9926hoq7UrgAiV4yBLVqtPW+hgtfxjqSQxnUa
	 /zmSjxStrjC+UZWoS3l43daZO3FsEGg0JaHxlSyImuPDMzGUlxt+wsyBtDI5d0Uiw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
	b=SIwSMq8AlOvToKJTP1/2ZjyE6oo2khttXkJQY0DysbQQG488e1QO549RGGxSvXHStken
	 HX/qXcQKiOVgTjIXE+YZT9MRudQR6xO3S8qT5fHlBcVqj46LBgb2paTcxuCcqZcwdCU2s
	 nXKzmJH4Hl8lkbyCjtDnUegr44SuIlnNhuh5OvGldJbvftEE07ou5aUp7BHrol4c5qDL6
	 Jt05jCX/PTlI9jsVBhVSXxmK38DmZwGdQgunPareQjtLyyzW2YCsb/DCs6Tg7ETdzA8ox
	 m8JcYpkL/PyICVvgnr6FnLeAR3KdzCMyWGmxZkWdAVz8QIr6vZzIfHBjZ7xornZqQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUmvTgwd;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4691606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4691606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUmvTgwd
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so8717913eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105244; x=1796710044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
        b=gUmvTgwdEAliGNve5K7Y8oRo4VTSju0X8K5xbDM2Gi7E6WaUD53L3zwAIH21n3w6+M
         iA/0wb1Hwx5Pt98i5Haey5X46DxJBKtXD/cGjvYi5w+vy6cK7NPqjCa6Hp1iLGWEw/tV
         mK8BgEa5hzO2IAmwITFByER9ehEMiLnPi6pWF2B2KWOV59aqiqKiVq+pIdjtU2mKMLq2
         0prQ6RKa8MubyKebtA/CD66MroTd/di8eRAmKw8fyHGbDffiKyyW6tEA+MVd6lr7LvMQ
         j0D/GgqVfn8opotlHqSy3maCc39bga1dgzpcPrlpXBfazw+8K51/GE7wT8V0SHjqX6bs
         aJtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105244; x=1796710044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
        b=Q8ZfWFuaByCNADyz3GUYW7onwDyC5JQJTj+HEvb0krb9b2r+GOG8lh86lHTVcjhbvR
         RINwBAEJ6i1q5T+relGVjaqZHHoc6R4Q9rHTJLj7pVjynbpw79jMs+d+ml0wi81G8XnP
         laDLclyIjYc+unvXq4AZZnJTio8xjH0dW5YOb8UiOJSkmWn4cmC7LoenE4VrtxGWm5nU
         2Xm+/fm+1HGuxmXxW+t9Ah7OYXkbQy0KmRwY4A7ZS6akTPKm2cjp9sz6+fTzFTJENYzA
         2CPAbPqw8pncDohbTh6tRS3+ydxH/BY/3QalTVrfeKGvbkSRzGKeqzZpsfymveFe01dO
         Q02A==
X-Forwarded-Encrypted: i=1; AL+hErEPKNMv/qcNx7g12bZyYuW36tN3pwLueue0PjK83PkgnkthmMg9XQKoaftzBie7h6ORx+Ibzn4wTf9n6bw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tV5c1w5Reejtr7zT0Gwei+Muk46qpDFN88UZav/TLEKehm+XM
	zrs2TRmfz7PoVBsPKj3tTbKQHAfYQ1mHgj0DcsYAMlXm+/muOwwdOX8A
X-Gm-Gg: AZFdTZdKJneFPdz6fSAgOoQqA6HOTt7+Rj4eYshmOgmnhsWvRbp1LRgIm7sRWhTTAqV
	2UdUN+Up+DXdtu5DvP0l1eOQsKv7OrBU2dq6nHVbxMVi9Gqewf4UVUjy+iunbuoIm1dvW+uwAdX
	EqrdHIQ6JdtDA1QVhJO9Gy13f32Hz5enGpr2DaPDXimE18N3peIaa4zZRoB1wVT4jlBCzUIb2sP
	T3s2PMcJfeUTTUVzD8fSU3oFXG6XMgUB4hW0/VsFdZvejgaVYR2QGSqy185IyAnU1bw/4aPnLE3
	A4hcgeIBzsqlWzrikJlD5GWkPX46MmqKQa9Z/TJkG8JnRuM1bQHWszblNBnpIOLI/83FOXcYB4m
	NDeotl6BXXtamOiuBW8qg0BNnO1oshCrm0oqvQVW574D8N8Mdx0x71P14yMilMsge+EwyQsNXjX
	34p0P90jAXKdjvKIdID4BjH0ByAGsDstobT9V5motnT78B281kcuaBQ4Ro9EmUtSR9acTkPAvWw
	PGpKio6M40YgJa9On1MMEjXhC5L+lJEw2HjR2NWKmOKNz2L+lUwFtczO9mnxw1+YfqtuamrcJUv
	2p20T82Vvbl+9yYd4ii9EgkLmr4HNvyehm5TNi+4jjbauXQIARB6DDseq1bmgDFzFAjJOg==
X-Received: by 2002:a05:7022:1504:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b56e28a3ccmr27821427c88.9.1796105243648;
        Mon, 30 Nov 2026 22:07:23 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm127703172c88.14.2026.11.30.22.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:07:23 -0800 (PST)
Date: Mon, 30 Nov 2026 22:07:20 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: psxpad-spi - use devm_pm_runtime_enable()
Message-ID: <aw5kFZ9j0eaX4LVz@google.com>
References: <20261201041842.3162217-1-congnt264@gmail.com>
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
In-Reply-To: <20261201041842.3162217-1-congnt264@gmail.com>

On Tue, Dec 01, 2026 at 11:18:42AM +0700, Cong Nguyen wrote:
> psxpad_spi_probe() calls pm_runtime_enable(), but the driver has no
> remove callback and nothing disables runtime PM on unbind. A later
> probe of the same device then calls pm_runtime_enable() with the
> disable depth already zero and warns about an unbalanced enable.
> 
> Use devm_pm_runtime_enable() so runtime PM is disabled on unbind, and
> enable it before registering the input device so it is still enabled
> when that device is closed on unbind.
> 
> Fixes: 8be193c7b1f4 ("Input: add support for PlayStation 1/2 joypads connected via SPI")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Applied, thank you.

-- 
Dmitry
