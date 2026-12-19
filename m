Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641907;
	b=cZ8CVvhAvYOlMPp+bx5pyENHJuzmsbGRJrdxgtfxuRVS7RWLoXy6ctM1d4ZimxicRN69
	 uyHt/cvvaWX9JVIvaEGmdZCXespxByfUYbWK9wRQrS2mPbQ1GpuosrRlap+v+VVOGvV2t
	 X1FJE4FYmrvmyVT+r+peQ4+Fhy2ijhPo1d3+SYUFj6WRuNw+rGhavmRRTsHOJmnsCzUFi
	 MSYAvg/3ZqGLJQR6SEhYFupjnq9TBw8Hbei3BTOEXKIUhnAUXfv2bzDg90XcO7XZ3NC/x
	 aQZk0Bu5dDICOEENYYK4h+HDfal4usrFnbHJscTdG6NH0DBLK3T/AFBp884ei1I21HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
	b=RgU/GOPAWUCflrG4prpmVqKLO0qwWFiCEtdmWOuzYechet0taz/eUIXGv0Ani0PIsYo2
	 MmQCB2Rhy9UrqyXmOovM36kF71L9ImIdwkl8eObuJjGmaEGWIqQu0w46O3tEZfqYHt1gi
	 ejQ+hAignIgTyVx2d6iyAhV32Hq3k6KPfBgXCaUFzdUCUUu5H7zAPIW0n0Y7vOlpSERnH
	 /WkAKQRofFDqACNBhn4lBOWBwu475vSD5xpuS8w82jbUpcqgvHYzmtICe06S4GWdcnaMv
	 CZmqdxbIM7mxDSsAMFIPQw0DnN8G9BNSYjo+Xu6yuRkF7TN6Xe6jm54K7egt8eY0Exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lnEBM52/";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E3E606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnEBM52/
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56026665960so33282121cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641906; x=1798246706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
        b=lnEBM52/gBcJLbFxQrzqpvTRewzt5ak8W+P/nT0Mf45V9IoGbPwSGPSfi0jcyav2xY
         kOG2VS8bu5RBUQ5nnJkai4e84BNTL0cwsUnph/nGrlIbBuHNIb2raRXIKEvZSlJoAN0H
         wbkLEo9iR1zwi/FzpgUmN8ZlIsnINm/RA+rX5x8GSZy1tzRN2za6PLyEzIpgx2Vgn5ZZ
         fovCZwQU8egqlk4/NWV7CV7VoGvWkgom2J5hGcHLeIhKtN+kshOqrTDYrNtFwEgq/I+D
         g3OPG95t4gHLh2kMUj8BJg4ZHBy2kT+GvEypYvZVKDWi1jhGpRFT0xeZaPwXftX4RSaK
         BIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641906; x=1798246706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1grDxSAXZTa+8jWlArbdLkRyNdLajkzB+pw2iuGVrPI=;
        b=aDIh0Jxqdvw1C99l39qOXOTcydRUrnC5gGip8eRYSWPe2LicZNa/X3eq7TllwSNSjl
         4iat707cAhVTeC5mIu+0yQ/6Z2eBBEhTHaZcf7dwfqRmpGXm59zGNMMovIvVmlCfDv+4
         ql51SFomnPCFBpHTBl6LlUAvaW9dhqGAGBSd30vEh98Mhm1l+azu8nynIG74fkXLsady
         XpgcuUqixDcmUMqPNti4to4OnqAajN6rZ1+2QMYQilSz0aytdOY5TqVfFa6o5Toyrp4o
         e0BkDQ3epq+PhOOkJBRgWVn5Vn7Sk1+n+PLeSOI9+Ec5/poNhsSlC0tR77w4cpwJCf3f
         Golw==
X-Forwarded-Encrypted: i=1; AL+hErEQZgqn0ycyQeEXe9+faujlwf2vXPmxhwWTd07PQQ706lftCrqeOaDbSC0aObMyISmY0T4iswOagq45RT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQjmBeh1KkhrfnAOXjfoCq2pDO+rn8aO8QQm2DuBz/vqnjOSue
	3I+8x7e7LljOtvqW+xjOTsb+MNXunxtpkKoVhdILx98oWT3wXWPDGxQJjck8lG/W
X-Gm-Gg: AZFdTZf2byw2c6S0L2yh1ZjWhHuWTPySflBApTgi6NzvF6Nz04ulBC6TCEQGuiP2gJJ
	vZjWZiDbesAhirxpjX6fTS4jKGIdPGqUKUKP3apl9inOm7hSLYTA69Eb1hmi7LLdlS5RXgPhZcm
	u0Qt5bP8miUtjY3Rz2U+75f+sQ23F30p+JZUDSqK+Lc8t6y2ft/QbRCGyQgdZZwrz9UP/beKoOW
	OWd75zF2e9LfUx7mIYkqpFm0IujTByv0E9ozwFH3CMtnxNwet8EK51R4DOo0uTc4QFpzeL7PLmp
	NCCYFlaHQv/zdQ8FFVB9qTC8YhI9sHhKTQbD8AVpMI6aLUlR10G6tYuk/QB5EhZjWKrNmCyl/nS
	l/Ng8C4t5aWWtNjqp62ucJr3mL8ZLBR7he7+AReBMiAH0jJIvoEv2przTR2jCv08vxSEDQLnKmf
	osqyaZPnJhh7TR+3RuGzVy+D/AD4ymZB33cl/5ZMj5O6jLJRu52AMEnB7O5DjtFdNjB4EnsnpDq
	04OiTcle+MpVaqli3xbEQYpexClPKC9CHJflAqr46Xw7U3n1W67/dc17qoC+Kbu8hculXsQ7Wf/
	iroqO5sAt9xZ0DcC/ylIGg/Uysl94HUSwLMkTvw+k0KdDw7IhwA5K2J2MgE/yra1vGTm4Y90Mck
	E2QV4c2tAWWt4kpBPEPSdzlpkqzFQpsoga8kpVOzP2DO5ZK+bsy3oQsIX0ZwXoMPXU1R6wzlsKx
	JlEQ==
X-Received: by 2002:a05:622a:1a8b:b0:536:e29:e774 with SMTP id d75a77b69052e-5606a6e39cfmr4712031cf.77.1797641905652;
        Fri, 18 Dec 2026 16:58:25 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm2372961cf.7.2026.12.18.16.58.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexei Starovoitov <ast@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/fgraph: Fix the unwind hint at the end of return_to_handler()
Date: Fri, 18 Dec 2026 16:58:19 -0800
Message-Id: <20261219005819.91310-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261119125309.75c417b7@gandalf.local.home>
References: <20261118235023.14978-1-evanfengff@gmail.com> <20261119125309.75c417b7@gandalf.local.home>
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

On Thu, 19 Nov 2026 12:53:09 -0500 Steven Rostedt <rostedt@goodmis.org> wrote:

> Peter, can you take this?

Hi Peter,

A gentle ping on this one.  It still applies to tip/master
(bd13f4a87917).

Thanks,
Yifan
