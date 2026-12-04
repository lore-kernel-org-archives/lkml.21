Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396143;
	b=LuxcJCLegBWe15hBYLM0TJphyj9ysGkVT/qeRwz0zygRod+REpyVxtC5cRJFjMDf1koo
	 qykUYNe+zUDeQy6UFECR79hn8n9d8GsrHkb0+Vv9aBSB0uhCspWRcbaMrFd3mUkMjdPAX
	 JZifO7RLeedQG2epJ+IjNOnXElYM6W5fVlEI5ACgzxiB38MjuQY3MBrzdmcd4AUiFySdL
	 D//tYlc62ryyc3Ecjyf+unxVCXMUtzx7+9kPFXNUipVIXfLvZbYAJQB6/+zET0zzgF6V0
	 bDSEw1VhnMEEPSgo28uePlrFPk1cMxaRfXv3HceIkXmRP/lIxx42VFheD8g6vVVf2Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396143;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qBau5rw5J6AekuoLcNapSBdl79SLwdfEmVT9tH/55rc=;
	b=SpJDB5oQJ7UZo16sO0W43p638qby0gJIMAlFEkXdYyb4lI0Nil2eVgx6khsDE3eqWntT
	 RLzWOWBEEP/y3yl23m2HFgf5OCHUDBirY+KzO9RX1CjjKS3g4ET1paP0evWgf0Puk+8DM
	 Er+BH4U1EXEjy40qwast1OxUlC9QS1OKvtVy8YSopqDZQYTxPzGwlABjTopiZvCAv1Asj
	 iG96ATah58WrRS7yrtrzJ64N0vkTpdPqX261Q32S0ZfbOlOoASx6Dcos8WDOTWf0OGWX3
	 XOA47BigEXYzqEG9JWdFiDsFEjtpp6rkmx4cdqsJ3Tby8fz1KE4+qQzlRi4Bn30S3+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fkwhSZZz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AC5606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AC5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fkwhSZZz
ARC-Seal: i=1; a=rsa-sha256; t=1796396094; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=J46qCzRFX+nwLjHhI5aK8b0QjAzmav+YwdqMpS608GyAj9hq+iuXLhiWldj0uFwcu9WGys0wxnLz79iYi6wILTZxAuh71YKEtO9m3hxFrYsO56NSeqAInnkb3vqYTuhQ8ewx2Q4Idcafe03vBTGsCqV3w914+eNLLTUFiXbmV4c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796396094; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qBau5rw5J6AekuoLcNapSBdl79SLwdfEmVT9tH/55rc=; 
	b=VaUltwPN6nCQUUK2XJytdGXJt4e7APZ/NxwnKY6qUCvhKSlfat0aRt8wAcOymgMNzOnwPpEIE6okFPcBULOqYc/Anf+Dn7R9MDkeYXSNLsDGzBrJS6+dvbY3OGEMTFbwdcrdyLoLZW6eE3ENtCIKFJY9jdsFgAa+5I+1mOgqosY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=robert.mader@collabora.com;
	dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fkwhSZZz6PdO+SaR8upB9qW0+j2xX21ArRTNICrOTHfjHyZb98b4TdxKxIFshpurQqzXuQ/Rjm7/yHrDcZcXN5bjdl1CNu3CAw/K6voKkEWKdmW4pVXwSZlTEYi+Nbv69+ki1Z101KFt2mUHYJCFYo3eFbGWJELhkAhZ1C+BO2g=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=qBau5rw5J6AekuoLcNapSBdl79SLwdfEmVT9tH/55rc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796396093444714.0763808179767;
	Fri, 4 Dec 2026 06:54:53 -0800 (PST)
From: Robert Mader <robert.mader@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Robert Mader <robert.mader@collabora.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] drm/vkms: Fix inverse lut naming scheme in script
Date: Fri,  4 Dec 2026 15:53:40 +0100
Message-ID: <20261204145427.221618-2-robert.mader@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-1-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com>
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

We went with in srgb_inv instead of inv_srgb in commit 3c7c3c12dfc7
("drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones")
thus adopt the script to reflect that.

Fixes: e64f6256cd12 ("drm/vkms: add script to create optimized LUTs for color curves")
Signed-off-by: Robert Mader <robert.mader@collabora.com>
---
 .../gpu/drm/vkms/scripts/color-curve-lut.py   | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
index c8f13643bdb7..6a1fa804d16f 100644
--- a/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
+++ b/drivers/gpu/drm/vkms/scripts/color-curve-lut.py
@@ -371,7 +371,7 @@ class Functions:
         return pow(x, 2.2)
 
     @staticmethod
-    def inv_pow22(x):
+    def pow22_inv(x):
         return pow(x, 1.0 / 2.2)
 
     @staticmethod
@@ -381,7 +381,7 @@ class Functions:
         return pow(((x + 0.055) / 1.055), 2.4)
 
     @staticmethod
-    def inv_srgb(x):
+    def srgb_inv(x):
         if x <= 0.0031308:
             return 12.92 * x
         return 1.055 * pow(x, (1.0 / 2.4)) - 0.055
@@ -397,7 +397,7 @@ class Functions:
         return pow(max(aux - c1, 0.0) / (c2 - c3 * aux), m1_inv)
 
     @staticmethod
-    def inv_pq(x):
+    def pq_inv(x):
         m1 = 0.1593017578125
         m2 = 78.84375
         c1 = 0.8359375
@@ -414,7 +414,7 @@ class Functions:
         return a * (pow(x, 0.45)) - (a - 1.0)
 
     @staticmethod
-    def inv_bt2020_oetf(x):
+    def bt2020_oetf_inv(x):
         a = 1.0993
         if x < 0.081:
             return x / 4.5
@@ -472,7 +472,7 @@ def print_help_and_quit(function_table):
     print("Possible function names are:")
     for func in function_table.keys():
         print(f"  {func}")
-        print(f"  inv_{func}")
+        print(f"  {func}_inv")
     sys.exit(1)
 
 
@@ -491,8 +491,8 @@ def parse_cli_params(args, function_table):
         plot = True
 
     func_str = args[1]
-    use_inverse = func_str.startswith("inv_")
-    base_func_str = func_str[4:] if use_inverse else func_str
+    use_inverse = func_str.endswith("_inv")
+    base_func_str = func_str[:-4] if use_inverse else func_str
 
     func_pair = function_table.get(base_func_str)
     if func_pair is None:
@@ -517,10 +517,10 @@ def parse_cli_params(args, function_table):
 
 def main(args):
     function_table = {
-        "srgb": (Functions.srgb, Functions.inv_srgb),
-        "pow22": (Functions.pow22, Functions.inv_pow22),
-        "pq": (Functions.pq, Functions.inv_pq),
-        "bt2020_oetf": (Functions.bt2020_oetf, Functions.inv_bt2020_oetf),
+        "srgb": (Functions.srgb, Functions.srgb_inv),
+        "pow22": (Functions.pow22, Functions.pow22_inv),
+        "pq": (Functions.pq, Functions.pq_inv),
+        "bt2020_oetf": (Functions.bt2020_oetf, Functions.bt2020_oetf_inv),
     }
 
     func_str, func_pair, lut_size, plot = parse_cli_params(args, function_table)
-- 
2.56.1

