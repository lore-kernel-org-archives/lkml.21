Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935015;
	b=H69+kaYNzC11UhafEegbEYzIXuW3vKUZPt55dBm2t83f+lx11ytYsSXJMrISWMb80OmX
	 ARGPxQwn+Zs+1kxHE9UlpBGf+W48OOqeZtbseXIftEWr1R2CCu7sKjylhWPFypBMh/Pvo
	 L9MSadJii1KQxj8rbymzalW/KJkvCvhpzK+GboaTVUlL6QIMx/0diJHm7GuzIgNhi+8N6
	 qOQ0tvZKuLUr1UpJl61e98VD/3H9Kf/cSsuogxxFYltXyJBbr2T5ze8eYyNcEst6iml5j
	 uCyeXOIMnYxZnibgqNkPWy64unSPMhGf53ic7/VjMvDPSdJE5sGN3mExxft3r+kEuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
	b=U3bnOWsI+Cm0k/5/ZAJHTUNsrJTXMjdjEkOznj71Ck5lqDUsLycDYeR3Wa3rfOFOjPfv
	 1FErRjDVtVQIPeRvR9emIbuapXKD2iQ4qbd40/ilCHG6Fic9TeUq6GzTrFmCanE5MXbx3
	 VSXOvNk45R/+6l0QNC+KA1Z3g+VxA7dw6GGEogdHMcW43yeLR2FGwdnenXR/RLOxImT6B
	 XMqhYtaeeqvFWYYtlXzEp8SyCs0B0N3Zag4gEk/tTDlObtvxEZLaODwiGRaltQn+eX0aC
	 lKCQEsYkYRvxbJEUpOsVAcuKTQBYamVQik5ZYLShTRnqJX0zufNgGjo8Lb4sJe7LJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="BPG/lFRz";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D4D606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D4D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BPG/lFRz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so193592a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796935014; x=1797539814; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=BPG/lFRzItkAYHomddB51TVhO119+tBIIS0ZzipIFuqz/RMPeoLsnS8qe5bSbdho/j
         sRrZSAskQCG8ziCzpIhYQD0uKzFSP5QzoeRTpxgrY4grnPALsim0KmY7YGGsD3bGPSC7
         EdrwmL3/MIPpLBM9cPb3I0GE6aP/90wOVgIrTK+EQ2n3VBY7uvPS4OtlxHyyxPVt7+tI
         luDMVU7bbWKCytkq/5Cl5a9HD/40nDPqW6CLQQswzGkvK62E5F8ge6rtV2LswfFAq0ES
         g9QUXg/5O6mD0bS0vFf1dZUtOgynADOTfXDxqjWqLhpMPW18OOMPAU7TDmh9Y8/XJKOR
         bwLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935014; x=1797539814;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=Ia2GlNolaRF/IjvAHLyErnCOopDwT18Ukkgj+vbSFgPat2LtGRT2YrShKHW+JMrISf
         lkb03ZpYHIHNE9qPuYDJKFSNf6pySGjETj2pmLrATU1yQsqsZcETOzL8NRic45S+W1cS
         DmHeo7MK1h1tD4M3rjQpkiZQc5hvgU5Xp6lnbge8V1lOaz/jL0SNq8r7YJQhJBq6aOE4
         rHYEdx5u9MkvgcAPyLNA2lObj0pvsyB8LGpsxaYbO5K+eV8eo3AQ6fu7K8d4HxURly0V
         EXlaiic8uCnp8iXUwne0IeGz2vXH/YGnpXwEjH1959972euQR8NN6WWny/D0ztP9IF7i
         bDjg==
X-Forwarded-Encrypted: i=1; AL+hErGwuVGEDJ7DaTTUh/fGgI7dkBFtIiZnHiH4CMTQNuAXrpdvA6wavyS6qVhyE3ecRSuci3kfvoTWM9hYRyA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wS9lpIXFaVI66BQJVDnk1vz1lhxPGD9eqcZ8ABDwkfKmLhiWd
	Gzi40NqrlLuuQFCMIZwILkitToC1BhxGzzAPThsKZMzTzkuGxCET5aY22I4Jdsldw/8=
X-Gm-Gg: AZFdTZcmLLo9jwTesBPkcgzePB0jNiOhjvBRSknzT0GjHKOS3JZ+7l1yYWMp4LVJurZ
	6SSPkG9nSU+SdNHNB6EGu8sOfyKp+7b12ZumP/Wivzm1EA4gWbfoi/46+I2df5HfrksM4X87wI8
	iCeUDdJwLqfvvth4WpJMB6FmAaGRpd+N1qNBMpkkax/dxHm1kdvqcEfqqpg7rjuVi3XC4j7q4Z3
	RGB9epsHuCxdluhFp9e2f/s71fi0XiGTIjemT7IzkK6gaqB8gBHot797F4PFoI8ePOhQs93ZNzz
	uZXMlqFYzVRlgqbVqek+a0gNKmrynE6bbRWuDty4zmIdHvEZfd7ddEcck585CW1FFzxJbnBjCM0
	0hM3eBqV1T2wKeipx4m5nPWlwAkL6Ya8dWOMXDrqEOwVJ4Fq8Lpq5UGK+decQCFym1+R0tDqLEU
	CD3KkOxr7TY1RI9ladPkvRfqrUckwjs2g2dkBXuEP7EE33cz1Y58fYi18fJEsGbjcaVQPgcU7Fh
	vXZDAPoG0BEqo4SQv8S5y66+TcW2wG7+ZUJ6iU3OanraL5OLLraV4/c3dI8nbO95z+7Du5k2RS6
	CF4emD+Tbp4POEtH6dOgEySxlQ==
X-Received: by 2002:a05:6a20:c903:b0:400:3d5a:46c3 with SMTP id adf61e73a8af0-41f336cdbe8mr375392637.70.1796935014126;
        Thu, 10 Dec 2026 12:36:54 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195be3b29sm98336a12.3.2026.12.10.12.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:36:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7ho6asnbpj.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 12:36:53 -0800
Message-ID: <7hik10na8q.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> A SiFive HiFive Unleashed A00 still hangs the same way with the series
> when built with clang, but works with GCC, and also works with the
> clang-built kernel when its purgatory.ro is swapped for the GCC-built
> one.  So there's something else in the clang-built purgatory that the
> FU540 doesn't like; still looking into that one.

Correction: it's not a hang.  The clang-built purgatory on the HiFive
Unleashed is just very slow: verifying the sha256 of the ~42 MB of
segments takes about 3.5 minutes, vs. under 15 seconds with a
GCC-built purgatory

It looked like a hang because my boot test was only waiting 60 sec.
With a longer timeout, kexec_file works there too with patches 1-4, so
add the SiFive HiFive Unleashed A00 to the list of boards tested.

The slowness is unrelated to this series.

Why the clang-built sha256 is so slow on the FU540 needs further
investigation.

Kevin


