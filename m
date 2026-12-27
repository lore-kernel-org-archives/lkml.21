Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798382013;
	b=AJqFQ7YEzFxLvzKQuHXs+q3NmDCcTZo6hkXCjnyLqQsRVFNYPIKBzEr+DJUu9oVlhfJ8
	 4nHowD/EChGucF8Fe2W0kylVnLVjVb4Fo1ebYEm+KsGbPaIcqdqQCyfilaMmUekD3Fm5v
	 TJl8FWjexnYi2UuNme93rs4AtvDm7PA8YAr1BW5ydN/4KSe68t54+DL3ud1mtCLNyiwlN
	 Z6empH5loWG/hBulVXWbh/0AnywHt3LPBFawvlgn8wa6EZzpanhtCazgVVANFw+gB9j5B
	 un0QKOXABuTCg1X9D6H+YL3mz9RqT40anw9l+fabeCmMF4lck4/ixV3ftTQR6RJUpRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382013;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oUfbg8iMCEaP7Q+2b+k/br5tTxSX1OCBdD5oyzPnAQo=;
	b=YwUjSHVYuWkSx1GEtN8mbOMgJUE8I+5+bxJNHz5FWzQWC+gkqo1DDrTfpY9kejDJLd6G
	 Bnw/fS2o9B2eUm3brFMn2mB67lKQAEI74Z7cxhaYm7LMTkhgk9cJwP85w0BoC7a3jRwa+
	 q5Zl6ApsBH7OXx294Ocuxm6jIwGtkuBLvAa15V3iTubz2yi4Xa/KVoo32eVlGVdfN9Hpi
	 1CU3mXsksJjohwVG5Qs+kwGYGYcYNyLewuYhxb1V6mvyPiFfOq9PGpwcrt78bb9GPWG5+
	 cAUNyAE1ZkfIDB3GEk4B7HWLCHPgKKG3qzyt0ObD3iSSBHSxk3ce6v9Nozu2ibn89FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RD+YUk53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6FE606A31A;
	Sun, 27 Dec 2026 14:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RD+YUk53
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798382012;
	b=VBUcEG0d4xPQRLwXtr/BOrfSb70JBiLXv59k1ZulwCe+VyUlGukCC9nqslMpBGSmSS4Z
	 51zp/3Z4bGdzenYOzaK7kAGZVXnqBwQK83WmYShauiBqP3IFXutsNNvfPB4gyJJp8gD4F
	 +14p0oNp558nehNk6ZNRxUwDlcxYkd0rES0v2opCLWn8xIS3cZVUMIdl+4dHngLdzYqOw
	 9SB8vCrr4SrlhyEVwyDEROoDBy28PVk2fk/lSq/Pj5R75Jg34/kLYyX+F7T8kTT+Yj27U
	 uh66nY4BmfqydinlI0RsLfNxglUVLf2ZABypH/0kZWRY6ZQA8dvhDdHtW39xi1HcLVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798382012;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oUfbg8iMCEaP7Q+2b+k/br5tTxSX1OCBdD5oyzPnAQo=;
	b=zaTAxsNuhMJ1uWc3OS5MtF1JXKBIBpKbA6l+CaK8qddR9YmHwKZlNHPATOIm4Hfp6bRg
	 lGwPrG++Ks97bCSVY9coeTLu7JL44UZKCvu/dnyn5ad6HudyvTWXwdaijtq1YZstrR6V4
	 ubOwUAxyL2/y3o0ks5iAjD9pGKxCIJCryr4JqwWMYcCOZJ5+Mci5yHHvQPan3Ara/prkx
	 h89uxgNmWU6JoX5m9PkLSQhyWM+4f6+AsShCRL1tr5zUYpWd0yScumaR9o5NbWzDinFsA
	 RblGsg+Ymxz4Ozybi0/VjmLAvKn0YeWh5BUHthrkJOBiSdZfB/rwFPkwEbDf1uQntRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 028891F000D9;
	Sun, 27 Dec 2026 14:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798382012;
	bh=oUfbg8iMCEaP7Q+2b+k/br5tTxSX1OCBdD5oyzPnAQo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RD+YUk53ImTdHu9iQojLGmRZchI95GkD6leIKZ2NSl3Czft8HplAXjjvFfeYMZP3y
	 92dW835ntinyVqzOvETC5Mcq8ElsW/ZQ2nNEMbo4eBI/DkZMZUdxUEoiZwdA1Msogl
	 OLWXd4ckNqQT9Ot5VP6/XvL9re8bil4mjLMX+KsDqLB6iPxc8NIfux1iWk64I9/MM3
	 iUgTI9f93MLVJ+p7R2SpnQG6d7yodmE2qN8xa780yhWWavdDBG31VFVrb9rW0RmA8G
	 9wc4H8Xfd5YyDRit92Z4eDhDkur5LF5NYrtcOffULjeMfSItQfKZtAZZfjMXbWgZ7N
	 i0NSZJxF5pEDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 873FD580C2;
	Sun, 27 Dec 2026 14:33:31 +0000 (UTC)
From: Prateekshit Jaiswal via B4 Relay <devnull+prateekshitjaiswal73.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 20:03:27 +0530
Subject: [PATCH] docs: kdoc: make KdocConfig.warning() a method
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
Message-Id: <20261227-kdoc-mock-warning-v1-1-41e04d6780b4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgM2goJXEQdNYw1iKy2oIL27x
 fEN/7+QJKokGKoXolyaNPgCU1fA2+ydoNpioIY6Q9TjbgPjEXjHe45evUMmIy3zstpugdKdUVZ
 9/uc45fwB3KfXbWMAAAA=
X-Change-ID: 20261227-kdoc-mock-warning-c21e3ccbfd6b
To: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798382008; l=3881;
 i=prateekshitjaiswal73@gmail.com; s=20261107; h=from:subject:message-id;
 bh=CFoYNv4Np0vLQVURM0bsmJJzxxtEoTustKoGHQG0VW8=;
 b=89nkUicGxL91fr/luE+QEWx5Xxf7Fo7/ohuXbeRNFGh/AISmfJ8bSge9pc/kE2o9icBpLym0b
 sQZZnQoBxfUAZ4636TThCICp1XLbJpmy1U5l6h1jB017EN2AwZvw6oP
X-Developer-Key: i=prateekshitjaiswal73@gmail.com; a=ed25519;
 pk=Z9QqjsqOUk3AvD5zQ8B+Kufufuvk9wEO7eT9m1nMJdo=
X-Endpoint-Received: by B4 Relay for
 prateekshitjaiswal73@gmail.com/20261107 with auth_id=1445
X-Original-From: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
Reply-To: prateekshitjaiswal73@gmail.com
Content-Transfer-Encoding: 7bit

From: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>

KdocConfig.__init__() binds self.warning to self.log.warning at
construction time. Subclasses therefore cannot override warning(), and
replacing self.log later does not change where config.warning() goes.

MockKdocConfig ran into both. It defined warning() and swapped self.log
for a logger with a MockLogging handler after super().__init__(), but
config.warning() still called the original kdoc_files.py logger. Tests
had to patch config.warning instead of reading the handler.

Define warning() as a method that uses self.log at call time. Drop the
mock's now-redundant warning(), whose docstring claimed it counted
errors, which it never did.

KernelFiles still replaces config.warning with its counting version, so
kernel-doc and the Sphinx build behave as before.

The new TestKdocConfig.test_warning fails without the fix (0 != 1).
All 133 unit tests pass. kernel-doc -none, -rst and -Werror over 10319
files produce identical output before and after.

The problem was found with the help of an AI coding assistant
(Claude Code); I wrote the code and have reviewed and tested the result.

Fixes: eea0d807dbd4 ("docs: test_kdoc_parser: add support for dynamic test creation")
Link: https://lore.kernel.org/r/20261114-kdoc-dup-warnings-v1-0-265f89bc3f9c@gmail.com
Signed-off-by: Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>
---
This is the separate fix offered in the cover letter of the "print each
warning once, and only for selected symbols" series (Link above).

The existing patch.object(self.config, 'warning') uses in
test_kdoc_parser.py still work and are left alone; switching them to
the handler can be done separately if wanted.
---
 tools/lib/python/kdoc/kdoc_files.py |  6 +++++-
 tools/unittests/test_kdoc_parser.py | 21 ++++++++++++++++-----
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_files.py b/tools/lib/python/kdoc/kdoc_files.py
index ed82b6e6ab25..48f2cbed431c 100644
--- a/tools/lib/python/kdoc/kdoc_files.py
+++ b/tools/lib/python/kdoc/kdoc_files.py
@@ -107,7 +107,11 @@ class KdocConfig():
         else:
             self.log = logging.getLogger(__file__)
 
-        self.warning = self.log.warning
+    def warning(self, msg):
+        """Ancillary routine to output a warning."""
+
+        self.log.warning(msg)
+
 
 class KernelFiles():
     """
diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 21462a1c391b..955ade86ea1d 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -102,11 +102,6 @@ class MockKdocConfig(KdocConfig):
         self.handler = MockLogging()
         self.log.addHandler(self.handler)
 
-    def warning(self, msg):
-        """Ancillary routine to output a warning and increment error count."""
-
-        self.log.warning(msg)
-
 #
 # Helper class to generate KdocItem and validate its contents
 #
@@ -659,6 +654,22 @@ class TestUnusedWarnings(GenerateKdocItem):
         self.assertEqual(len(emitted), 1)
         self.assertIn("expecting prototype for to_user_ptr()", emitted[0])
 
+class TestKdocConfig(unittest.TestCase):
+    """
+    Test the KdocConfig class.
+    """
+
+    def setUp(self):
+        self.config = MockKdocConfig()
+
+    def test_warning(self):
+        """
+        Test that the warning method outputs a warning.
+        """
+        self.config.warning("test warning")
+        self.assertEqual(len(self.config.handler.messages), 1)
+        self.assertEqual(self.config.handler.messages[0], "test warning")
+
 #
 # Class and logic to create dynamic tests from YAML
 #

---
base-commit: a00e8c7502bc1581eaf561917d9bb0efc9658a9b
change-id: 20261227-kdoc-mock-warning-c21e3ccbfd6b

Best regards,
-- 
Prateekshit Jaiswal <prateekshitjaiswal73@gmail.com>


