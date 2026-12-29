Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556719;
	b=p4tYwtmNARlaIX9Z2XOCkQmq4ZHBr6Iy2Cllbh2/OEWrSBuYlQ+1LRiwfeZLcXy03vD6
	 sFL70nZsnanuKn11ugoHqf54oH2HlGZkeSUvBx2u2b7/7E6xxJ2zmvW2N1HYSnxb36iZ+
	 LxVqq60mbfu0R1jjqxQaWyc5hmvBaBy+L5JsEEEhBXl7pmI+71frCj0OkiXWKhN8z1Lmp
	 ukJG0ApUC7LCgNg/GdZN50LDdUWPGXGwdsz7dpfbi5qUvzXQCH1I3ZUb8U5Fk39thmgfv
	 JFNMkiZWOen99CfwG8jFI73Y+yrxAm1Rlg5jf4u/vbrMt2q1KW+BYRR/Y0PqDzSSh2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
	b=Q5o8dDt1GI6PmTNZ49yxfp5dWO4DhO/Ke8JPGYOCkwP5exMnf8c5bM0Q/ZzeOr+53VG6
	 k4L/2kdIZAVNQ/0fMW1IOikM4Z/FJxRZT6DFwiopI3zkOgZ3OfwWXXFBZ/HWIoUMTvUyL
	 LIytjRbs0xF+XSqeuu7PDGDG74gDNxygoLTZeuwFw7Xx17x0ZFVYTH9hJJtaIhSomPbXD
	 yKjdP+efs8YLzTgb3OqGRIc2IGemhcGrcXK/keKk3vk10ApECWOdjFXsKHsoWQduwk6TG
	 pGvtq8hlsyDNNNtYKPGMfITDw7T2dCzekaRhBLvBXZQrrr5cxBKfwatMtUdQl+HnePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxacXgyl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45521606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45521606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxacXgyl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so43148395e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=gxacXgylbmJjmAlinf9QUwcoZVmIfkOPD+P4Gd5UZNyuTQ8V+lH5TtXkDpME7oYr9a
         sbKehE5WaPjepm/SFfoPCfKyFkDa6p4FfxaUFNmMWzEUTk2iTFKawugST/h31iW1hBAQ
         IrzxdXBNBTQaTuvF5M/L5g+/J56w/OQL7DjqeBs1mmPMiHl2DEZ+4tmMQPRu4HZWw/cb
         9AIJEiI3B1lsGfuETOmDnrMBp38dszpXC4e/+JIkc9NUkJzvHlQAFX9OnukE5SFweJkP
         aUTN9eA7wAT3MDAy0rQK6ESolm8qATuAoQ2YTEAwJAo865WP/3MMjv8wykZbp/IbN+G1
         CAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=lK/8hQlwSiFbJLx0whd+fEqdkLvP0FIuRvOXZmAfVif+tAo7K9ySoMpghfLInuBdfa
         2iMIw6ato9KjUbYU65oulvM91TVCn+B5A3O+tWKkWNXNFe89FQoRct/CW5QLS0KfSyIR
         r8vV4mDm3oskceLO4J0SqzmrM+o3gyniJx/5/7jyEFtVeUxmQbGA9C8AcOSTP9vIIu7A
         SRi+SkmSmJeWNloVgi42ACnYz1LM9pI5SRQfiMqUZeJzhB5npfHrgXExOwPT+0nJdneK
         vxmm/fGuM8IcB/LRYMgMiG2AQjBfu3EG13NElNMnURllcmVp+W6OrA1kgdGF3sRhPiD7
         fUsg==
X-Forwarded-Encrypted: i=1; AL+hErF/jFp4pC9vfjHlbg/Dh7/vu37V/fslD+3Y/Q2lQxR3tC4tj/iwMruuQAnpueZS/c69GAK0kKim3QeDYMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPVfJ7cfD4Jks906YBVzDEIt7JNH890HJjoO2K8+mGTTcBnmc0
	BJGGGvIAVAvEaWtg0hU9racv9fcwW6IHSFo5wi1wzuAeoVNcHuhat/Nmj5qJU0XJ8Uk=
X-Gm-Gg: AZFdTZcwZC4DGsDgkhabyg2cizzP/yDnfyMWvVJ1s8z0F9jJA/lGpdhjxApr9L0Oy4G
	Pp+w0RxLzRWpTKjLX9VwRjmEFUIPxM7IZFuenRczyxs4qO9EY+M7BZa6XszG2eOSkZuvLqFRMjJ
	ZaQlQc4cB3doN0BvLJ4b4EO02Fmb39Qsr9bKMEXDLlwCL64O1TzUYiJwAuGUSbOMlcMhWD6Qo4K
	3XnLWFEIztE0HZpc+VFyFSpVFmVhUH6RzKvlz14SRXWBy4D5nrWymYIThr5DvdjAByfSQCQIm+/
	uRoy/09KHAcTQQKzP/jN9HuoQ9UN3xMKV1WKZtE+t+39NHSptUx1sar9FUsJnPqLuSrHGciLg/2
	ggMpaQKCWMrXhq/XbOFwBZigTr5COdWdaCNIScjI+Q36vzdmWkJj3EHmJe+WYEuyhikQayiSf2k
	9ke05QRo1DQAroCr/mTlps+qc0kQmhv3nOQUWIsUP5p90stqxkYXZ+LkGMqX0vuL5j2Z2sl1wt/
	56jaJ39k8BNT22QVOQhX41M7uXoAidyl4nv2KJNyDt17X3SymYkXs1hW0Hguo9ERCFKYro13Cm8
	S8i4YLwiRvWHsiYqg1SVSsXfm9ggwMwhlf8OlWqmC6gcVQkEgUnl7dNdTwTMNoDirFB8nHKsKlA
	HqrXOdwxidzFEYCmSvZXEX2k1BaDIs4vMByruyNh+KKLTRnjxu9mXU+dh5Zf8h06KKHf5l4t7yA
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)
