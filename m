Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212750;
	b=AaJemloHO+6jq/kt454ZA5HeJr+FzSGNP68ooO8+kuDGi964NHzK0As8nm15Xwfxw7F4
	 yKbkog8XT6/tnOpaJB7ufNtQ1QvJPhegD/xHPvQKtd+/QCZbo0FUZ/PH0r++TGBM20nGz
	 2d4ui71EOhPBYfUrXeKclj+nNkE7trrw+Wx/GoXgH7Ogol6MGz8gmFmynCJpWlYNwuNbr
	 Dcq/mw9/Rgg6XbURZFz5yd6EH/GD6A/Fn2kIpjb9lmKGxNBnEEtyB7RhAiVxv9XeH7wo7
	 4XLilBZXiQeZlj51/jKv77Si73JNMdSIwXg7Ke1Wq3Mza3Y8uuDGO3nZhLUwkSMb23Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
	b=2q3t1COjnQ/NPLPjr5MlJuITTkusa5wEGu4G+SIkhuhe04MrsIHGDZWS+WzEXk3LklM9
	 rj4A+HotRFmfT+GQVA1+1XNMVpxEt2PXKhZ1tvcJZQm7YrZvNpild9a124dx1Ek/ROr/J
	 OtUmNlECa9fv5xC5EZ++p9Cc05V5T96DHo8e50sNYWTkxAe8cfz+QH06L7/eAPE8maqV+
	 hExhUM1pUOyRWGBPks6J5liRHBNO+PK1ms04GNi5lTv9nOZ15pZcCCxdfUTWbH3PJFhOv
	 69cxa2qPQ8lOp/HheLgTg6M4G2G3lnTnQ4QgmKvw0MvcTWZtbnvMUlpCXueT4jekjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/WEeOpC";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE64606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/WEeOpC
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso5110879a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212750; x=1796817550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
        b=d/WEeOpCj7rY0L2EKmQ9237YhvNIyER4SG8w1cm5zrFgzJmf5DiEExL8BRcPEwFBrx
         IDjwdhovtt2QPzwB8B6Y/rXTtu/iT4P/li1KwHnmLB00KO5cwWHhHEv7Ztar+eB++2bb
         wibaOI1EhdPrMZyQWkIAqwgicwVup4a8OnnybJdWRlG/CfBtc9MBWc7PkXWJNDKsm28z
         5Z/zJrCpvMaDrGaxrH+JLygf8aDN5xvxfHtk6nqnTHffY3XFKBjTkH9dfZ50MUUSu3bC
         3mTIhIMNa6sXPW2nxhp7gxaRrlYZe4525XXGdf5uXqi+zCNNkkCeAJaGj1WK7j2BXxd3
         9shQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212750; x=1796817550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMhOwDUq5NGhTaLSJUv7huNkb9Kd4qYdiimSN8UxUqs=;
        b=ia/WHHHp6nLZAGDomJ5ZD4obqjsSX2HHvRs3KW6RLHJaxLoWZP9ETugr7qPLlTu7Ri
         sQrFLhxmdUNUf+rNRmrV7EhSPEh9UldasRA8JoK9424CQJ3M+R23gfG5JcmLV+Fq+HzB
         k579Z+ROuWoVDfX1SK2qx0KAfJ8FFyZ8gj1rhW4f08ONCTpPYAjCnslHtlrnJe3qdqNd
         /yGCTThrG4e7O7c+Y5ELT5FxMwHVh1p0LSdsRBQxf6kPaHOSWoSSTmfVk4X0nFeE5W+8
         GU+1KDt3NZ6vBI33apNFXEGYDiONHPmsD709ItsqgqakeV6Cgp9DOzPryZcERit7HP7l
         u5bQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ54V3kXcC5baRskavutCb4nWptOwk8GsPH0I4ge1QuGXQLMbINZoU0JG1FxVC2l1ZJ7awy6ZjCBH/euk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cnE4UTCqnlRBVMxfl0/qfO7tcOq+g1hLGcSvtcsiZRf7lFGiR
	iy5awPHC4FSbb62+/NvmhsNLtg+6V2EhyKA9wbREq5v57XUXtEfrwvLZ
X-Gm-Gg: AZFdTZeQHCKzDzLqP2sCe9q5rDkyRtdE6jhvHKNXhcMeikzLO4rags8Pks1x6BIwaqs
	d+H1F4sOGcbhcCNudZBpRRAx9BckvrrbRncmwrUqqXNgau2YEJ3KcL6bxvVdBb/mOLNMiyoBuXD
	lrFtGeaIofBlUcsxtfRF/4o+xpdebCDxOY1D9qpfE6bfcQ19FehUoBIxQRFlY7VAgp6EeZZe/se
	qVZIRFKhrSGgmLd3agDiGOT3DZWHzarMHkCk12tFLeWOggOcc4g91G25cyy46aTQHPTyw5Kx/of
	mqaVECpw8aAwRbtmSUvC0tEyCD/hSTQJs8NqDdKBNITpF0SHsuVo7JmtSML7fGbByJ+It5U3vDR
	nUO3LdYMr8MYZfsH7SaXJvDBZXEgrzV5wm7c34pLDwAmq0csra5StZXfcHxbbAti+R2Ff1UQ5Pt
	xlVdCWvjWnmst4q09nOLADmFMqLIwMYC6Ptu0RYRGbVEZ0yBDf/r+XEJucsc8bqY3qVOvQy1rQG
	TYN0t47LlbXiG0FmMIogd/AeTPYUdYW0GBJBrm97beMhdNaen6yOflspnSEk7Y4965DywwzxfOl
	H9nb0EdKRLKPzm11ugegyQiVoLLgkamlSql1Z51gCXxTOE+EIBojc97A
X-Received: by 2002:a05:6a20:4388:b0:3f9:ceaa:903 with SMTP id adf61e73a8af0-4014de5bd1amr42610111637.49.1796212749741;
        Wed, 02 Dec 2026 03:59:09 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:09 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v2 0/2] perf/core: Fix kernel page size leak and espfix hang
Date: Wed,  2 Dec 2026 20:59:00 +0900
Message-ID: <20261202115902.586760-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch 1 stops exclude_kernel events from getting a kernel IP, which
PERF_SAMPLE_CODE_PAGE_SIZE turned into a KASLR leak. Patch 2 fixes the
endless page table walk on a bad pmd (espfix), which events allowed to
profile the kernel can still hit.

v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

On data->addr: I found no way on x86 to get a kernel address into an
exclude_kernel sample. Breakpoint addresses are checked when the event
is created, and user mode faults on kernel addresses don't emit the
page-fault software event. On riscv and powerpc that event seems to be
emitted before the kernel address check, so a kernel data->addr may be
possible there. I haven't tested this. Should it be fixed in those
fault handlers, or with a generic check?

JunYoung Lee (2):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
