Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933115;
	b=lux8AvMUPfYlZSO0UPL6MEAVGToZYy2FaDh6RJweEpwgQAjk1P6dvDlI/g3XxdlPqxki
	 5rQVfaqnvK77zYt40WpVBBavJIqwQQ5yEXkKpATUVTf26Szps3LW7hNG4yfTaCl/NdcrV
	 8e0hpo7/4SYQx5982kHH3FewLd3ugnVmqbk8u2VRzm6kPGp9whDL+3nZO7U6I6aQq5eCU
	 sE/jLNQ9wOGRELdRSSuXmwWbcpMqgEFOwaKChsIJssLEJynyKjs+4LnmWChVAckmMSoXq
	 A84DSFzHFpCx6DRGXJTpI1K6vVyfJTaowkiatYMH7b5OzNb6Z+BYQDMZuzNa/M5Lqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
	b=Q8JutL6TTtNBUsx7GoYsT0mrM4hsffiHLiL31dEds4iKRr5Qif068FGOckuufdr/YLWB
	 85SZ2FCQN6OJwONGTQSRC5YlggVONRs5xujobPOHYvOhRg04Irk3AlVevdXrKx6d32zIV
	 mS9d/WU9VTSFYn660zlxhqbXEl1K1WLuU/dXop8Y+v0kfNXI1QAA3CpN84MQY7vEDkae3
	 wnBwq9yE2uqLsetOJ/nihxV9ryi04wk3Bc8rK0JFuENxLgw9ilA/ATxtfNOKVlX93WvbS
	 tzjIYHCfjCvO3gjt1fe17ApX6jBoroWmUeQIX5HwSVe3ZwCuym/3G4OWmZCDjCzqjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ciMAuiO6;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C6D606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C6D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ciMAuiO6
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05b465cd1so517335ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796933114; x=1797537914; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=ciMAuiO6XBvxs7OLhluIBa0wtbXjeXvXNO+2q9OM91BKb90tSXPgdX/CPw0K79FG00
         AyIaLzVgHU1YGFaY5VWmtJJkyOv3gubOlCpod0vdJkq8mkfIbsPkPhvjbLxMxEwA8h3J
         djerXr4UF+BmCtPNmFDrFXs6x12lM8e0HXv+fdVm8TfA1SYsNPbIwDR8isEHFitPDsgL
         FKomueRE/mZPq4QVmoY1ilfXxB6yEtkN54GgOzMaCwMDJrTyss9TkXJhC8lh+6ljg5VC
         oqD2B9/I7Mot6FLcAm5Js8ArIfxbCglh+HSAQwbslM7lkdCebkDDyDPCmtWmuCjOZ99C
         OjkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933114; x=1797537914;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=tCq9Mw7gY4kSyZLqUFhlRCHYHtAWafMzoUJeafGLBO7VPTLo9iEwbrYBiB4HJ9JfLK
         aOjaTuSAYomtmnop8EAr2xjnX5gyqAa3DoEfSk7qzfRFznyyH+m4H2Mps3S8Jarnzzay
         g0NZt0kR6VNDUpgXKiWf5QMNbph1n5BMrWmPVC8Sxof1bFNMhw2x49cYLjT2cG3jkhF+
         l99AhQYg9l88hQcAUwaB5pa4p6ZYboLY7lZ/y+KDyjJQn70BplhJ/yjIneTDuQ+mrwl5
         iIF1dqF2egSkGWdgHPaG7LFlL9ws3nW4yI8ZZfSzGqenMUeITH8Pwg6b1m4lag0+w88M
         QAGg==
X-Forwarded-Encrypted: i=1; AL+hErEAbdNRELqDI1CgUaBla/wWAoxteTmiCqDrcS+I+bGSBFo+CMMZg8tN1ra+pQnj5QRfY+3MHRkCc7YECqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYiWycLDbcq4jO4zofVvYVHAKZLWGzxJ/Lz9olI5JkJTDqIM/0
	rQ99m/qLEKyt58hydCJizAdIS3oJCh94S6Qpeb3m/iOnDKogKibin/pJcKT0YZWc30Y=
X-Gm-Gg: AZFdTZe0iKtZh/8eAjtWF8En9puzPbVVOtfF8KEauMUWFt4tqHrPkXzl+m49+vs7qKD
	kEi3qM9BA8SIkGJUcJPiqlgMljvlnFj+c5pauErBFXxdlUxRGGQYS5n2exDyUg6+T0FxxyYFj+5
	MRBRVP8wUR8h8OMw+nnyFhYB0WwqJcyIG5f7VWYULqSR2MUsaNvNa568ftZzZSQUG3817W+3NnN
	dGCSNxApN4DFR2FtI/5GVW1xRK+8VKaaT9DYqqujubTR8w/aoqCOtpai1vsquMCygzrJ8nGk5NC
	UhZ2ovSmvijNfZ0g96MGAdYRuPtFUOfBzDlm2MSoBRxdtGiFDlzsb4K+Hcz4p0YAd9+cr2KtWJ8
	6X9OzungQ1BTbFN9Z1qZEW7WgtcpkHxJYYL9bldQLyUBrbQX7W2CN9soTh3Lfgc343LIZYAf9Ka
	Y9WIf1i/1WLYudcNhKHqB8S3H9Mn0DHzwQtLO5HDj9h1GhQQbJ/Qm+8pCTLYjiFtaGco6FxUlI8
	1vWbyoa0z2PVQJlzKB4Qns94Dv46BE+jmX8mKrpJuRfipM70z1BlZCQY5kgd/F4kTGWNVtWv10v
	83JYjsnMAv/VtDcMLNs3ljIntg==
X-Received: by 2002:a17:90b:3147:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b8ba855b90mr118640a91.47.1796933113869;
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm45245a91.4.2026.12.10.12.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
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
In-Reply-To: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
Date: Thu, 10 Dec 2026 12:05:12 -0800
Message-ID: <7ho6asnbpj.fsf@baylibre.com>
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

On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao <gaohan@iscas.ac.cn> wrote:
> I ran into these while doing kexec_file reboots in a loop on a Zhihe
> A210 board. Things mostly worked, but every few rounds the next kernel
> would hang or purgatory would spin, depending on where the segments and
> the DTB happened to land. Most of it goes back to segments now being
> allocated from CMA, which exposed a few assumptions that no longer hold.

FWIW, on my boards (no CMA reserved at all) it's not intermittent: with
riscv for-next (v7.4-rc4-15-gb06114f8e746) built with LLVM 22, every
kexec_file reboot hangs right after "Bye...", with nothing from the
second kernel even with earlycon, while 'kexec -c' (kexec_load) works.

> Patch 1 lets the RISC-V relocation code turn the MMU off even when the
> entry list has no indirection page, which is the normal case with CMA.
> Patch 2 fixes the purgatory relocations, which assumed a PC-relative low
> part always sits right after its high part.

Patch 2 is the one that fixes it here: on the K3, patch 2 alone is
enough (patch 1 alone is not).  It's clang-specific: the same for-next
built with GCC 14 kexecs fine without the series.  Since kexec_file is
completely broken with clang without it, maybe patch 2 deserves a
Fixes: tag and Cc: stable?

> With all five applied, the board survives repeated kexec_file reboots,
> including the layouts where every segment comes from CMA.

With patches 1-4 on top of for-next (patch 5 is already in next), built
with LLVM 22 (defconfig + CONFIG_KEXEC_FILE=y + CONFIG_KEXEC=y), 'kexec
-s -l' + 'kexec -e' from a buildroot initramfs into the same kernel
works on:

  - SpacemiT K3 Pico-ITX
  - SpacemiT MusePi Pro
  - StarFive VisionFive 2 v1.2A

A SiFive HiFive Unleashed A00 still hangs the same way with the series
when built with clang, but works with GCC, and also works with the
clang-built kernel when its purgatory.ro is swapped for the GCC-built
one.  So there's something else in the clang-built purgatory that the
FU540 doesn't like; still looking into that one.

For patches 1-4:

Tested-by: Kevin Hilman <khilman@baylibre.com>
