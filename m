Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727712;
	b=CET+qAgCnAz8zywZ3yG/v4vu9XH14DQ5mxsqbRSmrp95ZTan9J93sJZMHfGyDnT8stTb
	 m84nRgY42Jgs11hSgydCXpFXTRKxRYHc6DuXDHHheLD0cZTF0h4eolj1U/ORWA2qk/Ban
	 nIVax8HoMBcJ3e0vFkRbFHIpeFxTWHXsml4NSchd92JOnTS8+zguK7RqPOvIgSLiMMLhe
	 Za5y+VoAgMjGz8mARvWTbZHu4IOzPzuHf9m282oyWaKQihLGj8CAD5+gUi4qedhtEfgaB
	 XNsXIf8DIJ9BDt181HRU8wJopU95vNPQdyuDIwiv+PuL2PX4953mzsPFFbCi0U//lDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mtpKk9IKlDXo3aLYDWQGmnuApDP2u/e61O37l9kLzxQ=;
	b=BmW3uAlik/hNNcIySDrh4HGEBVobOTE8+ZOupdi+vKLUl94DXjsNLxx51CToEUaT2R2R
	 onUJzYLFVsfqqPZG+Z3eeZuRl1oSMKSUrgMtJe0vDheuOnOZA8PgeP0SC5OKYT6wN100u
	 0UGtsoYdXNpfxV1S5doguTXcl1U4CCou0a83jFfSZ4yUzR18TVhBXC086JdWiP70KCvbB
	 JKVx5EU8tKPdx02995vUcDt4zlWaK4aQtG36J1t3rgZ0xUxKrdgWkWQiYFE9zPYz2Zvy+
	 rHGDO+dAv2831sIbWKMRq5rtaATf67IUyD3cUy6SNboc8Lody0uNv5gKE30e1j1ko9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuA8ocDl;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFD5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuA8ocDl
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so52678725e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727710; x=1799332510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtpKk9IKlDXo3aLYDWQGmnuApDP2u/e61O37l9kLzxQ=;
        b=WuA8ocDlEjz+IIvIcOMb/uwQ3KxTZQR3WsKRzJDPjc678J6a4KIJyAOifha0JYM5uf
         PrIggh/zVhe6k+CetyPsQTZDjypyipytzj4Y9hLnv/hGxAZNCe3ipFr4UjIkbq9Mf2qU
         AsyiQsQUSwYhomed/h49QTht7EyyIBFN4ag8EbCJML7xaABhYg2VkhekppgRZUrIwBv7
         QdqYyc/sbYxpec1bSH8DiIBVSxyPPbmyAlf3F6qjovW5+cXc+zWtIWFf1OMp2iZjOWI9
         y08ElFe/MDY2lTq7ArjYPSTiHpBgDTjf7Gjz9LVfvMUJp//EgDV2wMQ+gpfooI5/hkHX
         dgZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727710; x=1799332510;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtpKk9IKlDXo3aLYDWQGmnuApDP2u/e61O37l9kLzxQ=;
        b=klbTJSMPzEVdlFMgZmEIhMkDX/NkVwAz3TGxwVhfPUTJ1ux7SUkNHpUAN1r0u7BYZV
         Wj0fal5jbakuw9anuiHGo/48bOm1pM1gP5m32l/JOr6tqVbEV1RRY/1N5ifHeDyYReRr
         pJBN9zqwfD8qdVrwxm1wmB1fd62XSG8d576ro3v1jBtGhrEjMKS39wMSexA4BZ/HuURg
         TZ9GBVL9sfI+mlOLIiBtSdDgaT0CR/CtE6mejGB7nlxvw4PRhWTDrn+Vt3QXYG0kR+8O
         osr8Zux+OM6ZxlgySM+mQ6vw4MO5Yh0al8LDcelXRHQkNEqRGUJcat3IqU2AY3u2bYTv
         Y2tw==
X-Forwarded-Encrypted: i=1; AL+hErFoOPxSSxW8DGRT1FH7f6eP63QNfT06YcZwfljya24V34R2/07DygbzIDK0Gca3GRl3k2SnUSO7vI50CV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpXAJL7uoMfNWWrWHb2y2e6qlm8Ix0nEUEFtz49eJBzDRIMXie
	pilonO4ATtmhXes2kRqNZb292K4n+kde0FCTeqeD4rTfOAM5ogRZGnlp
X-Gm-Gg: AZFdTZd1ICWfxEcXxT7L+uX8GibiBPZYyMJpscScD8VteY5XW4/0/dflbukPQDoM8fT
	5TG5+gr4BRAMJCvfnEnsXVLXC4y3jPBQVpreUbrWgrUr5eiOJIEkQk7JqNYPJeQvCdNQk+Tge9u
	D+qyyAr3+zaX7GgkA3VBfwEgQAgIk4iY3ccHInN0bC9qtpOtc/63kIr6ImBsPZi39a/dqwpx0wl
	b7zW0Scvwi5N9Csq2iT5QB8+V6TA8V2RgreCpcHc7qsvmgAP/e0E2qzFQ1wfyynkresB+U6pgIs
	mC+EXcLZFGcXQy2aEgd5ebU9oxof5DOK7rFbxpxt30Zt2b4VmkRA8BUTq5zgzAk5ijKcEwOVywQ
	Wjmipaj4jroiDhKyNJO0oZzAeqIOmjlk/9H6R2BVQZ96v31VLnqcHc3rc9LTPJrt9PFnU2QLEZV
	juFqLMOfW1iorarsM72GdNj+LQ6ZEL0asfJAE2E1nY4FaXKe4VL169iazNr9KMlWgP91KVrE5wG
	/iMgKi4iFhTR+9y2T6evFv2QHKCBX/CI1XgOVyP5UhR8tD+fiFssWCeioGpq57ahWr1wXt7tYGz
	P1BQHcMItYJjHvkXsHitdJk0ku7h796sHtssWETfABLuqGqokskMHDSY5Lo+DLSEtt20WCkUPYP
	egzZe28KqXILuu3PxOqFgZ3LDwZnq4zD3PX+9jyI7KVOnelav5mBPvG0BWvbV3pZzwNWWCsnwiT
	Ci
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdcf8911aamr450194785e9.8.1798727710039;
        Thu, 31 Dec 2026 06:35:10 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm605355415e9.1.2026.12.31.06.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:35:09 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: eabachinin@salutedevices.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	kernel@salutedevices.com,
	evgen89bachinin@gmail.com,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	rulkc@linuxtesting.org,
	pashpakovskii@salutedevices.com
Subject: Re: [PATCH 0/6] tee: optee: fix shutdown hangs on supplicant RPCs and teardown races
Date: Thu, 31 Dec 2026 14:35:00 +0000
Message-ID: <T7-test-report-evgeny-9eeb44241756@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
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

Hi Evgeny,

> OP-TEE's .shutdown() can deadlock reboot indefinitely when clients are
> blocked on tee-supplicant RPCs and tee-supplicant is absent [...]

Reproduced with tee-supplicant killed and with it stopped by SIGSTOP, and
the series fixes both. Without it, reboot -f was still blocked in
__optee_disable_shm_cache() after 100 seconds. With it, the kernel gets to
"Restarting system". Patch 3 alone is enough for both cases.

Setup: QEMU virt arm64, SMC ABI, on mainline f69035c81d74. The test
kills or stops tee-supplicant, starts xtest 1004 so that it waits in
optee_supp_thrd_req(), then runs reboot -f.

I had to remove OPTEE_SMC_SEC_CAP_RPC_ARG from OP-TEE 4.11 to see the
hang. With the capability, rpc_param_count isn't 0, optee_shutdown()
skips the cache disable, and mainline reboots without the series. The
cover letter lists rpc_param_count == 0 for your ATOS 3.8, but it could
also say that the hang needs it.

The full xtest (regression and pkcs11) passes with the series on
unmodified OP-TEE 4.11, with no KASAN, lockdep or kmemleak reports.

Patch 1 fixes the same race as Arun Iyengar's "tee: optee: check for the
supplicant under supp->mutex" (20 November), which already has Sumit's
Reviewed-by. The two conflict.

Not tested: O_NONBLOCK (patch 2), the races of patches 1 and 6, FF-A, real
hardware.

Thanks,
João
