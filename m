Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091960;
	b=JMFjms1xMApcRUGIGx749JRRA+wGKjmvM00szXnvGrUzpgmg9WjrB5pa92NJkoTuKiLd
	 Wdo3TAub1olDFuRV4CxEmn2rnE7PJRuuJUEauJDTzax/1zxsrz0vD9Rxv846H9gIdca8c
	 QVrEt2anxa31ok6SoZyEx4QiYfd0tc3K7K4HufashXi+jVdEMiU+wQmejIhXMc0SZO2BZ
	 xctxJYOQzlaGuzQKUWl3mFksKKtNunpHw4lgj6EacuC8lza6lXuQo1TPli8Tn77lHoGPX
	 YzFk811XkNTZM83BlRHRXXDGmelSVxUcycFkVyOF2Kj3zeturxNmQfbzycuxsE6sHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HVppmUHAl4U/gwkL68UAJx7ROPEIAamRmi2uz/AlNMQ=;
	b=Kz8iDHerNrk2mWPyJXZkf6jtwVh1PR42/VFtdBq/HiB4SuNf6McknM9/2Iz5wFazi0yD
	 Xs4FcoaAPuCMH0Mt9UT8TqXYmIGWi9U8F1e70RfaV33l5XC7hSViEqygj40fuHVKB9pAP
	 vUmqQaEYCHKFpQL+FsLemJ8UPAebMLcQLEWV7oxMq+6J7Xlk+nNAsf0UVuAM/iGSLg9fQ
	 Gvrv1ev/co1A7voNnWTZVDLjuxuyD7CYI9rsrijDk4H8/qPTs+roC3eWnJA13Lyj2ahsp
	 lIFvrfb0uWcsCjzrqV5/9U7xa84+xAmE5I1raPGDeaR563lkfn7EH7ItHM+hBw6CJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWsfiOHo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D26606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D26606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWsfiOHo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso15617435e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091958; x=1798696758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVppmUHAl4U/gwkL68UAJx7ROPEIAamRmi2uz/AlNMQ=;
        b=NWsfiOHofd8V/cykmguMOxdQMkKBBVnaUtu7JRB8zteqK3JI1BNpb+wOGIBDE+ndse
         QzOQkSKl+3VxUgT4z+cCoqW7QFNdUA0s+VEd+uZ7Cxm69ICkPkVELs5CZj1JqAUUax6A
         P/semAVjSBaA3ZPCq3afy4EJuudHf6Lc0sLJJuC8hnTpMzTHHPlnM+vzlrd4zOyb3NAd
         TbeW7qRDOW51P09TcrgXCNOtmomitnJp5kPI4uGlz7CmIjbzOaw4KYep79P3TKI7J35J
         N6tZlDeDIwP86LXxq84G+ezUA1ApQyqJqFXfNjVnp6Nvs0Kj/R/odPN/Nuyuh33L3neX
         RA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091958; x=1798696758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HVppmUHAl4U/gwkL68UAJx7ROPEIAamRmi2uz/AlNMQ=;
        b=LqoeQKxhZglYY6mU/37WEF7urz9mkDs3KOewNXtQzy246ogIGOqr5bSujatRfvttOe
         3HoahOy1Sdk0Hsea+8OFP5XVk1q48lE1QAZfOhcWz4EG2gLP7dRsVwzZcrO18BSxJWV+
         mWdZjUzC+mtdwWvq1m9EjOX/JfAeRJ5Ud5KA9zacmFi2+6IimPOw0qEo1EupSVT+iaZg
         qwu/pkpmgks8ubMqzeLHX2CCdcub+eu3Q6hJ8sVWMh//1W1OBQCQ2G/ZNiJY3oDe6AR6
         3N9yZw9eBWJ97Yz2QriIkMKf7b5/miMN7A9udGc2jbbmtr4ktNaGrl3h2kDJWMeRdrZb
         C+/g==
X-Forwarded-Encrypted: i=1; AL+hErFjUojnLnN022oqNmOyL6BJmBMyZ1jXSETZhz2UsiDUrOuIEOsNFDnWASljm4/p8V6LnPBbd7DU7AC0QEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9p8nmza98DAN5HOTDlpQY45+WEgZK12PyG6JDhb6J8us/q+E8
	tRmyYZovoOW/9LZSTXQx88jPMssZcPSgGiqDMcpU2Yn0iOQy9BfcbdSR
X-Gm-Gg: AZFdTZfCbQRA5j467Qd6M8Hljw6+H9L0QalHZ1A3Adgfc4VSl4jaEPC5+LvAxkXlXJy
	Q1aFBsqc4cevTEl2X2yvu9UsJQyeJAwU2QnUvnksA+QiGdEBRi3SY5/NqfIUFFp31POCv5IInpQ
	4ddfnYvuWGahOkIu7ZhBwUJw2LYcFbk+GkHw+NSwg9sPZCtgxZXa+B9gPMRgMN15/sdBA6fBWy5
	72U68UtWmQHOgRSvSuzw26S4/kDf6zjs1Hjvfudpj1/A1pFIFc5cMv6y6tP0tQyLxA7bS/MkD8k
	AcGxWi8lIvR2Lbat30fniJwnFWlxWNp+faM7ncQBS0+Y8sItfhFw3rO2gk/IsnXCR31Lrm+KUSj
	Jx8UEXakT58FjPuEZzilCe2jWTbqiPN4mmlJE2wdSDNy+zXaerjuEb5gkb4m+WPd3NlmPdVDsa/
	W72H6v69YF8w00xUvvx0y3g+fyR1yBKYtM2gM5dUlssEkEtd3fFdiJdvMTxdax0HT2mcNC9Fx8n
	CtfXXvfG3nNUo/yPZRY95VGWPR/QwE0LbVYpurghFpGSIptnd3W0Nt/dD/OxhoYlcwyH9w5/msx
	tElbxHHi0V5RrvrEIQtc3vbzTqzAgV+s0GCC/fwjmMgTl9AFndS4N1LJ5U4=
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr149277005e9.18.1798091958310;
        Wed, 23 Dec 2026 21:59:18 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:17 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 24 Dec 2026 06:58:56 +0100
Subject: [PATCH 2/2] rust: drm: gpuvm: Use DmaResvGuard in
 GpuVmBoAlloc::obtain()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-drm-dma-resv-guard-v1-2-6daba87ad557@gmail.com>
References: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
In-Reply-To: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Replace the manual dma_resv_lock()/dma_resv_unlock() calls and raw resv
pointer with DmaResvGuard, using GpuVm::resv_obj() to get the GEM object
that owns the GPUVM's dma_resv.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 rust/kernel/drm/gpuvm/mod.rs   | 7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs | 9 +++------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/rust/kernel/drm/gpuvm/mod.rs b/rust/kernel/drm/gpuvm/mod.rs
index 23e73da865fb..d3281d98ccea 100644
--- a/rust/kernel/drm/gpuvm/mod.rs
+++ b/rust/kernel/drm/gpuvm/mod.rs
@@ -244,10 +244,11 @@ pub fn is_extobj(&self, obj: &T::Object) -> bool {
         drop(unsafe { KBox::from_raw(me) })
     }
 
+    /// Returns the GEM object that provides this GPUVM's common `dma_resv`.
     #[inline]
-    fn raw_resv(&self) -> *mut bindings::dma_resv {
-        // SAFETY: `r_obj` is immutable and valid for duration of GPUVM.
-        unsafe { (*(*self.as_raw()).r_obj).resv }
+    pub(crate) fn resv_obj(&self) -> &T::Object {
+        // SAFETY: `r_obj` is immutable, refcounted, and valid for the duration of the GPUVM.
+        unsafe { <T::Object as IntoGEMObject>::from_raw((*self.as_raw()).r_obj) }
     }
 }
 
diff --git a/rust/kernel/drm/gpuvm/vm_bo.rs b/rust/kernel/drm/gpuvm/vm_bo.rs
index 5989972da829..86651f765813 100644
--- a/rust/kernel/drm/gpuvm/vm_bo.rs
+++ b/rust/kernel/drm/gpuvm/vm_bo.rs
@@ -2,6 +2,8 @@
 
 use super::*;
 
+use kernel::drm::gem::DmaResvGuard;
+
 /// Represents that a given GEM object has at least one mapping on this [`GpuVm`] instance.
 ///
 /// Does not assume that GEM lock is held.
@@ -225,14 +227,9 @@ pub(super) fn obtain(self) -> ARef<GpuVmBo<T>> {
         // Note that we must call `extobj_add` even if `ptr != me` to avoid a race condition where
         // we could end up using the extobj before the thread with `ptr == me` calls extobj_add.
         if ret.gpuvm().is_extobj(ret.obj()) {
-            let resv_lock = ret.gpuvm().raw_resv();
-            // TODO: Use a proper lock guard here once a dma_resv lock abstraction exists.
-            // SAFETY: The GPUVM is still alive, so its resv lock is too.
-            unsafe { bindings::dma_resv_lock(resv_lock, ptr::null_mut()) };
+            let _guard = DmaResvGuard::new(ret.gpuvm().resv_obj());
             // SAFETY: We hold the GPUVMs resv lock.
             unsafe { bindings::drm_gpuvm_bo_extobj_add(ptr) };
-            // SAFETY: We took the lock, so we can unlock it.
-            unsafe { bindings::dma_resv_unlock(resv_lock) };
         }
 
         ret

-- 
2.56.1

