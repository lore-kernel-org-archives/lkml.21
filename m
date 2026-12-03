Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332589;
	b=q6mftqEZB53OMrs3/1SZDXPRIF43nauTYgpBiE8NTOCxb/SZSxAxAPaDT+Q5CCPwzZN/
	 aMY6QYu/4vZ17cXxJH8k9pFvv/6Hai1jmV7t9VMkzu1CTo3oEKxU1kjjM7o8JL4OE8VsK
	 CEgkc+heGbM2fzf+krEPzpzEbTPuujZi26dXNkH5n/XiIZD5oCE//AArl+XUUbqdIy95B
	 f62SSJNJeWVxxXSHpBiiJbJKziK3LS01phs92uhOf41OA7SrQOCvRjpSO6L+ohNqpPOkR
	 yfUE0ysQ0pr4CK/n9i7tLmMr0fDJe5WGZ/eTmT0Hg1HzWt4gRi6Br0aVsz8VvWqcEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
	b=Djokl3NbiXTShDmNUb4bsalOmZVws2Mau7oMZHT1Qbzb38MGT4k/jm+5w6YyDiiTyfSG
	 t9jV9ELeXkKslb0wQEZ/wY8ccMjxRMHAyD2pUhpuVa6BPsn2OQL4HkOs0C+UtUyUCD6GG
	 wwpqmRCahRtM7jv/codsk6TsDYqK8dwkf36bmle0UwlaqxSmRGonr5dUvVCEyjt/N/hUu
	 rWwFx4dHiWzMpNhs0lUuZF5YNJ2bWv3qKMjICxyRhygczkk4Fs0iBWC472xhIOw2xzXSJ
	 mQ20CJ1/mTSuEzlC6n2noCbyFGf/D2gA523rYjTInhXnbcgOjHPzwDle6A2A7RZ3KGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doffa1V0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC182606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC182606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doffa1V0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490b7266f7bso33299f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332587; x=1796937387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
        b=doffa1V0qEhozZky5JJCzplPm5Rqwhh6+p4hxAEmxJoFs7u94iiYN/yxyyq8SdjV1+
         UgohSVDGoTcdzi0k6okYZmR5T7MnDwiv1cxh2+UZnKrLHboFPtUuPyg+eQmHxOkAJk9T
         NLMxjXAjp7aq4bRJ0+Yov8zLfx3xK7AsVF4k2PSZ1Vz3CMNzfIdCY0E6TnRlcb1Gdybe
         lBs2GM44hmFtcJF665cWKuyqFORN1fk8VoZtqVCy7Ho1ANyHoPxzG7q78EpAgY7nEAGx
         wd5KId+VzXLLZe4RlovXg5jBaZHYy0lxIDsi9w2akvFnhmxZkVULBzTbbvqmzQ6LhFKg
         uSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332587; x=1796937387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
        b=DFRwR7n9b6lDFicThxomkjEN82/YVHDYZUvNnhLDh5OWqw69Ynej+0K9GOm7ZQAogz
         PbzTJwVKEgbLFQ8WYyO2cIMed/PzX4vCvTqHYUf2tjUVV5wRIyaGR9yayKv2xxHsxZJ1
         TTVGhzCwhKmjc3lmeY2/JFrK6Z2VXHEGB3iVJlTkOxhr6FC4y/hB+EDdB0cn3P1G4ayw
         A1AKCnzG7xoxt370VrK41Mr4EbdlahtmCXDvFm2gUWKUXFfv3kE4h9+g1w1PDuEax1qB
         V4pmB4/CooEIJIpVX3XPr6mni69fKX0f91FteTbfHnCwRV4CyayleU+OBQnnu7OLNNE7
         FMeA==
X-Forwarded-Encrypted: i=1; AL+hErF11fRU479A3aJFtdYiHIzUBWaXLZU+YhkPeAwypWdz00DqcaWtZtPov8RXdWSvmJQy1rATalf54rD50/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z84kJf1FRuTUnEq3PjXEYzeUalTQyZfX28jC/U+2M2o3u5VHhbZ
	pMUMdTfzImC+LW3T70nnIYjeSmxBfJJS82M3UjwUbcaR9ueehlojgnYU
X-Gm-Gg: AZFdTZdOg25qwItait2E0vQfRQyrrL2rz8qA+A1bsqY0Osp1fpYCskT8vOfgvVWfuI7
	Eqh1wC9P9E6u3gfFNNVPTS5fUBYrxGjSIF1g53BjGg3eDgIJCgJPGIcF0ye5yio2fg/JAu41vLk
	iyfhIu9bfTuoE1+Xsg0YZtbRoAcUHD6V6sAyfyWSFp9D1B+tZMKLA8Xe/zr6zWuNgLOASKwxLgH
	dqVjQIWiZ5hJ76GpA5a8FdAuTvmy0Rrn5YSjk51e8JwphbB8Rs6SJZqw/atsSJIZupEW7sFM+6Y
	h20pPUCSwxaxMjUr1p+bdcGSK87l8DgU3I/hjTdKzarXw/6XFECsWg5b/kG9ioVyD2UZoBIFKbK
	mJg79sjR4vd5xhdnZzJUh7nYioHK/WAAngrVaLPPxgxe1/DapyfymKnQP39VGf458YuZ7PLoDjy
	boI9IicEKaRFa5ncKq0ILslHopI2julprOaZoaz8NQIP3GxhKukMLMn+OnonY0w0HGNAp1unc9S
	UCjAE8w/y+kMlPs97VDMMMhZYtgg+BHQj/Ci8XK8Mw5tpujLappvncNhx/Q2lMgDPQk9Sx/drAo
	P6ZjW/cctt/2Agc/lkVqN0XOeOyX0wlS95hUr1Fa029baGWXiqVXSyI6oCAZGtiFEixMwYL20Q=
	=
X-Received: by 2002:a05:6000:460c:b0:48d:f1b3:7e82 with SMTP id ffacd0b85a97d-4d1dcfd4ebcmr306878f8f.0.1796332587004;
        Thu, 03 Dec 2026 13:16:27 -0800 (PST)
Received: from Nuel20.localdomain ([105.112.213.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm1302412f8f.14.2026.12.03.13.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:16:26 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org,
	takano32@gmail.com,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Thu,  3 Dec 2026 22:16:16 +0100
Message-ID: <20261203211616.10272-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kernel-doc reports struct_group_tagged() members as excess because
the macro transformation rewrites it to an anonymous struct and drops their
member names.

Keep the tag and member name when transforming struct_group_tagged(). The
nested members are then recorded as names such as fast.order; accept the
existing unqualified @order documentation tag during validation.

Add a regression test based on struct page_pool_params.

Reported-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
v4:
  - Rebase onto docs-next; drop the Assisted-by tag.
v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
  - Previous posting.
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index ef5879b05308b..4bc36fba5fa8a 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -637,7 +637,9 @@ class KernelDoc:
                 continue
             if param_name.startswith("{unnamed_"):
                 continue
-            if param_name in self.entry.parameterlist:
+            if param_name in self.entry.parameterlist or \
+               any(actual.endswith('.' + param_name)
+                   for actual in self.entry.parameterlist):
                 continue
 
             hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
index fa380055191c5..52415ef211538 100644
--- a/tools/lib/python/kdoc/xforms_lists.py
+++ b/tools/lib/python/kdoc/xforms_lists.py
@@ -62,7 +62,7 @@ class CTransforms:
         #
         (CMatch("struct_group"), r"struct { \2+ };"),
         (CMatch("struct_group_attr"), r"struct { \3+ };"),
-        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
+        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
         (CMatch("__struct_group"), r"struct { \4+ };"),
         (CMatch("context_lock_struct"), r"struct \1"),
     ]
diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 709455a4b39c7..21462a1c391b6 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -567,6 +567,43 @@ class TestContextLockStruct(GenerateKdocItem):
         self.assertEqual(entries[0].name, "debugfs_cancellation")
         self.assertEqual(entries[0].warnings, [])
 
+
+class TestStructGroupTagged(GenerateKdocItem):
+    def test_nested_struct_group_tagged_members(self):
+        source = """
+            /**
+             * struct page_pool_params - page pool parameters
+             * @fast: Fast path parameters.
+             * @order: Order of pages.
+             * @pool_size: Number of pages.
+             * @slow: Slow path parameters.
+             * @netdev: Net device pointer.
+             * @queue_idx: Queue index.
+             * @flags: Flags.
+             */
+            struct page_pool_params {
+                struct_group_tagged(page_pool_params_fast, fast,
+                                    unsigned int order;
+                                    unsigned int pool_size;
+                );
+                struct_group_tagged(page_pool_params_slow, slow,
+                                    struct net_device *netdev;
+                                    unsigned int queue_idx;
+                                    unsigned int flags;
+                );
+            };
+        """
+
+        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
+        patcher = patch('builtins.open', new_callable=mock_open,
+                        read_data=dedent(source))
+        with patcher:
+            _, entries = kernel_doc.parse_kdoc()
+
+        self.assertEqual(len(entries), 1)
+        self.assertEqual(entries[0].warnings, [])
+
+
 class TestUnusedWarnings(GenerateKdocItem):
     """
     Test that the parser itself only emits warnings of discarded entries.
-- 
2.43.0

