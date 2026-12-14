Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259400;
	b=GBrATDOwGUgCCetcO0/zGFTfE0+xgNw05NsggEsOB1IcNE9gcx5xAOkSt8kT7iUtOpZU
	 VBVyfSEzoDqqZLKhWGjTGXmamlefAd/Qpj8B8umqVhYPDuNAUiWthFWADsdkRrz2ykY3T
	 Zg8kKkYvELukNYyK6HOtW4tTCEU4wv1QYe80LylHLY9Zk0GfBXVJN4dm3zUeW57OaX6Zx
	 yj4nU1rtmDNmDsrzUKyBM+UpYrG/HrAj02tpZ+n0AMlKJ5sCfZSP+3rLq6YbENqlOIWBI
	 LuvmSYZjDY940uOeZZnsmeKwk7QNK9d6CBatC+DSBdPgLMyUD+3r64/Qqv/mqKNb8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
	b=QRLg4A3m7L6Zdki9XtD4YGzMFXshkx3Kd7ZVWYX+Qt2e6j7i6WaUtCq/YeVAgNL2TSG/
	 FKb4ZO9LgGlEAxcZ+j161nIUb2zVP8HAYYzaBD1WxW8Fe5ClLXbP8rZhpFfVWBKYcBSJU
	 gEZi+EtAVOK2eBvm8F8XTaWyLHlF6MqbjzMd+njkeJLmzU3laz2Ji/Me9/T63Ojl6qrOb
	 xJLHkmgMzbjZtTL/DOKOhrz1gg2xOaFubcENti7G3qm9B0n17VeKistoFlKOXWd3bYGe6
	 4ovvIZoDhs0q4EUKRg+IXWqYuS7VX4qy09/cYrYDf+FH4fK0em4bUIgt0IHzwxqq1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQ25D2mq;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7A5606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQ25D2mq
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1622445a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259400; x=1797864200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
        b=qQ25D2mqPTpXS8JFmydSzrn4ZVQt+eIoEYDhR/zqjkoRaVBTMltsu5kT8wa5GjFbZb
         cP6wabc9WN3N1+Jqj/PytTtlv8M6ZA9eK7gjQbioTzKTd6qFeKsmLwuF1d0/2QTBp9q0
         7RwWBGlxxMTuCoW9Grc1CZaQqL3MdLUoYk6gJ8fM/9T2zZfpEw9Vxdzn8N1uv3LvI0yQ
         Bxzy6tS7gMhTJZUOsM8SHVmOFfoN+RG3yvq9h8HB9Ru/q2U952PgEKPSBKQTY/sKYpBy
         0sBMgV5ekQ+rzreWLil0/ACseXJW9/Fg2Fq6Eo6fTbgdQzcJ240snZEkKZxOPMzLcnK+
         teYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259400; x=1797864200;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
        b=ajv40yi1QixvB5Djc0LSxRnHNnWObQ2L/xV071eDUEIDOs2J3Bp4KiWalk7a6DOR8d
         cs+TFaRpEhMHLmHsdD2uLT0/5NGiHiHCvVsNu4M8jfPswIAnZekk5ttZnOsSjITaEt++
         whSeSGKQmeQCCTTFfQgdKVv4qFsnKj5j+9CMQfw+eiVTx51YpO8io1hec6HmB/ExFcU+
         PfekM632S/HZ8KsrTGcIzkjow54CW5IGQqPsu15P/JUD9+WsZam0L2f92zi/V3nWLMK1
         yMhXu1DZbxGu52aunAnHMnO5zXOCj94hxPNqXrVOXF92SqaYi4PXdNG8IN1V/lXM0rLw
         YLWA==
X-Forwarded-Encrypted: i=1; AL+hErHOlbAizfgPGS/zZ5neY0lcR5Ugl8Vyj+MdN4BxbrumaAVuDDIj6ZGMXu5fiWG7TeyqyBB6iKTZFa60xwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFjArWGbYihZkDWoEFbRyLuwxh7CCjNDMiHR3d5uM8J2gR/7Pj
	EX2qZyt8OzQCl2HBZYxfwshLSSfaDEzbRLFkzEZQtop9NEWZnjJGmGPV
X-Gm-Gg: AZFdTZc74M61N+8x0D6fjlQOCaCP6cgCBG8CiS12PeNpV406THiYkBJlWU4AoX+rWqt
	hH5bdBc5NRgpPs+sNaq2EExzqjfV50kvssH96tMiDPPJD0YEanGyoVJFBRx/m7F9tKcRvM6GeaE
	l/6zXGO5c4f2ha/YHh+5NfNf0y/stOE/vvrhrMeYrf3vV0XTwD6Xsv65whiYxLO1Qsc+90TAFMa
	x54DjRzqxbGT8/YfciqdsKTJirAczd28eWEYKKXxKV1DVA5+m1f6qXDQ5kEVRoxDTwYpMxMRzSr
	7t2e0IT830K9AHi2XaumVkgJmOG8SaXTj1SRe4Tbr8FtfJ8+qgRFv8IBIaO5HvkndDKPdJ5zVL1
	+XOXcdRlowk9otatokYJ6PyHp/momOqiIhH6bNF2u/WdjKTVdmm4BcT/9KLiNli0qwnkSTRbvKy
	q8vSdNYwpNXQe98lhC57J6BCmVoOJ5jSoCzdyw3gculrWx1uKNJKTPe0tweGg+ASVMgYE3/gZQV
	F1qXVpRhPZ6L0U2B5G2F22yIvfLys05/x6TjNelNExK+YOZ4dU1P4IZRy7PxYIKGvrtbcUCirSf
	iEqoDS8hKgnzOlYJ/wt1ffLrj7+FoVDARa2iOB5rXZ/Te+8rWKcSri4zRYLuUxVOh+vCFABU9D0
	aHcJMuZbRdLBgxZTWOFuYMCbAqQ==
X-Received: by 2002:a17:90b:39c4:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8e9d2d346mr4725508a91.6.1797259399708;
        Mon, 14 Dec 2026 06:43:19 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:19 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument copies
Date: Mon, 14 Dec 2026 22:42:29 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Errors from set_as_manager() continue to
propagate directly. set_max_threads() only updates the thread limit and
cannot fail.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

-- 
2.43.0

