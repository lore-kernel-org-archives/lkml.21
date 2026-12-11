Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971062;
	b=eap4jF6zebxbmnLAAgblrv41WtHaJ5WCfU7tLVpV0rhLhzefeSLsr4ibpkJVLly3dGWC
	 8u2zimnSRS/JyRp9WTJjv1sb2J/BEL17oz1Rg0sR64gAGziSqXSuGchzV9j8lssCc/OK4
	 mZ1hVCOzs4Af3KOfn+SRwQIYsQC+8EGn7T4zzKe7bzbYTNp8e3cHmmr3dJnntpAYQhR1W
	 FfqG4FBqor293GW2ramNv7c0M3onstvrrh2+swHo5E/FLyZuA15R3uYhkg6ImZpbUswi6
	 MEgMZhv/O96nvkgDyhraMrTBFWLuBvPbVtOilXT+fqv2bKLRMLzN2MutFMGMSKFsmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
	b=gzaoyEMB5dTxyk1ka7xLe4JGQdGxjQ72nXzIavmXXgdqj2/FsdGnmwjyyhQR0l0uNLr0
	 VSm7WNQDxYQMdiQk/MnDUiMeGB2vP5xF0ACtoHUkKOhai2Ix9e3/ntKk6cWsodiOeaRHI
	 OuPvVoyegoA2mSfBcCsZU/81WWiAWFJVqupKWjFdxMNMxO/i31ElRRxB0zaBUsCxxFGJN
	 bUWcJ+BO1DGKU1r4V9Ob9g8mg3l2GyoT2eu6yCXGbB/v96w/iiq+5Sw/lK3LfyN0h1iSM
	 9cdLG1RobUu/KYqnXOBAa6O3GMFZKdBURQe34QtALzvu5E7XaP5SdqVEPYFzsOJHfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T57xIIjg;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96431606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96431606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T57xIIjg
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68025ff7ea2so535711d50.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971061; x=1797575861; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=T57xIIjg+AWxpKpIrp6SVgZHzdxcHoJVs0ZOv4X0r5Qk+Q3JPYsEjiNLThHFVFmP+y
         GUJLAOyOx+L8+wYSQaKTQY17IXQjovOvRBEexvzEqQRujsaDlTbHbbCSpXs3NxDTQaG0
         qmdUvwxSGGRJyNKVwAUIsn8oyiOaSDsK7UVBg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971061; x=1797575861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=eYU6ehuq5r5o7UD1Nv99+oCHU0NTChqylVtQwm9f3TwM5fTTHGOkvROPDrmwzySmct
         DWELRk2M/uc5ysiC4K105Cz2YHDR3ui8f+mJnDw/OcBpKuxpZQkl54JUCeowMU0R2Ovf
         y+iBD1SQNTySD70/YS5d2cIPKWtZ7uTVyg0rz4dS1FBmCK1Ox3dKzMgybRz00eijl/gZ
         QzIHS6do/uJScxmW3czoqcPITKaxfS7D6zZ7jT6kSh13V0ggLdlnEZIY5LucWWQYaEKH
         szaRoSBWXFboZoImh4v3WdKotqa+MLy41MvmVuBTLE4j0xQRk+BTlnB9312AY4QWUzfZ
         jfBA==
X-Forwarded-Encrypted: i=1; AL+hErE0yKNG/Wew/9LEk6KRZ9X1y5YXrrs6cmBJfik1UzSX/Oku1QY8QEIZqUMGAFyCEb6jtfZAXn64VBwvtVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z9NeOcodRFQpObZgefqCxKQAIjkN35/NlP6Y+sMVLG2L9ul7z
	ZQmCPBTH1HLQ38Ow0lbAvykpnO9pQvc8Rmef/O9XIZa59ksr5X/iIL/nT6ccnBPOxQg=
X-Gm-Gg: AZFdTZfhFSKm8Yt7unEyQrgH8S06fqVAxPvQkUWC4klhEZXoPGTByk2/+1YICCxywAT
	Jt5zKavLGGRjVRMVTlE0P5Ly2LfQ8ap9BNWSAJJ6GhLZthMuYTmpkD5Qms7Sry9EkJ+eLGhG0h1
	OxqRv4xbkOfuampPjDk4tRt8wOCcgv4lSdQzyc1hUIAunX28AiMLRl096KcxhnEsmtp4TBtf5cw
	LbgRb6J8hOgN3WcL/QfZ0eQvDJYd7fIk+dmRvZpojbQiCf84PZtMMkwg5HEiLaCr5rG1so4BPk8
	wwFO04CvrA7xjJK37bAKt28dG3K7Oct/oM2NRc3o7sdDDxkjxN5777BT6y3f1dS6FivIyXDe3oZ
	B6MuuXbNHQg221bghGaOb9Ion1TK/tWnqFZo+zawED6uBedAYy4i87DSU2WlgONu4HVxMk0Sq7B
	lkWO7u2IbExfxZOuYSO1ZigyEzf+Bz7qk0Rdvja7TDyd17MJ1P5HPnaWFPlTPs+zfH0oz81FXvb
	ILo/JcLowKyb/NZyULyQr3+d/wW6zRkwSCe+p8KcJ4XZJ7RsLhxxPgyxiK0pXkHzlMBy9ro1YKW
	nIv6FtufPrgx3OY5Sdu7pQEK2WpVzj5LpS4R0WGPJJBreacixAWnlkE849PXJZJOox3a4U5olNZ
	DDCCf175K/Vzc+zSwKY8sfLJWj3lXUn1rMIqDKF3qDdPQVOeAItlBjZbvIjRXEKBXBxfAC/L2U9
	DCIQia/f8HwQugQnKbk9JWwu5xuP+bJ/7u31gUgAYvY7iKh4C8+L0IAG/GQFYuG7Ag+wGM1Ko8g
	I/nRmqlz+/r1IaC1yc=
X-Received: by 2002:a05:690e:47ca:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68050124cd3mr598980d50.112.1796971061573;
        Thu, 10 Dec 2026 22:37:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf3108sm6576397b3.35.2026.12.10.22.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:37:40 -0800 (PST)
Date: Fri, 11 Dec 2026 01:37:37 -0500
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Message-ID: <axuaMdk9dC_cDqoK@chrisdown.name>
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

Thanks, this makes the cost of enabling KHO much clearer.

Reviewed-by: Chris Down <chris@chrisdown.name>
