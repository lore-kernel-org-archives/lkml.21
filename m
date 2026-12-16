Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402082;
	b=k2QBFneb7Zy537qxP1pps/35Xq8rmruC8AqyA6aYMbkHHi7TvdS/pvrmBnZLUXMuy1dQ
	 eckxnHVbnW4TrLMlsVUvOkITI3l/82MlC5AJ4QoQQ++UGXFx1FHuOFj4ApNNbgcCfZHWW
	 ynh6rn2crfJSQ+nIY/MpEAwZOOmmYlRX+pl++Qa+9pbINuXD/6FQwY4g/vvHpeyzqCdtj
	 e/C9Fl3X4K0SoqbAHUFM5ZuC0S4nlT609TBgAfzMxk/t/gRyPBZ/mcH/An5CNOS20yO9H
	 1Z1VcM1YCQsA+azf5MjunRKh1EtnI7w8Yhjkg9fyVv+NDoDRaG5TB5C3/2YLFiouc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
	b=vxqE+Ik5IKpM4HJaDQ7SP3T/57oWkkZsPUFlOMjOQ0ZHE27k/1vsNlgVv0B8breFcCtv
	 jYBP7kf90s/b3MREBX5I5hm+qiqQjWcYgZcVtxJs2XwyUgFnBAj+FeYyaQdTErMUFRJkG
	 Y46X+v9Bfd02zeKJS06E4K5C4T7uz+ewNxN3etq+G6KAQvcYYo+QI0VvMT07IMe52DeDF
	 tgU1J7spfDOO+TpYaNdK/WAMaAgkY+d7ooT4/uo77bfZEAeswKeKlv3xIv6GHS/A6VCfm
	 vs38KeJ2bFm/dZAiLVEkixp3J0V8Yw+DSQUnFW9pSEHzYFrh3e+77wVS02dl43VY+sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HM6UiC;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD80F606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD80F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HM6UiC
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so773987a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402081; x=1798006881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
        b=r0HM6UiCrtTI2f+VjU2KmE2K5orhwbg6xKb+MjXlz8lWHBs2MVXxzgfPuwsNfpB3xc
         7ts8RxsoDjRQqQnkm5cYgrlyUHHgzAF3sQjjc+8wJ3pTDy1iYdRUZ7cCxxRJwGwQ5HT2
         xRBUauFQHWUSgzEPOi5xTHBNyzkmxuoVtQdhq3vswFhaiewZSFMcp5ZkCfo/7FjxbHWY
         mDKMn6H9PJvRRYxZosWPu4PKHTT23QVXGY8pU3TOZhVMS+VrFqcBGF7kXszgxfEyfpuW
         +LxqJfs//CZnFI9GqrfPPYx5Q0W//rv3LP7s73Q8gaQO06Cb9XeRakRCN9eggU8WP5Kr
         29zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402081; x=1798006881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
        b=Y04xy//HgBEZvn7/3d9rT4xt5pQzGyUzfaDjCEuZBfLdTjfdWdBWekF/KrDjkcmPeI
         vuNU7e8MTw9pi+70LZA4u1vpvPpcLB3s+yEzH656ctIhcwvVAfNWNtB5kyMLnxM0RfSK
         oWan8ZL9613+hi1PdKFqhIvXVVRdGu6BhbmSi+2mc9JGz0IfCUwWfgVzeqq6WSbJTEgW
         9h6Hgw88bmTKpPH1yNYid+U+YEC2mOiAZGCBtv85XqheXiOKZmmAqh5RTIknCIQUGB33
         4QmpLDsr0AGJuN0G7ko+JiR7yDW96Wyg1+sQSp5T4G/yfmC/1PvDeS4KUOD39dN1VxDc
         d6iw==
X-Forwarded-Encrypted: i=1; AL+hErHg0BoFQu0LxMdYGV+toDhEqmizjd5mstQNzoLo2nXsPF6G7TGgp4OHFYgyB/BL8M1Dn2LK4oTesit4q4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCrsSL/3vkv4BPX3PyjGzrH+z3mMMc7UiDBftAJP3HhVtlpLFf
	26w06/91dZjQ20pyMtfNmsT5uaVEDT3633NCQf9BlVB6mosZ0FoBQqec
X-Gm-Gg: AZFdTZdN2nRZ3TwEDUKegG6MZWsWhQeLF6uNtwidqR0Yoh1mUBi2EAs1vKb+b1JjRrt
	3F7XmorcUzVt8+S3fm07DKgP3djjmzkljHrKipPAQualspIfcntGbTjfbZRcdOTLizxraIYJMxj
	RlapdLQ1SjlIytXsNF0hUjedRYlkz72rgDa7BuCBEXOtIZoOPm3Aq4vbwGlBSwHVp6oAm09JEAH
	5U6j+m8sJ20ZFw+SZJ6bUoT6BRdG5Rj6wWLoCQ+8c69Yb9nK1vVQJDXgdmA6n0YJtr28lclRX2w
	p2xAxLhH2d3EOIb8CKnBWNCyyeMLY4m5NpldfdN+WXdpZHfcXzg8tLLfRe9aX6hqOw8WVEo6yfp
	UE+T9HGohmqmSdxoKlZqKbwDAHBhuBvpFz/F3cRtmQkNs5GtsdatHL2hs2UJAJATKkgvhzeyYV6
	LQgXzKucwKTsKIaFhOX8ZW3C2pHz2WNBSPUp0GnjACBqmBBhDP7xbPVuDIpOGAzM/YFiZN6cYg1
	aNUU0v38U/7pRiC9fujILfo/H8CaF/raWtywn5QkGripBDOtu1riSLUEBdsmFooW3ZLkQjZWFH2
	xlHPdhKP1KjlelZsUctHbXLdkr9XOH/6S9WHSscjaSvTwNXp7Ui6kDBmSKe5L3QmMnSH/yfBbDx
	V5QyazY4b
X-Received: by 2002:a17:90a:1596:b0:3b9:461a:788a with SMTP id 98e67ed59e1d1-3b9461a7c4fmr1224929a91.41.1797402080944;
        Tue, 15 Dec 2026 22:21:20 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:20 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] docs: kdoc: parse_data_structs: fix undefined name in exception messages
Date: Wed, 16 Dec 2026 14:21:09 +0800
Message-ID: <20261216062112.72213-2-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

apply_exceptions() reports problems with the exceptions file as
"{name}:{ln}: ...", but name is a local variable of read_exceptions().
Since the two stages were split, any of these messages raises
NameError instead of being printed.

This also affects the warning for a replace rule whose symbol is not
found in the header. Instead of printing the warning and continuing,
parse-headers.py and the kernel-include Sphinx extension crash, for
example when a uAPI header stops defining a symbol that its
.rst.exceptions file still names.

Keep the exceptions file name on the parser and use it in
apply_exceptions().

Fixes: 9e4173432eec ("tools: docs: parse_data_structs: make process_exceptions two stages")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/lib/python/kdoc/parse_data_structs.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/lib/python/kdoc/parse_data_structs.py b/tools/lib/python/kdoc/parse_data_structs.py
index 9941cd19032..7d10088d741 100755
--- a/tools/lib/python/kdoc/parse_data_structs.py
+++ b/tools/lib/python/kdoc/parse_data_structs.py
@@ -157,6 +157,7 @@ class ParseDataStructs:
         self.namespace = None
         self.ignore = []
         self.replace = []
+        self.exceptions_name = None
 
         for symbol_type in self.DEF_SYMBOL_TYPES:
             self.symbols[symbol_type] = {}
@@ -170,6 +171,7 @@ class ParseDataStructs:
             return
 
         name = os.path.basename(fname)
+        self.exceptions_name = name
 
         with open(fname, "r", encoding="utf-8", errors="backslashreplace") as f:
             for ln, line in enumerate(f):
@@ -204,6 +206,8 @@ class ParseDataStructs:
         Process exceptions file with rules to ignore or replace references.
         """
 
+        name = self.exceptions_name
+
         # Handle ignore rules
         for ln, c_type, symbol in self.ignore:
             if c_type not in self.DEF_SYMBOL_TYPES:
-- 
2.47.3

