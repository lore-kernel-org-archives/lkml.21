Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728845;
	b=HhQRzBkfHdSdfOTxS9yo67gni1h5AYn3x6z0BiUDOm0ZKS1Qk9iLorsIldd0svDJ48Ck
	 0iiZxFTj7Z7Llhabj2SysbvT0CoCs1kEgn+4cVA7FvEwKd2zuyB08fzmLz/UbT7O7XF6t
	 Zt0/XB6lXwwTVzflx+HB0UDy9EMCVcQ6fKeeOkh2K2/aNilx/qr1ebWzyzXxuVXq6H3uT
	 jSNqMxa8EYDIz7Y6hVsrmCDI/Q1c2YTofsHJVH55cXvGbKN5nxhh/kq4SpqpLA+IRJycM
	 Rm+2EZhVNCwJ2N0bhlfHUZa1ejatk6zsE3Xafsxsp0XqV1UdRSB9i9aivMjEoX3kYaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728845;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Mime-Version:In-Reply-To:
	 References:To:Cc:Subject:Content-Transfer-Encoding:Content-Type:From:
	 X-Original-From:X-Mailer:Date:X-Lms-Return-Path;
	bh=nTLvJyKgsvVUimBK+97RHi7K9KTlhF+R97cQ7x4SlRA=;
	b=1AeLT1sF7+Je5IryL3qel+SwOaUPMZeu+WIVrTaYP3/wq7q6E7sS8b9oAVIMi3U3CyV/
	 7Vff0tw2oZn9atEWvl9+49v56ee7zxL9nUzu1brX6MH/d0mxQgQ3lgqqlzslk5X+pICju
	 SAWBeOzZFKDsB6eDNjo7XZdO1S5tjX6gLmLe30rRWYDvqloo9O2xhTCzmPj4Qw8FIY1n0
	 2FdnfdaYKKg1GXJnhH9eGPWMPK3jQI3nvBRpjY2+/M6TC+PtA/m/Mute27QDzEMMEN1Wv
	 Djn1uWqlhKfmuW4hTCbfJLtWevd/uJ+a/pJ/1ScEo9wD+9PdOC8hPwDU+kQ81Xpkjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=McWRNiBY;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD97F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD97F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=McWRNiBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796728839; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=nTLvJyKgsvVUimBK+97RHi7K9KTlhF+R97cQ7x4SlRA=;
 b=McWRNiBYPUrN+SF5Oz0s85DVmbHDFMnluuxHsu3b9gPftcxKk6fzDtzAz30cxikvxJwRmT
 TffPPzk/WaDOsj4V5UvOeD4MIFYE1i+y3S/3TJ3TSVvYjVUtg8NhwSlJ85Pzl+bRbw851/
 Lz16ng6lt0a0bPDFm3WqqTkkc42MrB82C4nYANekOvvsIQtco3y2NepfAS75YdyJrQmWq5
 GBA2XDAgEwJNht1/QswQVsb2dfq16QzxlbQgV4iz+3D1jb9gijnq7xzS3MRVRiAVBIP/kr
 WvxcwsYNh69iNyHAG5EnHLT59Ff3hMOh5Ll4j9VI0mraxpkFK9XaxmIp7a9fZg==
Message-Id: <20261208112014.84684-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <179139291278.1120510.13167877618594247003@gmail.com>
References: <179139291278.1120510.13167877618594247003@gmail.com>
To: "vineash" <vineash30640@gmail.com>
Cc: <peterz@infradead.org>, <mingo@redhat.com>, <acme@kernel.org>, 
	<namhyung@kernel.org>, <kan.liang@linux.intel.com>, 
	<mark.rutland@arm.com>, <alexander.shishkin@linux.intel.com>, 
	<jolsa@kernel.org>, <irogers@google.com>, <adrian.hunter@intel.com>, 
	<james.clark@linaro.org>, <linux-perf-users@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide perf_ctx_data reference
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Date: Tue,  8 Dec 2026 19:20:14 +0800
X-Lms-Return-Path: <lba+26b17e805+2b5b4f+vger.kernel.org+zhaogongyi@bytedance.com>

Hi Vineash,

I tested the code changes in this v2 patch on an x86_64 QEMU/KVM guest
with 8 vCPUs and 6 GiB of memory, using a syzkaller C reproducer for
the refcount underflow in detach_task_ctx_data(). The guest was booted
with panic_on_warn=0.

  Baseline:  Linux v7.4-rc6, commit 292ac9b693fa. The reproducer
             triggered "refcount_t: underflow; use-after-free" in
             detach_task_ctx_data() after 35.65 seconds.

  Patched:   The same baseline with the v2 code changes applied. The
             reproducer ran for 600 seconds without the target
             refcount underflow warning.

This was one baseline run and one patched run. The result supports the
fix for the observed underflow; it does not measure the race's hit rate
or cover every perf_ctx_data attach path.

Tested-by: Zhao Gongyi <zhaogongyi@bytedance.com>
