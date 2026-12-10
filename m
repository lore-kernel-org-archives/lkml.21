Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919960;
	b=uRGYEBTJLkgJ0SrelTFlTv5no7X0OIOdwlFzIpvT9zFqyi334KD5vU05g4pL3noghn9f
	 hHD/olXAgr1nm3B+Q49oly+9t5NZ9KrVPynUbfvjNUk1h81Y76TnxhuVXTScGy1A1lXT0
	 yMOvbsO5Y7jUDL3fkb1ap2klRqbpvPYiECcfZqklWQhEh/gpo2JnvYp4tj5Sv98IIwIj0
	 844IhctMUAUAtxT7xZjc7Y0qAo+QPrGfuI9oDsecdbmXy1OrHubUq7gvfbOpcwV4X9Hgo
	 BO2uhEh1ncjZhMze3BUXnka5IxtnfEcYDU7cFToQiXOtMwgFfynMEdM6633QXDAypHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
	b=ljf5dqGo1dxA6vXKyTGGkjbKtVIBoMZOFXlTD9DX+Zoea6/SUz+Bx/7z4o7zcL6JDwMr
	 dK6Lf3WRIxAZGa3P0su9DzvJCrph+7wx6mYDRIOJgApa/dsSm0XSREmyngzCMJFhDDnMs
	 i07t/ELx3rEAspL4CDr9ZCKk/xc4bIR9FolHEObFtsS5dMDVy+sX+EUWdz7CfxLHxyQFt
	 i+RZJYJKXoYMWAEngxh2kqe3Z5Cg5iWU+2PDeqKEqn5OaE+C2WSCNqfYHfLOYacvgGM0f
	 DhkVu0zx0yg0zUaCQ9fC9PT3b36tmfUU3zQcPoXfrm5vfep6DozfAwYxUjmS5IFDE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kDkr3ELa;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A54606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A54606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kDkr3ELa
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso571047f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919958; x=1797524758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=kDkr3ELageBRTgUoagrEoT1DEO6wNVbk20tE2UbIGLekV5JxwUyeGNuPCvWh8OnDzQ
         jBc3d27efr1OmSKHZKia1UVm+EZ83O69dkkk8pfKuyqJgvu6VliKru9UgoJ3XA3faqFT
         osQf65sKbY01YettHThBlL1EBmgl0/Yq7jbaTcyZO+8vuZ8DSTl1u6NRFRRgyZ8/0Q2y
         Ish9kxbsN5wm+qfMhBpW+zweiSq7oQNzf0oWy7GPTFtZdIgWDT/+HG+uqSZtiOzTHcqI
         /W2XR8ZASlRzcdRyfWRVltpkMEqHb+8LTNOU5AAEO+CH9Fq2UiZ0dncevOem1hSrj9S5
         zyQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919958; x=1797524758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=T764Aal5/N/+y2GIB63RFGjb8hYZbcp+jGlxQ5moihcJKp46uTkRJ2fGBKxP5qFo/o
         j3CrvVxeyRWND+yKmMr2DTUmZUhOtzXFpHVq7gze2E2h6+OXPpzzJwCNC10lECnz7h/Z
         ecf2UDSr59OEDw6a9obFR+2eyAjhLRHpbmzi+tbQW2a2ZgEjP+eEzMduLxgtu2xSOb63
         FeAPHd/XjrCPQrW02j8zPhF/Y+kfsC9T1DhlI5zdVLHBeoYqvYMBdVbk1vcrgyOo4Q8l
         rrRgGCQrNVP0UOs4wns6cuGx/8R/9Z2eh7ewJrlK+Bt69ddGn5bZuD6GOZHpK1Eup0DP
         2O0A==
X-Forwarded-Encrypted: i=1; AL+hErHzCKnziwEyhuP6H8WHuH9TLFNf9/EWTpuaWULFi6K4j+HwcSJuj44Q0+b2M2geUMGQBiFC3Clfg7yjimc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ9Z90SGs/D4ZmidRi8ujWqj1zYXhZLXmQXt6tdKMxZqZ6CKEl
	yqQwUQ2yUCUYXB5cbqgCT67Zt9WjXtn7WeZ0VGLO6Ic9/E2dc1RftdIuzKdixMknq5M=
X-Gm-Gg: AZFdTZeJxF1vdVo7CdcQ2EpVho7dAkm510xCz3tcKy/JG1RuYSabVKu5uROXoYjgWga
	4OYEBblkLm967+iQruJ0XP7da8R6atH8PzRBjFcsag2Wz8dJq/jKAzcR90qtA32P6KiqJy7u8ht
	0IpojMQPBmUqIYX3IILyqMiHDl+OoMYbj015IhSmFiIHA9+Ar+FvqJU9pFHGmtbVt+jqE88W47F
	4XK8sV2wfgr1QD2MpfGDBHnqwR4zvweaQ4enbZwQUzGX9q1fOn0yD8cW78+USgMvJ/xbZQTh9Tg
	rbwQg6bungsmukvXe9vOiZViuFIfliWtHxpqC7Ye3Lk1w8XWRc9uJaBrSvNNvvSh+oHeZCp86Wy
	XF/caXvmomi0HRcV39ahUrLekW5mrfS1yO1EVYgoDiKpdl6hM+sj7gDVnHD0MpQfdHomkarczWH
	JI9U8SOcinIvIhcyGUZqZWVQjcfb6XO+dEefhIg052RU7nR+/Sa/ZJ8w0EKsYQdP90zW/VBet3T
	TMFqiAzmW+SBO/JKr6o7rgFwoiUtsuuMpeCFV4Df5UcF97YbGW+N+PK1fqkPnmRghP69HZbsM6y
	BGv+sWQj3wjOHgD0AhOH+jc5AlBH8cHp
X-Received: by 2002:a05:6000:4817:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e2b9590d8amr2344412f8f.29.1796919958055;
        Thu, 10 Dec 2026 08:25:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:22 +0000
Subject: [PATCH v2 02/35] perf libdw: Don't look up the module by ELF
 address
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
Message-Id: <20261210-james-coresight-jit-v2-2-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

libdw__addr2line() finds the module with dwfl_addrmodule() using the ELF
address. However, libdw reports modules loaded from disk at a fixed bias
of 0x10000, so any ELF address below that isn't considered to be in the
module. This means that source lines for very small binaries and JIT
files can't be found by libdw.

This used to be hidden by falling back to the next addr2line style, but
now missing information stops the fallback since commit (62d7cdc8d587
"perf libdw: Optimize fallback logic for missing DWARF"). So perf script
fails to show source line for these addresses.

Perf creates a separate Dwfl session for each DSO and only loads that
DSO's file into it, so take the session's only module instead of looking
it up by address to fix the issue.

Fixes: 88c51002d06f ("perf addr2line: Add a libdw implementation")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/libdw.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/libdw.c b/tools/perf/util/libdw.c
index 90767361f485..4f472ff9f1bf 100644
--- a/tools/perf/util/libdw.c
+++ b/tools/perf/util/libdw.c
@@ -164,6 +164,14 @@ static int libdw_a2l_cb(Dwarf_Die *die, void *_args)
 	return DWARF_CB_ABORT;
 }
 
+static int libdw__get_module(Dwfl_Module *mod, void **userdata __maybe_unused,
+			     const char *name __maybe_unused,
+			     Dwarf_Addr base __maybe_unused, void *arg)
+{
+	*(Dwfl_Module **)arg = mod;
+	return DWARF_CB_ABORT;
+}
+
 int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		     struct dso *dso, bool unwind_inlines,
 		     struct inline_node *node, struct symbol *sym)
@@ -188,7 +196,13 @@ int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		goto out;
 	}
 
-	mod = dwfl_addrmodule(dwfl, addr);
+	/*
+	 * The session only contains this DSO, but libdw places offline modules
+	 * away from address 0. Take the module directly rather than looking it
+	 * up by an ELF address, which isn't a module address.
+	 */
+	mod = NULL;
+	dwfl_getmodules(dwfl, libdw__get_module, &mod, 0);
 	if (!mod) {
 		ret = 0;
 		goto out;

-- 
2.43.0

