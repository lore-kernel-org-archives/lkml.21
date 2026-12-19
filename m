Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655708;
	b=IY1d4AddPJKJGVqBVr/ME/3AcESoxMPVd+fzJpiPsgpNXNtHOgheKUNhgYVyEKTQsQMk
	 fezKNBesDLD8U8NcB0H5kDvx7Si4A8tlz5YQkj4fmXnU/GLLIMwsIhWrMCoasmCMx+fYn
	 FN/qSYMDwv7PQZK4hG3A6eiR1ow0/my3tAf4MxksoQQn/orOsXxiakTsAn/azkaVyr9hb
	 8p4Rrfn3y/A9jheDPo4RJADVdyOtzcme0vU3y1Y+mwSQC5I2rK9mjiHkjJ5h45RZIeNPe
	 BZyNp3ua5yc/w6wDzBJqPAqoxTSj0xEY38nRgie1VBtGDNXph9GxfUi3byHyuR8VB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
	b=xfvcdKCnPz1Vqgx29LKUUZC5E0nsJalrpi0tAoQ6XXCgO60jPC4StTiZqyb72tyJT0sr
	 fmJcjvwZBJKpp3yeN7nfhkla7/d7knFEt04is5i5OD6xETCnO7lTjaqkHxoT4ZEs78mgq
	 YAxD6gYx6EAiBQ2MhH55t99RlrDAzDcrAOk8feK1CqOcc2lwlohuBkHPaEoWNU3+1qjGd
	 DANF7fxLyAEcY2U750F7nbpNFWwM1lMXks1cLKuPP0rLGShR4VeA9Q0cnxl/WobsQEG0B
	 RVoFC5Jg/miKk2kcoXyAh08xnwvUX9xDswV6D4fiPCyqv5fmYof2VAuj1AZMPk2NuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395B9606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so10953665ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655708; x=1798260508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=NheduAZm4VanoORMHNqQXAKtp5Fot2lk+IELT2aGmWnIH/X7CjfGofDA9qrHfE/Bk/
         GA3broNH4Ivb/XRp5A7GPHhP2/sBPGkTgbJGUUz4MRwHgE8tk6btqpn/MZZg38WY07ph
         JOQoyi0kCg2M97POJn27O5Y4NVr/DbzIBMH4zGKoEnOkLBLuQjf9QWpVFkQtQi8hSH0C
         yoNX1lKDdx4ruvvxc8i64txIJWG56NrXsxGDBW+PYAvOfmt0NjxOub5op3AVt9SEsa2l
         3v9Q2c+7s+nXp8pQ1IZTbuaXlWu4jvZnyPffNql8FxlH+YkYjb3XH8YbyMYFZLFzRqkS
         x29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655708; x=1798260508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=tVSPvAsoyIMBEkoPuRu+g+YYPEmh7S+4mcGhNP/lStmqskfxMDomd3KhkajLLkza/E
         doumvZoyYDAvQQGrDtyZl0dYP4d3FrV3wxrKUNJQHYIXG+179WOGxj9dodKQldvrcxhX
         mIjCl1+8Bar8PKK5vrq/L0zC2iA08GHsx9jHSmJLEYZJOSzFpnZLZDrrfPDHtvUgUGhO
         l5+QlukcM0fmhK2mnfsEe7ONRr/TQrmrMEU+AxKxrpe9q+Yf+MYHS8X+lA4XyKHKdSjv
         pmLiHWtJ6TLzo8eqFP/oQ+sqvFL8MI0DAw5kbKM9DzDR6vPLLXVSS8AorwoK1HcvcY1p
         ddiQ==
X-Forwarded-Encrypted: i=1; AL+hErGYdOqdsE3vJvhNFobcctHqGpLVVBz9k4k9UVlidR+YoHTChsEge71usehsSvoyTQtwSlB1vC+yxd9CB2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgb80wWsr+vep6/xLBgy09xzAIz75nZueus6WhK9JMkbvHUebh
	XzLKvJxYVdVWSf9LVbAsWLc4WsKBYp7t2FyhMYw18WVjpQ5LRq4wRVzC
X-Gm-Gg: AZFdTZep2BwtD6ZLnLPM6864ahqyqBHQVO7fbJwRaV5ox9UPpx/LsZ2gy/7HwDGHaLu
	+8qhrxHvKRaQbHdm0JAd1fP8hXvHyHDc6eA/QwGoqhQjpoytSkeIKGrm26Pr7ZfyLoUchzFZJWi
	0sn5c9BNKKrFnNr/pjcKOrsNS5KvvMS1g6uArdN1kjDHfnTmfgRNMSHMBf+AdRgraAZKgBwf5Cg
	c2mAY8C5mScDvsFpdRZ8HU2TGA7/kMzknSdVfgXyHjWixwFRUEu+WyIvLDpgE7gHYhIqtooYgf8
	FAymt/o3sCtQJYfVHZbjztf8MhxKyWUcq45rmegY9hdsrZzP9Ps7G4qYEwiA7/GvC/l0nF7p4zq
	og9JToOi5BJPprNtMtOPDNcT+2EvhpLpaaEKrUSYNsJzkeXxA9a/p5+TgGrhSdcwHAT8cWi9hH+
	VLqsMA9GfrXmkZ52m3OVet703uiD8chUTyFI8C5der0U4sUcJF54NfGcEwRO39ziA4a5w/SeLWT
	CMGvUxUs7hFsosyTwQUCBHyuXsh+17ZWVUqof/q4kQn1gGBhsSuKU5xxNayFHhLngLz2jjcx0U3
	0xswVEGPgRB42fZuWLzAtuyIKaGzSCzaSnGBOxSujUoQlsS+/N/iAK+wqcw=
X-Received: by 2002:a05:6a21:ed12:b0:424:9fc7:c5bb with SMTP id adf61e73a8af0-42cb7979428mr612842637.69.1797655707549;
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm485658a12.15.2026.12.18.20.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
From: l1za0.sec@gmail.com
To: cel@kernel.org,
	jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Sat, 19 Dec 2026 12:48:18 +0800
Message-Id: <20261219044818.3929348-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

When CONFIG_SYSCTL is disabled, register_sysctl() returns NULL even
though no registration was attempted. Treating this as an allocation
failure prevents the RPC/RDMA module from loading.

Only treat NULL as an error when sysctl is enabled. Always destroy the
counters at cleanup, including when there is no sysctl table.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: ce89e742a4c1 ("svcrdma: fix miss destroy percpu_counter in svc_rdma_proc_init()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sunrpc/xprtrdma/svc_rdma.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma.c b/net/sunrpc/xprtrdma/svc_rdma.c
index f67f061..bfa6741 100644
--- a/net/sunrpc/xprtrdma/svc_rdma.c
+++ b/net/sunrpc/xprtrdma/svc_rdma.c
@@ -213,9 +213,8 @@ static struct ctl_table svcrdma_parm_table[] = {
 
 static void svc_rdma_proc_cleanup(void)
 {
-	if (!svcrdma_table_header)
-		return;
-	unregister_sysctl_table(svcrdma_table_header);
+	if (svcrdma_table_header)
+		unregister_sysctl_table(svcrdma_table_header);
 	svcrdma_table_header = NULL;
 
 	percpu_counter_destroy(&svcrdma_stat_write);
@@ -246,7 +245,7 @@ static int svc_rdma_proc_init(void)
 
 	svcrdma_table_header = register_sysctl("sunrpc/svc_rdma",
 					       svcrdma_parm_table);
-	if (!svcrdma_table_header)
+	if (IS_ENABLED(CONFIG_SYSCTL) && !svcrdma_table_header)
 		goto err_write;
 
 	return 0;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
