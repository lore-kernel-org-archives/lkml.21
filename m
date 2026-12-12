Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086585;
	b=1UDRmLvFDZzq3RiPlfrkCqMsb7c9nA99OBSS+24OPEpaDaHIhMH5QBwJbfRpuZoODK/x
	 WdeHf2wiRbMKK8EV1c0E55xedj6xphxNfM1VeQyKFP8H0sGaq+wmNdYrzgrSx+Er945Cg
	 vz8NaQgT7RW7jSNeEv9bwmbz7rOHJvBtnATgXKJ3TJTWokjiLno237yr7GMKb0qGieoIE
	 ma1DTP7e4nqsKv6XKTUt4tZoJ7sX0S+YbCfNwQ8YY3KM+Y5pFMCZflncv6BtMAGFM+342
	 zybLAgm62mwGUksf2dO68uy4HHivKsueW+Vlp/+LxAbTFRsOQH3XWqZFcP1UVx9rrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
	b=EBVdWA5OaPNsHuVEnYhexN6DFQTCcIQFSVdbeJtgMWKQ3oignm3UvXnkxS86H8vQ1Etr
	 vJ+nerbkU4ePlOgnbSbiJ1OdIHsBs0tU9mVfXDJ8HNYh84yfX7Xu8U1EkcaxZ2aR/3TpG
	 LwPeUSlePjij0pPXxn2iGufHH5cYOVd/MHubuuNctT3VWBAqQlCcQyTaWhke3GPRWbVdM
	 h833Xxk1QLmwHJvoAApVx0Grqj6nKppes644sSNUsVlYq08RYDVOEf9WjqW3UU4BXUwee
	 5260AEwuX+6kXDR3FPCwVe0IyPXj1M3Jl7M0c4EJl2EopYOx1I4qnBQ5Tjsac18B97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzxdvA7b;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59239606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59239606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzxdvA7b
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1331921a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086585; x=1797691385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
        b=qzxdvA7bOHqbKvLflO78m0HMv1pw7m7N82TXGJEnHIsHpqhm8Mc8EHG3nicYAUZzqW
         9FaImYcdK4EcvFhnQ21XVJXMScQI6jRUBkRMbxKFoCAslOJtX837AgYEtNuVP1j6JoJO
         GDqkayns8fM77oIZqjckgsLlADI8sIO4TbWXOofc4vo0XQgAlRcxzlT6VRHbKqsqA5QM
         yPwAHjYqLVvlIiLo1cKMRj1XLDWTBtO4FeF8tYcsCotz+vHXtSgs6n07ErakuXQClzam
         wOjS9B/xLGFk9LcKbucr9W0M+LHdUjvGsaXDUGM6HOJXG4LLQhoI4CQnWM21sZp9Z17o
         EpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086585; x=1797691385;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fx7+djfNMSUkA5oJxStEyKt6h+RqLMWclZyVISKYsok=;
        b=wO4lsJ+bzDM2o+yCvK5XpMv3TKtj3MPZbh86Ya6BTv41QsAxyUYMLvOIopD34ZR4eS
         GBU27HO6PkYZ5zw0VIMgZ/OK8F0Vy9RfbA5nUbE//IZGK1oHHCARNmFHaesrDGYyJZDO
         ms68XWcUTio3yuFUJhOPBq178Zhx4idfXE6geUM+OSrFAu8qKryJouKuu9wXGg2+pQuW
         RjCVHtHlzEDgG97UJJhJbYX2iWzy7GEDL3k9mn0iJUvbUA6LcEmt7gXl05qDTqgAiFjl
         FvGzmo/yfiv/4XNbR1igTi/Rqdsdc9FdCba1tFQNUFe54xnOC4PGpR0txf+bHaSTF+OU
         yHWw==
X-Forwarded-Encrypted: i=1; AL+hErH4vY75bRw2UZt33zOA7mlLOn//fI6rQeXdEgYnJXT091+pHqOdPzNoL13o+2GHl5jrWjOk29SJlLVDKYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+iBttIcWmG8pauA0kRyOQRosT6sbCqcofmm/lQwAqgKhE7wE9
	JBCH38+Ej1RHLaYuVUc09pa0H/M5r/F50tmzKAeVQvvog56x+0+LIHHf
X-Gm-Gg: AZFdTZePxE6B4cZcZeIKh+e/TKA9OyJ0nMuT3PGjlqCtSHRGtH8t4dx72cBZanc6lsW
	hCKVy01z3cnjT3uNDDufyP5dI+9GZ7pMzZWf5ITISljlwE1VWffbhTQ1hfGQdSsK2ApHtCMS+FS
	IgE8+aBvYiX9db3RlWvqyJB3Z1jziKeJnkyprIsfBdpAXwEVjN791l91SHzmjgDqQ8/DxhCEx+S
	eseo4pQ05YJPnsj53YGYJFbCSRDrcRwTb7tph0jZ3pYbi7lDkD0NZKu2lpj9h0T1fQLvRZrcwjm
	7aGR4QpdshV68TFIL/Ds1ZKYG2vjabKmb/NU3sU5H8TKyvXa1nduvJ8tr2x+3gg0IYcDcOuCgHJ
	DMfpiaRhfJXfkIpould3SqrPXiSvsXhrFI0i7z0hIDWJWQkFLUIGSy0VvPAhfEc8L2rV5ClzUTi
	PLhKfb0qjdahQj0ly9sDT+6Z8M6YUciwblg0PwYTpjw74kIGeMU1koldCKRrMHrXWHbh4UANAb1
	LYxacoxEh+ZMl+ESd2nfcGkKujY/ZyGjGyhD3YR9J5Nw2DO0XRvaE+p/euyE9fkCw8C3ZpNjEZQ
	+h0v9sUKm5i+D8TieyFxboJFoUBEjSlfOayLJC6rbimrvA4DESWvL4USULckuSzjKa6/bkQtx2Y
	xlqX0cWk2OYIQ0T4djx0iHcEW
X-Received: by 2002:a17:90b:3f8f:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b8ea0198a7mr882950a91.41.1797086584687;
        Sat, 12 Dec 2026 06:43:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:04 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] rust_binder: report death notification allocation failure via BR_ERROR
Date: Sat, 12 Dec 2026 22:42:45 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the ioctl
return value, and prevents the read phase from delivering the queued
error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

-- 
2.43.0

