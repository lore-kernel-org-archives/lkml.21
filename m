Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474000;
	b=ezkMMOZXLxtEySAbavitQ5dlH2J8rx/rtrpbj+CSMR0/L5yHM0yrAWW7K8wXQ7ic0GRl
	 dW1EgjDDx8TgeBZgimO5QIm0aUBwDqDzgprED2u/n8zGJ1sOu2v7GBRUfKXVAPE7ee2Ut
	 IhdlvT76yaN7PnXT65EbjskCwKUsDuI+geWqzBA2npfjA76fk67W72CFBSeNwY28GurhW
	 +u1zwopLYzQkdBnqIfmAFgi1EMGkzKFWN3GZwCKi1iVtK0OpOAX1VJybNRUC/rUlaeUzo
	 SxQVjVORC5P9gLiTEQdHOgOcx4Rh+f8UsYb6kDUO5a9Fh5xEtpfDlSc9XhaWQ/Q6CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
	b=5qjKujOhSelQ8X/POoBd+T4fHXKgBtAAn2CndkNsM+ifmG6FlDz+i3bvTkazyiTVij2q
	 meR6GFBkvIE26m1l6kpbPGIf5zMSXtybitSLgrjeCZKgO3/tiozWor4T/n+MTdrcKT/GZ
	 97cZOOOXZrs5HWFX23L9T3KxgqqZaQaB62b8cfYk86ge2b1+Oku1AXFMT2LutEe7drxZ+
	 EBBmUd4e5oqU/aRqO62EEctkpHsatJukUutO5Oj0/eilpx7H9aPTJSD/UBDKMZg/nqqAC
	 Z3QT5y1hEdbgcVBrpPXObmskBg0gotSK0575e0grgOf/zdyZbGjAFecfoUT7+9WAcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYZ4xm2Z;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B00606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B00606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYZ4xm2Z
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f402a5e13bso1578225ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473999; x=1798078799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
        b=dYZ4xm2ZXO8CmFA8MtAXLP/JMsWgXgL0gBy5zjbwJLHeiXrib98sdtPIxU29cFoU8s
         OgliUeE06+stPjyDNGDAWFXh1USyvm0UaMRuopSPZnwd8j963+Cv0y4YB87fDUBan8fU
         OppFuA6DC3ywuxq5qNn6T/sKyDvoqyI/7YcTs7U3KuES+5D/49zGUFj91kvjXfR6Mwm7
         NM1VOPfxnyyTygry58hoJKRNJmLg088cJA4ZM8p4vInR/JolLZw5ERvTvPmR3Vhuyidg
         zNh/F3D1kpM8kARDXRlhEWoShYXJAtO1lEoXmTxR/dPc4V/tTbH4Gt2HN79S9pql9NaU
         CGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473999; x=1798078799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJV61CnLe/PnyknNzf3oMU0+fUBgcR0WVyklT4ntJh0=;
        b=ZK8qLScueHoT+bhSap0u0eSaNau+0TVrXPNJZr2biq9djLFUf9FWopVabbt4/vHZOa
         M+etGGIXEmfUWgVw7fTv06i6IFZaPZCNsyRweXd3hgtEz8LDzHuX6qHwfjKgaFd/GOa4
         AS7n17Sv9HaBR6f5NxAcWpNO96NH387ee7L7SLQ3Xsxm7T55W1MMr8YaeAi4qWY0eTXv
         HDpIGliclreu4ZWFKrW3BD50zUBPVCLVY7/lXU6zz8YUpp900YkBE56Uiw/i0C458NsB
         T6OoaaOf94Gi5axKgaK6LrSP32m3v/L80y0UiufUevxpzBOYri81/Bm2Bfu5ypgQ6iwl
         QeuA==
X-Forwarded-Encrypted: i=1; AL+hErF+3aDoxs+CBAnzh6E5M2AftOF6DOfDmgWzoYrlwVgEEKko2WTFwyXXdLm9wddx3t9jrkJsx6w1mN36U+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2+0Iu5ack50bKZmDmkyg8M4PcQxl8AThvBuRbiez3uf5Y8MI0
	xzWqRcghqNZpgCx5rsEDrBN0k/mxzIrGFBuYILNTEYlozNfdfa9/QJxqlORC6L8kdKg9pruF
X-Gm-Gg: AZFdTZd6/NyZb3IbuBh/d1HDghB79HFyJ4IGWJNF8EMpnCG4+UzLWnJE5NCzPXE32mS
	7ep0Y9ya80PwLm1Nkf3YJne8uh2S8rns8iR7KIIm9IuMJLQsFqYf8uTyzGgngr78hYGUr+yHsu5
	k4af7NfEvrD6FEHDnP2qgTYEyRkxpTDZyn4Dtxwt53UtzhxjTqkF/o16CwrZ+oxzZIBqCEzwRzl
	McfOnvcwIeIGco/BlWRT2OQLai4lQjXFBF/kjcXkWmsOsNB514y1tKD7TKbQ45b0rn77PA8QFT+
	WpQDKQBhlS4G+wAVhOLqY52qmaxZ8Ix2S0/B/dIq4aQjIH580jM2v3Ua05dcMpg8k+vRe1vnxXq
	4EaUuQ4fTVJ6l1Chr5y8dUIEN57PbwmFznwe6n5ncgvO8GH0etHHtdquXIXKMD3WspNTNsIGJ+7
	NjrMjKmac3h6Y0BA7ap7NWHhQzefxpJcYgpFaJIJqgEW4UDXsyuBr4kphuPxZffz05BDJk6FNvj
	0IfYrOaouyn0GXkegfVIzELHG6TjuYGjxeftfyTUeNb25KUMyM+/+Dp0QoDHsUtbn6+UatGBZ/E
	YKq3EKFjgNzj5htyxSNcNiZBcOuapG5arli48BlBmQz80kMLVyUUi8pQqOUp14B1Olw2ejlyLre
	xc96fm9s+ymGw7B/Qm6M+gB4aekgWtrexPGV8+ZENRurixe8=
X-Received: by 2002:a17:902:db0d:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f54902556cmr4336925ad.50.1797473999003;
        Wed, 16 Dec 2026 18:19:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:57 -0800 (PST)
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
Subject: [PATCH v2 2/3] rust_binder: record extended error for failures without errno
Date: Thu, 17 Dec 2026 10:19:24 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-2-c3e885630874@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
References: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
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

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and the
existing reply error handling. Leave the extended error at BR_OK for
BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

-- 
2.43.0

