Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474092;
	b=NJcw+R9CrJUG4BHeihIH0ej09P6w3UkGRbENrPhlU6OhQAi1mKqzV1c4YrRvkJF68Xx5
	 BaeSxFwSpql4RG1UQTALvqIiIgAIX1ZuiKADOQ840i0vRLdEYNgIyl57fFIIR/t2N1N7E
	 2diElXw63B+g4NA1O0SBg9XME4c+Q/levZcbNm38XOAoYyra9IOIRN8oMUVChQg4hTMh6
	 KrHrqguFH6CyGewJRmvb69+2zrNZgwsAdF0p9t6e3VgIKQqW05rqZQ8/OrzyFjXtZJ8Tp
	 SdZMFPD3JNmBMNeaPaOjy21iipPgP10QFriYyFYB7/rCfyqrdK6q9Bg9M5Ey0hRv24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
	b=ieOah94HYQ13tTSPj34BQ1V47twZvP5UpQassuj6YwdDMJi0Vf5BbJU+vv1ILw+pUfgT
	 Ezumaktv9KBTv8L6NNwum3nAEz+JczMe2rsgQ/UJHgNPiEjfAUPufG9ODvbG4x/chIQXs
	 0qzWrSXup5krKQsmg37a0wMUHNv6bIEPSPiRuG20p+O2PTs9JFoBfPy3V1ORbT7r1r0cI
	 OxxNDllDbZhzNhgb/VonVXYUEMcdjmVoCeJ/B1E6r1M2SD+eLMOrrkqESucOoOMwa/umZ
	 DBBmFsRSfDchptHOzACDFrditSWhq4PxpbEhGzmLfWsFPoUuDDBOYyuX6H0Os7aedYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9781E606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9781E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso158856a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474091; x=1798078891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=FC2eoFUCrHWTJx5/p5MaXejkDOga6/HMXLdAWaKnrKJXEIFBOG67TplmkE9HiOORO0
         srmHQFARPVPd51lrVm4+DbHTzs+krlKfH63JT1zE/3NY1nrR4UHGL0WQ7u1yYQQwNiQD
         JdCyzpEMBWeaU7JGsgT9zMg7cc5vlCLchyIS206BYzw95qv4IzCgc8ifekhob7tGBF7z
         OyuJ6obr8DvBgCKAXcEypXoCEmB0PNcFRexrfSbHgkTz3FTrgCLfK8wURaj3nIDnW0I1
         Qct7qwhj9hUy6z3lR6PuN7uVZhf9vwVdUHvLT4eWzD1cV+3BBAPBmA3xHVG0KvHuzHxw
         jzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474091; x=1798078891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=AZrsrkWD2dyo8ncsJD/KqJv6FjXIWuYPM99Dbh1TgStHA0FjhSvgBpICi8ru/F00yz
         1xtO1IOXEjleggHbQF9SKoaN2hFgYx31rSIhpdQAf7vZZwlkgXkW6w+j1PLP8BxHmU93
         gDZ34UacWkQFry2FSh4XAgdjh6PrsjGzgdpZ0RR0A8s8GZIMMEcIUHrREmJwn7edU1eR
         9Pf+L6UjnuBr1BEibAlO5Qdbr7zKxWK9GHg0KuiyDWdfTlRrp2UjBFfXQ7BOieqPcz+K
         tYikW+KMlICnIuh3tkznr3siTrYDlZNgxcYsuv8PL7Ca7qPUfGAvRmfCBvAJtqmM8hu9
         W2Tw==
X-Forwarded-Encrypted: i=1; AL+hErGPXn4DKsruetLORZY0rlvWGhAW/NOJReHxQMxM9qWrX2u4J5zMIhog7oDtNr7ReqSHOiWJXs+E8HrCjjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6NmGNVCV1klUtR1dvzKNQcrf3TSbQ+BlsFlSI2kOHhH+oNozu
	EJ46rzEQNqyfzKprTRllq0TAYwSXdkl3DUgmYzSJB7oawBOQXdAjjYcl
X-Gm-Gg: AZFdTZd/Fx6b5t7SOLGG/t3cKTfoRrD3Vp69n5uAyRcVsqRgirHD+7PPYrCU+Q4cRt/
	KweF2TNa8aUdagGAPVTIhJss6cOm53Epo7/H+buPBkQykOXXFTJYRWJ2D4VcHTbAnwhii2BKtIS
	qOIz1aX1YCXBydw9rw4mQeyPG5khNq0+lwip6kyGC3NkRC1D4HZ+ydfNBS9MoNJ0Yv1zEA/YSfD
	ocUCkNfV2VWPAqKo7qLQcEubB5fHv+h81hY3KIGRNiIABeXMRk8anYEOH/tE2xZn5JsrcZPGEGk
	0TmwUugeQipCAIlM7znyqG7C2mbJI8AmutLiNQiSxQiT8oKguw81L5zJMLvYODSnIgpz3KxjdwK
	8eAaEaWUwB2Lc+9b83kbJ6IjrkGTVmsQSNcbwtM0KMqXsZ9ltG6CMZNXdxfD92oV5/VHIB2Jxnp
	YlQ96DH6GXFcBj265tI9sXDVCdeOk5bAG63q3OUnm8B+puc42UioZ3oXBvCCGcsnUakiKyYVeVi
	lmv37FQnHucTP+Jz2RblOaAXELkkcOQUCc7OHAd9GVIPXuH6FlpoQLUDS2VgYTvGzFfkTYvVo4Y
	bxQTyPFc8WpvxrAkK9hfEJA1VImmGxqDxb2h37PQA3OQ3Eu2hwPd/ebJkeYfFj8HVNYBJLrGtnH
	ta/LRucSesfavIaCshF7udYiiwgghmJKwL2mjMNbRtFu7ZBc8xW3Vkraqk5//akbNYNhT
X-Received: by 2002:a05:6a20:3ca6:b0:3e9:2bce:4e93 with SMTP id adf61e73a8af0-429e927bbadmr494282637.38.1797474090723;
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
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
Subject: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl argument copies
Date: Thu, 17 Dec 2026 10:20:14 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

