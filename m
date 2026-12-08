Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751833;
	b=wsyQTc6wXhgxwoViMuYrK8J817PojfG9y42cmDpuA78HEuOH/KcCil+TMqnW88WSV+TJ
	 I5EGqKz9DrRho4kgau0ol9L6vUX8Q3L/5s/CXTrJ8JtmUF7libScxoYB4GdYIZoiqrafc
	 dkZBErfalGElrBsq+aJaiUYInE099wki4wRjILXHvHjEQ89sW9I74wAhGii1i4vQnQ+a2
	 nyUhdUXJORXQN72jLW+7+HqiVc1sBYMlPBlm/8mElqLxKn4DX+6nBwDIRFL1GyrRhv9Jk
	 ThQVKtbo26fRX/GUqNODOo1AnNmZs7chCbutHCfVRtUD6f19rnqEmrIEESNl3ywwTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
	b=SA8mFySBKPiRYSz8C/ToNQFmZNWumbMD3bBNTz0XcN5e4xsubdiD+WM1iky8j9ccb6GT
	 Nwse/zT+t2nKmfzof2y+o7Rrv0bPECTSC/34PHrQWQvTfz9ci7HaNRlJvi6XyeIKNiVvQ
	 8cGUflSwIVfvtfAxvjZ1rSWD/rrLq14GHXU+2MehWY3gJuSQtBVotyUyJUBFh1fej0Qbh
	 wlhM097VTIUFHbKKG5cctOpTdp9RVvJA16JGXo1qmqK2ZG2b5V3Bj2Q+vLENXN3TtEW9s
	 7ycXGpSf8DgDFfQmleDxSPISNy3sDFuK9keodvlayORDVG3msgUeWN/NneLeUvgp7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2583D606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2583D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so5873eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796751831; x=1797356631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=Whrd0Lda6VFEbVBgfQ7iZLXKRrIa1cxKvNqm/NoGdiEHADBeJQFFqmjcZRpKfjSyyb
         UjU2lX9Aw0qEFyp6pPsFqwNicsHN0ZV5dJNIPw1dkfpNYJ+YZtKxtbjJRiBKzFEgiV66
         cqJRM3y3G404AJJHR10zGW/T9HcLv1I1A8V30=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751831; x=1797356631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=uCZx7/EwboDCIMXWlZsGqln5kgb2lvbnZHfzfZTbU/RqmN/MCgduLYyw6wg8ylQj1T
         MBWXFaihZnWPH34aJvsGvtT4GkZqb7oaarI9+vZJUvpmgOvCNA3x0YVXvt4lzEqOMcGs
         rJtPozbn8ns/vnbIcWquDSZnV4HDculbQpBz4dqRXtmz9UhHaDL9xXsLdt8xBHvH1v4a
         w/UJNEjz3TzvvU9/6Fj9eOJPUS+Q1w+hT54vW3MWzKZW+jZMGVLVYwAYmB+5hAzcmvG1
         gYs7k7euPlYJqjXqasZ9VIKh4NiLlS6xb0S7BDHCRiIYwn3ziHRz4eHIFSjnVhGUiYHj
         M4NA==
X-Forwarded-Encrypted: i=1; AL+hErF3xbLpxTxlAdG1GsJ7uf7DftP5KGC8CgMIHKS9CEPF9KvC6bDeQl/GVdRoI1rFzGOUluJFbM00MM0MQYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbpYWeGERolF0/jMFAMvHpwCif1+r5kwaUv9Tw/Owj+wzd/rRS
	21Y84rNOQdqUg6m6nCNeBBpEx0SJ4ovKMoSnMibHZgkfyYQtqKY+lUvkBv4FfqE2goc=
X-Gm-Gg: AZFdTZcDSZaO/iqE5kobS/LhINJysc/d81RDvAAwErI+vbWMqrZ09+QRmMo1PI4aDb8
	fagpSGuu4rzlxp/6BcE5Q43rVpMf6fHNBOxky4h75/up8b5UGifSdtQcUuEtfoFuT9hbqRErDzY
	Db/s5vWvrYaJDwlSKB/NpwTgu2OqZEstwqvF07FBDXFV3PsO3pSbp0JsvHcIILTIeiyJrenhtTH
	h3eMy1P2wIMqSVPw/uziKU6UV8mXompqwYi64YjFHXVp+iBOvLGS+ol4/ZdE8pLl1pwx9DOh/Xh
	t/Uz7X/P7j4RXj/c8OFq8DyDojbgPNRgf463maOvAUWt/W643iE1dVFAW0EF/LsmrTBLs2bsjt+
	PJZsMMuNYdxoYzOVsRtMjjP2lseAbazFKhoh6coG657lNwXafdkEo7p+xU0zlt//SSULuhjlbfe
	bIpEytfhrPwyMQnYJiHTHjta491QrIMN2/9ewYfKQ6ENbGuxdb/SJo/fDgbtEuY4HvoAAHiW3x0
	hukpgOspH2G312gi5S1YaCu1AYqyXys9HVdHoPONFVt844TF+DHdatc7LSkHLp8SBUz4bFGHlUG
	VyjGK0sKbW7JHkBIh4urHonkHswvEsGMZC5VZbYKO4oGCil+q8bZRBjml9wbjWBa1F9wWkuVOdH
	DQ9FLr1zqRHw1u40ZPv0zJT8YX/HrxtPuD23gEDevWQwu/wKvl5+eK5ViYACkf8k0
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr186644eec.11.1796751831148;
        Tue, 08 Dec 2026 09:43:51 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm59682241eec.14.2026.12.08.09.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:43:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
Date: Tue,  8 Dec 2026 23:13:44 +0530
Message-Id: <20261208174344.478067-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

find_module_sections() looks up .BTF, .BTF.base and .BTF.inline with
any_section_objs(), which returns sh_addr and sh_size whatever the
section type.  elf_validity_cache_sechdrs() does not check SHT_NOBITS
sections against the image, and move_module() skips one without
SHF_ALLOC, so its sh_addr is left pointing into the temporary image at
an unchecked sh_offset.  btf_parse_module() then copies sh_size bytes
from there.  A module whose .BTF is SHT_NOBITS at offset 0 and one byte
longer than the image gives:

  BUG: KASAN: vmalloc-out-of-bounds in kvmemdup+0x46/0x60
  Read of size 2217 at addr ffffc90001696000 by task hunt/9466
   kvmemdup (mm/util.c:178)
   btf_parse_split (kernel/bpf/btf.c:6995)
   btf_parse_module (kernel/bpf/btf.c:7132)
   btf_module_notify (kernel/bpf/btf.c:9510)
   prepare_coming_module (kernel/module/main.c:3387)
   load_module (kernel/module/main.c:3572)

Only a caller with CAP_SYS_MODULE can load such a module, and with
module.sig_enforce=1 an unsigned one is rejected before it is parsed.
By the code, without KASAN the copy reads kernel memory outside the
image and oopses if it reaches an unmapped page.

A SHT_NOBITS section has no data in the image, so treat it as missing.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 36e68442d1af ("bpf: Load and verify kernel module BTFs")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and CONFIG_DEBUG_INFO_BTF_MODULES=y:
20 of 20 such loads hit the report before, 0 of 20 after, where
init_module() returns 0 and the module has no BTF.  Modules with a valid
.BTF or none load as before.  A SHT_NOBITS .modinfo or __versions makes
get_next_modinfo() or check_version() read past the image the same way;
that is not changed here.  Reproducer available on request.

 kernel/module/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..3b0e0d191acc 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -336,6 +336,10 @@ static __maybe_unused void *any_section_objs(const struct load_info *info,
 {
 	unsigned int sec = find_any_sec(info, name);
 
+	/* A SHT_NOBITS section has no data in the image. */
+	if (info->sechdrs[sec].sh_type == SHT_NOBITS)
+		sec = 0;
+
 	/* Section 0 has sh_addr 0 and sh_size 0. */
 	*num = info->sechdrs[sec].sh_size / object_size;
 	return (void *)info->sechdrs[sec].sh_addr;
-- 
2.34.1

