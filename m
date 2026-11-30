Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064810;
	b=nl0NBLi/DF0oxi7HxkAaOIf5gvYvlpKZkLwgU0VwPAODn0I1dfImMxwEfLLfH1ayS3OA
	 4nCkTX2Gz42fENgHmi5bl2Z1yYbEItmUNvZHvVJc5MicZtigc/l29vlzUCpfKbdD3xAxX
	 94lT2oOo1Ir/HSuiy89Kfgo6aAZHLSJm/euuvUFzFJ7LUJ1mgifyxgaursHTD9HC77o+O
	 HHPXWlP4bNhPu5uYsv9EtsARHG6rsp0KqK+RYazL5EihgRCpiCVef9GXSBG9GNb/WQ/lR
	 NIcXSlscYRK3rNgo5PszL2l/bhFD/dOENsz3BvYogMxKq0Dvj6bb9m9WZ9MqGv6di5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IV27GTuAPW8Gj60L26V2w/BQQNo0LEsBXRhmrswEAMI=;
	b=IR8D8xbpM/tumDwm83NJoMoaCoDCJPRRxnH8CYnWB81P+pIDaxGkaFoLoNQJ6TkEfuzS
	 mpN8v+ZII+2Y3g64Txt6GSv2QSJtoGwMR8ns4vmMiUso5nf9utGb+eY+C/ieI9ERSFO8F
	 Xj7r6fYQxqg34+xtBeVu0qjSA0g6YMCLjhTKqbEbneESWioocPo8ZfXHX+x2W3KHA6Bul
	 aT8LS3BA5l5D+GeLVtCTxdvBUra+j1XLadK/Sr3NYSH9VJCqbuouWWAcBP+MsMqFRzkrW
	 CSzMx//T6SFttANi5vBKqCRwaplCz46TDuxA31xoKpTdvptVJCiuRnT9sujfwq1OF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csQa6zRw;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD02606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD02606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csQa6zRw
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so9430774f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064809; x=1796669609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV27GTuAPW8Gj60L26V2w/BQQNo0LEsBXRhmrswEAMI=;
        b=csQa6zRwhH5s5jNnwfGb+KUq++EpBEHLXQ/fL+4oyXt8RX1QkxmtTnNeoc5NuiLZct
         5H6JZjs0rQw6vZHqCPDzKtY6MhFgtxwD9NtRMX3qIgSRr32RQVyHyLDdVQgI1E5Swbvg
         NP+49AI1mKc2lnPBNhxJLzCmaKnvevLVXgxiZc6kVRL/bBPgZvhlhjs+s8N/jiOjromi
         AxvCopj/d5x4qGQ4QjuZ1Z2zuuVLKOOX6/KMvNbO1zyNsA1UKnZtZIjIZi+B6I+qRJtp
         IiZ2LFB+QYeBliXEB5HcV31E9Wfutq2L0Wc36HP+j8anwJ2VWz/lJo+zd0dKDsVEgCcv
         MrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064809; x=1796669609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IV27GTuAPW8Gj60L26V2w/BQQNo0LEsBXRhmrswEAMI=;
        b=U1Xre8uFypYKdVDvdHgcCdR+tgx84CehksPIQWctLWYDQqPN5o70l702+ag7jVIJ1b
         obp2zCUnDMg/gFmuzwYa71tj51m0wlXq1DvjC2+Yyji1CiHl80Rx/0DP0U5O3BAob4c/
         kYim7oix15EbN4jCP7NmVh+hbNafbuTcEf/uVhAUCdd1oagYql96VgH/NIlQVL+QxtT2
         1iAznWjvo+sqnaFMwMiG8eP8eeyJzCi05NvisKghMfdBCfkJKdhkqKO/GKqpUoKJGPNb
         WTnMjzNziZkoLL/s7L7hsb3nk7lcSdseUVvfTaiGOboeXyWnjm67wXBlWeGxT8ZmjHgH
         tAJQ==
X-Forwarded-Encrypted: i=1; AL+hErGmOIRNrfsEnSRuvDOa4Ve7qhrqlxBYgDuEBbxD0EXdE7/iSnxsSRWKeRcm/+p4wLQeagBoRVq2e6tMWKs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sR1II/CO3629Rlj0ZKwNTaStaP0NV0kP56DZk+i7S3tfe7teY
	XRaGIoUCs2EKikm4TcQ6oxvru8iyVAr2hp0MZtG0hdttDQKaGAysAzyx
X-Gm-Gg: AZFdTZd71bUfucnP0yKDWa4KoZFiUiq1ZU+zzp7EkpXSl/XhGwaLm8e5V8xUYtJiMax
	Q+sCAtNU3lrWLC7Iqbvau5NbifhAqixUrNTAo/iZoDjXEb0ysS2nubbBQ9H5o2UDt/T3QgJj93/
	cExh3xtJCYirH5ha1RmylSNEmbAjK6vyuhOwDRPqgtiEQsdqxr2lPuHwh7p2olduJ5ZZTfavDoz
	HkbxXbBGz3ejxMVe0SXpuhdQ5H78RfLdt5KT5rBsfncLCv1Xh+Vt2mvhCWanK7f1PD99JLRrWTX
	zoAEfvQ6tgx5yWtLUH6ebDjU2wFQLOP2FvicKZ56poTZVeBtI3x0jY4dZB6R6CEZKaIPf+qkV1G
	rBC4i74A0J+e/Sk3uTdQ7YX59A+anPHM4AJKl8aTj6RQyoTbvxkuvmY3cjH7wqrBksrAeaszkoq
	7JqU6StNfzWHY9NW5ObPyNAhZSbUmYKj/XcYsVJYR5jMiKXmic0O3gXYHMiruWF3I5qYBNnK0/i
	wo0XPezAMYzKcj68nv05gXa44Se4HVQQiS9xpeQFhDq2GcxZTRB/EqAKKzZiotv6nBvbFqkf/gC
	2ueX7MrFplSf8upGEUak33UmF77DInR0rZlEZA4Y+hP4aeGqI/Rku81bK1c4rbdgPcJT/Uo618i
	9a/q0MzP0aQlP7uVH+xx6z95LDbVCn5UsvaJidicjos0dA+9aCWOHJUiKQpzWKkvxzgYwxCw=
X-Received: by 2002:a05:6000:402c:b0:4a3:41e1:9d16 with SMTP id ffacd0b85a97d-4abb19c05d0mr67160973f8f.25.1796064808425;
        Mon, 30 Nov 2026 10:53:28 -0800 (PST)
Received: from fedora-portable.home (2a01cb0082e4ed0003fef01df0cf8b0e.ipv6.abo.wanadoo.fr. [2a01:cb00:82e4:ed00:3fe:f01d:f0cf:8b0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm75881553f8f.14.2026.11.30.10.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:53:27 -0800 (PST)
From: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
X-Google-Original-From: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN reservation fails
Date: Mon, 30 Nov 2026 19:53:25 +0100
Message-ID: <20261130185326.101511-1-ilan.bonneauzamon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130181207.GB212336@yaz-khff2.amd.com>
References: <20261130181207.GB212336@yaz-khff2.amd.com>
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

Hi Yazen,

Sorry for not addressing the logic change directly earlier. Following
Mario's point about the case where all roots fail, I kept a failure
counter so individual root reservation failures still log a warning and
allow other roots to be initialized, while returning -EEXIST if
reserving config space fails for all discovered roots (since no SMN
protection would be active at all).

Thanks,
Ilan
