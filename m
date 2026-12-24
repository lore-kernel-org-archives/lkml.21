Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145760;
	b=XKQqfT6DpsAqpLpn6N6KgL4i3eHNX5TtQy42V5OQy6PR9hC4CP321mcYoH2Eejyun3hv
	 CjGTjaNMiBUgplhSol5j9tK+vo7f3PKg4HlLbiWWCVoT4ayRd4TGBZ4GTsw9UzX5EN14s
	 CkXxnvoHa5Ae7y8YDQEn5LXH0T8l6UtZChpBT+sxqt9gTZmN5MRAnQs9zFPPxw+ERjvRL
	 Wsm7v1eeN92JWjjdJseWL7CKc+uHQSux9XrLd8pN2ec9BUjXnehk4YP3DqprSRUkJqz2J
	 zwk0LpdEY1AmJrBFInXqriPDrwenapsgQD6aYqUjkL5SPBvbJj39DyQkxV6QE3SJH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=MPpl8gb6oag+5NSE4Pb7tvJnfuwziDfkXfW/PdsEKwAj6FvFg9n0ozI9oDmsAB+OHThP
	 a/2LfhnBYIYMFqg52clKvyQ/1yCDHK4bMezRFoP1LWR+m0ADy5eTRm5nHgbG9WBkPbIF9
	 wbfyMrv1M8GpjrF8EUihscxJ+O3/fmmJHHzSScFjc9VuStCiiE0ZWQaObn/nCxe5mSaQW
	 jBm2zRqX/fACJHXMvpgkqfSxULvAXvGoQ2zRoiNoEqSOaZ+bqiv2ESEN69IOyTrUIixcI
	 OXUU5MC3UQOtcUMxL5E8NTcNZG6RsIiyhxvzWDnRJK+ymbG6ESYpci1qyXNxtnJkjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4227C606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4227C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24056305e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145759; x=1798750559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=BmyNKgKGBbs9SzXkhGvFIU6kPgwMVlOXOcd7gAFPAEits7JE5JFcDBxZJ0xt6vsIhz
         RnLxXiKG4FsJs8sxVWc5HfxpK2E/chgans8WBJPA+nDQ0mayzl4rpPWAtNuc5sqR9MYs
         7JAr/uDiazMY/5V8bg8ATnU4H3XUbPlBaxV63UTFWrzqkLVx3Ha8MeCXaUb5z+W13PDr
         68PaYUC6sL5Ikbxk5eq7sO8J8H5QoHgHo292O8AVI0twaqGYWtel/Tt059aJJxHBiYv3
         d5VDFyu80D04uzQliANd1hyLc+Steii4LgqRqtt8FerPqwgR4h5HDkT8gIA/iaFAJG/2
         70hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145759; x=1798750559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=WCQcRiHc9ZvFhx2QB2YtJKWCtABKHnPCC3jZND5bqO+xAXrwmq5wqsoRK/iOmjy8GL
         1lgYwy93S6Erbi3aaaZ/XCc7xbtTa/prHSMpu+wiA8ghWzBP4D0GchydV5Y9G057Haoa
         QK9ATIH/THo6K23cQbXuyIoBA7crhbTtJFmB5oNMrm5GfYrQP+7IR4eNYk3EMOxNwsUB
         kueMwRGfnzm/FXYVuKEDmcuBLU+W1By4OIM/3m3cRfboKf7DPd7+PqAlXYNe3EA5O/fo
         vykCVqfRTJw5/m8egh1TNbPIHl3r08WzyuD1IxmH/YwXOb2ZWGgpwLGrndJ1QoY4yLO8
         wRmw==
X-Forwarded-Encrypted: i=1; AL+hErE70eYlvANi8BIufZsbB8hsim4mLpVuFUTOELdxn2TOFGERDBuoVZocI8jw9+ie0G0VgknWYabgJTA9/yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfWAuCGpuFmrhrdWLgYv0BmAskJFh9uFgGuNZ5gE1++NN0PhbT
	pJ3328ij39ELhnJrT9gkunLieGcS1v6AIQir3fkMhQeKW2yZoGsq3OS+
X-Gm-Gg: AZFdTZerzNLpfmMtJKFCKmxmAc7rP/l/iWS5/O6MQSd11nWsFvStd1pKzyYDI+IJBL1
	LgD4yMAwUVgGBdN+CDJF0JRolpjccNz93kMlsxwrZRInN/FWhbP4iNFM6RFBLHMCjfNpCILzVcz
	R781V5vMthK0tF90tzx2H+XMkNUeC7qxKdnMMUr49/R6QtneAs1uPNaV9xcIyxs46sanON9A3cV
	+WuP+QuHYLwagyzK8BaruY7qlc76ey3WhURSl0lEArZK3EKLsMEAnjp+PIgXWLJAKfpG3MXb1Wq
	HleSc4cuP4psZIQ2J/IOXXVWtmgzQLibJ7cfCnt6VYR2+QrHjph5bhHHqx664ikC2nsFXqyJhHD
	EkbcGTD2g65ugJwbSb9V8zLnRYvVngjhp/9R3HBljDFoHaznfUSO4watP3chkCpPviGk2Iv7z9s
	iY9r2ny0YiXxteTGHNF+hmYuIiRW19HRhftaRH6XEsKG2MoTG+9lrKjwzW9FdauA6O9AahgVElE
	Guy1WtKxVXrjSmS3ZdjicbyBuz0fPxeN/58Hk9ugTHUL9uC7vmw4Xot/rLdisBBU1j5snFxjdyP
	H2c2AyD1HHHTPjOXJBmFUVygHghQ86iqXx5aQW399dva9FtFylGvRUUWarT9DWwd+BIS4YmFNeT
	WhO2eqc5l3vGxcMnvO1DPR0QU+y47MbLJy/LYHVWJMkDBFvnbfvuPKRTOSW8mdsrPB49OFGKT2U
	fEik19xWUwc7dMxUVNZugjx6sdskRUtKH2VxxJQgf+6ElxUsA8nI6cshV4GHa0qKoiGrpSVsHn2
	J0BfZNn9tCzYdsmYyhVrCU3
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr189708795e9.30.1798145758581;
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Thu, 24 Dec 2026 21:55:52 +0100
Message-ID: <20261224205552.40369-5-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

