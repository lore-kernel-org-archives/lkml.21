Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160898;
	b=RdT8LtWNxiRA/Nx1Fmej5QFiAOzvOdo0SA6oX42/cnzc3Xb0SO66o5K6tjVKZtUmUQoN
	 VOC2FCjwe+XZmC5NhLp8jQJfOBq8AfQbYfTZpxt8hb3XP3JPnurXjyTmvT7HgyWKeg22J
	 tsN4nIYy+BPzHRF04Re673U1BC1qFxFHlhSEyqdST88N9FT1vJyy+7Ckdc9MKNfUHDwxw
	 elL0jN9zNhBFI9yTMo/wL0L3II4ydq4PHofXV5Zh54GfHAXUqnONiRLMFkChLcDLv7BoF
	 l/NAfxq3OCR/GZhimTt7AAKzETlvQYug/IU9LtQJNCIUfKCVD1FGEB5+JyeBehYTIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
	b=Y5hBgTabNLJlLDt+TeuI4+90LDiZBIMzUWaQvrtvUWT+iDQT46DjqQSleR6X98zFkT7Q
	 Aa/OKGzy0KOFiowYoM4XOyPkq3HZoE9tnRNutX64HOZ1R+eiEHm8uF53UKnfP+G/8thyO
	 dGuxwHJP9jeaWexTrOU2EipgIU0471WN4EME99qno8oQjo9KoEmxbqRkttTVwnTB2iy3a
	 SmU1s7z0haRCIsmEFhDa7RFb3dKKipESfuwmgaesarOAqvHM6sES/K72VEw4mBc03JN3O
	 a2aqmfzb0yyo48eZu3cYFKFVMHSmU8wnUwRa9LjVZuza5ZNrUp1Mv2VNLyD45c2z/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E55606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so101953665e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160896; x=1796765696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=QffrmDORzD7xg/oQ5XLCu08ro5vDu6e3JdXNj2MY2jMlIF4w+IebZWcAf4KSfmu592
         wJbZMV2zKRmpukuC9/RdQk3UapxWiaeK072y4xuDOBOwuWR/n4nEKdqnj1k221Nvymgd
         2GYkOwwP73yBpLRbvb5w/BdrZcARoI1L2nz42YCscfJzEp3KpLA45sIN3+F1hRqonVoL
         MXIX8uVuJLBM4KlfUEPgFuj5kEjPYhkVfFY4N+Ycq2g18hSWrQ/pYr9IpojA8CuLMM2O
         b+CFmeRaucBCeLXdUHoF6XCbmmuj3erFv/ue8OHKPBSfPKz+Q6zUM1FM1aDo5vpIsiyM
         RVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160896; x=1796765696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=Jwq74vzJYl2SRTB9CdtJLlydgXxGqzLFn6WT1TkHKN209jteivVe7L5IbM5WW5dOAR
         HZ2AxmtN5xt2DTWXbIgXDgBndhE3C8ZcPI+MfT0Edae0UrgnFkk+6oV13eWV+Q8RT9q+
         A9KDR90iHI85YGnl/+yqG+gMCK4JyjxSUpurD5/EmanOlnj3a0GdzD0/4En9q6qZYH43
         nUIplYKY1fdA3ndTYvWNVB3GUvvX2xtE5hQ+sLTcx4jzc1ohk1SI7qvqyKVeGEGSWDfd
         yx/Dtwqu5IRDpW1oS4drBG9UP0tPRMopq02D9toBOOnlmslSKPJF+HOKCVX8pVulX6k6
         +viA==
X-Forwarded-Encrypted: i=1; AL+hErFIuq5GjIM8JQo35pr7asp7zZlf6rxYNDEY41fvDjOjLRWH73oguDeLyb11bEU/mkkQWWqe9uFDz13Xbp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BwlFcr3rMJjkcG2UnO6nzA0x2UsASYpeEyXi43qdgc6u+0/CD
	6K/hvMXMgvaMq6G7cXT4XKwswGyZ7pzr7o1c0en6Ofu7S58tf90GxECV
X-Gm-Gg: AZFdTZe5caz74R1pWbQvuFXKiqaLXgVW+qFhOXObNBxnfWAFyUR8m0dUXLFnhh+V2Ls
	b41pL51CwyAbm1hT3LkxgL8RaTWRxDLIhh35NAboD0I6JJPBXAZchKk/szwZUAoSvolv4fWh0cJ
	YaTa2F6grxXwsu5e+U9pVS89cxLB7u0lGYawwxmexyTNdgZBQRkwGmK+fnavcmFX+RKvZWgwU7v
	BM7v5sDgt4ZXHOkxs5c+L3vQdtPuzdOiQxu8DFEr+gqG7y3MKxMz6Ov5GwTLJMKiZms1JQUVWhg
	jnZeEE2nNuw8Rsq3xSkcsdWKUfS2wtAy3RRyNX5Two4bCbadsNoIbW2Y4L4/vIdhWWa7MCgi849
	Q9lDx0UDbqNve0e/z5G7AHkMrp7hI2XhzNRa0CtpT0ENkoXdgQt00ifv0TTMO+EsnFTLElxniym
	+eZy2ygbQd4anj9/up++wl85ZqBgPxR6t2xWUpYLUuQ8zv2A+mn9HOBCiH/74yS39anMgFy4lyV
	4vwJG1+udkJj92x4oDkTLR0AMvW5HCAvYgVpkevuzGP8KeuPHtaIdOPdGUC3imBRGQkCEla3Vk1
	yGEqqKP5rQ1ASoiAUtwRzdlDpRTitIvn7HJk
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr793059795e9.24.1796160896232;
        Tue, 01 Dec 2026 13:34:56 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm847120295e9.9.2026.12.01.13.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:55 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+e1a88d8b7e4cf6b51d85@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] WARNING in nf_flow_offload_gc_step
Date: Tue,  1 Dec 2026 22:34:44 +0100
Message-ID: <20261201213446.1073301-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <auYpS96ihQOAR_UP@chamomile>
References: <6ae61c88.6552420f.2a0efc.0003.GAE@google.com> <auYpS96ihQOAR_UP@chamomile>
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

#syz fix: netfilter: flowtable: extend ct timeout of offloaded GRE flows

This is the WARN_ON_ONCE() in the default case of
nf_flow_table_extend_ct_timeout(), inlined into nf_flow_offload_gc_step()
here. It is the same issue as "WARNING in nf_flow_table_extend_ct_timeout"
(extid 521f7e7e2b974abde99a), which commit 46ecda278f6e closed; that is
presumably the patch Pablo mentioned above. syzbot has not seen this
crash since the fix was merged.

The reproducer offloads GRE flows via act_ct (flow_offload_add() sees
l4proto 47), which is exactly the case 46ecda278f6e adds. I could not
trigger the warning locally, though, not even with 46ecda278f6e
reverted: in my QEMU setup the conntrack timeout never drops below the
5-minute threshold, so this relies on the analysis above.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
