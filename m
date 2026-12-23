Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046860;
	b=f1oTL+LrfjeXk4Q/trGQ13e+8UMR3p+7aaL8jAmf96NOH1lKQI04wnQA2VEfkZ9nILVz
	 8h+2vnyAK+ybIEp03tRC3DKqQ3yqN2Mj0tsDulPXjffSqLg2TOGulrkpl89oNh27/6kCS
	 HfmVtIL0RjQTEvJNbzxBxOiRwtsbZ+AXjKGLaDoZMLJkR6c3Sp+TnUrcFeLyL70GMS7w+
	 qaQDVDKo9u5dXZD1uZGriJwAr67Jh5g6+eO+ue4c5EalkNGY+yL0z9Dm2g2mxSb2OpLrR
	 w2YEhe2DiR7drsMr4hlX1rO84TfetBjCWNv12hZQ3BE/JeVLoAnCWNZtJHWRtUe3KYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046860;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w/kwREwwHAV3+BwsLBvjkN0cjfjVQ4RXYmET4pakYI4=;
	b=FeAyaIHEaf3C++LxvrW6149exTkaaqYypzz1Eq7nqDhh2JYoEUkW8UT1FadHqyzzAkkp
	 ywTBi/a9S2kFVVAr4cCbtd4qaPEo5gSiTtiGyN0XE0rUYbBXDJAtOgikmLZd55uKE6QF+
	 cMDg8ufFQnzQOIUjOafLIujYuFmPCMoTHUEA3ukzhPGWuDq5+E4CjveLCD+0j8YSDrFix
	 7eZNKPXp9aoBovX4Oq4An9vbX73dB/vJnfhUlDFRdH9TWuQWGcwXXRx1WDkBBNk8lrG0x
	 TrlkNCnO22u4wzyKUq78n0aS6qvZJuPotNaChOypAqAyjN8TlUNGuWd45D85QNmqZqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Md9iY8gX;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF60606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Md9iY8gX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046856;
	bh=w/kwREwwHAV3+BwsLBvjkN0cjfjVQ4RXYmET4pakYI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Md9iY8gXVA0FHvKZP/fOtCwT0PlpYWjLjzEuHLhYtwfuUST5ld2t9UPUBFzsGXxN7
	 XbIHF0hMn0H/q+r+G5Yn1UnasMm04/K8Xs53syhA1N94Y69SB5DwB0QuYO4m4v/VVV
	 dgBVqSja7h7rGOEWocLsyFwFR93E/cP2yfFGB1aE=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6E21582E; Thu, 24 Dec 2026 01:27:34 +0800
X-QQ-mid: xmsmtpt1798046854tooc6pg84
Message-ID: <tencent_5B1416AE73731ED305294B4FACF6484BF805@qq.com>
X-QQ-XMAILINFO: OCPaXsGDlF8+E2V8V9yfheczricYZpMeurt8wIvcS2+0Gw/hyOA4X2IMYQBodk
	 ZkbN3OTG9jRdXAnY6Wsd8DeCx6qheeG3Ksk/Nuwwg6qnyPHPqmHXdi0dCD9aDUh85wkq7T9A0Q88
	 E/+cpQfhDWIRBxOmj1DQt49plpY3YqhAHh/TW0xTwVtMaeGENWYs6+uJXpZBhY2BUJn3k6qMhmXz
	 O0Wu/Fyl95Kw7qbNeWmceeKOXgOURV9KLP3C8/nFy46LegZ5VOrWhN5AGEDcIXH/bW0xwicgP93q
	 3CuPbi60HkJgqp42xF8rxgQrFX1afmiQfWE+SsnS5h0uQ8ul/bftb3JaYjglL89/a3YttYS+/BLC
	 /ycDR01AMe6PMzuU42D01Ne3QwNFsvMMBfRBx5BZdOg0Yqb4NL6Y+GZVFD+yg5muVPGeTaAl/ng0
	 /sZ6PxolKVl5M5fAWkjSEn0ZBexCSAJ7b1uzP/GyGaV5v/OkN+2YSi1lzLiyqTUki6MCwqOJ+E9I
	 8YXPllbAkMQwke/ybnKiG9/zeC0/kPH7w+lvmOhYohyKg22gvc5LV5rKpM21DFZ+L775/Y69QPPF
	 RtbbYV9GgaCIdcLbxVRyzwXVG5uHQ/supGPNVAzaj3CWIfHIEPxud1GDpGsz9Z92NfOVnd7Amv/c
	 ATH97gEnvhCNFy/RBo4t18FDCDuA2xfSkHIY7bQ2YmdEQoEE055bf79SPKj/4t1Kd5d9gUI2Tc9G
	 w3ktD/DlZYLppZOJ/gEAYzMIhPRJNsAxMbu9vlk9J94olICYdT8OZky8KQ3w3FjotHtei2VMPfHJ
	 UXjHbsz+1suzRjM03f2Y69LLytSMvSM7k4lGJd3iXSavVnSOLopOVqbEUvTafXHKdFLz7TEBgsiJ
	 6KJwT9eh3eatVLAKD4ov/YTeuGNaWxVDAzECJe829SRQ34Oj28R8UXl+50ypUESlFQ83MwuFBa6U
	 2zCQaf72+6nX/Gll/fgj5EGrrsqWqb1tzvjRdP23qBUmLIaz7MmadAGA0CUlLDbrN4gO3HQyA7w0
	 NJOhqPoD0J+JdtJKtz9gA0COeoEwP5rNMfqFHbxZVgWK1UodIddjlJ21DOKviweA8zdecv7GIU1b
	 a1dEZEnOwTXdBxEyR6ujLgX4SCDQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] driver core: check SYNC_STATE_ONLY flags before pm_runtime_get_sync
Date: Thu, 24 Dec 2026 01:27:27 +0800
X-OQ-MSGID: <20261223172728.38575-2-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172728.38575-1-Pnut@vip.qq.com>
References: <20261223172728.38575-1-Pnut@vip.qq.com>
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

In device_link_add(), pm_runtime_get_sync(supplier) is invoked when
DL_FLAG_PM_RUNTIME and DL_FLAG_RPM_ACTIVE are set, before validating
DL_FLAG_SYNC_STATE_ONLY via device_link_flag_is_sync_state_only().

Because device_link_flag_is_sync_state_only() rejects
DL_FLAG_SYNC_STATE_ONLY combined with any non-marker flag (including
DL_FLAG_PM_RUNTIME and DL_FLAG_RPM_ACTIVE), the early "return NULL;"
bypasses the "out:" cleanup path that calls pm_runtime_put(supplier),
leaving an unbalanced runtime PM usage reference on supplier.

Move the pm_runtime_get_sync(supplier) block after the
DL_FLAG_SYNC_STATE_ONLY validation so all flag validation completes
before taking a runtime PM reference.

Testing:
- Standalone ARM64 QEMU KUnit runtime PM refcount probe (default
  fw_devlink=rpm, PROVE_LOCKING + DEBUG_LIST + SLUB_DEBUG_ON, -smp 2):
  passing invalid DL_FLAG_SYNC_STATE_ONLY | DL_FLAG_PM_RUNTIME |
  DL_FLAG_RPM_ACTIVE leaks supplier usage_count 1 -> 2 before this
  patch and keeps usage_count balanced 1 -> 1 with this patch.
- Full 24-run ARM64 QEMU KUnit matrix (PM_SLEEP=y/n, on/rpm/permissive)
  and 6-suite drivers/base/test built-in run pass with zero Oops,
  lockdep, or SLUB warnings; tools/docs/kernel-doc -none -Werror
  passes.
- Physical Cool Pi CM5 GenBook (RK3588) 7.3.10-edge controlled boot
  (Boot 2, Patch 1 alone): boots cleanly with all 3 Rocket NPU cores
  and /dev/accel/accel0 operational and unchanged fw_devlink behavior
  (3 Failed 0x180 errors, confirming no unintended suppression).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Developed and verified with Antigravity CLI (Gemini Neon) and
  independently reviewed/audited with OpenAI Codex (gpt-6.3-astra)
  plus offline ARM64 QEMU KUnit and physical RK3588 HIL testing.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 drivers/base/core.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe0519..4670353 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -816,13 +816,6 @@ struct device_link *device_link_add(struct device *consumer,
 		      DL_FLAG_AUTOREMOVE_SUPPLIER)))
 		return NULL;
 
-	if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
-		if (pm_runtime_get_sync(supplier) < 0) {
-			pm_runtime_put_noidle(supplier);
-			return NULL;
-		}
-	}
-
 	if (!(flags & DL_FLAG_STATELESS))
 		flags |= DL_FLAG_MANAGED;
 
@@ -830,6 +823,13 @@ struct device_link *device_link_add(struct device *consumer,
 	    !device_link_flag_is_sync_state_only(flags))
 		return NULL;
 
+	if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
+		if (pm_runtime_get_sync(supplier) < 0) {
+			pm_runtime_put_noidle(supplier);
+			return NULL;
+		}
+	}
+
 	device_links_write_lock();
 	device_pm_lock();
 
-- 
2.47.0

