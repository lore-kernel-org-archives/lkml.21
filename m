Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894303;
	b=T2jfkfbh+vWBuUpBCKPOrL+DeAphzGUYxVuWlplzfetWw3I+yfVJGCb7iyS6Ay493O9s
	 mE5Y/18ShI9vmyp7U8+dV1cWzX3PDzV/I+MeHElkb2SEgIvzF4D3VB+TXy1JhkHHIFPUR
	 V04hSrmYgHu6/jY1M0Ay54wkrd/WBPC8WAmTLH1i/Z0WxyxZVU6nsl2dhuFMHFpyXTFXX
	 HCgMAkNCDL9vH3sbsrX+G90F85PWpbz37jlU1lPRvBckBT2xBF/4X41tL5KukFJXrr1Ff
	 /7VkBAHewciXA3LxfBkqQE88xXME/AIZ2VUGRmI34rDsMdBtJNMhILr6/pwnXGKLmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894303;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85uGjitz/G6eT1r3uQEmpOPrT3CIX3nFNFXgKAhJFKA=;
	b=otuIc8Bsa89f+BcyADEjQjIMfnraFgtpxShLcWIKTaa8YmzCr5rodu+WVwpZ1UhgApQ+
	 bKFm/DBMIDCycF5Oo1eyJl6zrSq94bhAVda5qXLJ6j90ETShT3gCSKuz+8D8IctjtFU8X
	 exgIu1Tlh8F+E6pWq10QELAdmOrE9iFL15/YaB5e/rVkA5jtdQaGKZW+M7pEdi//L7G0f
	 9F5bEc2RiDImYFTRXCQkW+k973WGhyrAzFrcn4rvQMN/OaLGAytEFywOTx46Z3qvMTuXK
	 O1X6s5Bcpd57JueW7dv1ZOuE3htiFRP6PsdB0dwPWW+aB0+RI3pilVQ7fFszCnbCn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.52
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF0C606A69A
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF0C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.52 with ESMTP; 29 Nov 2026 04:31:35 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: trieu2.huynh@lge.com
Received: from unknown (HELO trieu2-huynh-trieuhpn-ubuntu24.bee-live.svc.cluster.local) (10.159.39.62)
	by 156.147.1.126 with ESMTP; 29 Nov 2026 04:31:35 +0900
X-Original-SENDERIP: 10.159.39.62
X-Original-MAILFROM: trieu2.huynh@lge.com
From: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
Subject: [RFC PATCH 5/6] PM: hibernate: add compress_on_copy sysfs policy
Date: Sun, 29 Nov 2026 04:31:26 +0900
Message-ID: <20261128193127.16638-6-trieu2.huynh@lge.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128193127.16638-1-trieu2.huynh@lge.com>
References: <20261128193127.16638-1-trieu2.huynh@lge.com>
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

Expose compress-on-copy runtime control through /sys/power/compress_on_copy
under CONFIG_HIBERNATION_COMPRESS_ON_COPY, in addition to the
hibernate=compress_on_copy boot parameter.  Writes are parsed with
kstrtobool() and serialized with system sleep transitions via
lock_system_sleep().

Document the new sysfs attribute in Documentation/ABI/testing/sysfs-power,
Documentation/power/swsusp.rst and the Kconfig help text.

Signed-off-by: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
---
 Documentation/ABI/testing/sysfs-power | 29 +++++++++++++++++++++++
 Documentation/power/swsusp.rst        |  3 ++-
 kernel/power/Kconfig                  |  3 ++-
 kernel/power/hibernate.c              | 33 +++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-power b/Documentation/ABI/testing/sysfs-power
index d38da077905a..a6287d5615d8 100644
--- a/Documentation/ABI/testing/sysfs-power
+++ b/Documentation/ABI/testing/sysfs-power
@@ -470,3 +470,32 @@ Description:
 
                 Minimum value: 1
                 Default value: 3
+
+What:		/sys/power/compress_on_copy
+Date:		November 2026
+Contact:	Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
+Description:
+		Controls the compress-on-copy fallback for hibernation.
+
+		"off"
+			Use the stock 1:1 copy-page preallocation.  This is
+			the default.
+
+		"on"
+			Run the stock 1:1 copy-page allocation first.  If it
+			comes up short, keep the pages it did allocate and
+			fill a pool of compressed image pages up to the
+			usable free budget before activating it.  If no pool
+			page can be obtained, hibernation fails.  The whole
+			compressed image must fit in the pool, otherwise
+			hibernation fails with -ENOMEM before anything is
+			written.
+
+		The setting applies to the next hibernation and is
+		serialized with system sleep transitions.  Available when
+		CONFIG_HIBERNATION_COMPRESS_ON_COPY is enabled.  The same
+		policy can be selected at boot with
+		hibernate=compress_on_copy.
+
+		See Documentation/power/swsusp.rst for the pool layout,
+		the codec and the atomic-copy timing constraints.
diff --git a/Documentation/power/swsusp.rst b/Documentation/power/swsusp.rst
index 0ab7bc6173de..a17d0d3c1489 100644
--- a/Documentation/power/swsusp.rst
+++ b/Documentation/power/swsusp.rst
@@ -84,7 +84,8 @@ in the existing length-prefixed format; only the metadata pages are
 compressed while writing.  The on-disk image, the resume path and the CRC
 layout are unchanged.
 
-Enable it with ``hibernate=compress_on_copy``.  With ``on``, the stock
+Enable it with ``hibernate=compress_on_copy`` or by writing ``on`` to
+``/sys/power/compress_on_copy``.  With ``on``, the stock
 copy-page allocation is tried first.  If it completes, the stock image is
 used.  If it fails, the pages it allocated are kept and the fallback fills
 the pool up to the usable free budget before activating it.  That budget
diff --git a/kernel/power/Kconfig b/kernel/power/Kconfig
index aa42b0ffd23b..3f6e2605bd4f 100644
--- a/kernel/power/Kconfig
+++ b/kernel/power/Kconfig
@@ -107,7 +107,8 @@ config HIBERNATION_COMPRESS_ON_COPY
 	  uncompressed copy.  The on-disk image format and resume path are
 	  unchanged.
 
-	  Enable at runtime via hibernate=compress_on_copy.
+	  Enable at runtime via hibernate=compress_on_copy or
+	  /sys/power/compress_on_copy.
 
 	  If unsure, say N.
 
diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index bf0e93016477..b0efdddf8870 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -1386,12 +1386,45 @@ static ssize_t reserved_size_store(struct kobject *kobj,
 
 power_attr(reserved_size);
 
+#ifdef CONFIG_HIBERNATION_COMPRESS_ON_COPY
+static ssize_t compress_on_copy_show(struct kobject *kobj,
+				     struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%s\n",
+			  snapshot_cocopy_enabled() ? "on" : "off");
+}
+
+static ssize_t compress_on_copy_store(struct kobject *kobj,
+				      struct kobj_attribute *attr,
+				      const char *buf, size_t n)
+{
+	unsigned int sleep_flags;
+	bool enable;
+	int ret;
+
+	ret = kstrtobool(buf, &enable);
+	if (ret)
+		return ret;
+
+	sleep_flags = lock_system_sleep();
+	ret = snapshot_cocopy_set_enabled(enable);
+	unlock_system_sleep(sleep_flags);
+
+	return ret ? ret : n;
+}
+
+power_attr(compress_on_copy);
+#endif
+
 static struct attribute *g[] = {
 	&disk_attr.attr,
 	&resume_offset_attr.attr,
 	&resume_attr.attr,
 	&image_size_attr.attr,
 	&reserved_size_attr.attr,
+#ifdef CONFIG_HIBERNATION_COMPRESS_ON_COPY
+	&compress_on_copy_attr.attr,
+#endif
 	NULL,
 };
 
-- 
2.43.0

