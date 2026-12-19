Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722255;
	b=2GFbisRfJqCh3vp6aroB51EadgghtBNxTkuYLwboKKk5PxVgvw0SdriK86G6VuCas0GQ
	 Yjdwnot/IthcbrqOBLtC4BY6SBwn7bN6dTdqTr4w+U9PnZrC9XgQMC+ObAMlvFbdPU524
	 f583Xf3DsZD/1nw3aVCq2G+hDbVotSfzUvQ6wsDo4GIl8HaKq5UK3yrapw8d1oZaPrr7c
	 4IcctGkhP0ZGWDD3HRHOekp6PipMBfBFDFJuaFnyzj2E8gHQ93T7JdLVuiok4vM/fyxF/
	 JviChPhF7j2p09HJEds9tOnl6fLB+5Jd/xi55CHQVi4Pt3PZSgGMytH9MbFygtejHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
	b=KxWuMDZ/2Y3BO6yP+9e4vsS0pj+B5/Zrt6tWjqlA4GJAjqY+gqas5V7yklJco+91XhbS
	 PPeH4yq5u1pMT5lm+hFvBycjqlo01El8L7VDg6qMde/wtAqvVMhaAXi+rf5ku0x5rmW5t
	 oYgeOUnGp/zjzRSfRpHp5lKSMxW/Yxnl6h7vKWc2bJr5lRNUd3iwIsiESWJGKSrRD8/8G
	 juuJyJ52Hgr2JgtZWmii9ky1dkkNTCCSbeL1hQHD+Y9KmGYAOU43ND8ociLdv/mH90NFn
	 KKkNkR/DXtZzNcPa7WYHdxENl9ZQRKiai2C07Gwb1QzREEsdXas27+sXVfN8s7TrcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJIBRlrw;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1850E606A6A5
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1850E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJIBRlrw
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1782090241.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797722254; x=1798327054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
        b=aJIBRlrwfAI4MJvyWsU8lYQvAkb7x17Hs9WRwNn1CzDMJIJxUpjtu8lDSeVs40hFvW
         NJe+OYL/8gsFYtrNUzqfOjwpk3zUmxYSIl34hqyAdYlYoal0M+BvUYb5lGMPttrehnXW
         t8uvLqLKW5NwMOXr5fNaBpNK58Tx52e/klNOz6SkdvcxraeLCiFgVuvwj/5uEhPi5pJj
         X3I0vbELaGmsmj2byCoRlhk4LwasdTLxUGJ++QwDb0fgQtA2sAmRvzt2It1fCP6fUg8f
         aAxZUCR5Iie2PSP7HSfkvU/JxLxD4qQg9mtQbDFiF2Jl+jRCbhDkAbq3BXRWUKW0Xdny
         X3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722254; x=1798327054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
        b=rLUHVW9AjsznMmofG3qfJh1fCPCfZiDZVuwSJFCsN9RsjzZqr10KKKc+v/VgVIwQTe
         2SPUgappOUVKVt4h1byNwKgGS9vQ7/JUW6N3dpcScJVD3bDRQmuZe3GhSa6nnzaoS2m2
         DgoLmFQTUvE1g5Xpkb63pMwpU65kBxtQKVKUPNfC7c5nXzC2Wy5Hy7mLf/si9DGZ50FO
         rF/YaR6h0aVKlLaA+ORfkY3/4u9jPLDWVZhhL6pdGSB1jULT7zkOjdCeiAqC5a7xfRCt
         O/8fbkADqCfFpFjfIZzZNXDSlrK73G08VmD9v8wlmydPI6loqY+4yFTlPZWAP6lweJTv
         ozAQ==
X-Forwarded-Encrypted: i=1; AL+hErH2nd1UZP38ZeKkZf5JAMUlsqljpVWU2EG8QrAMgE/8xhkYrCDBpaHyxyb8OGppOYVEyahA0feGWRPtmbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNQjp3o+z+zlEtEHBuXyi40alC1bYDM+H089eAQqhg+u0aR0t2
	2q/2kwDsYRdk2mTGAfNK0k0OxfEYWqD/SSKnUuoV/IFci1DweytJD/5Z
X-Gm-Gg: AZFdTZf5bZI8xS5noC+NBFRqw4AGvkghHqbOt4NM/6tjDoqaoV2Pu+t0uecgdaQh+l3
	sNCUkj/D31+BqQCxCgXKahpDMBjM0RsrjH5wANaDw4esg38VvWfhJ4JzZVnLGRF7Kq8ggeXUQQl
	jxIKELgqqx6btzxa5hBcl8PvqWBEpjK3BgthN8ASlU6PLBMD3YGlXbF6PtdvmecKpoZjirHDiHc
	H9vzlpVHTUd8P0JK8hnWm890WBG2Oh4wlfKOwN+86z1UC85xya2IqxdF/0rZHQ45jcxeVhBwH8V
	/dj2RoL3+YdRfT8sTBnElC6i6Uokwn61UauGxEB0TbGM8NDCa2ixLY1RWgvVpoxI3+UWYa55iFy
	AbftN65F+93mxY0OCyTU9sS6Yn2nqlEUiL52q081ZC+Hmc2jqY+9bYesphPG+VA8o39QKdR6BaN
	d3aiYxfJwE8tD1C/RMZ7xqlH0/mipt/x+A5BbN+5CWXSSkhjwCJLYNrWhzaIaG5Nvf9R4hXYgw4
	ueO+LRt+1tPXGU1hLHgZaIDghaM1Ql5z0OboZsRbxlZhi0Y/o9P2/kXm8BipU59CjssI4fdY9hf
	AjSzGyGZhAJPxmFJ97+RQQ/5Ef5dexMn4vq5nCkZE8JuvrwZSFpDV6M4pnUHfQEHFv0sZhH3MrE
	kD1mkOv2jU652+wfBFhTcN9soQx5/dk1tSelcrGcybtpZGL7Y/kp5qKLnWB6Eul5pYEdGVLcohq
	nGNHPXuWLgVFP/4CQaec+l7j4H
X-Received: by 2002:a05:6102:b10:b0:7db:1c02:a26c with SMTP id ada2fe7eead31-7dd901a3dbamr910138137.0.1797722254059;
        Sat, 19 Dec 2026 15:17:34 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm815755137.2.2026.12.19.15.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:33 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Sat, 19 Dec 2026 23:17:16 +0000
Message-ID: <20261219231716.32729-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772118766.382735.4595126804450160223@kernel.org>
References: <179772118766.382735.4595126804450160223@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This issue was found via static analysis followed by manual code inspection.
It has not been triggered at runtime (theoretical based on code review).
The change was compile-tested only and has not been tested on real hardware.

Thanks,
David
