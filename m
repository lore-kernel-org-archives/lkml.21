Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599274;
	b=Ld8VmhL7wGLiiyHhMys1+Q+JgjOto2fynTRx2gnoJsZxztYGI+fZPofT6qw+ORP5kcXZ
	 g7RnjIg8w9lF3POvSB5JRYTnRhIKzlOyBD2OSLKPe29U0h7Ga4im0/WijmCE+7m/cnFDp
	 Pe0PlY8vsZQCulnUfnqGIsaP+9T982FxzRce/gGYRHB1cIbNQ1W620imA6hQEh56x6XnP
	 Y3a5uF6Re4ATiZ21DKZKubb585nU8uwEdvB23g/csOYWsqakJKAaSXIs1lxqFbH7AaR7q
	 sVq6U6YSJZYQtbFaLUoRUapDG3Wk9pd9kCr8YM5Nz7cywhu6uw7VoEIb4sdF6cQAgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599274;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pB3wLB52hItGHaiYtBe4Lvo8l4EB/ALn+OmCpj/eQHc=;
	b=xzH2NKva/dX6/JyOh5Bb8t3ZIsiDR6dTkHTslhKh5iyv4S60oGpP6+sUvv1+wDJh2xhz
	 1ulqy1CRDBUjAtZPMic5Z7N5UXQzvB2eWuvl/ZsBVx3+2JKBlD6A860+lsFOi6C5FrpvZ
	 p/o60dNEjkD6KKnSGEN4Qej80ZH8rwn7Wsc5wNB39smBPAuyCTAxUdExw6lxPY3oBTAG7
	 Ln+itn05aCKkTBcY7jiUjs3JYwkDj6qO0af8FQgaIQEsnFAa/KH42EF0uUom0cmLvuGqt
	 T7zRGt9UADBzVDGTk68rYYvUzRPclgTqhgc9xho57rpHEgt5NADyIOEocW11nLHekxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LHBpAGOI;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995B2606A68A;
	Fri, 18 Dec 2026 13:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995B2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LHBpAGOI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797599268; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pB3wLB52hItGHaiYtBe4Lvo8l4EB/ALn+OmCpj/eQHc=;
	b=LHBpAGOIvarno25jfCzKFzv2/dR1jaAYTa0dakFZ19F1h6SN6BSq4lKxw0oQSEAQj7W80xxkG9l03vki/xOnNZWMLs50qEz1gkx7Fi+zUQt2bnfGoDXYFUWXkdUBEi8AQ3SVtMYbDEfX61Auxtcy/C7NxGVP/vGp+h9075JnyiE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHeXYzn_1797599262;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHeXYzn_1797599262 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 21:07:48 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: ben.horgan@arm.com
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	james.morse@arm.com,
	corbet@lwn.net,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] fs/resctrl: Report unhandled monitor read errors
Date: Fri, 18 Dec 2026 21:07:39 +0800
Message-ID: <20261218130739.2379019-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <47f7aa38-b828-4771-8fbd-1d6dc01b7ce9@arm.com>
References: <47f7aa38-b828-4771-8fbd-1d6dc01b7ce9@arm.com>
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

Report -EBUSY as "Unavailable" since the counter may become ready on a
later read. Report any other unrecognized error as "Error" rather than
returning an architecture-specific errno to userspace or printing rr.val.
The existing EIO/EINVAL/ENOENT strings and successful zero or nonzero
values remain unchanged.

Qoder, an AI coding assistant, identified the error-propagation gap and
helped prepare and validate this fix.

Fixes: 4d044c521a63b2cd394ea6e3547012032145e47e ("x86/resctrl: Abstract __rmid_read()")
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Link: https://lore.kernel.org/linux-doc/47f7aa38-b828-4771-8fbd-1d6dc01b7ce9@arm.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2:
- Keep the existing resctrl text interface instead of returning raw
  architecture errno values to userspace.
- Report -EBUSY as "Unavailable" and other unrecognized errors as
  "Error", as suggested by Ben Horgan.
- Update the documentation to match the text reporting behavior.

v1: https://lore.kernel.org/linux-doc/20261218034833.71617-1-jiangtianfeng@linux.alibaba.com/

 Documentation/filesystems/resctrl.rst | 5 +++++
 fs/resctrl/ctrlmondata.c              | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70..779732508857 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -644,6 +644,11 @@ When monitoring is enabled all MON groups will also contain:
 	each instance of an L3 cache. Each directory contains files for the enabled
 	L3 events (e.g. "llc_occupancy", "mbm_total_bytes", and "mbm_local_bytes").
 
+	A read can fail when the underlying counter cannot be read. The strings
+	"Error", "Unavailable", and "Unassigned" are reported instead of a numeric
+	value. "Unavailable" includes a counter that is not ready or temporarily
+	unavailable. An unrecognized read error is reported as "Error".
+
 	If telemetry monitoring is enabled, there will be a "mon_PERF_PKG_YY"
 	directory for each physical processor package. Each directory contains
 	files for the enabled telemetry events (e.g. "core_energy". "activity",
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index cafebdff70dc..54aea29a5d54 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -761,10 +761,12 @@ int rdtgroup_mondata_show(struct seq_file *m, void *arg)
 	 */
 	if (rr.err == -EIO)
 		seq_puts(m, "Error\n");
-	else if (rr.err == -EINVAL)
+	else if (rr.err == -EINVAL || rr.err == -EBUSY)
 		seq_puts(m, "Unavailable\n");
 	else if (rr.err == -ENOENT)
 		seq_puts(m, "Unassigned\n");
+	else if (rr.err)
+		seq_puts(m, "Error\n");
 	else if (evt->is_floating_point)
 		print_event_value(m, evt->binary_bits, rr.val);
 	else
-- 
2.47.3

