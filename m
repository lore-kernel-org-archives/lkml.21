Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570435;
	b=onD+ZjD3jR8FSdMRKLIXgP8pNpmBvZhC/D0ZZzChbzzdMDtp2xUReOIXmMQSukb1H5p/
	 0Yre2eh3wcCS2+I8yEQk+34OxUgDGThaoi0lhuqG4SypvRX9oTdsnv3VJo6fZuHnyWeX4
	 oWX5X8jpFwyq4KACcmPdIAYK9nARBXNREL1ng++/IO+BjzQF+iHNQgyf4OfpYgm6rnK5N
	 JH4CHbwW5LYFOFDbeRamrDMkJvbRv1zGPWlhQBRExJAQybeMyFHITL8jVYp4IK1MNHxf5
	 WL+nuU6Iy9hYdgYUP1wBoHSQdzI5NXreYLXjNXHo5g7wwgohORXThXIP4whtwonMBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570435;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TC6kHHTv16GOsiXyTQoC9yj0pNPes/x+BPwznwwvqEo=;
	b=lyJoefzZEWyZv4juJEBYlABmBUpfxXml31xdyC8MU34sCWSCBQCOPvrBvGEw+lwe4wfN
	 ItBpzAebbt7yK5kxNjcBnJgqXvBrjGGkxsABxQODnE8H8HvPm+lmGRIXCfiMhh2I6JMCL
	 Jqh7xW4w0aI6yd/RQB0/8apGTQsLJi2S9cHufCam26fy0YaOBTYMREk8d1T3SEq3DAB/b
	 MySaCvOia2IKuatlUhzkhch4M+dZ2cCUXbXZZG1d+PRmp28KQ1IWXTb1GMm8oEVw79edV
	 /2gIu+S7jEMzRaxGNfkHpRLpez7wL5jDSsLwN9vTEIViIoJ1MEfvX+eTJBPUpLtZojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Nlx5VEMH;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D0C606A31D;
	Fri, 18 Dec 2026 05:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Nlx5VEMH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797570430; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TC6kHHTv16GOsiXyTQoC9yj0pNPes/x+BPwznwwvqEo=;
	b=Nlx5VEMHLQqSyJWmVlqOsV1tBMl+xJWhqw3AGt6jZzPKWt57esXX7ttGr0YwEK5UK6CWcrDh3AkNthi8d7l6Jb6atT8LpPagMUkb2dFWi06I0O1v3ljPahQDuOd++cpnDpQBSRt/f4D/7k3DV/RxECYJsTYgIcwtCxdBKymJK8U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R361e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHdTAXG_1797570419;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdTAXG_1797570419 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 13:07:10 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Tony Luck <tony.luck@intel.com>,
	Reinette Chatre <reinette.chatre@intel.com>
Cc: x86@kernel.org,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] fs/resctrl: Return unhandled monitor read errors
Date: Fri, 18 Dec 2026 13:06:56 +0800
Message-ID: <20261218050656.295783-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

rdtgroup_mondata_show() handles EIO, EINVAL and ENOENT with special text,
but other negative errors fall through to printing rr.val as a numeric
value. For example, MPAM can return -EBUSY when a CSU counter remains
NRDY after its final read attempt, which would otherwise look like a
successful zero occupancy reading.

Return unhandled negative errors to userspace instead of printing rr.val.
The existing special errors and successful zero or nonzero values remain
unchanged.

Qoder, an AI coding assistant, identified the error-propagation gap and
helped prepare and validate this fix.

Fixes: 4d044c521a63b2cd394ea6e3547012032145e47e ("x86/resctrl: Abstract __rmid_read()")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 Documentation/filesystems/resctrl.rst | 6 ++++++
 fs/resctrl/ctrlmondata.c              | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70..b98bbddfe13f 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -644,6 +644,12 @@ When monitoring is enabled all MON groups will also contain:
 	each instance of an L3 cache. Each directory contains files for the enabled
 	L3 events (e.g. "llc_occupancy", "mbm_total_bytes", and "mbm_local_bytes").
 
+	A read can fail when the underlying counter cannot be read. The existing
+	"Error", "Unavailable", and "Unassigned" strings
+	retain their special meanings. Other negative errors are returned to the
+	caller instead of being formatted as numeric values, so a read failure can
+	be distinguished from a valid zero reading.
+
 	If telemetry monitoring is enabled, there will be a "mon_PERF_PKG_YY"
 	directory for each physical processor package. Each directory contains
 	files for the enabled telemetry events (e.g. "core_energy". "activity",
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index cafebdff70dc..80119e8c0cdf 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -765,6 +765,8 @@ int rdtgroup_mondata_show(struct seq_file *m, void *arg)
 		seq_puts(m, "Unavailable\n");
 	else if (rr.err == -ENOENT)
 		seq_puts(m, "Unassigned\n");
+	else if (rr.err)
+		ret = rr.err;
 	else if (evt->is_floating_point)
 		print_event_value(m, evt->binary_bits, rr.val);
 	else
-- 
2.47.3

