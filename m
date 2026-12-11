Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961265;
	b=Z7fteYeebLOd+vpZmjxGD3QGtAtSP1BHqCvbU+y9HwwA/6wnuBEkuvfxAF97r2biND3V
	 PYLvpi5MtGaiPL/Y9j1kX58Rq7b6QKsvdcbde4mQYf6EtKoBGlBym+p4wm9SaUPy1sTPG
	 a1kUvLbwv+wGsH2zznzIf9QBqi84b8zqBSdCzwl9Hbd0R+Rlvv8cTY22t7VvZfH6lJb1S
	 x6dm+51MAjZUOtHzKJ2Lqdc5Pokdj4SdjRlMSRWB550jE4P/Bc7FParI2eSUadNNENBOM
	 tawR+4TGSHZZU0FRQZWIU0cwrK7MrxtP90n5t4uxapk66RPUXfzEKkf83liXmCHuUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
	b=a3trfuedXQtCijgRpqyPg0iS41Da20fiH++7PYViFlIuH9E0KgUY/S4ZU7GjJZ0lRZw7
	 hbD9XS7IB1oHOiptI/PAuZibCKtD8jdd7wEtmFZuYrCXFOGvh1wSsKN6hPKcIEcylty0M
	 RoSxSWkt+sR/FNq6Zvw0ln0HG2eOaTYPA/qvHjsSeXKIw90dP20pmL98aBvo3F/dGrVFp
	 tdQUuNih2lqgFn3bK2NsaJL2/doflaTILx/u7Pe4aZoEpAMrJK2pLWAVF0gN/okf5xfqm
	 JHqg4kKE7qupOxGuKI67/sDKSkl0UprZSJaXaxYrPXQRp1h6OKiqt/OCFH7CYeCWfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CE4606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d26094beso2142727b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:54:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961264; x=1797566064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
        b=tFbrtGBI1nryOGrpf7HYDqKrWOXg63+Ct27X0ATgMUODYjWZIndQbTJglnBMiEok9r
         JnAlEj4LpAteHeUEk/XIHEShv0s7K/bBgmE6cz+ByEbstwDW3jY94MFdkUyL+KPVQNmq
         LmanvG+v8RwHYHzUZLmCl9/EH2wXBcynUyXL2BLa2msoYWd7iZ43eYWbCbUOeQOkVX4V
         y7MnPbe/E5xOYiP7BYegZqx0/5Ah+mo6bH1wfpTMGQMJ1e277+Ra/ZF1uxtPndZB/VHb
         WUOJf3gf8rWi5Dc8jgGjPLGG8gcuXUZqV9AYrdDSpyZm6hWysISPsRehN59GJX078uUf
         iyJQ==
X-Forwarded-Encrypted: i=1; AL+hErFRF5wzCUU+F0tiurs8rdk5lAc06mcHI0SSBSM5t2BL5RYyBznL9ZjhbhWMPAAmB83cgp9jrMlIkcwfaQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YRryLNsK+6SwRw0ZyMDk2DPTwvwt1Y991PXBNWfk5NIyopWQB
	21PD1jWJQ7KUKKQnpaHqcqyD/QLpjw+Xolaj8J2rruMhR1qY8d4VCXTW
X-Gm-Gg: AZFdTZfXKTYQchiQ4CgT3XMGkvTyxFEOzCWI5qKKzbABRGfyrQXGI+UoXc9sOYmbWW/
	z/l23BVmBhjhe5PCXJOXiW4Eq1V/WrWwyHewotraScwwgkArIkuIogOufOHxAuTTg7NhQVlzIvC
	wMMQ1jOUSEWgXmv/tf0+NhddVvHPpFwanVBIYg2NugRqV1GCR7RqTAz6OzcKiXDKZ4b3DgvU62e
	k3kV3aRyRBmx5Jxa/dfwvj2FqiIsdl8wawVo0Qq9Arja9/bvNyEtyjxg76BtAqg+e+Ejrt+N0nt
	/2BzxCc4gsBpG9CAPBYDCJE4QWC9FYf4CgE8jHhIHjeyJJEcgORuwJOdVPQJx4Dh1f4++unVdv7
	Wzb3YDa84MPVvCs7K96ajr2Pdd568i60wl9qKHmY14bKJ8RQp6XGc/SXVr/uAR1kaQoKVsITVZn
	Zk/jFTc3ClXKq5DjVzV5HBWTEqLwvlbqIgQCQ31UAeIDa2fBc60IqMaN+ZZRb4N8p8ha6wfJdIf
	5V1+MaQiZEhVpfG+rrBp4G41XabGwnwvxdzOHPYmzJAY9KfPWTTpqD12jSJbJsLxg94FRg6Dum3
	gVzYLOnJ6ycHSim0ydtIkh0arJ7eqitbEMoocXWWVkoxeFRR4UvajvDMndY0uMXzEKH8v0DjJth
	KaafpcLp2od4PrARsUUm5vUSlvtWEZz/bZRBMsCvA1N+pUluOGw4q
X-Received: by 2002:a05:690c:f15:b0:8b4:d6ad:5638 with SMTP id 00721157ae682-8b75ea81a78mr7270617b3.13.1796961264465;
        Thu, 10 Dec 2026 19:54:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm5315977b3.29.2026.12.10.19.54.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 19:54:23 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
Date: Thu, 10 Dec 2026 22:54:21 -0500
Message-ID: <20261211035421.11095-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev> <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de> <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 04:27:17AM -0500, Joseph Telaak wrote:
> I'd suggest it goes through the MIPS tree with the rest of this series,
> which does not depend on the clk series, and I'll drop it from the clk
> series.

Gentle ping. v3 still applies cleanly to mips-next, and v7 of the clk
series [1] no longer carries MACH_SIFLOWER_MIPS, so this series is now
its only copy. Does that work for you, or would you like anything
changed before taking it?

[1] https://lore.kernel.org/all/20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev/

Thanks,
Joseph
