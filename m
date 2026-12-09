Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816020;
	b=gsDm0h8VtFzAKK55G0WcbI5MwmZZFGjk7j3x2FdOUNmQew9RiUnCZuRhX8WAFW+AQCY1
	 YOX8xDk0KAuI/LpS9TF5acpKB8AuaHwb9vJkPP9XfLA4g7swDnPRcwRT5tHX/Uvv/+JbF
	 wCI3gSAHEK7O3LUGQNk7GnVj41u6AzUdhm57dvb9xbHB0hKfagfwbrIa7SQ0PHx1/iNvj
	 fbgTrwKOpH1k7JQ8XDtV32qG2op9SK/IyY6eRZCf+6iY3lxtn0bTB/IFSqxXwLDHZidnH
	 Ipj7qziqJxkfNsj3GIS2xHeZg11lFqgZTJ17mWSSr5H3+1mgqoUbOpExwY6R2vFu1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
	b=vSpVagRRUC8hG3h+0sOD0OI4pif4mDiRcRYGFlN2oL9rYLU06pjhb5FVGP/kyX7cg6wV
	 DytZQ49ZYCuP+a7NG9WY6EaDSqm8eJMLoj0q7I69euT01ON+OBXycJOJMoisMWSQxs3E8
	 ibZqmLNdOcTcg4kQdhTY0Iq0lFO17nrdJbiBJZ1C/tw1TSuhyv3hvajp3mnjPQcJ2mPaq
	 iBEv2P7wkueeYivAj1FrVyqPKI9ZsnJ925GwuehZ3zbPR2OzoaAzUeIFBKZ/5wp88ljJ8
	 Ed9oyt6pOX7SkpCpWYgXRpiSybFzh24s61FrdIF6v/jaWjDMIezl8vFWGw7/TkWDLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pezr6sFk;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADE360A2603
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADE360A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pezr6sFk
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so741509f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816018; x=1797420818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=pezr6sFkCfTCqx5ctH6TRx6IQ11FTaT23mSBUoUszYVMrMJ97XCsE9scJVFjnCXYAK
         6qkd7R+QCTr11Mtu7JIU6Hp6TSvBaMos60l4096tEkHuM6neoUENAntyFUEEH4ZXxLqU
         IBhFX9646XTneZfY5PkFubiT+Mmqk6c3PX2zghnYRf5fTyOJSmTYHnxb96VgL6hKYkdp
         GkZPy3tOb66g83IfaY1l5SXmBH/DfJgcdoXFpkDH5RBQ4jX050SxKMqw0yt4BGaukwrn
         wIAubKnGpwfDMToiGlBzcfCEJ4Y+m52K6NCmYRK5VTeDQ+IO2cWHQySkRhDxD0z8H2Cu
         6nxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816018; x=1797420818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=mnuSS7aP++j746l114B0EMAp6Xmdiw03gLkxfK9PRW7Loe5xRTDDsc6BRVZNt0pAtR
         X0lg57YMyXb1uMvs5LKg6OUOtP+pvkl2/hDe7DxaaE/fIRfoyNw99LqNVUfdFUTARCU0
         oOcjFkNyYq/crUpbCyyaDBWPga5guQxuLKgeq7gfr2JmN6dmvm3LlprFFEO2mZlTtQC3
         x4q+EOIapRDZWlOlcKSIT8vmyZHubi+JINVmFDw99lnaP48WTMLYc9R+acwZIJOqJqhm
         1Ktp0AEnkjzoX2KpOMKmTZFxztcTvMibLdDXRGtpeNoiVUF3N7xE1tOX4S0Yl69x6gbL
         Il5g==
X-Forwarded-Encrypted: i=1; AL+hErG18C6GN/4e+foEuuPp5bmjQAgixRfNialVXJh/5xAuCv4R2KJJh9SjPQoXsasOOPwW2PKCoc4f4b09pOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWSbJLSEhae9j8whao+8ad6QHmTmqLw/K8Bqi/1q0xAgbTo1IV
	ohRfXp2UwXJhozzjAUqr8SzfEuqWsK2Eki6DdbR2KuMM4qtqHzPjZ+ytoOgoreRyc2s=
X-Gm-Gg: AZFdTZfgwSAGZ7R89Nzt5kpT/Nx5X7v4vLpEbjP/gHyEfIE74zHX+D0/fbUyo/NwOGV
	yWCsay5PlGXnHeUwu+rXidUMew0PuHs77RwHBPYb7JqnKPfcOYJRhv9ZHaE9njD/+KWDMaYSXhB
	bVVCfz+UFW6AyKuBvx3Zu+5mKdvD1i/luIGiSPvkjAqYQCkbIS3wZ1jRtIDZhXfVWgHmm3jlWEd
	peasHYIRsZEvuzKqIUnqVuelSdk8t/aMqNfCKvILlApFtuc0BS9b66CpTEmNaczb/ybdO/SA3PN
	mrptWsmd5+JMFpa4F9RVbSGUhBrquQvEPdYoejuiTe17Q9MHyfe80dzTK3Gl995q3br4T1sSFr0
	3Eb9Oa+WKnfC66Xod/yS/XiUTaTo7fBJMiG2AGDolPRBmN+z4qTT7+pAHMrDSSv3ATa1WhJTGC4
	5h000KxyGAsUhpGWSmw3FaeBssXtINK3RHzEEYDKkpl0BobOuM/pTiqBKcBJR4XzXb3zKW2+i5A
	ynlDMMAXhJnby4UcSB++2GpDaKb3gB7fuKl12DbY3XsRWRbox0TSuJilE9rNnbHVNBpZ9nQ7ECR
	1wNuNG7NWttzpLVHhWffH+ORNoULP3v7v0XU8B84OKu8ssoWUwp/aAmeAtbOtCM3vluADr50zg=
	=
X-Received: by 2002:a05:6000:3101:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4e03fc973e1mr5391038f8f.3.1796816017858;
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 4/4] drbd: pack the trailing union of struct p_twopc_request
Date: Wed,  9 Dec 2026 12:33:31 +0100
Message-ID: <20261209113331.1837009-5-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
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

The union after nodes_to_reach sits at offset 20, but holds 64-bit
members and so keeps an 8-byte alignment: the outer __packed does not
reach into it. Compilers then access primary_nodes, user_size and the
other members as if they were 8-byte aligned. On strict-alignment
architectures that traps; clang warns with -Wunaligned-access.

Fix this by marking the union __packed. The layout does not change:
sizeof is still 36, and all offsets stay.

Fixes: 4b8615812663 ("drbd: extend wire protocol definitions for DRBD 9")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209033830.p8L0Frod-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_protocol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_protocol.h b/drivers/block/drbd/drbd_protocol.h
index 390470e130e6..a97012ba3f22 100644
--- a/drivers/block/drbd/drbd_protocol.h
+++ b/drivers/block/drbd/drbd_protocol.h
@@ -673,7 +673,7 @@ struct p_twopc_request {
 				__be64 exposed_size;
 			};
 		};
-	};
+	} __packed;
 } __packed;
 
 #define TWOPC_HAS_FLAGS     0x80000000 /* For packet dissectors */
-- 
2.56.0

